import 'package:mtb_smart_banking/views/dashboard/profile/models/profile_setting.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SwitchProfileModeReq {
  GlobalRequest? globalRequest;
  SwitchProfileModeReqData? data;

  SwitchProfileModeReq({this.globalRequest, this.data});

  SwitchProfileModeReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? SwitchProfileModeReqData.fromJson(json['Data'])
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

class SwitchProfileModeReqData {
  String? cardNumber;
  String? cardPin;
  bool? enable;

  SwitchProfileModeReqData({this.cardNumber, this.cardPin, this.enable});

  SwitchProfileModeReqData.fromJson(Map<String, dynamic> json) {
    cardNumber = json['CardNumber'];
    cardPin = json['CardPin'];
    enable = json['Enable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardNumber'] = cardNumber;
    data['CardPin'] = cardPin;
    data['Enable'] = enable;
    return data;
  }
}

// Response

class SwitchProfileModeRes {
  GlobalResponse? globalResponse;
  String? data;

  SwitchProfileModeRes({this.globalResponse, this.data});

  SwitchProfileModeRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['Data'] = this.data;
    return data;
  }
}

// user Profile Resp

class UserProfileResult {
  GlobalResponse? globalResponse;
  UserProfileResultData? data;

  UserProfileResult({this.globalResponse, this.data});

  UserProfileResult.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? UserProfileResultData.fromJson(json['Data'])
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

class UserProfileResultData {
  UserOTPProfile? userOTPProfile;
  EcommerceProfile? ecommerceProfile;
  String? profileImage;
  String? profileThumbnail;
  String? userTypeId;
  String? userReadOnly;
  String? emailId;
  String? mobileNo;
  String? custName;
  String? userBiometric;

  UserProfileResultData(
      {this.userOTPProfile,
      this.ecommerceProfile,
      this.profileImage,
      this.profileThumbnail,
      this.userTypeId,
      this.userReadOnly,
      this.emailId,
      this.mobileNo,
      this.custName,
      this.userBiometric});

  UserProfileResultData.fromJson(Map<String, dynamic> json) {
    userOTPProfile = json['UserOTPProfile'] != null
        ? UserOTPProfile.fromJson(json['UserOTPProfile'])
        : null;
    ecommerceProfile = json['EcommerceProfile'] != null
        ? EcommerceProfile.fromJson(json['EcommerceProfile'])
        : null;
    profileImage = json['ProfileImage'];
    profileThumbnail = json['ProfileThumbnail'];
    userTypeId = json['UserTypeId'];
    userReadOnly = json['UserReadOnly'];
    emailId = json['EmailId'];
    mobileNo = json['MobileNo'];
    custName = json['CustName'];
    userBiometric = json['UserBiometric'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userOTPProfile != null) {
      data['UserOTPProfile'] = userOTPProfile!.toJson();
    }
    if (ecommerceProfile != null) {
      data['EcommerceProfile'] = ecommerceProfile!.toJson();
    }
    data['ProfileImage'] = profileImage;
    data['ProfileThumbnail'] = profileThumbnail;
    data['UserTypeId'] = userTypeId;
    data['UserReadOnly'] = userReadOnly;
    data['EmailId'] = emailId;
    data['MobileNo'] = mobileNo;
    data['CustName'] = custName;
    data['UserBiometric'] = userBiometric;
    return data;
  }
}