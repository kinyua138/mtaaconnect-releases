import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../discovery/domain/entities/business_service.dart';
import '../domain/entities/provider_business.dart';
import 'provider_providers.dart';

enum _ServiceAction { edit, toggle, delete }

class ServicesManagementScreen extends ConsumerWidget {
  const ServicesManagementScreen({super.key, required this.businessId});

  final String businessId;

  Future<void> _addService(
    BuildContext context,
    WidgetRef ref,
    ProviderBusiness business,
  ) async {
    final draft = await _showServiceEditor(context);
    if (draft == null || !context.mounted) return;
    await _runServiceMutation(
      context,
      ref,
      () => ref
          .read(providerRepositoryProvider)!
          .createService(
            businessId: business.id,
            name: draft.name,
            description: draft.description,
            priceAmount: draft.priceAmount,
            priceUnit: draft.priceUnit,
          ),
    );
  }

  Future<void> _selectServiceAction(
    BuildContext context,
    WidgetRef ref,
    ProviderBusiness business,
    BusinessService service,
    _ServiceAction action,
  ) async {
    final repository = ref.read(providerRepositoryProvider);
    if (repository == null) return;

    switch (action) {
      case _ServiceAction.edit:
        final draft = await _showServiceEditor(context, service: service);
        if (draft == null || !context.mounted) return;
        await _runServiceMutation(
          context,
          ref,
          () => repository.updateService(
            businessId: business.id,
            serviceId: service.id,
            name: draft.name,
            description: draft.description,
            priceAmount: draft.priceAmount,
            priceUnit: draft.priceUnit,
            isActive: service.isActive,
          ),
        );
      case _ServiceAction.toggle:
        await _runServiceMutation(
          context,
          ref,
          () => repository.updateService(
            businessId: business.id,
            serviceId: service.id,
            name: service.name,
            description: service.description,
            priceAmount: service.priceAmount,
            priceUnit: service.priceUnit,
            isActive: !service.isActive,
          ),
        );
      case _ServiceAction.delete:
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete service?'),
            content: Text(
              '“${service.name}” will be removed from this business.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        if (confirmed != true || !context.mounted) return;
        await _runServiceMutation(
          context,
          ref,
          () => repository.deleteService(
            businessId: business.id,
            serviceId: service.id,
          ),
        );
    }
  }

  Future<void> _runServiceMutation(
    BuildContext context,
    WidgetRef ref,
    Future<Object?> Function() mutation,
  ) async {
    try {
      await mutation();
      ref.invalidate(ownedServicesProvider(businessId));
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to update services. Please retry.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(providerRepositoryProvider);
    final business = ref.watch(ownedBusinessProvider(businessId));
    final services = ref.watch(ownedServicesProvider(businessId));

    if (repository == null) {
      return const Scaffold(
        body: Center(
          child: Text('Configure Supabase to manage business services.'),
        ),
      );
    }
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Sign in to manage business services.')),
      );
    }

    return business.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => const Scaffold(
        body: Center(child: Text('Business details could not be loaded.')),
      ),
      data: (value) {
        if (value == null) {
          return const Scaffold(
            body: Center(
              child: Text('This business is not available in your account.'),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text(value.name)),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _addService(context, ref, value),
            icon: const Icon(Icons.add),
            label: const Text('Add service'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
            children: [
              Text(
                'Manage services',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              const Text(
                'Services are visible to customers only after this business is reviewed and published.',
              ),
              const SizedBox(height: 20),
              services.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, stackTrace) => Column(
                  children: [
                    const Text('Services could not be loaded.'),
                    TextButton.icon(
                      onPressed: () =>
                          ref.invalidate(ownedServicesProvider(businessId)),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
                data: (items) => items.isEmpty
                    ? const _ServicesEmptyState()
                    : Column(
                        children: [
                          for (final service in items)
                            _ServiceListItem(
                              service: service,
                              onSelected: (action) => _selectServiceAction(
                                context,
                                ref,
                                value,
                                service,
                                action,
                              ),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ServiceListItem extends StatelessWidget {
  const _ServiceListItem({required this.service, required this.onSelected});

  final BusinessService service;
  final ValueChanged<_ServiceAction> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        border: Border.all(color: theme.dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (service.description?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 4),
                  Text(
                    service.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 6),
                Text(_formatPrice(service)),
                const SizedBox(height: 4),
                Text(
                  service.isActive ? 'Active' : 'Hidden',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: service.isActive
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface.withValues(alpha: .6),
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<_ServiceAction>(
            tooltip: 'Service actions',
            onSelected: onSelected,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: _ServiceAction.edit,
                child: Text('Edit'),
              ),
              PopupMenuItem(
                value: _ServiceAction.toggle,
                child: Text(service.isActive ? 'Hide' : 'Activate'),
              ),
              const PopupMenuItem(
                value: _ServiceAction.delete,
                child: Text('Delete'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _formatPrice(BusinessService service) {
  final amount = service.priceAmount;
  if (amount == null) return 'Contact for price';
  final formatted = amount == amount.roundToDouble()
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(2);
  return 'KES $formatted${service.priceUnit == null ? '' : ' / ${service.priceUnit}'}';
}

Future<_ServiceDraft?> _showServiceEditor(
  BuildContext context, {
  BusinessService? service,
}) => showDialog<_ServiceDraft>(
  context: context,
  builder: (context) => _ServiceFormDialog(service: service),
);

class _ServiceDraft {
  const _ServiceDraft({
    required this.name,
    required this.description,
    required this.priceAmount,
    required this.priceUnit,
  });

  final String name;
  final String? description;
  final double? priceAmount;
  final String? priceUnit;
}

class _ServiceFormDialog extends StatefulWidget {
  const _ServiceFormDialog({this.service});

  final BusinessService? service;

  @override
  State<_ServiceFormDialog> createState() => _ServiceFormDialogState();
}

class _ServiceFormDialogState extends State<_ServiceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.service?.name,
  );
  late final _descriptionController = TextEditingController(
    text: widget.service?.description,
  );
  late final _priceController = TextEditingController(
    text: widget.service?.priceAmount?.toString(),
  );
  late final _unitController = TextEditingController(
    text: widget.service?.priceUnit,
  );

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final priceText = _priceController.text.trim();
    Navigator.pop(
      context,
      _ServiceDraft(
        name: _nameController.text.trim(),
        description: _nullable(_descriptionController.text),
        priceAmount: priceText.isEmpty ? null : double.parse(priceText),
        priceUnit: _nullable(_unitController.text),
      ),
    );
  }

  String? _nullable(String value) => value.trim().isEmpty ? null : value.trim();

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.service == null ? 'Add service' : 'Edit service'),
    content: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Service name'),
              validator: (value) => (value?.trim().isEmpty ?? true)
                  ? 'Enter a service name.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Price in KES',
                prefixText: 'KES ',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return null;
                final price = double.tryParse(value.trim());
                if (price == null || price < 0) {
                  return 'Enter a valid non-negative price.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _unitController,
              decoration: const InputDecoration(
                labelText: 'Price unit (optional)',
                hintText: 'per visit, per hour',
              ),
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Save')),
    ],
  );
}

class _ServicesEmptyState extends StatelessWidget {
  const _ServicesEmptyState();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 36),
    child: Column(
      children: [
        Icon(
          Icons.design_services_outlined,
          size: 36,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          'No services yet',
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        const Text('Add the services this business provides.'),
      ],
    ),
  );
}
