import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/app.dart';
import 'app/providers.dart';
import 'core/config/supabase_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = SupabaseConfig.fromEnvironment();
  config.validate();

  SupabaseClient? client;
  if (config.isConfigured) {
    await Supabase.initialize(
      url: config.url.trim(),
      publishableKey: config.publishableKey.trim(),
    );
    client = Supabase.instance.client;
  }

  runApp(
    ProviderScope(
      overrides: [supabaseClientProvider.overrideWithValue(client)],
      child: const MtaaConnectApp(),
    ),
  );
}
