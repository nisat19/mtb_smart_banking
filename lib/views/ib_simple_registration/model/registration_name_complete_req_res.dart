// validate Username number Request
import 'package:mtb_smart_banking/views/model/global_request.dart';

class ValidateUserNameRequest {
  UserData? data;
  GlobalRequest? globalRequest;

  ValidateUserNameRequest({this.data, this.globalRequest});

  ValidateUserNameRequest.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? UserData.fromJson(json['Data']) : null;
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

class UserData {
  String? userName;
  String? selfRegistrationReferenceNo;

  UserData({
    this.userName,
    this.selfRegistrationReferenceNo,
  });

  UserData.fromJson(Map<String, dynamic> json) {
    userName = json['UserName'];
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserName'] = userName;
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    return data;
  }
}

//reponse is CommonGlobalResponse

class RegistrationByMobileRequest {
  UserProvidedData? data;
  GlobalRequest? globalRequest;

  RegistrationByMobileRequest({this.data, this.globalRequest});

  RegistrationByMobileRequest.fromJson(Map<String, dynamic> json) {
    data =
        json['Data'] != null ? UserProvidedData.fromJson(json['Data']) : null;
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

class UserProvidedData {
  String? userName;
  String? userPassword;
  String? userPasswordReType;
  String? userMobileNo;
  String? accountNumber;
  String? registrationBy;
  String? selfRegistrationReferenceNo;
  String? operatingSystem;
  String? browser;

  UserProvidedData({
    this.userName,
    this.userPassword,
    this.userPasswordReType,
    this.userMobileNo,
    this.accountNumber,
    this.registrationBy,
    this.selfRegistrationReferenceNo,
    this.operatingSystem,
    this.browser,
  });

  UserProvidedData.fromJson(Map<String, dynamic> json) {
    userName = json['UserName'];
    userPassword = json['UserPassword'];
    userPasswordReType = json['UserPasswordReType'];
    userMobileNo = json['UserMobileNo'];
    accountNumber = json['AccountNumber'];
    registrationBy = json['RegistrationBy'];
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    operatingSystem = json['OperatingSystem'];
    browser = json['Browser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserName'] = userName;
    data['UserPassword'] = userPassword;
    data['UserPasswordReType'] = userPasswordReType;
    data['UserMobileNo'] = userMobileNo;
    data['AccountNumber'] = accountNumber;
    data['RegistrationBy'] = registrationBy;
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['OperatingSystem'] = operatingSystem;
    data['Browser'] = browser;
    return data;
  }
}
//reponse is CommonGlobalResponse