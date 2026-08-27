import '../domain/onboarding_step.dart';

class MockOnboardingRepository {
  const MockOnboardingRepository();

  List<OnboardingStep> readSteps() {
    return const [
      OnboardingStep(
        title: 'Speak',
        description: 'Share your education, skills, and goal.',
        iconName: 'mic',
      ),
      OnboardingStep(
        title: 'Understand',
        description: 'Skill Saathi prepares a simple profile.',
        iconName: 'profile',
      ),
      OnboardingStep(
        title: 'Opportunities',
        description: 'Find training and livelihood pathways.',
        iconName: 'work',
      ),
    ];
  }
}
