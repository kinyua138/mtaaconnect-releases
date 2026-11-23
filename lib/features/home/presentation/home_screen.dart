import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../app/theme/app_colors.dart';
import '../../discovery/domain/entities/business.dart';
import '../../discovery/domain/entities/business_category.dart';
import '../../discovery/domain/entities/business_search.dart';
import '../../discovery/presentation/discovery_providers.dart';
import '../../discovery/presentation/widgets/business_card.dart';
import '../../discovery/presentation/widgets/category_icon.dart';
import '../../../shared/widgets/brand_mark.dart';
import '../../../shared/widgets/section_heading.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final repository = ref.watch(discoveryRepositoryProvider);
    final categories = ref.watch(businessCategoriesProvider);
    final businesses = ref.watch(
      businessSearchProvider(const BusinessSearch(limit: 3)),
    );
    return Scaffold(
      appBar: AppBar(title: const BrandMark(size: 34)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(
            'LOCAL BUSINESSES',
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 1.6,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find the right help.\nRight around you.',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
              height: 1.12,
              letterSpacing: -.8,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            readOnly: true,
            onTap: () => context.go('/discover'),
            decoration: InputDecoration(
              hintText: 'What service do you need?',
              prefixIcon: const Icon(LucideIcons.search),
              suffixIcon: IconButton(
                tooltip: 'Open discovery filters',
                onPressed: () => context.go('/discover'),
                icon: const Icon(LucideIcons.slidersHorizontal),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF176BEE), Color(0xFF6048DB)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blue.withValues(alpha: .22),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LOCAL TALENT. REAL CONNECTIONS.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Great work starts\nwith the right person.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 18),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.go('/discover'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Explore trusted providers  →',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SectionHeading(
            title: 'Explore categories',
            action: 'View all',
            onAction: () => context.go('/discover'),
          ),
          const SizedBox(height: 14),
          _HomeCategories(
            categories: categories,
            onRetry: () => ref.invalidate(businessCategoriesProvider),
          ),
          const SizedBox(height: 24),
          SectionHeading(
            title: 'Verified businesses',
            action: 'See all',
            onAction: () => context.go('/discover'),
          ),
          const SizedBox(height: 14),
          _HomeBusinesses(
            repositoryConfigured: repository != null,
            businesses: businesses,
            onRetry: () => ref.invalidate(
              businessSearchProvider(const BusinessSearch(limit: 3)),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeCategories extends StatelessWidget {
  const _HomeCategories({required this.categories, required this.onRetry});

  final AsyncValue<List<BusinessCategory>> categories;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => categories.when(
    loading: () => const SizedBox(
      height: 110,
      child: Center(child: CircularProgressIndicator()),
    ),
    error: (error, stackTrace) => TextButton.icon(
      onPressed: onRetry,
      icon: const Icon(Icons.refresh),
      label: const Text('Categories unavailable. Retry'),
    ),
    data: (items) {
      final visibleCategories = items.take(4).toList(growable: false);
      if (visibleCategories.isEmpty) {
        return const Text(
          'Categories will appear when discovery is available.',
        );
      }
      final theme = Theme.of(context);
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: visibleCategories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          childAspectRatio: .78,
        ),
        itemBuilder: (context, index) {
          final category = visibleCategories[index];
          return Column(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  iconForCategory(category.iconKey),
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

class _HomeBusinesses extends StatelessWidget {
  const _HomeBusinesses({
    required this.repositoryConfigured,
    required this.businesses,
    required this.onRetry,
  });

  final bool repositoryConfigured;
  final AsyncValue<List<Business>> businesses;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (!repositoryConfigured) {
      return const _HomeMessage(
        icon: Icons.cloud_off_outlined,
        title: 'Discovery is not connected',
        message: 'Configure Supabase to load verified local businesses.',
      );
    }
    return businesses.when(
      loading: () => const SizedBox(
        height: 120,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => _HomeMessage(
        icon: Icons.cloud_off_outlined,
        title: 'Businesses could not be loaded',
        message: 'Check your connection and try again.',
        action: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Retry'),
        ),
      ),
      data: (items) => items.isEmpty
          ? const _HomeMessage(
              icon: Icons.storefront_outlined,
              title: 'No provider listings yet',
              message:
                  'Published businesses will appear here after verification.',
            )
          : Column(
              children: [
                for (final business in items) ...[
                  BusinessCard(
                    business: business,
                    onTap: () => context.push('/business/${business.id}'),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
    );
  }
}

class _HomeMessage extends StatelessWidget {
  const _HomeMessage({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: theme.colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center),
          if (action != null) ...[const SizedBox(height: 8), action!],
        ],
      ),
    );
  }
}
