import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../auth/presentation/auth_providers.dart';
import '../../enquiries/presentation/enquiry_providers.dart';
import 'review_providers.dart';

class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.enquiryId});

  final String enquiryId;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  int _rating = 0;
  final _bodyController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_rating == 0) return;
    final repository = ref.read(reviewRepositoryProvider);
    if (repository == null) return;

    setState(() => _isSubmitting = true);
    try {
      await repository.createReview(
        enquiryId: widget.enquiryId,
        rating: _rating,
        body: _bodyController.text.trim().isEmpty
            ? null
            : _bodyController.text.trim(),
      );
      ref.invalidate(enquiryReviewProvider(widget.enquiryId));
      ref.invalidate(customerEnquiriesProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your review has been published.')),
        );
        context.pop();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('The review could not be submitted. Please retry.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(reviewRepositoryProvider);
    final existingReview = ref.watch(enquiryReviewProvider(widget.enquiryId));
    final enquiries = ref.watch(customerEnquiriesProvider);

    final matches = enquiries.valueOrNull
        ?.where((item) => item.id == widget.enquiryId)
        .toList(growable: false);
    final enquiry = matches == null || matches.isEmpty ? null : matches.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Review business')),
      body: repository == null
          ? const _ReviewMessage(
              title: 'Reviews are unavailable',
              message: 'Configure Supabase to submit a review.',
            )
          : user == null
          ? _ReviewMessage(
              title: 'Sign in to leave a review',
              action: TextButton(
                onPressed: () => context.push('/auth'),
                child: const Text('Sign in'),
              ),
            )
          : existingReview.isLoading || enquiries.isLoading
          ? const Center(child: CircularProgressIndicator())
          : existingReview.hasError || enquiries.hasError
          ? const _ReviewMessage(
              title: 'Review could not be loaded',
              message: 'Check your connection and try again.',
            )
          : enquiry == null
          ? const _ReviewMessage(
              title: 'Enquiry not found',
              message: 'This enquiry is not available to your account.',
            )
          : enquiry.status != 'completed'
          ? const _ReviewMessage(
              title: 'Review unavailable',
              message:
                  'A review can be submitted after the enquiry is completed.',
            )
          : existingReview.valueOrNull != null
          ? _ReviewMessage(
              title: 'Review submitted',
              message: 'You have already reviewed ${enquiry.businessName}.',
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  enquiry.businessName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('How was your experience?'),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final rating = index + 1;
                    return IconButton(
                      tooltip: '$rating stars',
                      onPressed: _isSubmitting
                          ? null
                          : () => setState(() => _rating = rating),
                      icon: Icon(
                        rating <= _rating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 38,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _bodyController,
                  enabled: !_isSubmitting,
                  minLines: 4,
                  maxLines: 7,
                  maxLength: 2000,
                  decoration: const InputDecoration(
                    labelText: 'Comments (optional)',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 52,
                  child: FilledButton(
                    onPressed: _isSubmitting || _rating == 0 ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Publish review'),
                  ),
                ),
              ],
            ),
    );
  }
}

class _ReviewMessage extends StatelessWidget {
  const _ReviewMessage({required this.title, this.message, this.action});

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
          Icon(
            Icons.star_outline_rounded,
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
