/*
 * Created on Mon Oct 07 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class StopChequeRequest {
  GlobalRequest? globalRequest;
  StopChequeRequestData? data;

  StopChequeRequest({this.globalRequest, this.data});

  StopChequeRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? StopChequeRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class StopChequeRequestData {
  String? accountNo;
  String? chequeLeafNo;
  String? chequeStopReasonCode;
  OTPServiceVerification? oTPServiceVerification;

  StopChequeRequestData(
      {this.accountNo,
      this.chequeLeafNo,
      this.chequeStopReasonCode,
      this.oTPServiceVerification});

  StopChequeRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeLeafNo = json['ChequeLeafNo'];
    chequeStopReasonCode = json['ChequeStopReasonCode'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['ChequeLeafNo'] = chequeLeafNo;
    data['ChequeStopReasonCode'] = chequeStopReasonCode;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}
