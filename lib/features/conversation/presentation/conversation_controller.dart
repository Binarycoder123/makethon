import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/language_controller.dart';
import '../../../shared/models/beneficiary_profile.dart';
import '../data/mock_conversation_service.dart';
import '../domain/conversation_message.dart';
import '../domain/conversation_step.dart';
import 'conversation_state.dart';

final conversationServiceProvider = Provider<ConversationService>((ref) {
  return const MockConversationService();
});

final conversationControllerProvider =
    StateNotifierProvider<ConversationController, ConversationState>((ref) {
  final service = ref.watch(conversationServiceProvider);
  final languageCode = ref.watch(languageControllerProvider).languageCode;
  return ConversationController(service, languageCode);
});

class ConversationController extends StateNotifier<ConversationState> {
  ConversationController(this._service, String languageCode)
      : super(
          ConversationState(
            messages: _initialMessages(_service),
            currentStep: ConversationStep.education,
            profile: BeneficiaryProfile(language: languageCode),
          ),
        );

  final ConversationService _service;
  int _messageCounter = 0;

  List<String> get quickReplies => _service.quickRepliesFor(state.currentStep);

  Future<void> submitAnswer(
    String rawAnswer, {
    String emptyInputMessage = 'Please type an answer.',
  }) async {
    final answer = rawAnswer.trim();
    if (answer.isEmpty || state.isTyping || state.isComplete) {
      if (answer.isEmpty) {
        state = state.copyWith(errorMessage: emptyInputMessage);
      }
      return;
    }

    final userMessage = _message(
      role: ConversationRole.user,
      text: answer,
    );
    final beforeTyping = [...state.messages, userMessage];

    state = state.copyWith(
      messages: beforeTyping,
      isTyping: true,
      clearError: true,
      clearVoiceNotice: true,
    );

    await Future<void>.delayed(const Duration(milliseconds: 450));

    final turn = _service.processAnswer(
      step: state.currentStep,
      answer: answer,
      profile: state.profile,
    );

    final assistantMessages = turn.assistantMessages.map((text) {
      return _message(
        role: ConversationRole.assistant,
        text: text,
        messageType: turn.nextStep == ConversationStep.complete
            ? ConversationMessageType.confirmation
            : ConversationMessageType.text,
      );
    }).toList();

    state = state.copyWith(
      messages: [...beforeTyping, ...assistantMessages],
      currentStep: turn.nextStep,
      profile: turn.profile,
      isTyping: false,
      clearError: true,
    );
  }

  void showVoicePreviewNotice(String message) {
    state = state.copyWith(voiceNotice: message, clearError: true);
  }

  static List<ConversationMessage> _initialMessages(
    ConversationService service,
  ) {
    return service.initialAssistantMessages().asMap().entries.map((entry) {
      return ConversationMessage(
        id: 'assistant-${entry.key}',
        role: ConversationRole.assistant,
        text: entry.value,
        timestamp: DateTime(2026),
      );
    }).toList();
  }

  ConversationMessage _message({
    required ConversationRole role,
    required String text,
    ConversationMessageType messageType = ConversationMessageType.text,
  }) {
    _messageCounter += 1;
    return ConversationMessage(
      id: '${role.name}-$_messageCounter',
      role: role,
      text: text,
      timestamp: DateTime.now(),
      messageType: messageType,
    );
  }
}
