/*
 * Created on Thu NOV 26 2024
 *
 * Author Name : Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class PositivePayReq {
  GlobalRequest? globalRequest;
  PositivePayRequestData? data;

  PositivePayReq({this.globalRequest, this.data});

  PositivePayReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? PositivePayRequestData.fromJson(json['Data'])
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



class PositivePayRequestData {
  String? accountNo;
  String? chequeLeafNo;
  String? preFix;
  String? amount;
  String? beneficiaryName;
  String? issueDate;
  String? remarks;
  OTPServiceVerification? oTPServiceVerification;

  PositivePayRequestData(
      {this.accountNo, this.chequeLeafNo,this.preFix,this.amount, this.beneficiaryName,this.issueDate,this.remarks,this.oTPServiceVerification});

  PositivePayRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeLeafNo = json['ChequeLeafNo'];
    preFix = json['PreFix'];
    amount = json['Amount'];
    beneficiaryName = json['BeneficiaryName'];
    issueDate = json['IssueDate'];
    remarks = json['Remarks'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['ChequeLeafNo'] = chequeLeafNo;
    data['PreFix'] = preFix;
    data['Amount'] = amount;
    data['BeneficiaryName'] = beneficiaryName;
    data['IssueDate'] = issueDate;
    data['Remarks'] = remarks;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}