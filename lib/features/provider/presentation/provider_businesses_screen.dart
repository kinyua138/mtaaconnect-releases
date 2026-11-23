import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/entities/provider_business.dart';
import 'provider_providers.dart';

class ProviderBusinessesScreen extends ConsumerWidget {
  const ProviderBusinessesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(providerRepositoryProvider);
    final businesses = ref.watch(ownedBusinessesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My businesses')),
      floatingActionButton: user != null && repository != null
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/provider/businesses/new'),
              icon: const Icon(Icons.add_business_outlined),
              label: const Text('Add business'),
            )
          : null,
      body: repository == null
          ? const _Message(
              title: 'Business management is unavailable',
              message: 'Configure Supabase to register and manage a business.',
            )
          : user == null
          ? _Message(
              title: 'Sign in to manage businesses',
              action: TextButton(
                onPressed: () => context.push('/auth'),
                child: const Text('Sign in'),
              ),
            )
          : businesses.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _Message(
                title: 'Your businesses could not be loaded',
                message: 'Check your connection and try again.',
                action: TextButton.icon(
                  onPressed: () => ref.invalidate(ownedBusinessesProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
              data: (items) => items.isEmpty
                  ? _Message(
                      title: 'No businesses registered',
                      message:
                          'Create a profile for your local business to begin.',
                      action: FilledButton.icon(
                        onPressed: () =>
                            context.push('/provider/businesses/new'),
                        icon: const Icon(Icons.add_business_outlined),
                        label: const Text('Register business'),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
                      itemCount: items.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) => _BusinessListItem(
                        business: items[index],
                        onTap: () => context.push(
                          '/provider/business/${items[index].id}',
                        ),
                      ),
                    ),
            ),
    );
  }
}

class _BusinessListItem extends StatelessWidget {
  const _BusinessListItem({required this.business, required this.onTap});

  final ProviderBusiness business;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status =
        business.isPublished && business.verificationStatus == 'verified'
        ? 'Published'
        : business.verificationStatus == 'rejected'
        ? 'Needs changes'
        : business.verificationStatus == 'suspended'
        ? 'Suspended'
        : 'Pending review';
    return Material(
      color: theme.cardTheme.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: theme.dividerColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.storefront_outlined, color: theme.colorScheme.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      business.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(business.categoryName),
                    const SizedBox(height: 8),
                    Text(
                      status,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: business.isPublished
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurface.withValues(
                                alpha: .65,
                              ),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.title, this.message, this.action});

  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          if (message != null) ...[
            const SizedBox(height: 8),
            Text(message!, textAlign: TextAlign.center),
          ],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    ),
  );
}
