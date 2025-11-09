import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AgentLoginRequest {
  GlobalRequest? globalRequest;
  AgentLoginReqData? data;

  AgentLoginRequest({this.globalRequest, this.data});

  AgentLoginRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? AgentLoginReqData.fromJson(json['Data']) : null;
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

class AgentLoginReqData {
  String? handle;
  String? password;
  String? appsVersion;
  String? appSignature;
  String? appActivationCode;

  AgentLoginReqData(
      {this.handle,
      this.password,
      this.appsVersion,
      this.appSignature,
      this.appActivationCode});

  AgentLoginReqData.fromJson(Map<String, dynamic> json) {
    handle = json['Handle'];
    password = json['Password'];
    appsVersion = json['AppsVersion'];
    appSignature = json['AppSignature'];
    appActivationCode = json['AppActivationCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Handle'] = handle;
    data['Password'] = password;
    data['AppsVersion'] = appsVersion;
    data['AppSignature'] = appSignature;
    data['AppActivationCode'] = appActivationCode;
    return data;
  }
}

// Agent Login Response

class AgentLoginResponse {
  GlobalResponse? globalResponse;
  AgentLoginResData? data;
  String? info;

  AgentLoginResponse({this.globalResponse, this.data, this.info});

  AgentLoginResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data =
        json['Data'] != null ? AgentLoginResData.fromJson(json['Data']) : null;
    info = json['Info'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['Info'] = info;
    return data;
  }
}

class AgentLoginResData {
  String? oTPReferenceCode;
  int? agentID;
  String? agentName;
  String? mobileNo;
  String? email;
  int? companyID;
  String? password;
  bool? status;
  bool? isLocked;
  String? appActivationCode;
  String? iosActivationCode;
  String? appVersion;
  String? iosVersion;

  AgentLoginResData(
      {this.oTPReferenceCode,
      this.agentID,
      this.agentName,
      this.mobileNo,
      this.email,
      this.companyID,
      this.password,
      this.status,
      this.isLocked,
      this.appActivationCode,
      this.iosActivationCode,
      this.appVersion,
      this.iosVersion});

  AgentLoginResData.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
    agentID = json['AgentID'];
    agentName = json['AgentName'];
    mobileNo = json['MobileNo'];
    email = json['Email'];
    companyID = json['CompanyID'];
    password = json['Password'];
    status = json['Status'];
    isLocked = json['IsLocked'];
    appActivationCode = json['AppActivationCode'];
    iosActivationCode = json['IosActivationCode'];
    appVersion = json['AppVersion'];
    iosVersion = json['IosVersion'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['AgentID'] = agentID;
    data['AgentName'] = agentName;
    data['MobileNo'] = mobileNo;
    data['Email'] = email;
    data['CompanyID'] = companyID;
    data['Password'] = password;
    data['Status'] = status;
    data['IsLocked'] = isLocked;
    data['AppActivationCode'] = appActivationCode;
    data['IosActivationCode'] = iosActivationCode;
    data['AppVersion'] = appVersion;
    data['IosVersion'] = iosVersion;
    return data;
  }
}

// Agent Device Add
class AgentDeviceAddRequest {
  GlobalRequest? globalRequest;
  AgentDeviceAddReqData? data;
  String? serviceType;

  AgentDeviceAddRequest({this.globalRequest, this.data, this.serviceType});

  AgentDeviceAddRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AgentDeviceAddReqData.fromJson(json['Data'])
        : null;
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
    data['ServiceType'] = serviceType;
    return data;
  }
}

class AgentDeviceAddReqData {
  String? handle;
  String? password;
  String? appsVersion;
  String? appActivationCode;
  OTPServiceVerification? oTPServiceVerification;

  AgentDeviceAddReqData(
      {this.handle,
      this.password,
      this.appsVersion,
      this.appActivationCode,
      this.oTPServiceVerification});

  AgentDeviceAddReqData.fromJson(Map<String, dynamic> json) {
    handle = json['Handle'];
    password = json['Password'];
    appsVersion = json['AppsVersion'];
    appActivationCode = json['AppActivationCode'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Handle'] = handle;
    data['Password'] = password;
    data['AppsVersion'] = appsVersion;
    data['AppActivationCode'] = appActivationCode;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}