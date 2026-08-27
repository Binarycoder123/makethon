enum EmploymentPreference { employment, selfEmployment, notSure }

class BeneficiaryProfile {
  const BeneficiaryProfile({
    this.education,
    this.skills = const [],
    this.experienceYears,
    this.district,
    this.state,
    this.interests = const [],
    this.careerGoal,
    this.employmentPreference,
    this.language,
  });

  final String? education;
  final List<String> skills;
  final double? experienceYears;
  final String? district;
  final String? state;
  final List<String> interests;
  final String? careerGoal;
  final EmploymentPreference? employmentPreference;
  final String? language;

  BeneficiaryProfile copyWith({
    String? education,
    List<String>? skills,
    double? experienceYears,
    String? district,
    String? state,
    List<String>? interests,
    String? careerGoal,
    EmploymentPreference? employmentPreference,
    String? language,
  }) {
    return BeneficiaryProfile(
      education: education ?? this.education,
      skills: skills ?? this.skills,
      experienceYears: experienceYears ?? this.experienceYears,
      district: district ?? this.district,
      state: state ?? this.state,
      interests: interests ?? this.interests,
      careerGoal: careerGoal ?? this.careerGoal,
      employmentPreference: employmentPreference ?? this.employmentPreference,
      language: language ?? this.language,
    );
  }
}
