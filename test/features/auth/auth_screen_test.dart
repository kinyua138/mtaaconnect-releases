import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mtaaconnect/features/auth/presentation/auth_screen.dart';

void main() {
  Widget buildSubject() =>
      const ProviderScope(child: MaterialApp(home: AuthScreen()));

  testWidgets('explains why account actions are unavailable in preview', (
    tester,
  ) async {
    await tester.pumpWidget(buildSubject());

    expect(
      find.text('Email accounts are unavailable until Supabase is configured.'),
      findsOneWidget,
    );
    final signIn = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Sign in'),
    );
    expect(signIn.onPressed, isNull);
  });

  testWidgets('shows name and password fields in create-account mode', (
    tester,
  ) async {
    await tester.pumpWidget(buildSubject());
    final createAccount = find.text('New to MtaaConnect? Create an account');
    await tester.ensureVisible(createAccount);
    await tester.pumpAndSettle();
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });
}
