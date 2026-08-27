import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skill_saathi/core/services/local_storage_service.dart';
import 'package:skill_saathi/features/conversation/domain/conversation_step.dart';
import 'package:skill_saathi/features/conversation/presentation/conversation_controller.dart';
import 'package:skill_saathi/shared/models/beneficiary_profile.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('starts with the education question', () async {
    final container = await _container();

    final state = container.read(conversationControllerProvider);

    expect(state.currentStep, ConversationStep.education);
    expect(state.messages.length, 2);
    expect(state.messages.last.text, contains('What did you study?'));
  });

  test('submitting answers progresses steps and extracts profile data',
      () async {
    final container = await _container();
    final controller =
        container.read(conversationControllerProvider.notifier);

    await controller.submitAnswer('I completed 12th');
    await controller.submitAnswer('I know tailoring and computer skills');
    await controller.submitAnswer('2 years');
    await controller.submitAnswer('Salem');
    await controller.submitAnswer('Start a business');

    final state = container.read(conversationControllerProvider);

    expect(state.currentStep, ConversationStep.interests);
    expect(state.profile.education, '12th Standard');
    expect(state.profile.skills, ['Tailoring', 'Computer Skills']);
    expect(state.profile.experienceYears, 2);
    expect(state.profile.district, 'Salem');
    expect(state.profile.state, 'Tamil Nadu');
    expect(
      state.profile.employmentPreference,
      EmploymentPreference.selfEmployment,
    );
  });

  test('conversation completes with profile-ready data', () async {
    final container = await _container();
    final controller =
        container.read(conversationControllerProvider.notifier);

    await controller.submitAnswer('12th standard');
    await controller.submitAnswer('Tailoring');
    await controller.submitAnswer('1-2 years');
    await controller.submitAnswer('Salem');
    await controller.submitAnswer('Start a business');
    await controller.submitAnswer('Garment making');

    final state = container.read(conversationControllerProvider);

    expect(state.isComplete, isTrue);
    expect(state.profile.interests, ['Garment Making']);
    expect(state.messages.last.text, contains('review your profile'));
  });
}
