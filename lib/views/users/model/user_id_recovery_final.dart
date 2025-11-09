/*
 * Created on Mon Jan 06 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UserIdRecoveryFinalRequestDOM {
  GlobalRequest? globalRequest;
  UserIdRecoveryFinalData? data;

  UserIdRecoveryFinalRequestDOM({this.globalRequest, this.data});

  UserIdRecoveryFinalRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? UserIdRecoveryFinalData.fromJson(json['Data'])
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

class UserIdRecoveryFinalData {
  String? mobileNo;
  String? oTPReferenceCode;
  String? verificationCode;

  UserIdRecoveryFinalData(
      {this.mobileNo, this.oTPReferenceCode, this.verificationCode});

  UserIdRecoveryFinalData.fromJson(Map<String, dynamic> json) {
    mobileNo = json['MobileNo'];
    oTPReferenceCode = json['OTPReferenceCode'];
    verificationCode = json['VerificationCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['MobileNo'] = mobileNo;
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['VerificationCode'] = verificationCode;
    return data;
  }
}

//Response

class UserIdRecoveryFinalResponseDOM {
  GlobalResponse? globalResponse;
  UserIdRecoveryFinalResponseData? data;

  UserIdRecoveryFinalResponseDOM({this.globalResponse, this.data});

  UserIdRecoveryFinalResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? UserIdRecoveryFinalResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class UserIdRecoveryFinalResponseData {
  String? userId;

  UserIdRecoveryFinalResponseData({this.userId});

  UserIdRecoveryFinalResponseData.fromJson(Map<String, dynamic> json) {
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['UserId'] = userId;
    return data;
  }
}
