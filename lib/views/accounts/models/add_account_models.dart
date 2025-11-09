/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class AddAccountValidationReq {
  GlobalRequest? globalRequest;
  AddAccountValidationReqData? data;

  AddAccountValidationReq({this.globalRequest, this.data});

  AddAccountValidationReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AddAccountValidationReqData.fromJson(json['Data'])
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

class AddAccountValidationReqData {
  String? accountNo;
  String? dateOfBirth;

  AddAccountValidationReqData({this.accountNo, this.dateOfBirth});

  AddAccountValidationReqData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    dateOfBirth = json['DateOfBirth'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['DateOfBirth'] = dateOfBirth;
    return data;
  }
}

/// Add Account ///

class AddAccountReq {
  GlobalRequest? globalRequest;
  AddAccountReqData? data;

  AddAccountReq({this.globalRequest, this.data});

  AddAccountReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AddAccountReqData.fromJson(json['Data'])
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

class AddAccountReqData {
  String? accountNo;
  String? dateOfBirth;
  OTPServiceVerification? oTPServiceVerification;

  AddAccountReqData(
      {this.accountNo, this.dateOfBirth, this.oTPServiceVerification});

  AddAccountReqData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    dateOfBirth = json['DateOfBirth'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['DateOfBirth'] = dateOfBirth;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}
