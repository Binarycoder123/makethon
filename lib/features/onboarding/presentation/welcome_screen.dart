import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/language_selector.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/voice_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: LanguageSelector(
                        label: l10n.language,
                        onTap: () => context.push(AppRoutes.language),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight < 640 ? 32 : 64),
                    Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        color: AppColors.marigold.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.diversity_3_rounded,
                        size: 58,
                        color: AppColors.leaf,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      l10n.welcomeTitle,
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.welcomeMessage,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 36),
                    VoiceButton(
                      label: l10n.tapToSpeak,
                      semanticLabel: l10n.microphoneLabel,
                      onPressed: () => context.push(AppRoutes.conversation),
                    ),
                    const SizedBox(height: 12),
                    SecondaryButton(
                      label: l10n.typeInstead,
                      icon: Icons.keyboard_alt_rounded,
                      onPressed: () => context.push(AppRoutes.conversation),
                    ),
                    SizedBox(height: constraints.maxHeight < 640 ? 24 : 48),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.help_outline_rounded),
                      label: Text(l10n.help),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
