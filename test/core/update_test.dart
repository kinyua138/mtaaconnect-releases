import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/core/update/release_manifest.dart';
import 'package:mtaaconnect/core/update/update_service.dart';

void main() {
  group('version comparison', () {
    test('compares numeric semantic versions', () {
      expect(compareVersions('1.9.0', '1.10.0'), lessThan(0));
      expect(compareVersions('2.0.0', '1.99.0'), greaterThan(0));
      expect(compareVersions('1.1', '1.1.0'), 0);
    });
  });

  group('release manifest', () {
    test('parses APK metadata', () {
      final manifest = ReleaseManifest.fromJson({
        'appName': 'MtaaConnect',
        'latestVersion': '1.1.0',
        'latestBuildNumber': 2,
        'minimumVersion': '1.0.0',
        'minimumBuildNumber': 1,
        'releaseNotes': 'Fixes',
        'androidApks': {
          'arm64-v8a': {
            'url':
                'https://github.com/example/releases/download/v1.1.0/app.apk',
            'sha256': 'a' * 64,
            'size': 12000000,
          },
        },
      });

      expect(manifest.isValid, isTrue);
      expect(manifest.androidApks['arm64-v8a']!.size, 12000000);
    });

    test('parses JSON text returned by GitHub raw content', () {
      final manifest = ReleaseManifest.fromPayload('''
        {
          "latestVersion": "1.1.0",
          "latestBuildNumber": 2,
          "androidApks": {
            "arm64-v8a": {
              "url": "https://github.com/example/releases/download/v1.1.0/app.apk",
              "sha256": "${'a' * 64}",
              "size": 12000000
            }
          }
        }
      ''');

      expect(manifest.isValid, isTrue);
      expect(manifest.latestVersion, '1.1.0');
    });

    test('parses JSON text with a UTF-8 BOM', () {
      final manifest = ReleaseManifest.fromPayload(
        '\uFEFF{"latestVersion":"1.1.0","latestBuildNumber":2,"androidApks":{"arm64-v8a":{"url":"https://github.com/example/app.apk","sha256":"${'a' * 64}","size":12000000}}}',
      );

      expect(manifest.isValid, isTrue);
    });

    test('rejects missing APK metadata', () {
      final manifest = ReleaseManifest.fromJson(const {
        'latestVersion': '1.1.0',
        'latestBuildNumber': 2,
        'androidApks': <String, dynamic>{},
      });
      expect(manifest.isValid, isFalse);
    });
  });
}
