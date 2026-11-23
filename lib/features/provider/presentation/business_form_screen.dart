import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../discovery/domain/entities/business_category.dart';
import '../../discovery/presentation/discovery_providers.dart';
import '../domain/entities/provider_business.dart';
import 'provider_providers.dart';

class BusinessFormScreen extends ConsumerStatefulWidget {
  const BusinessFormScreen({super.key, this.businessId});

  final String? businessId;

  @override
  ConsumerState<BusinessFormScreen> createState() => _BusinessFormScreenState();
}

class _BusinessFormScreenState extends ConsumerState<BusinessFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;
  String? _categoryId;
  String? _name;
  String? _description;
  String? _county;
  String? _neighbourhood;
  String? _address;
  String? _phone;
  String? _whatsappNumber;
  String? _error;

  Future<void> _save(String ownerId, ProviderBusiness? existing) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _formKey.currentState!.save();
    final repository = ref.read(providerRepositoryProvider);
    final categoryId = existing?.categoryId ?? _categoryId;
    if (repository == null || categoryId == null) return;

    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      final business = existing == null
          ? await repository.createBusiness(
              ownerId: ownerId,
              categoryId: categoryId,
              name: _name!.trim(),
              description: _nullable(_description),
              county: _nullable(_county),
              neighbourhood: _nullable(_neighbourhood),
              address: _nullable(_address),
              phone: _nullable(_phone),
              whatsappNumber: _nullable(_whatsappNumber),
            )
          : await repository.updateBusiness(
              ownerId: ownerId,
              businessId: existing.id,
              categoryId: categoryId,
              name: _name!.trim(),
              description: _nullable(_description),
              county: _nullable(_county),
              neighbourhood: _nullable(_neighbourhood),
              address: _nullable(_address),
              phone: _nullable(_phone),
              whatsappNumber: _nullable(_whatsappNumber),
            );
      if (!mounted) return;
      ref.invalidate(ownedBusinessesProvider);
      ref.invalidate(ownedBusinessProvider(business.id));
      ref.read(discoveryRefreshProvider.notifier).state++;
      if (existing == null) {
        context.go('/provider/business/${business.id}');
      } else {
        context.pop();
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'Unable to save this business. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  String? _validateRequired(String? value, String label) =>
      (value?.trim().isEmpty ?? true) ? 'Enter $label.' : null;

  String? _validateKenyanPhone(String? value) {
    final normalized = _normalizeKenyanPhone(value);
    if (value?.trim().isEmpty ?? true) return null;
    if (normalized == null || !RegExp(r'^254[17]\d{8}$').hasMatch(normalized)) {
      return 'Enter a valid Kenyan mobile number.';
    }
    return null;
  }

  String? _normalizeKenyanPhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;
    if (digits.startsWith('254')) return digits;
    if (digits.startsWith('0') && digits.length == 10) {
      return '254${digits.substring(1)}';
    }
    if (digits.length == 9) return '254$digits';
    return digits;
  }

  String? _nullable(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final repository = ref.watch(providerRepositoryProvider);
    final categories = ref.watch(businessCategoriesProvider);
    final existing = widget.businessId == null
        ? null
        : ref.watch(ownedBusinessProvider(widget.businessId!));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.businessId == null ? 'Register business' : 'Edit business',
        ),
      ),
      body: repository == null
          ? const _AccessMessage(
              title: 'Business registration is unavailable',
              message: 'Configure Supabase to manage business profiles.',
            )
          : user == null
          ? _AccessMessage(
              title: 'Sign in to register a business',
              actionLabel: 'Sign in',
              onAction: () => context.push('/auth'),
            )
          : categories.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _AccessMessage(
                title: 'Categories could not be loaded',
                actionLabel: 'Retry',
                onAction: () => ref.invalidate(businessCategoriesProvider),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return const _AccessMessage(
                    title: 'No active categories',
                    message: 'Business registration is unavailable right now.',
                  );
                }
                if (widget.businessId == null) {
                  return _buildForm(context, user.id, items, null);
                }
                return existing!.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => const _AccessMessage(
                    title: 'Business details could not be loaded',
                    message: 'Return to your businesses and try again.',
                  ),
                  data: (business) => business == null
                      ? const _AccessMessage(
                          title: 'Business not found',
                          message:
                              'This business is not available in your account.',
                        )
                      : _buildForm(context, user.id, items, business),
                );
              },
            ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    String ownerId,
    List<BusinessCategory> categories,
    ProviderBusiness? business,
  ) {
    final repository = ref.watch(providerRepositoryProvider);
    final categoryId = business?.categoryId ?? _categoryId;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            business == null
                ? 'Add your business details'
                : 'Keep your business details current',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            'New listings remain private until they are reviewed and published.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .68),
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            initialValue: categoryId,
            decoration: const InputDecoration(labelText: 'Category'),
            items: [
              for (final category in categories)
                DropdownMenuItem(
                  value: category.id,
                  child: Text(category.name),
                ),
            ],
            onChanged: business == null
                ? (value) => setState(() => _categoryId = value)
                : null,
            validator: (value) => value == null ? 'Choose a category.' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Business name'),
            validator: (value) => _validateRequired(value, 'a business name'),
            onSaved: (value) => _name = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.description,
            minLines: 3,
            maxLines: 5,
            maxLength: 4000,
            decoration: const InputDecoration(labelText: 'Description'),
            onSaved: (value) => _description = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.county,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'County'),
            onSaved: (value) => _county = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.neighbourhood,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Neighbourhood'),
            onSaved: (value) => _neighbourhood = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.address,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Street address'),
            onSaved: (value) => _address = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Contact phone'),
            onSaved: (value) => _phone = value,
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: business?.whatsappNumber,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'WhatsApp number',
              prefixText: '+254 ',
              hintText: '712345678',
            ),
            validator: (value) => _validateKenyanPhone(value),
            onSaved: (value) => _whatsappNumber = _normalizeKenyanPhone(value),
          ),
          if (_error != null) ...[
            const SizedBox(height: 14),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: repository == null || _isSaving
                  ? null
                  : () => _save(ownerId, business),
              child: _isSaving
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      business == null ? 'Submit for review' : 'Save changes',
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccessMessage extends StatelessWidget {
  const _AccessMessage({
    required this.title,
    this.message = 'Please try again later.',
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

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
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null)
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ),
    ),
  );
}
