import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../enquiries/presentation/enquiry_providers.dart';
import '../../favorites/presentation/favorites_providers.dart';
import '../domain/entities/business.dart';
import '../domain/entities/business_service.dart';
import 'discovery_providers.dart';
import 'widgets/category_icon.dart';

class BusinessDetailsScreen extends ConsumerWidget {
  const BusinessDetailsScreen({super.key, required this.businessId});

  final String businessId;

  Future<void> _openWhatsApp(BuildContext context, Business business) async {
    var number = (business.whatsappNumber ?? '').replaceAll(RegExp(r'\D'), '');
    if (number.startsWith('0') && number.length == 10) {
      number = '254${number.substring(1)}';
    } else if (number.length == 9) {
      number = '254$number';
    }
    if (number.length < 7 || number.length > 15) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This business has no valid WhatsApp number.'),
        ),
      );
      return;
    }

    final uri = Uri.https('wa.me', '/$number', {
      'text':
          'Hello ${business.name}, I found your profile on MtaaConnect and would like to enquire.',
    });
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('WhatsApp could not be opened on this device.'),
        ),
      );
    }
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    WidgetRef ref,
    Business business,
  ) async {
    final repository = ref.read(favoritesRepositoryProvider);
    if (repository == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Configure Supabase to save businesses.')),
      );
      return;
    }
    if (ref.read(authStateProvider).valueOrNull == null) {
      context.push('/auth');
      return;
    }

    final isFavorite = ref.read(favoriteBusinessIdProvider(business.id));
    try {
      if (isFavorite) {
        await repository.removeFavorite(business.id);
      } else {
        await repository.addFavorite(business.id);
      }
      ref.invalidate(favoriteBusinessIdsProvider);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isFavorite
                  ? 'Unable to remove this saved business.'
                  : 'Unable to save this business.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _sendEnquiry(
    BuildContext context,
    WidgetRef ref,
    Business business,
  ) async {
    final repository = ref.read(enquiryRepositoryProvider);
    if (repository == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Configure Supabase to send an enquiry.')),
      );
      return;
    }
    if (ref.read(authStateProvider).valueOrNull == null) {
      context.push('/auth');
      return;
    }

    final messageController = TextEditingController();
    final message = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Enquire with ${business.name}'),
          content: TextField(
            controller: messageController,
            minLines: 3,
            maxLines: 5,
            maxLength: 3000,
            decoration: const InputDecoration(
              labelText: 'How can they help?',
              alignLabelWithHint: true,
            ),
            onChanged: (_) => setDialogState(() {}),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: messageController.text.trim().isEmpty
                  ? null
                  : () => Navigator.pop(
                      dialogContext,
                      messageController.text.trim(),
                    ),
              child: const Text('Send enquiry'),
            ),
          ],
        ),
      ),
    );
    messageController.dispose();
    if (message == null || !context.mounted) return;

    try {
      await repository.createEnquiry(businessId: business.id, message: message);
      ref.invalidate(customerEnquiriesProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your enquiry has been sent.')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to send enquiry. Please retry.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(discoveryRepositoryProvider);
    final business = ref.watch(businessDetailsProvider(businessId));

    return Scaffold(
      appBar: AppBar(title: const Text('Business details')),
      body: repository == null
          ? const _DetailsMessage(
              icon: Icons.cloud_off_outlined,
              title: 'Details are unavailable offline',
              message:
                  'Configure Supabase to load this public business profile.',
            )
          : business.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _DetailsMessage(
                icon: Icons.cloud_off_outlined,
                title: 'Business details could not be loaded',
                message: 'Check your connection and try again.',
                action: TextButton.icon(
                  onPressed: () =>
                      ref.invalidate(businessDetailsProvider(businessId)),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
              data: (value) => value == null
                  ? const _DetailsMessage(
                      icon: Icons.storefront_outlined,
                      title: 'Business not found',
                      message:
                          'This profile may no longer be publicly available.',
                    )
                  : _BusinessDetails(
                      business: value,
                      onWhatsApp: () => _openWhatsApp(context, value),
                      onEnquiry: () => _sendEnquiry(context, ref, value),
                      onFavorite: () => _toggleFavorite(context, ref, value),
                    ),
            ),
    );
  }
}

class _BusinessDetails extends ConsumerWidget {
  const _BusinessDetails({
    required this.business,
    required this.onWhatsApp,
    required this.onEnquiry,
    required this.onFavorite,
  });

  final Business business;
  final VoidCallback onWhatsApp;
  final VoidCallback onEnquiry;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final location = [
      business.neighbourhood,
      business.county,
      business.address,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', ');

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        Container(
          height: 190,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: business.profilePhotoUrl == null
              ? Icon(
                  iconForCategory('store'),
                  size: 56,
                  color: theme.colorScheme.primary,
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    business.profilePhotoUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      iconForCategory('store'),
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                business.name,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: onFavorite,
              tooltip: ref.watch(favoriteBusinessIdProvider(business.id))
                  ? 'Remove from saved businesses'
                  : 'Save business',
              icon: Icon(
                ref.watch(favoriteBusinessIdProvider(business.id))
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Theme.of(context).colorScheme.primary,
                semanticLabel: 'Saved business',
              ),
            ),
            const Icon(
              Icons.verified_outlined,
              semanticLabel: 'Verified business',
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          business.categoryName,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (location.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on_outlined, size: 19),
              const SizedBox(width: 8),
              Expanded(child: Text(location)),
            ],
          ),
        ],
        if (business.description?.trim().isNotEmpty == true) ...[
          const SizedBox(height: 20),
          Text(
            'About',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(business.description!),
        ],
        const SizedBox(height: 24),
        Text(
          'Services',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        if (business.services.isEmpty)
          const Text('No active services are listed.')
        else
          for (final service in business.services) ...[
            _ServiceRow(service: service),
            const Divider(height: 1),
          ],
        if (business.phone?.trim().isNotEmpty == true) ...[
          const SizedBox(height: 20),
          SelectableText('Phone: ${business.phone}'),
        ],
        if (business.whatsappNumber?.trim().isNotEmpty == true) ...[
          const SizedBox(height: 20),
          SizedBox(
            height: 54,
            child: FilledButton.icon(
              onPressed: onWhatsApp,
              icon: const Icon(Icons.chat_outlined),
              label: const Text('Contact on WhatsApp'),
            ),
          ),
        ],
        const SizedBox(height: 12),
        SizedBox(
          height: 54,
          child: OutlinedButton.icon(
            onPressed: onEnquiry,
            icon: const Icon(Icons.send_outlined),
            label: const Text('Send service enquiry'),
          ),
        ),
      ],
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service});

  final BusinessService service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final amount = service.priceAmount;
    final price = amount == null
        ? 'Contact for price'
        : 'KES ${amount == amount.roundToDouble() ? amount.toStringAsFixed(0) : amount.toStringAsFixed(2)}${service.priceUnit == null ? '' : ' / ${service.priceUnit}'}';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (service.description?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 4),
                  Text(service.description!),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(price, textAlign: TextAlign.end),
        ],
      ),
    );
  }
}

class _DetailsMessage extends StatelessWidget {
  const _DetailsMessage({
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
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          if (action != null) ...[const SizedBox(height: 8), action!],
        ],
      ),
    ),
  );
}
