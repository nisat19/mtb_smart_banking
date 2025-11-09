import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SelfRegVerifyAccountReq {
  GlobalRequest? globalRequest;
  SelfRegVerifyAccountReqData? data;

  SelfRegVerifyAccountReq({this.globalRequest, this.data});

  SelfRegVerifyAccountReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? SelfRegVerifyAccountReqData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class SelfRegVerifyAccountReqData {
  String? accountNumber;
  String? cardNum;
  String? expiryDate;
  String? cardPin;
  String? registrationBy;
  String? dateOfBirth;
  String? selfRegistrationReferenceNo;
  String? userIPAddress;
  String? operatingSystem;
  String? browser;

  SelfRegVerifyAccountReqData(
      {this.accountNumber,
      this.cardNum,
      this.expiryDate,
      this.cardPin,
      this.registrationBy,
      this.dateOfBirth,
      this.selfRegistrationReferenceNo,
      this.userIPAddress,
      this.operatingSystem,
      this.browser});

  SelfRegVerifyAccountReqData.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    cardNum = json['CardNum'];
    expiryDate = json['ExpiryDate'];
    cardPin = json['CardPin'];
    registrationBy = json['RegistrationBy'];
    dateOfBirth = json['DateOfBirth'];
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    userIPAddress = json['UserIPAddress'];
    operatingSystem = json['OperatingSystem'];
    browser = json['Browser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNumber'] = accountNumber;
    data['CardNum'] = cardNum;
    data['ExpiryDate'] = expiryDate;
    data['CardPin'] = cardPin;
    data['RegistrationBy'] = registrationBy;
    data['DateOfBirth'] = dateOfBirth;
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['UserIPAddress'] = userIPAddress;
    data['OperatingSystem'] = operatingSystem;
    data['Browser'] = browser;
    return data;
  }
}

/// This class is used to parse the response from the API
///

class SelfRegVerifyAccountResp {
  GlobalResponse? globalResponse;
  SelfRegVerifyAccountRespData? data;

  SelfRegVerifyAccountResp({this.globalResponse, this.data});

  SelfRegVerifyAccountResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? SelfRegVerifyAccountRespData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class SelfRegVerifyAccountRespData {
  String? isMatchedMobile;
  String? cbsMobileNumber;
  String? cbsDateOfBirth;
  String? cbsCustomerCode;
  String? cbsCustomerName;
  String? userEmail;
  String? userPhone;
  String? userName;
  String? userMasterAccount;
  String? otpRefNum;
  String? accountType;

  SelfRegVerifyAccountRespData(
      {this.isMatchedMobile,
      this.cbsMobileNumber,
      this.cbsDateOfBirth,
      this.cbsCustomerCode,
      this.cbsCustomerName,
      this.userEmail,
      this.userPhone,
      this.userName,
      this.userMasterAccount,
      this.otpRefNum,
      this.accountType});

  SelfRegVerifyAccountRespData.fromJson(Map<String, dynamic> json) {
    isMatchedMobile = json['IsMatchedMobile'];
    cbsMobileNumber = json['CbsMobileNumber'];
    cbsDateOfBirth = json['CbsDateOfBirth'];
    cbsCustomerCode = json['CbsCustomerCode'];
    cbsCustomerName = json['CbsCustomerName'];
    userEmail = json['UserEmail'];
    userPhone = json['UserPhone'];
    userName = json['UserName'];
    userMasterAccount = json['UserMasterAccount'];
    otpRefNum = json['OtpRefNum'];
    accountType = json['AccountType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsMatchedMobile'] = isMatchedMobile;
    data['CbsMobileNumber'] = cbsMobileNumber;
    data['CbsDateOfBirth'] = cbsDateOfBirth;
    data['CbsCustomerCode'] = cbsCustomerCode;
    data['CbsCustomerName'] = cbsCustomerName;
    data['UserEmail'] = userEmail;
    data['UserPhone'] = userPhone;
    data['UserName'] = userName;
    data['UserMasterAccount'] = userMasterAccount;
    data['OtpRefNum'] = otpRefNum;
    data['AccountType'] = accountType;
    return data;
  }
}
//

class RegistrationByAccountV2 {
  GlobalRequest? globalRequest;
  RegistrationByAccountV2Data? data;

  RegistrationByAccountV2({this.globalRequest, this.data});

  RegistrationByAccountV2.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? RegistrationByAccountV2Data.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class RegistrationByAccountV2Data {
  String? selfRegistrationReferenceNo;
  String? userName;
  String? userPassword;
  String? userPasswordReType;
  String? registrationBy;

  RegistrationByAccountV2Data(
      {this.selfRegistrationReferenceNo,
      this.userName,
      this.userPassword,
      this.userPasswordReType,
      this.registrationBy});

  RegistrationByAccountV2Data.fromJson(Map<String, dynamic> json) {
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    userName = json['UserName'];
    userPassword = json['UserPassword'];
    userPasswordReType = json['UserPasswordReType'];
    registrationBy = json['RegistrationBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['UserName'] = userName;
    data['UserPassword'] = userPassword;
    data['UserPasswordReType'] = userPasswordReType;
    data['RegistrationBy'] = registrationBy;
    return data;
  }
}

///
///
class SendOtpBySmsEmailResp {
  GlobalResponse? globalResponse;
  Data? data;

  SendOtpBySmsEmailResp({this.globalResponse, this.data});

  SendOtpBySmsEmailResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? isMatchedMobile;
  String? cbsMobileNumber;
  String? cbsDateOfBirth;
  String? cbsCustomerCode;
  String? cbsCustomerName;
  String? userEmail;
  String? userPhone;
  String? userName;
  String? userMasterAccount;
  String? otpRefNum;
  String? accountType;

  Data(
      {this.isMatchedMobile,
      this.cbsMobileNumber,
      this.cbsDateOfBirth,
      this.cbsCustomerCode,
      this.cbsCustomerName,
      this.userEmail,
      this.userPhone,
      this.userName,
      this.userMasterAccount,
      this.otpRefNum,
      this.accountType});

  Data.fromJson(Map<String, dynamic> json) {
    isMatchedMobile = json['IsMatchedMobile'];
    cbsMobileNumber = json['CbsMobileNumber'];
    cbsDateOfBirth = json['CbsDateOfBirth'];
    cbsCustomerCode = json['CbsCustomerCode'];
    cbsCustomerName = json['CbsCustomerName'];
    userEmail = json['UserEmail'];
    userPhone = json['UserPhone'];
    userName = json['UserName'];
    userMasterAccount = json['UserMasterAccount'];
    otpRefNum = json['OtpRefNum'];
    accountType = json['AccountType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsMatchedMobile'] = isMatchedMobile;
    data['CbsMobileNumber'] = cbsMobileNumber;
    data['CbsDateOfBirth'] = cbsDateOfBirth;
    data['CbsCustomerCode'] = cbsCustomerCode;
    data['CbsCustomerName'] = cbsCustomerName;
    data['UserEmail'] = userEmail;
    data['UserPhone'] = userPhone;
    data['UserName'] = userName;
    data['UserMasterAccount'] = userMasterAccount;
    data['OtpRefNum'] = otpRefNum;
    data['AccountType'] = accountType;
    return data;
  }
}
