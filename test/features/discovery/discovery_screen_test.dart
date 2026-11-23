import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/features/discovery/presentation/business_details_screen.dart';
import 'package:mtaaconnect/features/discovery/presentation/discovery_screen.dart';

void main() {
  testWidgets('discovery identifies missing Supabase configuration', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: DiscoveryScreen())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Discovery is not connected'), findsOneWidget);
    expect(find.textContaining('Configure Supabase'), findsOneWidget);
  });

  testWidgets('business details explain unavailable remote data', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: BusinessDetailsScreen(businessId: 'business-id'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Details are unavailable offline'), findsOneWidget);
    expect(find.textContaining('Configure Supabase'), findsOneWidget);
  });
}
