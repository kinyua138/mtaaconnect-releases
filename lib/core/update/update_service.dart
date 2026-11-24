import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

import 'release_manifest.dart';

class UpdateCheckResult {
  const UpdateCheckResult({
    required this.installedVersion,
    required this.installedBuild,
    required this.manifest,
    required this.apk,
    required this.abi,
  });

  final String installedVersion;
  final int installedBuild;
  final ReleaseManifest manifest;
  final ReleaseApk apk;
  final String abi;

  bool get isMandatory {
    return compareVersions(installedVersion, manifest.minimumVersion) < 0 ||
        installedBuild < manifest.minimumBuildNumber;
  }

  bool get isAvailable {
    return compareVersions(installedVersion, manifest.latestVersion) < 0 ||
        installedBuild < manifest.latestBuildNumber;
  }
}

class UpdateService {
  UpdateService({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;
  CancelToken? _downloadCancelToken;

  static const String manifestOwner = String.fromEnvironment(
    'MTAA_RELEASE_OWNER',
    defaultValue: 'kinyua138',
  );
  static const String manifestRepo = String.fromEnvironment(
    'MTAA_RELEASE_REPO',
    defaultValue: 'mtaaconnect-releases',
  );
  static const String manifestUrlOverride = String.fromEnvironment(
    'MTAA_RELEASE_MANIFEST_URL',
    defaultValue: '',
  );

  static String get manifestUrl {
    if (manifestUrlOverride.isNotEmpty) return manifestUrlOverride;
    if (manifestOwner.isEmpty) return '';
    return 'https://raw.githubusercontent.com/$manifestOwner/$manifestRepo/master/latest.json';
  }

  Future<UpdateCheckResult?> checkForUpdate() async {
    if (kIsWeb || manifestUrl.isEmpty) return null;

    final package = await PackageInfo.fromPlatform();
    final installedBuild = int.tryParse(package.buildNumber) ?? 0;

    final manifest = await fetchManifest();
    if (!manifest.isValid) {
      throw const FormatException('The release manifest is invalid.');
    }

    final abis = await _supportedAbis();
    final abi = _selectAbi(abis, manifest.androidApks.keys);
    if (abi == null) {
      throw StateError(
        'No compatible APK was found for this device architecture.',
      );
    }

    final apk = manifest.androidApks[abi]!;
    if (!apk.isValid) {
      throw const FormatException('The compatible APK metadata is invalid.');
    }

    final result = UpdateCheckResult(
      installedVersion: package.version,
      installedBuild: installedBuild,
      manifest: manifest,
      apk: apk,
      abi: abi,
    );
    return result.isAvailable ? result : null;
  }

  Future<ReleaseManifest> fetchManifest() async {
    final separator = manifestUrl.contains('?') ? '&' : '?';
    final response = await _dio.get<Map<String, dynamic>>(
      '$manifestUrl${separator}t=${DateTime.now().millisecondsSinceEpoch}',
      options: Options(headers: const {'Cache-Control': 'no-cache'}),
    );
    if (response.data == null) {
      throw const FormatException('Release manifest response was empty.');
    }
    return ReleaseManifest.fromJson(response.data!);
  }

  Future<List<String>> _supportedAbis() async {
    if (kIsWeb) return const [];
    if (!Platform.isAndroid) return const [];
    final info = await DeviceInfoPlugin().androidInfo;
    return info.supportedAbis;
  }

  String? _selectAbi(List<String> supported, Iterable<String> available) {
    for (final abi in supported) {
      if (available.contains(abi)) return abi;
    }
    return null;
  }

  Future<String> downloadAndVerify(
    ReleaseApk apk, {
    required void Function(int received, int total) onProgress,
  }) async {
    if (kIsWeb || !Platform.isAndroid) {
      throw UnsupportedError('APK installation is only supported on Android.');
    }

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/mtaaconnect-update.apk');
    if (await file.exists()) await file.delete();

    _downloadCancelToken = CancelToken();
    await _dio.download(
      apk.url,
      file.path,
      cancelToken: _downloadCancelToken,
      onReceiveProgress: onProgress,
    );

    if (!await file.exists()) {
      throw StateError('The APK download did not create a file.');
    }
    final actualSize = await file.length();
    if (actualSize != apk.size) {
      throw StateError(
        'Downloaded APK size mismatch: expected ${apk.size}, received $actualSize bytes.',
      );
    }

    final digest = await sha256.bind(file.openRead()).first;
    if (digest.toString() != apk.sha256) {
      await file.delete();
      throw StateError('Downloaded APK checksum mismatch.');
    }
    return file.path;
  }

  void cancelDownload() => _downloadCancelToken?.cancel('Download cancelled');
}

int compareVersions(String first, String second) {
  final firstParts = _versionParts(first);
  final secondParts = _versionParts(second);
  final length = firstParts.length > secondParts.length
      ? firstParts.length
      : secondParts.length;
  for (var index = 0; index < length; index++) {
    final left = index < firstParts.length ? firstParts[index] : 0;
    final right = index < secondParts.length ? secondParts[index] : 0;
    if (left != right) return left.compareTo(right);
  }
  return 0;
}

List<int> _versionParts(String version) {
  final numeric = RegExp(r'\d+(?:\.\d+)*').firstMatch(version)?.group(0) ?? '0';
  return numeric.split('.').map((part) => int.tryParse(part) ?? 0).toList();
}
