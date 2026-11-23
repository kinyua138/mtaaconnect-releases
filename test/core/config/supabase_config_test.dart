import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/core/config/supabase_config.dart';

void main() {
  group('SupabaseConfig', () {
    test('allows preview mode when both values are unset', () {
      const config = SupabaseConfig(url: '', publishableKey: '');

      expect(config.isConfigured, isFalse);
      expect(config.isPartiallyConfigured, isFalse);
      expect(config.validate, returnsNormally);
    });

    test('rejects a partial configuration', () {
      const config = SupabaseConfig(
        url: 'https://example.supabase.co',
        publishableKey: '',
      );

      expect(config.isPartiallyConfigured, isTrue);
      expect(config.validate, throwsStateError);
    });

    test('accepts a configured HTTPS endpoint', () {
      const config = SupabaseConfig(
        url: 'https://example.supabase.co',
        publishableKey: 'sb_publishable_example',
      );

      expect(config.isConfigured, isTrue);
      expect(config.validate, returnsNormally);
    });

    test('rejects unsupported endpoint schemes', () {
      const config = SupabaseConfig(
        url: 'ftp://example.supabase.co',
        publishableKey: 'sb_publishable_example',
      );

      expect(config.validate, throwsStateError);
    });
  });
}
