import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../shared/widgets/chat_bubble.dart';
import '../../../shared/widgets/primary_button.dart';
import '../domain/conversation_step.dart';
import 'conversation_controller.dart';
import 'widgets/conversation_input.dart';
import 'widgets/conversation_progress.dart';
import 'widgets/quick_reply_chip.dart';
import 'widgets/typing_indicator.dart';

class ConversationScreen extends ConsumerStatefulWidget {
  const ConversationScreen({super.key});

  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(conversationControllerProvider);
    final controller = ref.read(conversationControllerProvider.notifier);
    final quickReplies = controller.quickReplies;

    ref.listen(conversationControllerProvider, (previous, next) {
      if (previous?.messages.length != next.messages.length ||
          previous?.isTyping != next.isTyping) {
        _scrollToBottom();
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.back,
        ),
        title: Text(l10n.appName),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: l10n.moreOptions,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              child: ConversationProgress(
                step: state.currentStep,
                label: l10n.aboutYou,
              ),
            ),
            Expanded(
              child: ListView.separated(
                controller: _scrollController,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                itemCount: state.messages.length + (state.isTyping ? 1 : 0),
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == state.messages.length) {
                    return TypingIndicator(label: l10n.assistantName);
                  }

                  final message = state.messages[index];
                  return ChatBubble(
                    message: message.text,
                    isUser: message.isUser,
                    senderLabel:
                        message.isUser ? l10n.you : l10n.assistantName,
                  );
                },
              ),
            ),
            if (state.errorMessage != null || state.voiceNotice != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                child: _NoticeBar(
                  message: state.errorMessage ?? state.voiceNotice!,
                  isError: state.errorMessage != null,
                ),
              ),
            if (quickReplies.isNotEmpty && !state.isComplete)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final reply in quickReplies)
                        QuickReplyChip(
                          label: reply,
                          onSelected: () => controller.submitAnswer(reply),
                        ),
                    ],
                  ),
                ),
              ),
            if (state.currentStep == ConversationStep.complete)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                child: PrimaryButton(
                  label: l10n.reviewMyProfile,
                  icon: Icons.person_search_rounded,
                  onPressed: () => context.push(AppRoutes.profile),
                ),
              )
            else
              ConversationInput(
                hintText: l10n.answerHint,
                sendSemanticLabel: l10n.sendAnswer,
                voiceSemanticLabel: l10n.microphoneLabel,
                enabled: !state.isTyping,
                onSend: (answer) => controller.submitAnswer(
                  answer,
                  emptyInputMessage: l10n.emptyInputMessage,
                ),
                onVoicePressed: () {
                  controller.showVoicePreviewNotice(l10n.voiceComingSoon);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _NoticeBar extends StatelessWidget {
  const _NoticeBar({
    required this.message,
    required this.isError,
  });

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isError ? scheme.errorContainer : scheme.secondaryContainer;
    final textColor =
        isError ? scheme.onErrorContainer : scheme.onSecondaryContainer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
