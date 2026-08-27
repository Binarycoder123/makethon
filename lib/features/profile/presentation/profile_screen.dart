import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../shared/models/beneficiary_profile.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/profile_section.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/skill_chip.dart';
import '../../conversation/presentation/conversation_controller.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(conversationControllerProvider).profile;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.back,
        ),
        title: Text(l10n.yourProfile),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Text(
              l10n.profileHint,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            ProfileSection(
              title: l10n.education,
              child: Text(profile.education ?? l10n.notProvided),
            ),
            ProfileSection(
              title: l10n.skills,
              child: _ChipList(
                values: profile.skills,
                emptyLabel: l10n.notProvided,
              ),
            ),
            ProfileSection(
              title: l10n.experience,
              child: Text(_formatExperience(profile, l10n.notProvided)),
            ),
            ProfileSection(
              title: l10n.location,
              child: Text(_formatLocation(profile, l10n.notProvided)),
            ),
            ProfileSection(
              title: l10n.preference,
              child: Text(_formatPreference(profile, l10n.notProvided)),
            ),
            ProfileSection(
              title: l10n.interests,
              child: _ChipList(
                values: profile.interests,
                emptyLabel: l10n.notProvided,
              ),
            ),
            const SizedBox(height: 18),
            SecondaryButton(
              label: l10n.editProfile,
              icon: Icons.edit_rounded,
              onPressed: () => context.pop(),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: l10n.continueToSkillGap,
              icon: Icons.arrow_forward_rounded,
              onPressed: null,
            ),
          ],
        ),
      ),
    );
  }

  String _formatExperience(BeneficiaryProfile profile, String fallback) {
    final years = profile.experienceYears;
    if (years == null) {
      return fallback;
    }
    if (years == 0) {
      return 'No experience';
    }
    if (years == 0.5) {
      return 'Less than 1 year';
    }
    if (years == 1) {
      return '1 year';
    }
    return '${years.toStringAsFixed(years.truncateToDouble() == years ? 0 : 1)} years';
  }

  String _formatLocation(BeneficiaryProfile profile, String fallback) {
    final district = profile.district;
    final state = profile.state;
    if ((district == null || district.isEmpty) &&
        (state == null || state.isEmpty)) {
      return fallback;
    }
    if (state == null || state.isEmpty) {
      return district ?? fallback;
    }
    return '$district, $state';
  }

  String _formatPreference(BeneficiaryProfile profile, String fallback) {
    return switch (profile.employmentPreference) {
      EmploymentPreference.employment => 'Employment',
      EmploymentPreference.selfEmployment => 'Self-employment',
      EmploymentPreference.notSure => 'Not sure yet',
      null => fallback,
    };
  }
}

class _ChipList extends StatelessWidget {
  const _ChipList({
    required this.values,
    required this.emptyLabel,
  });

  final List<String> values;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return Text(emptyLabel);
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final value in values) SkillChip(label: value, selected: true),
      ],
    );
  }
}
