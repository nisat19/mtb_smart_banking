/*
 * Created on Mon Jan 06 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UserIdRecoveryMobileRequestDOM {
  GlobalRequest? globalRequest;
  UserIdRecoveryMobileRequestData? data;

  UserIdRecoveryMobileRequestDOM({this.globalRequest, this.data});

  UserIdRecoveryMobileRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? UserIdRecoveryMobileRequestData.fromJson(json['Data'])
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

class UserIdRecoveryMobileRequestData {
  String? mobileNo;
  String? oTPReferenceCode;

  UserIdRecoveryMobileRequestData({this.mobileNo, this.oTPReferenceCode});

  UserIdRecoveryMobileRequestData.fromJson(Map<String, dynamic> json) {
    mobileNo = json['MobileNo'];
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['MobileNo'] = mobileNo;
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}

//Response Model
class UserIdRecoveryMobileResponseDOM {
  GlobalResponse? globalResponse;
  UserIdRecoveryMobileResponseData? data;

  UserIdRecoveryMobileResponseDOM({this.globalResponse, this.data});

  UserIdRecoveryMobileResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? UserIdRecoveryMobileResponseData.fromJson(json['Data'])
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

class UserIdRecoveryMobileResponseData {
  String? oTPReferenceCode;

  UserIdRecoveryMobileResponseData({this.oTPReferenceCode});

  UserIdRecoveryMobileResponseData.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}
