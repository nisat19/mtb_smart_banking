import 'package:mtb_smart_banking/views/dashboard/profile/models/profile_setting.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AppLoginReq {
  GlobalRequest? globalRequest;
  AppLoginData? data;

  AppLoginReq({this.globalRequest, this.data});

  AppLoginReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? AppLoginData.fromJson(json['Data']) : null;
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

class AppLoginData {
  String? handle;
  String? password;
  String? appsVersion;
  String? appActivationCode;
  String? fcmId;
  String? oTPReferenceCode;

  AppLoginData(
      {this.handle,
      this.password,
      this.appsVersion,
      this.appActivationCode,
      this.fcmId, this.oTPReferenceCode});

  AppLoginData.fromJson(Map<String, dynamic> json) {
    handle = json['Handle'];
    password = json['Password'];
    appsVersion = json['AppsVersion'];
    appActivationCode = json['AppActivationCode'];
    fcmId = json['FcmId'];
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Handle'] = handle;
    data['Password'] = password;
    data['AppsVersion'] = appsVersion;
    data['AppActivationCode'] = appActivationCode;
    data['FcmId'] = fcmId;
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}

// Device Add

class AppDeviceAddReq {
  GlobalRequest? globalRequest;
  AppDeviceAddReqData? data;

  AppDeviceAddReq({this.globalRequest, this.data});

  AppDeviceAddReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AppDeviceAddReqData.fromJson(json['Data'])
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

class AppDeviceAddReqData {
  String? handle;
  String? password;
  String? appsVersion;
  String? appActivationCode;
  String? oTPReferenceCode;
  String? fcmId;

  AppDeviceAddReqData(
      {this.handle,
      this.password,
      this.appsVersion,
      this.appActivationCode,
      this.oTPReferenceCode,
      this.fcmId});

  AppDeviceAddReqData.fromJson(Map<String, dynamic> json) {
    handle = json['Handle'];
    password = json['Password'];
    appsVersion = json['AppsVersion'];
    appActivationCode = json['AppActivationCode'];
    oTPReferenceCode = json['OTPReferenceCode'];
    fcmId = json['FcmId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Handle'] = handle;
    data['Password'] = password;
    data['AppsVersion'] = appsVersion;
    data['AppActivationCode'] = appActivationCode;
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['FcmId'] = fcmId;
    return data;
  }
}

// Response

class AppLoginRes {
  GlobalResponse? globalResponse;
  AppLoginResData? data;

  AppLoginRes({this.globalResponse, this.data});

  AppLoginRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? AppLoginResData.fromJson(json['Data']) : null;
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

class AppLoginResData {
  String? sessionId;
  String? userId;
  String? emailId;
  String? custName;
  String? mobileNo;
  String? userReadOnly;
  String? userTypeId;
  String? refNo;
  String? appsActivationId;
  String? appsActivationCode;
  String? profileImage;
  String? profileThumbnail;
  Dashboard? dashboard;
  String? oTPReferenceCode;
  String? userBiometric;
  UserOTPProfile? userOTPProfile;
  EcommerceProfile? ecommerceProfile;

  AppLoginResData({
    this.sessionId,
    this.userId,
    this.emailId,
    this.custName,
    this.mobileNo,
    this.userReadOnly,
    this.userTypeId,
    this.refNo,
    this.appsActivationId,
    this.appsActivationCode,
    this.profileImage,
    this.profileThumbnail,
    this.dashboard,
    this.oTPReferenceCode,
    this.userBiometric,
    this.userOTPProfile,
    this.ecommerceProfile,
  });

  AppLoginResData.fromJson(Map<String, dynamic> json) {
    sessionId = json['SessionId'];
    userId = json['UserId'];
    emailId = json['EmailId'];
    custName = json['CustName'];
    mobileNo = json['MobileNo'];
    userReadOnly = json['UserReadOnly'];
    userTypeId = json['UserTypeId'];
    refNo = json['RefNo'];
    appsActivationId = json['AppsActivationId'];
    appsActivationCode = json['AppsActivationCode'];
    profileImage = json['ProfileImage'];
    profileThumbnail = json['ProfileThumbnail'];
    dashboard = json['Dashboard'] != null
        ? Dashboard.fromJson(json['Dashboard'])
        : null;
    oTPReferenceCode = json['OTPReferenceCode'];
    userBiometric = json['UserBiometric'];
    userOTPProfile = json['UserOTPProfile'] != null
        ? UserOTPProfile.fromJson(json['UserOTPProfile'])
        : null;
    ecommerceProfile = json['EcommerceProfile'] != null
        ? EcommerceProfile.fromJson(json['EcommerceProfile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SessionId'] = sessionId;
    data['UserId'] = userId;
    data['EmailId'] = emailId;
    data['CustName'] = custName;
    data['MobileNo'] = mobileNo;
    data['UserReadOnly'] = userReadOnly;
    data['UserTypeId'] = userTypeId;
    data['RefNo'] = refNo;
    data['AppsActivationId'] = appsActivationId;
    data['AppsActivationCode'] = appsActivationCode;
    data['ProfileImage'] = profileImage;
    data['ProfileThumbnail'] = profileThumbnail;
    if (dashboard != null) {
      data['Dashboard'] = dashboard!.toJson();
    }
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['UserBiometric'] = userBiometric;
    if (userOTPProfile != null) {
      data['UserOTPProfile'] = userOTPProfile!.toJson();
    }
    if (ecommerceProfile != null) {
      data['EcommerceProfile'] = ecommerceProfile!.toJson();
    }
    return data;
  }
}

class Dashboard {
  List<Header>? header;

  Dashboard({this.header});

  Dashboard.fromJson(Map<String, dynamic> json) {
    if (json['Header'] != null) {
      header = <Header>[];
      json['Header'].forEach((v) {
        header!.add(Header.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (header != null) {
      data['Header'] = header!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Header {
  String? name;
  String? image;
  String? route;
  String? serviceType;
  List<Items>? items;

  Header({this.name, this.image, this.route, this.serviceType, this.items});

  Header.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    route = json['route'];
    serviceType = json['serviceType'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    data['route'] = route;
    data['serviceType'] = serviceType;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? name;
  String? image;
  String? route;
  String? serviceType;
  String? items;

  Items({this.name, this.image, this.route, this.serviceType, this.items});

  Items.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    route = json['route'];
    serviceType = json['serviceType'];
    items = json['items'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    data['route'] = route;
    data['serviceType'] = serviceType;
    data['items'] = items;
    return data;
  }
}
