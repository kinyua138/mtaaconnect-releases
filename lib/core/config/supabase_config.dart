class SupabaseConfig {
  const SupabaseConfig({required this.url, required this.publishableKey});

  factory SupabaseConfig.fromEnvironment() => const SupabaseConfig(
    url: String.fromEnvironment(
      'SUPABASE_URL',
      defaultValue: 'https://pmkmsomwocrwretejnda.supabase.co',
    ),
    publishableKey: String.fromEnvironment(
      'SUPABASE_PUBLISHABLE_KEY',
      defaultValue: 'sb_publishable_UfnZrStzscbaL6ogS8gH_A_4w-Voapk',
    ),
  );

  final String url;
  final String publishableKey;

  bool get isConfigured =>
      url.trim().isNotEmpty && publishableKey.trim().isNotEmpty;

  bool get isPartiallyConfigured =>
      url.trim().isEmpty != publishableKey.trim().isEmpty;

  void validate() {
    if (isPartiallyConfigured) {
      throw StateError(
        'Set both SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY, or leave both unset.',
      );
    }

    if (isConfigured) {
      final parsedUrl = Uri.tryParse(url.trim());
      final hasSupportedScheme =
          parsedUrl?.scheme == 'https' || parsedUrl?.scheme == 'http';
      if (parsedUrl == null || !parsedUrl.hasAuthority || !hasSupportedScheme) {
        throw StateError('SUPABASE_URL must be a valid HTTP or HTTPS URL.');
      }
    }
  }
}
