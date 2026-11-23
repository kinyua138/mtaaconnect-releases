import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../auth/presentation/auth_providers.dart';
import '../../discovery/presentation/discovery_providers.dart';
import '../../discovery/presentation/widgets/business_card.dart';
import 'favorites_providers.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(favoritesRepositoryProvider);
    final ids = ref.watch(favoriteBusinessIdsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved businesses')),
      body: repository == null
          ? const _SavedMessage(
              title: 'Saved businesses are unavailable',
              message: 'Configure Supabase to save local providers.',
            )
          : user == null
          ? _SavedMessage(
              title: 'Sign in to see saved businesses',
              action: TextButton(
                onPressed: () => context.push('/auth'),
                child: const Text('Sign in'),
              ),
            )
          : ids.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _SavedMessage(
                title: 'Saved businesses could not be loaded',
                message: 'Check your connection and try again.',
                action: TextButton.icon(
                  onPressed: () => ref.invalidate(favoriteBusinessIdsProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
              data: (businessIds) => businessIds.isEmpty
                  ? const _SavedMessage(
                      title: 'No saved businesses yet',
                      message:
                          'Save providers from their business details to find them here.',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(20),
                      itemCount: businessIds.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final businessId = businessIds[index];
                        final business = ref.watch(
                          businessDetailsProvider(businessId),
                        );
                        return business.when(
                          loading: () => const SizedBox(
                            height: 96,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          error: (error, stackTrace) => const _SavedMessage(
                            title: 'A saved business could not be loaded',
                          ),
                          data: (value) => value == null
                              ? const SizedBox.shrink()
                              : BusinessCard(
                                  business: value,
                                  onTap: () =>
                                      context.push('/business/${value.id}'),
                                ),
                        );
                      },
                    ),
            ),
    );
  }
}

class _SavedMessage extends StatelessWidget {
  const _SavedMessage({required this.title, this.message, this.action});

  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.favorite_border,
            size: 48,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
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
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    ),
  );
}
