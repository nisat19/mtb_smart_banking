import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SelfRegAccountSummaryRequest {
  AccountSummaryRequestData? data;
  GlobalRequest? globalRequest;

  SelfRegAccountSummaryRequest({this.data, this.globalRequest});

  SelfRegAccountSummaryRequest.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? AccountSummaryRequestData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class AccountSummaryRequestData {
  String? selfRegistrationReferenceNo;
  String? os;
  String? browser;

  AccountSummaryRequestData({
    this.selfRegistrationReferenceNo,
    this.os,
    this.browser,
  });

  AccountSummaryRequestData.fromJson(Map<String, dynamic> json) {
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    os = json['OS'];
    browser = json['Browser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['OS'] = os;
    data['Browser'] = browser;
    return data;
  }
}

class SelfRegAccountSummaryResponse {
  //AccountSummaryResponseData? accountSummaryResponseData;
  List<AccountSummaryResponseData>? data;
  late GlobalResponse globalResponse;

  SelfRegAccountSummaryResponse({this.data, required this.globalResponse});

  SelfRegAccountSummaryResponse.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <AccountSummaryResponseData>[];
      json['Data'].forEach((v) {
        data!.add(AccountSummaryResponseData.fromJson(v));
      });
    }

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class AccountSummaryResponseData {
  String? accountNumber;
  String? accountName;
  String? accountStatus;
  String? currentBalance;
  String? availableBalance;
  String? accountCurrency;
  String? accountType;
  String? accountModule;
  String? accountTypeCode;
  String? accountTypeSubCode;
  String? joitOrOwn;
  String? cardType;
  String? customerCode;
  String? cardAccountNum;
  String? maskedCard;
  String? statusFO;
  String? statusBO;
  String? productBin;
  String? accountOpenDate;
  String? cardVendor;

  AccountSummaryResponseData(
      {this.accountNumber,
      this.accountName,
      this.accountStatus,
      this.currentBalance,
      this.availableBalance,
      this.accountCurrency,
      this.accountType,
      this.accountModule,
      this.accountTypeCode,
      this.accountTypeSubCode,
      this.joitOrOwn,
      this.cardType,
      this.customerCode,
      this.cardAccountNum,
      this.maskedCard,
      this.statusFO,
      this.statusBO,
      this.productBin,
      this.accountOpenDate,
      this.cardVendor});

  AccountSummaryResponseData.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    accountName = json['AccountName'];
    accountStatus = json['AccountStatus'];
    currentBalance = json['CurrentBalance'];
    availableBalance = json['AvailableBalance'];
    accountCurrency = json['AccountCurrency'];
    accountType = json['AccountType'];
    accountModule = json['AccountModule'];
    accountTypeCode = json['AccountTypeCode'];
    accountTypeSubCode = json['AccountTypeSubCode'];
    joitOrOwn = json['JoitOrOwn'];
    cardType = json['CardType'];
    customerCode = json['CustomerCode'];
    cardAccountNum = json['CardAccountNum'];
    maskedCard = json['MaskedCard'];
    statusFO = json['StatusFO'];
    statusBO = json['StatusBO'];
    productBin = json['ProductBin'];
    accountOpenDate = json['AccountOpenDate'];
    cardVendor = json['CardVendor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['AccountNumber'] = accountNumber;
    data['AccountName'] = accountName;
    data['AccountStatus'] = accountStatus;
    data['CurrentBalance'] = currentBalance;
    data['AvailableBalance'] = availableBalance;
    data['AccountCurrency'] = accountCurrency;
    data['AccountType'] = accountType;
    data['AccountModule'] = accountModule;
    data['AccountTypeCode'] = accountTypeCode;
    data['AccountTypeSubCode'] = accountTypeSubCode;
    data['JoitOrOwn'] = joitOrOwn;
    data['CardType'] = cardType;
    data['CustomerCode'] = customerCode;
    data['CardAccountNum'] = cardAccountNum;
    data['MaskedCard'] = maskedCard;
    data['StatusFO'] = statusFO;
    data['StatusBO'] = statusBO;
    data['ProductBin'] = productBin;
    data['AccountOpenDate'] = accountOpenDate;
    data['CardVendor'] = cardAccountNum;
    return data;
  }
}

//SelfRegVerifyMobileRequestData reqData = SelfRegVerifyMobileRequestData(selfRegistrationReferenceNo:'',otpRefNum:widget.otpData.oTPReferenceCode,mediaAddress: smsOtpController.text,otpValue:'input otp',os:'',browser:'');

class SelfRegistrationInfo {
  
  String selfRegistrationReferenceNo;
  VerificationDataResponse verificationDataResponse;
  String os;
  String browser;
  String? mobileNumber;
  String? registrationBy;
  String? userName;
  String? userPassword;
  String? userPasswordReType;
  String? accountNumber;
  String? otpReferenceCode;

  SelfRegistrationInfo(
      {required this.selfRegistrationReferenceNo,
      required this.verificationDataResponse,
      required this.os,
      required this.browser,
      this.mobileNumber,
      this.registrationBy,
      this.userName,
      this.userPassword,
      this.userPasswordReType,
      this.accountNumber,
      required this.otpReferenceCode});
}
