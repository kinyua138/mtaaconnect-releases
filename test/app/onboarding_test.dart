import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mtaaconnect/app/app.dart';
import 'package:mtaaconnect/shared/widgets/brand_mark.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({'onboarding_complete': false});
  });

  testWidgets('splash advances through onboarding into home', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MtaaConnectApp()));
    expect(find.byType(BrandMark), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();
    expect(find.text('Discover trusted local services'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Connect directly'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Help your community grow'), findsOneWidget);

    await tester.tap(find.text('Explore MtaaConnect'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Discovery is not connected'), findsOneWidget);
  });
}
