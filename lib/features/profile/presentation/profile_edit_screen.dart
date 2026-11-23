import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/entities/profile.dart';
import 'profile_providers.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;
  String? _fullName;
  String? _phone;
  String? _error;

  Future<void> _save(String userId) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _formKey.currentState!.save();
    final repository = ref.read(profileRepositoryProvider);
    if (repository == null) return;

    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await repository.updateProfile(
        userId: userId,
        fullName: _fullName,
        phone: (_phone?.isEmpty ?? true) ? null : _phone,
      );
      if (!mounted) return;
      ref.invalidate(profileProvider(userId));
      context.pop();
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'Unable to save your profile. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Sign in to edit your profile.')),
      );
    }

    final profileState = ref.watch(profileProvider(user.id));
    final profileRepository = ref.watch(profileRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit profile')),
      body: profileState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ProfileLoadError(
          onRetry: () => ref.invalidate(profileProvider(user.id)),
        ),
        data: (profile) => _buildForm(
          context,
          userId: user.id,
          profile: profile,
          enabled: profileRepository != null,
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context, {
    required String userId,
    required Profile? profile,
    required bool enabled,
  }) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextFormField(
            initialValue: profile?.fullName ?? '',
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.name],
            decoration: const InputDecoration(labelText: 'Full name'),
            validator: (value) =>
                (value?.trim().isEmpty ?? true) ? 'Enter your name.' : null,
            onSaved: (value) => _fullName = value?.trim(),
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: profile?.phone ?? '',
            keyboardType: TextInputType.phone,
            autofillHints: const [AutofillHints.telephoneNumber],
            decoration: const InputDecoration(labelText: 'Phone number'),
            onSaved: (value) => _phone = value?.trim(),
          ),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: !enabled || _isSaving ? null : () => _save(userId),
              child: _isSaving
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save profile'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileLoadError extends StatelessWidget {
  const _ProfileLoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Your profile could not be loaded.'),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    ),
  );
}
