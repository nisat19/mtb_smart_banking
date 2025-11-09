mixin ToggleStatus {
  void updateStatus(int index, ToggleType toggleType);
}

enum ToggleType {
  gender,
  occupation,
  preferredAddress,
  smsBanking,
  debitCard,
  usCitizen,
  usGreenCard,
  usAddress,
  usAttorney,
  stayedUS,
  usPayment,
  nomineeAccHolder
}
