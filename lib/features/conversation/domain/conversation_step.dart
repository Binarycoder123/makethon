enum ConversationStep {
  education,
  skills,
  experience,
  location,
  preference,
  interests,
  complete,
}

extension ConversationStepX on ConversationStep {
  int get displayNumber {
    if (this == ConversationStep.complete) {
      return 6;
    }
    return index + 1;
  }

  bool get isComplete => this == ConversationStep.complete;
}
