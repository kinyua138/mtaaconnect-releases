import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_providers.dart';
import 'enquiry_providers.dart';

class CustomerEnquiriesScreen extends ConsumerWidget {
  const CustomerEnquiriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(enquiryRepositoryProvider);
    final enquiries = ref.watch(customerEnquiriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My enquiries')),
      body: repository == null
          ? const _EnquiryMessage(
              title: 'Enquiries are unavailable',
              message:
                  'Configure Supabase to send and track service enquiries.',
            )
          : user == null
          ? _EnquiryMessage(
              title: 'Sign in to track enquiries',
              action: TextButton(
                onPressed: () => context.push('/auth'),
                child: const Text('Sign in'),
              ),
            )
          : enquiries.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _EnquiryMessage(
                title: 'Enquiries could not be loaded',
                message: 'Check your connection and try again.',
                action: TextButton.icon(
                  onPressed: () => ref.invalidate(customerEnquiriesProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
              data: (items) => items.isEmpty
                  ? const _EnquiryMessage(
                      title: 'No enquiries yet',
                      message:
                          'Your requests to local businesses will appear here.',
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      enquiry.businessName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                  ),
                                  _StatusLabel(status: enquiry.status),
                                ],
                              ),
                              if (enquiry.serviceName != null) ...[
                                const SizedBox(height: 4),
                                Text(enquiry.serviceName!),
                              ],
                              const SizedBox(height: 8),
                              Text(enquiry.message),
                              const SizedBox(height: 8),
                              Text(
                                _formatDate(enquiry.createdAt),
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              if (enquiry.status == 'completed') ...[
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    onPressed: () => context.push(
                                      '/enquiries/${enquiry.id}/review',
                                    ),
                                    icon: const Icon(Icons.star_outline),
                                    label: const Text('Review'),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) => Chip(
    visualDensity: VisualDensity.compact,
    label: Text(_formatStatus(status)),
  );
}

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

class _EnquiryMessage extends StatelessWidget {
  const _EnquiryMessage({required this.title, this.message, this.action});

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
