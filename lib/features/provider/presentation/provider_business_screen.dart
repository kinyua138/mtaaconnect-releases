import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/entities/provider_business.dart';
import 'provider_providers.dart';

class ProviderBusinessScreen extends ConsumerWidget {
  const ProviderBusinessScreen({super.key, required this.businessId});

  final String businessId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(providerRepositoryProvider);
    final business = ref.watch(ownedBusinessProvider(businessId));

    return Scaffold(
      appBar: AppBar(title: const Text('Business management')),
      body: repository == null
          ? const _BusinessManagementMessage(
              title: 'Configure Supabase to manage this business.',
            )
          : user == null
          ? const _BusinessManagementMessage(
              title: 'Sign in to manage this business.',
            )
          : business.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _BusinessManagementMessage(
                title: 'Business details could not be loaded.',
                action: TextButton.icon(
                  onPressed: () =>
                      ref.invalidate(ownedBusinessProvider(businessId)),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
              data: (value) => value == null
                  ? const _BusinessManagementMessage(
                      title: 'This business is not available in your account.',
                    )
                  : _BusinessManagementContent(
                      business: value,
                      onEdit: () =>
                          context.push('/provider/business/${value.id}/edit'),
                      onManageServices: () => context.push(
                        '/provider/business/${value.id}/services',
                      ),
                    ),
            ),
    );
  }
}

class _BusinessManagementContent extends StatelessWidget {
  const _BusinessManagementContent({
    required this.business,
    required this.onEdit,
    required this.onManageServices,
  });

  final ProviderBusiness business;
  final VoidCallback onEdit;
  final VoidCallback onManageServices;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final location = [
      business.neighbourhood,
      business.county,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(' · ');
    final status =
        business.isPublished && business.verificationStatus == 'verified'
        ? 'Published and verified'
        : business.verificationStatus == 'rejected'
        ? 'Review requested changes'
        : business.verificationStatus == 'suspended'
        ? 'Suspended by platform review'
        : 'Pending platform review';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.dividerColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                business.name,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(business.categoryName),
              if (location.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(location),
              ],
              const SizedBox(height: 12),
              Text(
                status,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: business.isPublished
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface.withValues(alpha: .68),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit business profile'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                'Services',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: onManageServices,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: const Text('Manage'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Add the services this business offers and keep prices current.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: .68),
          ),
        ),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: () =>
              context.push('/provider/business/${business.id}/enquiries'),
          icon: const Icon(Icons.inbox_outlined),
          label: const Text('Manage customer enquiries'),
        ),
      ],
    );
  }
}

class _BusinessManagementMessage extends StatelessWidget {
  const _BusinessManagementMessage({required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, textAlign: TextAlign.center),
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    ),
  );
}
