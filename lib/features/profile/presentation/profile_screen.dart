import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../app/app.dart';
import '../../../core/update/update_dialog.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../auth/presentation/auth_providers.dart';
import 'profile_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final authRepository = ref.watch(authRepositoryProvider);
    final user = ref.watch(authStateProvider).valueOrNull;
    final profileState = user == null
        ? null
        : ref.watch(profileProvider(user.id));
    final profile = profileState?.valueOrNull;
    final fullName = profile?.fullName ?? user?.fullName;
    final accountName = fullName?.trim().isNotEmpty == true
        ? fullName!
        : user == null
        ? 'Welcome to MtaaConnect'
        : 'Your profile';
    final accountSubtitle = user == null
        ? authRepository == null
              ? 'Configure Supabase to enable accounts.'
              : 'Sign in to manage your profile.'
        : profileState?.hasError == true
        ? 'Profile details are unavailable.'
        : user.email;
    return Scaffold(
      appBar: AppBar(title: const Text('Your profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                const BrandMark(size: 54),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        accountName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(accountSubtitle),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          if (user == null)
            _ProfileTile(
              icon: Icons.login,
              title: authRepository == null
                  ? 'Account access unavailable'
                  : 'Sign in or create an account',
              subtitle: authRepository == null
                  ? 'Connect a Supabase project first.'
                  : 'Manage your MtaaConnect profile.',
              onTap: authRepository == null
                  ? null
                  : () => context.push('/auth'),
            )
          else ...[
            _ProfileTile(
              icon: Icons.manage_accounts_outlined,
              title: 'Edit profile',
              subtitle: 'Update your name and phone number',
              onTap: () => context.push('/profile/edit'),
            ),
            _ProfileTile(
              icon: Icons.chat_bubble_outline,
              title: 'My enquiries',
              subtitle: 'Track your service requests',
              onTap: () => context.push('/enquiries'),
            ),
            _ProfileTile(
              icon: Icons.storefront_outlined,
              title: 'My businesses',
              subtitle: 'Manage business profiles and services',
              onTap: () => context.push('/provider/businesses'),
            ),
            _ProfileTile(
              icon: Icons.logout,
              title: 'Sign out',
              subtitle: user.email,
              onTap: () => _signOut(context, ref),
            ),
          ],
          const SizedBox(height: 14),
          SwitchListTile(
            value: mode == ThemeMode.dark,
            onChanged: (value) => ref.read(themeModeProvider.notifier).state =
                value ? ThemeMode.dark : ThemeMode.light,
            secondary: Icon(dark ? LucideIcons.moon : LucideIcons.sun),
            title: const Text('Dark appearance'),
            subtitle: const Text('Switch between light and dark themes'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          _ProfileTile(
            icon: Icons.system_update_alt_outlined,
            title: 'Check for app updates',
            subtitle: 'Check for the latest MtaaConnect version',
            onTap: () => checkForMtaaUpdate(context, manual: true),
          ),
          const SizedBox(height: 14),
          RadioGroup<ThemeMode>(
            groupValue: mode,
            onChanged: (value) {
              if (value != null) {
                ref.read(themeModeProvider.notifier).state = value;
              }
            },
            child: const ListTile(
              leading: Icon(LucideIcons.monitor),
              title: Text('Use device appearance'),
              trailing: Radio<ThemeMode>(value: ThemeMode.system),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _signOut(BuildContext context, WidgetRef ref) async {
  try {
    await ref.read(authRepositoryProvider)?.signOut();
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to sign out. Please try again.')),
      );
    }
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title, subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    leading: Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: Theme.of(context).colorScheme.primary),
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: onTap,
  );
}
