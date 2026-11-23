import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/entities/business.dart';
import '../domain/entities/business_category.dart';
import '../domain/entities/business_search.dart';
import 'discovery_providers.dart';
import 'widgets/business_card.dart';
import 'widgets/category_icon.dart';

class DiscoveryScreen extends ConsumerStatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  ConsumerState<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends ConsumerState<DiscoveryScreen> {
  static const _pageSize = 20;

  final _queryController = TextEditingController();
  final _countyController = TextEditingController();
  final _neighbourhoodController = TextEditingController();
  Timer? _queryTimer;
  String _query = '';
  String _county = '';
  String _neighbourhood = '';
  String? _categoryId;
  final List<Business> _additionalBusinesses = [];
  bool? _hasMoreResults;
  bool _isLoadingMore = false;
  String? _loadMoreError;

  @override
  void dispose() {
    _queryTimer?.cancel();
    _queryController.dispose();
    _countyController.dispose();
    _neighbourhoodController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _queryTimer?.cancel();
    _queryTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() {
        _query = query.trim();
        _resetPagination();
      });
    });
  }

  void _selectCategory(String? categoryId) {
    setState(() {
      _categoryId = categoryId;
      _resetPagination();
    });
  }

  void _applyAreaFilters() {
    FocusScope.of(context).unfocus();
    setState(() {
      _county = _countyController.text.trim();
      _neighbourhood = _neighbourhoodController.text.trim();
      _resetPagination();
    });
  }

  void _resetPagination() {
    _additionalBusinesses.clear();
    _hasMoreResults = null;
    _loadMoreError = null;
  }

  Future<void> _loadMore(BusinessSearch search, int loadedCount) async {
    final repository = ref.read(discoveryRepositoryProvider);
    if (repository == null || _isLoadingMore) return;
    setState(() {
      _isLoadingMore = true;
      _loadMoreError = null;
    });
    try {
      final nextPage = await repository.searchBusinesses(
        search.copyWith(offset: loadedCount),
      );
      if (!mounted) return;
      setState(() {
        _additionalBusinesses.addAll(nextPage);
        _hasMoreResults = nextPage.length == _pageSize;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _loadMoreError = 'More businesses could not be loaded.');
      }
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final repository = ref.watch(discoveryRepositoryProvider);
    final categories = ref.watch(businessCategoriesProvider);
    final search = BusinessSearch(
      query: _query.isEmpty ? null : _query,
      categoryId: _categoryId,
      county: _county.isEmpty ? null : _county,
      neighbourhood: _neighbourhood.isEmpty ? null : _neighbourhood,
      limit: _pageSize,
    );
    final businesses = ref.watch(businessSearchProvider(search));

    return Scaffold(
      appBar: AppBar(title: const Text('Discover')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(businessCategoriesProvider);
          ref.invalidate(businessSearchProvider(search));
          await ref.read(businessSearchProvider(search).future);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            Text(
              'Find your next great connection.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _queryController,
              onChanged: _onQueryChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search businesses or services',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _queryController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          _queryController.clear();
                          _onQueryChanged('');
                        },
                        icon: const Icon(Icons.close),
                      ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Categories',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 44,
              child: categories.when(
                loading: () =>
                    const Center(child: LinearProgressIndicator(minHeight: 2)),
                error: (error, stackTrace) => Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => ref.invalidate(businessCategoriesProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Categories unavailable. Retry'),
                  ),
                ),
                data: (items) => _CategoryFilters(
                  categories: items,
                  selectedCategoryId: _categoryId,
                  onSelected: _selectCategory,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              leading: const Icon(Icons.tune),
              title: const Text('Filter by area'),
              childrenPadding: const EdgeInsets.only(bottom: 12),
              children: [
                TextField(
                  controller: _countyController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'County'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _neighbourhoodController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Neighbourhood'),
                  onSubmitted: (_) => _applyAreaFilters(),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonalIcon(
                    onPressed: _applyAreaFilters,
                    icon: const Icon(Icons.check),
                    label: const Text('Apply filters'),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(
              'Businesses',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            if (repository == null)
              const _DiscoveryMessage(
                icon: Icons.cloud_off_outlined,
                title: 'Discovery is not connected',
                message:
                    'Configure Supabase and apply the marketplace migration to load businesses.',
              )
            else
              businesses.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (error, stackTrace) => _DiscoveryMessage(
                  icon: Icons.cloud_off_outlined,
                  title: 'Businesses could not be loaded',
                  message: 'Check your connection and try again.',
                  action: TextButton.icon(
                    onPressed: () =>
                        ref.invalidate(businessSearchProvider(search)),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ),
                data: (items) {
                  if (items.isEmpty && _additionalBusinesses.isEmpty) {
                    return const _DiscoveryMessage(
                      icon: Icons.storefront_outlined,
                      title: 'No verified businesses found',
                      message:
                          'Try another search or area. New listings appear after review and publication.',
                    );
                  }
                  final allBusinesses = [...items, ..._additionalBusinesses];
                  final canLoadMore =
                      _hasMoreResults ?? items.length == _pageSize;
                  return Column(
                    children: [
                      for (final business in allBusinesses) ...[
                        BusinessCard(
                          key: ValueKey(business.id),
                          business: business,
                          onTap: () => context.push('/business/${business.id}'),
                        ),
                        const SizedBox(height: 12),
                      ],
                      if (_loadMoreError != null)
                        Text(
                          _loadMoreError!,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      if (canLoadMore)
                        TextButton(
                          onPressed: _isLoadingMore
                              ? null
                              : () => _loadMore(search, allBusinesses.length),
                          child: _isLoadingMore
                              ? const SizedBox.square(
                                  dimension: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Load more'),
                        ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryFilters extends StatelessWidget {
  const _CategoryFilters({
    required this.categories,
    required this.selectedCategoryId,
    required this.onSelected,
  });

  final List<BusinessCategory> categories;
  final String? selectedCategoryId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: const Text('All'),
            selected: selectedCategoryId == null,
            onSelected: (_) => onSelected(null),
          ),
        ),
        for (final category in categories)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: Icon(iconForCategory(category.iconKey), size: 16),
              label: Text(category.name),
              selected: selectedCategoryId == category.id,
              onSelected: (selected) =>
                  onSelected(selected ? category.id : null),
            ),
          ),
      ],
    );
  }
}

class _DiscoveryMessage extends StatelessWidget {
  const _DiscoveryMessage({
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
      width: double.infinity,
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
