import 'package:flutter/services.dart';

const MethodChannel _channel = MethodChannel('ke.co.mtaaconnect/update');

Future<bool> canRequestPackageInstalls() async {
  final result = await _channel.invokeMethod<bool>('canRequestPackageInstalls');
  return result ?? false;
}

Future<void> openPackageInstallerSettings() =>
    _channel.invokeMethod<void>('openPackageInstallerSettings');

Future<void> installDownloadedApk(String filePath) =>
    _channel.invokeMethod<void>('installApk', {'path': filePath});
