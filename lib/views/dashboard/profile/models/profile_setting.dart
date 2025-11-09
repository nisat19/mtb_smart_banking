import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UserProfileResp {
  GlobalResponse? globalResponse;
  UserProfileRespData? data;

  UserProfileResp({this.globalResponse, this.data});

  UserProfileResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? UserProfileRespData.fromJson(json['Data']) : null;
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

class UserProfileRespData {
  UserOTPProfile? userOTPProfile;
  EcommerceProfile? ecommerceProfile;

  UserProfileRespData({this.userOTPProfile, this.ecommerceProfile});

  UserProfileRespData.fromJson(Map<String, dynamic> json) {
    userOTPProfile = json['UserOTPProfile'] != null
        ? UserOTPProfile.fromJson(json['UserOTPProfile'])
        : null;
    ecommerceProfile = json['EcommerceProfile'] != null
        ? EcommerceProfile.fromJson(json['EcommerceProfile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userOTPProfile != null) {
      data['UserOTPProfile'] = userOTPProfile!.toJson();
    }
    if (ecommerceProfile != null) {
      data['EcommerceProfile'] = ecommerceProfile!.toJson();
    }
    return data;
  }
}

class UserOTPProfile {
  String? sMSEnable;
  String? emailEnable;

  UserOTPProfile({this.sMSEnable, this.emailEnable});

  UserOTPProfile.fromJson(Map<String, dynamic> json) {
    sMSEnable = json['SMSEnable'];
    emailEnable = json['EmailEnable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SMSEnable'] = sMSEnable;
    data['EmailEnable'] = emailEnable;
    return data;
  }
}

class EcommerceProfile {
  String? ecommerceEnable;

  EcommerceProfile({this.ecommerceEnable});

  EcommerceProfile.fromJson(Map<String, dynamic> json) {
    ecommerceEnable = json['EcommerceEnable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['EcommerceEnable'] = ecommerceEnable;
    return data;
  }
}


/////////
///
class UpdateUserProfileReq {
  UpdateUserProfileReqData? data;
  GlobalRequest? globalRequest;

  UpdateUserProfileReq({this.data, this.globalRequest});

  UpdateUserProfileReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? UpdateUserProfileReqData.fromJson(json['Data']) : null;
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

class UpdateUserProfileReqData {
  bool? enable;

  UpdateUserProfileReqData({this.enable});

  UpdateUserProfileReqData.fromJson(Map<String, dynamic> json) {
    enable = json['Enable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Enable'] = enable;
    return data;
  }
}
