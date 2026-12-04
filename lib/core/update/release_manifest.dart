import 'dart:convert';

class ReleaseManifest {
  const ReleaseManifest({
    required this.appName,
    required this.latestVersion,
    required this.latestBuildNumber,
    required this.minimumVersion,
    required this.minimumBuildNumber,
    required this.releaseNotes,
    required this.androidApks,
  });

  final String appName;
  final String latestVersion;
  final int latestBuildNumber;
  final String minimumVersion;
  final int minimumBuildNumber;
  final String releaseNotes;
  final Map<String, ReleaseApk> androidApks;

  factory ReleaseManifest.fromPayload(Object? payload) {
    final normalizedPayload = payload is String
      ? payload.replaceFirst('\uFEFF', '')
      : payload;
    final decoded = normalizedPayload is String
      ? jsonDecode(normalizedPayload)
      : normalizedPayload;
    if (decoded is! Map) {
      throw const FormatException('Release manifest must be a JSON object.');
    }
    return ReleaseManifest.fromJson(Map<String, dynamic>.from(decoded));
  }

  factory ReleaseManifest.fromJson(Map<String, dynamic> json) {
    final apkJson = json['androidApks'] as Map<String, dynamic>? ?? const {};
    return ReleaseManifest(
      appName: json['appName'] as String? ?? 'MtaaConnect',
      latestVersion: json['latestVersion'] as String? ?? '0.0.0',
      latestBuildNumber: (json['latestBuildNumber'] as num?)?.toInt() ?? 0,
      minimumVersion: json['minimumVersion'] as String? ?? '0.0.0',
      minimumBuildNumber: (json['minimumBuildNumber'] as num?)?.toInt() ?? 0,
      releaseNotes: json['releaseNotes'] as String? ?? '',
      androidApks: apkJson.map(
        (abi, value) => MapEntry(
          abi,
          ReleaseApk.fromJson(Map<String, dynamic>.from(value as Map)),
        ),
      ),
    );
  }

  bool get isValid => latestBuildNumber > 0 && androidApks.isNotEmpty;
}

class ReleaseApk {
  const ReleaseApk({
    required this.url,
    required this.sha256,
    required this.size,
  });

  final String url;
  final String sha256;
  final int size;

  factory ReleaseApk.fromJson(Map<String, dynamic> json) => ReleaseApk(
    url: json['url'] as String? ?? '',
    sha256: (json['sha256'] as String? ?? '').toLowerCase(),
    size: (json['size'] as num?)?.toInt() ?? 0,
  );

  bool get isValid =>
      url.startsWith('https://') &&
      RegExp(r'^[a-f0-9]{64}$').hasMatch(sha256) &&
      size > 0;
}
