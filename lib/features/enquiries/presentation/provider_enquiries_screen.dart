import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../provider/presentation/provider_providers.dart';
import 'enquiry_providers.dart';

class ProviderEnquiriesScreen extends ConsumerWidget {
  const ProviderEnquiriesScreen({super.key, required this.businessId});

  final String businessId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(enquiryRepositoryProvider);
    final business = ref.watch(ownedBusinessProvider(businessId));
    final enquiries = ref.watch(businessEnquiriesProvider(businessId));

    return Scaffold(
      appBar: AppBar(title: const Text('Customer enquiries')),
      body: repository == null
          ? const _InboxMessage(
              title: 'Enquiries are unavailable',
              message: 'Configure Supabase to receive customer enquiries.',
            )
          : user == null
          ? const _InboxMessage(title: 'Sign in to manage enquiries.')
          : business.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => const _InboxMessage(
                title: 'Business access could not be checked.',
              ),
              data: (ownedBusiness) => ownedBusiness == null
                  ? const _InboxMessage(
                      title: 'This business is not available in your account.',
                    )
                  : enquiries.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (error, stackTrace) => _InboxMessage(
                        title: 'Enquiries could not be loaded.',
                        action: TextButton.icon(
                          onPressed: () => ref.invalidate(
                            businessEnquiriesProvider(businessId),
                          ),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ),
                      data: (items) => items.isEmpty
                          ? const _InboxMessage(
                              title: 'No customer enquiries yet',
                              message:
                                  'New requests for this business will appear here.',
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(20),
                              itemCount: items.length,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final enquiry = items[index];
                                return Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardTheme.color,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Theme.of(context).dividerColor,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              enquiry.serviceName ??
                                                  'General enquiry',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                            ),
                                          ),
                                          Text(_formatStatus(enquiry.status)),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(enquiry.message),
                                      const SizedBox(height: 8),
                                      Text(
                                        _formatDate(enquiry.createdAt),
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelSmall,
                                      ),
                                      if (_nextStatuses(
                                        enquiry.status,
                                      ).isNotEmpty) ...[
                                        const SizedBox(height: 12),
                                        Wrap(
                                          spacing: 8,
                                          children: [
                                            for (final status in _nextStatuses(
                                              enquiry.status,
                                            ))
                                              OutlinedButton(
                                                onPressed: () => _updateStatus(
                                                  context,
                                                  ref,
                                                  enquiry.id,
                                                  status,
                                                ),
                                                child: Text(
                                                  _formatStatus(status),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
            ),
    );
  }

  Future<void> _updateStatus(
    BuildContext context,
    WidgetRef ref,
    String enquiryId,
    String status,
  ) async {
    try {
      await ref
          .read(enquiryRepositoryProvider)!
          .updateStatus(enquiryId: enquiryId, status: status);
      ref.invalidate(businessEnquiriesProvider(businessId));
      ref.invalidate(customerEnquiriesProvider);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to update enquiry status.')),
        );
      }
    }
  }
}

List<String> _nextStatuses(String status) => switch (status) {
  'pending' => ['accepted', 'declined'],
  'accepted' => ['in_progress', 'declined'],
  'in_progress' => ['completed'],
  _ => const [],
};

String _formatStatus(String status) => status
    .split('_')
    .map(
      (word) =>
          word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}',
    )
    .join(' ');

String _formatDate(DateTime date) {
  final local = date.toLocal();
  return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}';
}

class _InboxMessage extends StatelessWidget {
  const _InboxMessage({required this.title, this.message, this.action});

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
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    ),
  );
}
