import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SendOTPReq {
  GlobalRequest? globalRequest;
  SendOTPData? data;

  SendOTPReq({this.globalRequest, this.data});

  SendOTPReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? SendOTPData.fromJson(json['Data']) : null;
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

class SendOTPData {
  String? purpose;
  String? oTPType;
  String? oTPId;
  bool? isOTPForCardMobile;
  bool? isResent;
  String? appsReferenceCode;
  String? oTPReferenceCode;
  SendOTPPreTxn? preTxn;

  SendOTPData(
      {this.purpose,
      this.oTPType,
      this.oTPId,
      this.isOTPForCardMobile,
      this.isResent,
      this.appsReferenceCode,
      this.oTPReferenceCode,
      this.preTxn});

  SendOTPData.fromJson(Map<String, dynamic> json) {
    purpose = json['Purpose'];
    oTPType = json['OTPType'];
    oTPId = json['OTPId'];
    isOTPForCardMobile = json['IsOTPForCardMobile'];
    isResent = json['IsResent'];
    appsReferenceCode = json['AppsReferenceCode'];
    oTPReferenceCode = json['OTPReferenceCode'];
    preTxn =
        json['PreTxn'] != null ? SendOTPPreTxn.fromJson(json['PreTxn']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Purpose'] = purpose;
    data['OTPType'] = oTPType;
    data['OTPId'] = oTPId;
    data['IsOTPForCardMobile'] = isOTPForCardMobile;
    data['IsResent'] = isResent;
    data['AppsReferenceCode'] = appsReferenceCode;
    data['OTPReferenceCode'] = oTPReferenceCode;
    if (preTxn != null) {
      data['PreTxn'] = preTxn!.toJson();
    }
    return data;
  }
}

class SendOTPPreTxn {
  String? drAccountNo;
  String? drAccountType;
  String? crAccountNo;
  String? amount;
  String? txnType;
  String? beneficiaryID;

  SendOTPPreTxn(
      {this.drAccountNo,
      this.drAccountType,
      this.crAccountNo,
      this.amount,
      this.txnType,
      this.beneficiaryID});

  SendOTPPreTxn.fromJson(Map<String, dynamic> json) {
    drAccountNo = json['DrAccountNo'];
    drAccountType = json['DrAccountType'];
    crAccountNo = json['CrAccountNo'];
    amount = json['Amount'];
    txnType = json['TxnType'];
    beneficiaryID = json['BeneficiaryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DrAccountNo'] = drAccountNo;
    data['DrAccountType'] = drAccountType;
    data['CrAccountNo'] = crAccountNo;
    data['Amount'] = amount;
    data['TxnType'] = txnType;
    data['BeneficiaryId'] = beneficiaryID;
    return data;
  }
}

// Response

class SendOTPRes {
  GlobalResponse? globalResponse;
  OtpData? data;

  SendOTPRes({this.globalResponse, this.data});

  SendOTPRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? OtpData.fromJson(json['Data']) : null;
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

class OtpData {
  String? oTPReferenceCode;
  PreTxn? preTxn;

  OtpData({this.oTPReferenceCode, this.preTxn});

  OtpData.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
    preTxn = json['PreTxn'] != null ? PreTxn.fromJson(json['PreTxn']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    if (preTxn != null) {
      data['PreTxn'] = preTxn!.toJson();
    }
    return data;
  }
}

class PreTxn {
  String? drAccountNo;
  String? drAccountType;
  String? crAccountNo;
  String? crAccountType;
  String? amount;
  String? txnType;

  PreTxn(
      {this.drAccountNo,
      this.drAccountType,
      this.crAccountNo,
      this.crAccountType,
      this.amount,
      this.txnType});

  PreTxn.fromJson(Map<String, dynamic> json) {
    drAccountNo = json['DrAccountNo'];
    drAccountType = json['DrAccountType'];
    crAccountNo = json['CrAccountNo'];
    crAccountType = json['CrAccountType'];
    amount = json['Amount'];
    txnType = json['TxnType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DrAccountNo'] = drAccountNo;
    data['DrAccountType'] = drAccountType;
    data['CrAccountNo'] = crAccountNo;
    data['CrAccountType'] = crAccountType;
    data['Amount'] = amount;
    data['TxnType'] = txnType;
    return data;
  }
}
