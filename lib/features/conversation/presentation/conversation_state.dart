import '../../../shared/models/beneficiary_profile.dart';
import '../domain/conversation_message.dart';
import '../domain/conversation_step.dart';

class ConversationState {
  const ConversationState({
    required this.messages,
    required this.currentStep,
    required this.profile,
    this.isTyping = false,
    this.errorMessage,
    this.voiceNotice,
  });

  final List<ConversationMessage> messages;
  final ConversationStep currentStep;
  final BeneficiaryProfile profile;
  final bool isTyping;
  final String? errorMessage;
  final String? voiceNotice;

  bool get isComplete => currentStep.isComplete;

  ConversationState copyWith({
    List<ConversationMessage>? messages,
    ConversationStep? currentStep,
    BeneficiaryProfile? profile,
    bool? isTyping,
    String? errorMessage,
    bool clearError = false,
    String? voiceNotice,
    bool clearVoiceNotice = false,
  }) {
    return ConversationState(
      messages: messages ?? this.messages,
      currentStep: currentStep ?? this.currentStep,
      profile: profile ?? this.profile,
      isTyping: isTyping ?? this.isTyping,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      voiceNotice: clearVoiceNotice ? null : voiceNotice ?? this.voiceNotice,
    );
  }
}
