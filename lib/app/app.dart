import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/update/update_dialog.dart';
import 'router.dart';
import 'theme/app_theme.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class MtaaConnectApp extends ConsumerStatefulWidget {
  const MtaaConnectApp({super.key});

  @override
  ConsumerState<MtaaConnectApp> createState() => _MtaaConnectAppState();
}

class _MtaaConnectAppState extends ConsumerState<MtaaConnectApp> {
  bool _startupUpdateCheckStarted = false;

  @override
  Widget build(BuildContext context) {
    if (!_startupUpdateCheckStarted) {
      _startupUpdateCheckStarted = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) checkForMtaaUpdate(context);
      });
    }

    final mode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'MtaaConnect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode,
      routerConfig: appRouter,
    );
  }
}
