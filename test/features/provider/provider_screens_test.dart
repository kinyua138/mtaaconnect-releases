import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/features/provider/presentation/business_form_screen.dart';
import 'package:mtaaconnect/features/provider/presentation/provider_business_screen.dart';
import 'package:mtaaconnect/features/provider/presentation/provider_businesses_screen.dart';
import 'package:mtaaconnect/features/provider/presentation/services_management_screen.dart';

void main() {
  testWidgets('business list explains missing Supabase setup', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: ProviderBusinessesScreen())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Business management is unavailable'), findsOneWidget);
    expect(find.textContaining('Configure Supabase'), findsOneWidget);
  });

  testWidgets('business form explains missing Supabase setup', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: BusinessFormScreen())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Business registration is unavailable'), findsOneWidget);
    expect(find.textContaining('Configure Supabase'), findsOneWidget);
  });

  testWidgets('business management explains missing Supabase setup', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ProviderBusinessScreen(businessId: 'business-id'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Configure Supabase to manage this business.'),
      findsOneWidget,
    );
  });

  testWidgets('service management explains missing Supabase setup', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ServicesManagementScreen(businessId: 'business-id'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Configure Supabase to manage business services.'),
      findsOneWidget,
    );
  });
}
