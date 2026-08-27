import '../../../shared/models/beneficiary_profile.dart';
import '../domain/conversation_step.dart';

class ConversationTurn {
  const ConversationTurn({
    required this.nextStep,
    required this.profile,
    required this.assistantMessages,
  });

  final ConversationStep nextStep;
  final BeneficiaryProfile profile;
  final List<String> assistantMessages;
}

abstract class ConversationService {
  List<String> initialAssistantMessages();

  ConversationTurn processAnswer({
    required ConversationStep step,
    required String answer,
    required BeneficiaryProfile profile,
  });

  List<String> quickRepliesFor(ConversationStep step);
}

class MockConversationService implements ConversationService {
  const MockConversationService();

  @override
  List<String> initialAssistantMessages() {
    return const [
      "Hi! I'm Skill Saathi. I'll help you find suitable skills, training and livelihood opportunities.",
      "Let's start with your education. What did you study?",
    ];
  }

  @override
  List<String> quickRepliesFor(ConversationStep step) {
    return switch (step) {
      ConversationStep.education => const [
          'No formal education',
          '10th standard',
          '12th standard',
          'Diploma',
        ],
      ConversationStep.experience => const [
          'No experience',
          'Less than 1 year',
          '1-2 years',
          '3-5 years',
          'More than 5 years',
        ],
      ConversationStep.preference => const [
          'Find a job',
          'Start a business',
          "I'm not sure",
        ],
      _ => const [],
    };
  }

  @override
  ConversationTurn processAnswer({
    required ConversationStep step,
    required String answer,
    required BeneficiaryProfile profile,
  }) {
    final updatedProfile = _updateProfile(step, answer, profile);

    return switch (step) {
      ConversationStep.education => ConversationTurn(
          nextStep: ConversationStep.skills,
          profile: updatedProfile,
          assistantMessages: const [
            'Thanks. What skills or work experience do you already have?',
          ],
        ),
      ConversationStep.skills => ConversationTurn(
          nextStep: ConversationStep.experience,
          profile: updatedProfile,
          assistantMessages: const [
            "That's useful. Let's understand your experience.",
            'How many years of experience do you have?',
          ],
        ),
      ConversationStep.experience => ConversationTurn(
          nextStep: ConversationStep.location,
          profile: updatedProfile,
          assistantMessages: const [
            'Great. Which district do you currently live in?',
          ],
        ),
      ConversationStep.location => ConversationTurn(
          nextStep: ConversationStep.preference,
          profile: updatedProfile,
          assistantMessages: const [
            'Perfect. One more thing.',
            'Would you prefer to find a job or start your own business?',
          ],
        ),
      ConversationStep.preference => ConversationTurn(
          nextStep: ConversationStep.interests,
          profile: updatedProfile,
          assistantMessages: const [
            'Good to know. What kind of work are you interested in?',
          ],
        ),
      ConversationStep.interests => ConversationTurn(
          nextStep: ConversationStep.complete,
          profile: updatedProfile,
          assistantMessages: const [
            "Thanks! I have enough information to understand what you're looking for. Let's review your profile.",
          ],
        ),
      ConversationStep.complete => ConversationTurn(
          nextStep: ConversationStep.complete,
          profile: updatedProfile,
          assistantMessages: const [],
        ),
    };
  }

  BeneficiaryProfile _updateProfile(
    ConversationStep step,
    String answer,
    BeneficiaryProfile profile,
  ) {
    return switch (step) {
      ConversationStep.education =>
        profile.copyWith(education: _normalizeEducation(answer)),
      ConversationStep.skills => profile.copyWith(skills: _extractList(answer)),
      ConversationStep.experience =>
        profile.copyWith(experienceYears: _extractExperience(answer)),
      ConversationStep.location => profile.copyWith(
          district: _titleCase(answer),
          state: _inferState(answer),
        ),
      ConversationStep.preference => profile.copyWith(
          employmentPreference: _extractPreference(answer),
          careerGoal: _careerGoal(answer),
        ),
      ConversationStep.interests =>
        profile.copyWith(interests: _extractList(answer)),
      ConversationStep.complete => profile,
    };
  }

  String _normalizeEducation(String answer) {
    final lower = answer.toLowerCase();
    if (lower.contains('12')) return '12th Standard';
    if (lower.contains('10')) return '10th Standard';
    if (lower.contains('8')) return '8th Standard';
    if (lower.contains('5')) return '5th Standard';
    if (lower.contains('diploma')) return 'Diploma';
    if (lower.contains('undergraduate') || lower.contains('degree')) {
      return 'Undergraduate';
    }
    if (lower.contains('no formal')) return 'No formal education';
    return _titleCase(answer);
  }

  List<String> _extractList(String answer) {
    final cleaned = answer
        .toLowerCase()
        .replaceAll('i know', '')
        .replaceAll('i am interested in', '')
        .replaceAll('i am interested', '')
        .replaceAll('interested in', '')
        .replaceAll('i like', '')
        .replaceAll('skills', '')
        .trim();

    return cleaned
        .split(RegExp(r',| and | & '))
        .map((value) => _titleCase(value.trim()))
        .where((value) => value.isNotEmpty)
        .toList();
  }

  double _extractExperience(String answer) {
    final lower = answer.toLowerCase();
    if (lower.contains('no experience')) return 0;
    if (lower.contains('less')) return 0.5;
    if (lower.contains('more than 5')) return 6;
    if (lower.contains('3-5') || lower.contains('3 to 5')) return 4;
    if (lower.contains('1-2') || lower.contains('1 to 2')) return 2;

    final match = RegExp(r'(\d+(\.\d+)?)').firstMatch(lower);
    if (match == null) return 0;
    return double.tryParse(match.group(1) ?? '') ?? 0;
  }

  EmploymentPreference _extractPreference(String answer) {
    final lower = answer.toLowerCase();
    if (lower.contains('business') || lower.contains('self')) {
      return EmploymentPreference.selfEmployment;
    }
    if (lower.contains('job') || lower.contains('employment')) {
      return EmploymentPreference.employment;
    }
    return EmploymentPreference.notSure;
  }

  String _careerGoal(String answer) {
    return switch (_extractPreference(answer)) {
      EmploymentPreference.employment => 'employment',
      EmploymentPreference.selfEmployment => 'self_employment',
      EmploymentPreference.notSure => 'explore_options',
    };
  }

  String _inferState(String answer) {
    final lower = answer.toLowerCase();
    if (lower.contains('salem') || lower.contains('tamil')) {
      return 'Tamil Nadu';
    }
    return '';
  }

  String _titleCase(String value) {
    final words = value.trim().split(RegExp(r'\s+'));
    return words
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }
}
