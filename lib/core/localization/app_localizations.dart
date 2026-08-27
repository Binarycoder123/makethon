import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('en'),
    Locale('hi'),
    Locale('ta'),
  ];

  static const delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  String get appName => _text('appName');
  String get splashSubtitle => _text('splashSubtitle');
  String get welcomeTitle => _text('welcomeTitle');
  String get welcomeMessage => _text('welcomeMessage');
  String get tapToSpeak => _text('tapToSpeak');
  String get typeInstead => _text('typeInstead');
  String get language => _text('language');
  String get help => _text('help');
  String get selectLanguage => _text('selectLanguage');
  String get selectLanguageHint => _text('selectLanguageHint');
  String get conversationTitle => _text('conversationTitle');
  String get conversationPlaceholder => _text('conversationPlaceholder');
  String get conversationIntro => _text('conversationIntro');
  String get back => _text('back');
  String get continueText => _text('continue');
  String get selected => _text('selected');
  String get demoData => _text('demoData');
  String get microphoneLabel => _text('microphoneLabel');
  String get moreOptions => _text('moreOptions');
  String get aboutYou => _text('aboutYou');
  String get assistantName => _text('assistantName');
  String get you => _text('you');
  String get answerHint => _text('answerHint');
  String get sendAnswer => _text('sendAnswer');
  String get voiceComingSoon => _text('voiceComingSoon');
  String get emptyInputMessage => _text('emptyInputMessage');
  String get reviewMyProfile => _text('reviewMyProfile');
  String get yourProfile => _text('yourProfile');
  String get editProfile => _text('editProfile');
  String get education => _text('education');
  String get skills => _text('skills');
  String get experience => _text('experience');
  String get location => _text('location');
  String get preference => _text('preference');
  String get interests => _text('interests');
  String get notProvided => _text('notProvided');
  String get continueToSkillGap => _text('continueToSkillGap');
  String get profileHint => _text('profileHint');

  String _text(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']![key]!;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .any((supported) => supported.languageCode == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

const _localizedValues = {
  'en': {
    'appName': 'Skill Saathi',
    'splashSubtitle': 'Your skills. Your opportunities. Your future.',
    'welcomeTitle': 'Skill Saathi',
    'welcomeMessage':
        'Find the right skills, training and opportunities for your future.',
    'tapToSpeak': 'Tap to Speak',
    'typeInstead': 'Type instead',
    'language': 'English',
    'help': 'Help',
    'selectLanguage': 'Choose language',
    'selectLanguageHint': 'You can change this anytime.',
    'conversationTitle': 'Tell us about you',
    'conversationPlaceholder': 'Voice conversation starts in the next phase.',
    'conversationIntro': 'For now, this screen confirms navigation is ready.',
    'back': 'Back',
    'continue': 'Continue',
    'selected': 'Selected',
    'demoData': 'Demo Data',
    'microphoneLabel': 'Start voice conversation',
    'moreOptions': 'More options',
    'aboutYou': 'About you',
    'assistantName': 'Skill Saathi',
    'you': 'You',
    'answerHint': 'Type your answer',
    'sendAnswer': 'Send answer',
    'voiceComingSoon': 'Voice input will be connected in the next phase.',
    'emptyInputMessage': 'Please type an answer.',
    'reviewMyProfile': 'Review My Profile',
    'yourProfile': 'Your Profile',
    'editProfile': 'Edit Profile',
    'education': 'Education',
    'skills': 'Skills',
    'experience': 'Experience',
    'location': 'Location',
    'preference': 'Preference',
    'interests': 'Interests',
    'notProvided': 'Not provided yet',
    'continueToSkillGap': 'Continue',
    'profileHint': 'This profile was created from your conversation.',
  },
  'hi': {
    'appName': 'स्किल साथी',
    'splashSubtitle': 'आपका कौशल। आपके अवसर। आपका भविष्य।',
    'welcomeTitle': 'स्किल साथी',
    'welcomeMessage': 'अपने भविष्य के लिए सही कौशल, प्रशिक्षण और अवसर खोजें।',
    'tapToSpeak': 'बोलने के लिए टैप करें',
    'typeInstead': 'टाइप करें',
    'language': 'हिन्दी',
    'help': 'सहायता',
    'selectLanguage': 'भाषा चुनें',
    'selectLanguageHint': 'आप इसे कभी भी बदल सकते हैं।',
    'conversationTitle': 'अपने बारे में बताएं',
    'conversationPlaceholder': 'वॉइस बातचीत अगले चरण में शुरू होगी।',
    'conversationIntro':
        'अभी यह स्क्रीन नेविगेशन तैयार होने की पुष्टि करती है।',
    'back': 'वापस',
    'continue': 'जारी रखें',
    'selected': 'चयनित',
    'demoData': 'डेमो डेटा',
    'microphoneLabel': 'वॉइस बातचीत शुरू करें',
  },
  'ta': {
    'appName': 'ஸ்கில் சாத்தி',
    'splashSubtitle': 'உங்கள் திறன். உங்கள் வாய்ப்புகள். உங்கள் எதிர்காலம்.',
    'welcomeTitle': 'ஸ்கில் சாத்தி',
    'welcomeMessage':
        'உங்கள் எதிர்காலத்திற்கான சரியான திறன், பயிற்சி மற்றும் வாய்ப்புகளை கண்டறியுங்கள்.',
    'tapToSpeak': 'பேச தட்டவும்',
    'typeInstead': 'தட்டச்சு செய்க',
    'language': 'தமிழ்',
    'help': 'உதவி',
    'selectLanguage': 'மொழியை தேர்வு செய்க',
    'selectLanguageHint': 'இதைக் எந்த நேரத்திலும் மாற்றலாம்.',
    'conversationTitle': 'உங்களைப் பற்றி சொல்லுங்கள்',
    'conversationPlaceholder': 'குரல் உரையாடல் அடுத்த கட்டத்தில் தொடங்கும்.',
    'conversationIntro':
        'இப்போது வழிசெலுத்தல் தயார் என்பதை இந்த திரை காட்டுகிறது.',
    'back': 'திரும்ப',
    'continue': 'தொடர்க',
    'selected': 'தேர்ந்தெடுக்கப்பட்டது',
    'demoData': 'மாதிரி தரவு',
    'microphoneLabel': 'குரல் உரையாடலை தொடங்குக',
  },
};
