import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

/* Created by Nadia Akbar tumpa 02/06/2024 */

class SaveOrDeleteBeneficiaryRequest {
  GlobalRequest? globalRequest;
  BeneficiaryData? data;
  TokenData? tokenData;

  String? sessionRefId;
  String? requestIP;
  String? requestRefId;
  String? serviceType;

  SaveOrDeleteBeneficiaryRequest(
      {this.globalRequest,
      this.data,
      this.sessionRefId,
      this.requestIP,
      this.requestRefId,
      this.serviceType, required TokenData tokenData});

  SaveOrDeleteBeneficiaryRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? BeneficiaryData.fromJson(json['Data']) : null;
    tokenData =
        json['Token'] != null ? TokenData.fromJson(json['Token']) : null;
    sessionRefId = json['SessionRefId'];
    requestIP = json['RequestIP'];
    requestRefId = json['RequestRefId'];
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['SessionRefId'] = sessionRefId;
    data['RequestIP'] = requestIP;
    data['RequestRefId'] = requestRefId;

    data['ServiceType'] = serviceType;
    return data;
  }
}

class BeneficiaryData {
  BeneficiaryRequestDataModel? beneficiaryRequestDataModel;
  OTPServiceVerification? oTPServiceVerification;

  BeneficiaryData(
      {this.beneficiaryRequestDataModel, this.oTPServiceVerification});

  BeneficiaryData.fromJson(Map<String, dynamic> json) {
    beneficiaryRequestDataModel = json['BeneficiaryRequestModel'];
    oTPServiceVerification = json['OTPServiceVerification'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryRequestModel'] = beneficiaryRequestDataModel;
    data['OTPServiceVerification'] = oTPServiceVerification;
    return data;
  }
}

class BeneficiaryRequestDataModel {
  String? beneficiaryFor;
  String? beneficiaryType;
  String? beneficiaryAccountNo;
  String? beneficiaryAccountNickName;
  String? beneficiaryAccountName;
  String? beneficiaryMobileNo;
  String? beneficiaryEmailAddress;
  String? beneficiaryId;
  String? beneficiaryBankId;
  String? beneficiaryBankCode;
  String? beneficiaryDistrictId;
  String? beneficiaryBranchId;
  String? beneficiaryRoutingNo;
  String? beneficiaryIdentificationNo;
  String? beneficiaryServiceTypeId;
  String? beneficiaryStatus;
  String? bankAccountOrCardNumber;
  String? beneficiaryNID;

  BeneficiaryRequestDataModel({
    this.beneficiaryFor,
    this.beneficiaryType,
    this.beneficiaryAccountNo,
    this.beneficiaryAccountNickName,
    this.beneficiaryAccountName,
    this.beneficiaryMobileNo,
    this.beneficiaryEmailAddress,
    this.beneficiaryId,
    this.beneficiaryBankId,
    this.beneficiaryBankCode,
    this.beneficiaryDistrictId,
    this.beneficiaryBranchId,
    this.beneficiaryRoutingNo,
    this.beneficiaryIdentificationNo,
    this.beneficiaryServiceTypeId,
    this.beneficiaryStatus,
    this.bankAccountOrCardNumber,
    this.beneficiaryNID
  });

  BeneficiaryRequestDataModel.fromJson(Map<String, dynamic> json) {
    beneficiaryFor = json['BeneficiaryFor'];
    beneficiaryType = json['BeneficiaryType'];
    beneficiaryAccountNo = json['BeneficiaryAccountNo'];
    beneficiaryAccountNickName = json['BeneficiaryAccountNickName'];
    beneficiaryAccountName = json['BeneficiaryAccountName'];
    beneficiaryMobileNo = json['BeneficiaryMobileNo'];
    beneficiaryEmailAddress = json['BeneficiaryEmailAddress'];
    beneficiaryId = json['BeneficiaryId'];
    beneficiaryBankId = json['BeneficiaryBankId'];
    beneficiaryBankCode = json['BeneficiaryBankCode'];
    beneficiaryDistrictId = json['BeneficiaryDistrictId'];
    beneficiaryBranchId = json['BeneficiaryBranchId'];
    beneficiaryRoutingNo = json['BeneficiaryRoutingNo'];
    beneficiaryIdentificationNo = json['BeneficiaryIdentificationNo'];
    beneficiaryServiceTypeId = json['BeneficiaryServiceTypeId'];
    beneficiaryStatus = json['BeneficiaryStatus'];
    bankAccountOrCardNumber = json['BankAccountOrCardNumber'];
    beneficiaryNID = json['BeneficiaryNID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryFor'] = beneficiaryFor;
    data['BeneficiaryType'] = beneficiaryType;
    data['BeneficiaryAccountNo'] = beneficiaryAccountNo;
    data['BeneficiaryAccountNickName'] = beneficiaryAccountNickName;
    data['BeneficiaryAccountName'] = beneficiaryAccountName;
    data['BeneficiaryMobileNo'] = beneficiaryMobileNo;
    data['BeneficiaryEmailAddress'] = beneficiaryEmailAddress;
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficiaryBankId'] = beneficiaryBankId;
    data['BeneficiaryBankCode'] = beneficiaryBankCode;
    data['BeneficiaryDistrictId'] = beneficiaryDistrictId;
    data['BeneficiaryBranchId'] = beneficiaryBranchId;
    data['BeneficiaryRoutingNo'] = beneficiaryRoutingNo;
    data['BeneficiaryIdentificationNo'] = beneficiaryIdentificationNo;
    data['BeneficiaryServiceTypeId'] = beneficiaryServiceTypeId;
    data['BeneficiaryStatus'] = beneficiaryStatus;
    data['BankAccountOrCardNumber'] = bankAccountOrCardNumber;
    data['BeneficiaryNID'] = beneficiaryNID;
    return data;
  }
}

class TokenData {
  String? userId;
  String? deviceId;
  String? plainText;

  TokenData({
    this.userId,
    this.deviceId,
    this.plainText,
  });

  TokenData.fromJson(Map<String, dynamic> json) {
    userId = json['UserId'];
    deviceId = json['DeviceId'];
    plainText = json['PlainText'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserId'] = userId;
    data['DeviceId'] = deviceId;
    data['PlainText'] = plainText;
    return data;
  }
}

//Response

class SaveOrDeleteBeneficiaryResponse {
  GlobalResponse? globalResponse;
   SaveOrDeleteResponseData? data;

  SaveOrDeleteBeneficiaryResponse({this.globalResponse, this.data});

  SaveOrDeleteBeneficiaryResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ?  SaveOrDeleteResponseData.fromJson(json['Data']) : null;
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

class  SaveOrDeleteResponseData {
  String? txnRefNo;

   SaveOrDeleteResponseData({
    this.txnRefNo,
  });

   SaveOrDeleteResponseData.fromJson(Map<String, dynamic> json) {
    txnRefNo = json['TxnRefNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TxnRefNo'] = txnRefNo;
    return data;
  }
}
