/*Created by Md Arifur Rahaman on 7th Nov 2023
* */
class OTPPurposeTypeIdConstants {
  static const String ownTransferPurpose = "MTB Transfer";
  static const int ownTransferTypeID = 34;

  static const String loanAgaintsFdrDps = "LOAN";
  static const int loanAgaintsFdrDpsId = 139;

  static const String pensionSchemaOtpPurpose = 'UNIVERSAL_PENSION';
  static const int pensionSchemaOtpID = 125;

  static const String ownCardBillPaymentOtpPurpose = 'Card Bill Pay';
  static const int ownCarownCardBillPaymentOtpID = 4;

  static const String pinServiceOtpPurpose = 'Card PIN Service';
  static const int pinServiceOtpID = 27;

  static const String shohozServiceOtpPurpose = 'SHOHOZ';
  static const int shohozServiceOtpID = 99;
  static const String stopChequeOtpPurpose = 'Stop Cheque';
  static const int stopChequeOtpID = 55;
  static const String postivePayOtpPurpose = 'Positive Pay';
  static const int positivePayOtpID = 51;
  static const String cashByCodePurpose = 'Cash By Code';
  static const int cashByCodeOtpID = 26;
  static const String addAccountPurpose = 'ADD_SELF_ACCOUNT';
  static const int addAccountOtpID = 41;
  static const String limitUpdateOtpPurpose = 'Card Limit Change';
  static const int limitUpdateOtpID = 25;

  static const String mtbAccountOtpPurpose = 'Add MTB Account Beneficiary';
  static const int mtbAccounteOtpID = 42;

  static const String mtbCardOtpPurpose = 'Add MTB Card Beneficiary';
  static const int mtbCardOtpID = 3;

  static const String addOtherBankAccOtpPurpose =
      'Add Other Bank Account Beneficiary';
  static const int addOtherBankAccOtpId = 104;

  static const String addOtherBankCardOtpPurpose =
      'Add Other Bank Card Beneficiary';
  static const int addOtherBankCardOtpId = 3;

  static const String virtualCardPurpose = 'VIRTUAL_CARD';
  static const int virtualCardOtpId = 76;

  static const String qrPaymentPurpose = 'QR Payment';
  static const int qrPaymentOtpId = 130;

  static const String airportPicknDropPurpose = 'Airprot Pick & Drop';
  static const int airportPicknDropId = 98;

  static const String airportMeetnGreetPurpose = 'Airprot Meet & Greet';
  static const int airportMeetnGreetId = 101;

  static const String idtpAddOtpPurpose = 'IDTP Add';
  static const int idtpOtpId = 5;
  static const String idtpSaveOtpPurpose = 'IDTP Save';
  static const int idtpSaveOtpId = 6;
  static const String sixDigitLoginPinOtpPurpose = 'Register_Login_Pin';
  static const int sixDigitLoginPinOtpID = 141;
}

//mfs OTP type & ID
class OTPPurposeTypeForMfsType {
  final int mfsTypeId;
  String mfsTransferPurpose = "";
  String mfsImageName = "";
  int mfsTransferTypeID = 0;

  OTPPurposeTypeForMfsType({required this.mfsTypeId});

  Map<String, dynamic> returnStringAndInt() {
    //String stringValue = "Returned String";
    // int intValue = 42;
    if (mfsTypeId == 1) {
      mfsTransferPurpose = "NAGAD_FUND_TRANSFER";
      mfsTransferTypeID = 2;
    } else if (mfsTypeId == 3) {
      mfsTransferPurpose = "ROCKET_FUND_TRANSFER";
      mfsTransferTypeID = 22;
    } else if (mfsTypeId == 4) {
      mfsTransferPurpose = "uPay_FUND_TRANSFER";
      mfsTransferTypeID = 75;
    } else if (mfsTypeId == 5) {
      mfsTransferPurpose = "OK_WALLET_FUND_TRANSFER";
      mfsTransferTypeID = 12;
    } else if (mfsTypeId == 7) {
      mfsTransferPurpose = "BKASH_FUND_TRANSFER";
      mfsTransferTypeID = 41;
    } else if (mfsTypeId == 9) {
      mfsTransferPurpose = "TAP_FUND_TRANSFER";
      mfsTransferTypeID = 97;
    }
    return {'stringValue': mfsTransferPurpose, 'intValue': mfsTransferTypeID};
  }

  List<String> returnTwoStrings() {
    String firstString = "First String";
    String secondString = "Second String";
    return [firstString, secondString];
  }

  String getMfsImageNameString() {
    if (mfsTypeId == 1) {
      mfsImageName = "assets/svg/nagad_icon.svg";
    } else if (mfsTypeId == 3) {
      mfsImageName = "assets/svg/rocket_icon.svg";
    } else if (mfsTypeId == 4) {
      mfsImageName = "assets/svg/ic_upay.svg";
    } else if (mfsTypeId == 5) {
      mfsImageName = "assets/svg/ok_wallet_icon.svg";
    } else if (mfsTypeId == 7) {
      mfsImageName = "assets/svg/bkash_trans.svg";
    } else if (mfsTypeId == 9) {
      mfsImageName = "assets/svg/tap_icon.svg";
    }
    return mfsImageName;
  }

  // void main() {
  //   if (mfsTypeId == "1") {
  //     mfsTransferPurpose = "NAGAD_FUND_TRANSFER";
  //     mfsTransferTypeID = 2;
  //   } else if (mfsTypeId == "3") {
  //     mfsTransferPurpose = "ROCKET_FUND_TRANSFER";
  //     mfsTransferTypeID = 22;
  //   } else if (mfsTypeId == "4") {
  //     mfsTransferPurpose = "uPay_FUND_TRANSFER";
  //     mfsTransferTypeID = 75;
  //   } else if (mfsTypeId == "5") {
  //     mfsTransferPurpose = "OK_WALLET_FUND_TRANSFER";
  //     mfsTransferTypeID = 12;
  //   } else if (mfsTypeId == "7") {
  //     mfsTransferPurpose = "BKASH_FUND_TRANSFER";
  //     mfsTransferTypeID = 41;
  //   } else if (mfsTypeId == "9") {
  //     mfsTransferPurpose = "TAP_FUND_TRANSFER";
  //     mfsTransferTypeID = 97;
  //   }
  // }
}
