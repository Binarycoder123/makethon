import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skill_saathi/app.dart';
import 'package:skill_saathi/core/services/local_storage_service.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
      ],
      child: const SkillSaathiApp(),
    ),
  );
}

void main() {
  testWidgets('launches splash and navigates to welcome', (tester) async {
    await _pumpApp(tester);
    await tester.pump();

    expect(find.text('SKILL SAATHI'), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Skill Saathi'), findsOneWidget);
    expect(find.text('Tap to Speak'), findsOneWidget);
  });

  testWidgets('language selection can be opened', (tester) async {
    await _pumpApp(tester);

    await tester.pumpAndSettle(const Duration(seconds: 2));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Choose language'), findsOneWidget);
    expect(find.text('Hindi'), findsOneWidget);
    expect(find.text('Tamil'), findsOneWidget);
  });

  testWidgets('conversation collects answers and opens profile',
      (tester) async {
    await _pumpApp(tester);

    await tester.pumpAndSettle(const Duration(seconds: 2));
    await tester.tap(find.text('Tap to Speak'));
    await tester.pumpAndSettle();

    expect(find.text('What did you study?'), findsOneWidget);

    Future<void> answer(String value) async {
      await tester.enterText(find.byType(EditableText), value);
      await tester.tap(find.byTooltip('Send answer'));
      await tester.pump();
      expect(find.text(value), findsOneWidget);
      await tester.pumpAndSettle(const Duration(milliseconds: 700));
    }

    await answer('I completed 12th');
    await answer('I know tailoring');
    await tester.tap(find.text('1-2 years'));
    await tester.pumpAndSettle(const Duration(milliseconds: 700));
    await answer('Salem');
    await tester.tap(find.text('Start a business'));
    await tester.pumpAndSettle(const Duration(milliseconds: 700));
    await answer('Garment making');

    expect(find.text('Review My Profile'), findsOneWidget);
    await tester.tap(find.text('Review My Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Your Profile'), findsOneWidget);
    expect(find.text('12th Standard'), findsOneWidget);
    expect(find.text('Tailoring'), findsOneWidget);
    expect(find.text('Salem, Tamil Nadu'), findsOneWidget);
  });
}
