import 'package:flutter/material.dart';

class ConversationInput extends StatefulWidget {
  const ConversationInput({
    required this.hintText,
    required this.sendSemanticLabel,
    required this.voiceSemanticLabel,
    required this.onSend,
    required this.onVoicePressed,
    required this.enabled,
    super.key,
  });

  final String hintText;
  final String sendSemanticLabel;
  final String voiceSemanticLabel;
  final ValueChanged<String> onSend;
  final VoidCallback onVoicePressed;
  final bool enabled;

  @override
  State<ConversationInput> createState() => _ConversationInputState();
}

class _ConversationInputState extends State<ConversationInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text;
    if (text.trim().isEmpty) {
      widget.onSend(text);
      return;
    }
    _controller.clear();
    widget.onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Semantics(
                button: true,
                label: widget.voiceSemanticLabel,
                child: IconButton.filledTonal(
                  onPressed: widget.enabled ? widget.onVoicePressed : null,
                  icon: const Icon(Icons.mic_rounded),
                  tooltip: widget.voiceSemanticLabel,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _controller,
                  enabled: widget.enabled,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.send,
                  onSubmitted: widget.enabled ? (_) => _send() : null,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    filled: true,
                    fillColor: scheme.surfaceContainerHighest,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: widget.sendSemanticLabel,
                child: IconButton.filled(
                  onPressed: widget.enabled ? _send : null,
                  icon: const Icon(Icons.send_rounded),
                  tooltip: widget.sendSemanticLabel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
