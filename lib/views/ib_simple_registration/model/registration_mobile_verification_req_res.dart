// mobile number verification Request
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class RegistrationMobileVerificationRequest {
  VerificationData? data;
  GlobalRequest? globalRequest;

  RegistrationMobileVerificationRequest({this.data, this.globalRequest});

  RegistrationMobileVerificationRequest.fromJson(Map<String, dynamic> json) {
    data =
        json['Data'] != null ? VerificationData.fromJson(json['Data']) : null;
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

class VerificationData {
  String? userMobileNo;
  String? selfRegistrationReferenceNo;
  String? oTPReferenceNumber;

  VerificationData({
    this.userMobileNo,
    this.selfRegistrationReferenceNo,
    this.oTPReferenceNumber,
  });

  VerificationData.fromJson(Map<String, dynamic> json) {
    userMobileNo = json['UserMobileNo'];
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    oTPReferenceNumber = json['OTPReferenceNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserMobileNo'] = userMobileNo;
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['OTPReferenceNumber'] = oTPReferenceNumber;
    return data;
  }
}

class RegistrationMobileVerificationResponse {
  VerificationDataResponse? verificationData ;
  late GlobalResponse globalResponse;

  RegistrationMobileVerificationResponse(
      {this.verificationData , required this.globalResponse});

  RegistrationMobileVerificationResponse.fromJson(Map<String, dynamic> json) {
    verificationData  = json['Data'] != null
        ? VerificationDataResponse.fromJson(json['Data'])
        : null;

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    if (verificationData  != null) {
      data['Data'] = verificationData !.toJson();
    }
    return data;
  }
}

class VerificationDataResponse {
  String? oTPReferenceCode;

  VerificationDataResponse({
    this.oTPReferenceCode,
  });

  VerificationDataResponse.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}

// self reg verify mobile
class SelfRegVerifyMobileRequest {
  SelfRegVerifyMobileRequestData? data;
  GlobalRequest? globalRequest;

  SelfRegVerifyMobileRequest({this.data, this.globalRequest});

  SelfRegVerifyMobileRequest.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? SelfRegVerifyMobileRequestData.fromJson(json['Data'])
        : null;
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

class SelfRegVerifyMobileRequestData {
  String? selfRegistrationReferenceNo;
  String? otpRefNum;
  String? mediaAddress;
  String? otpValue;
  String? os;
  String? browser;


  SelfRegVerifyMobileRequestData({
    this.selfRegistrationReferenceNo,
    this.otpRefNum,
    this.mediaAddress,
    this.otpValue,
    this.os,
    this.browser
  });

  SelfRegVerifyMobileRequestData.fromJson(Map<String, dynamic> json) {
    selfRegistrationReferenceNo = json['SelfRegistrationReferenceNo'];
    otpRefNum = json['OtpRefNum'];
    mediaAddress = json['MediaAddress'];
    otpValue = json['OtpValue'];
    os = json['OS'];
    browser = json['Browser'];
    
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SelfRegistrationReferenceNo'] = selfRegistrationReferenceNo;
    data['OtpRefNum'] = otpRefNum;
    data['MediaAddress'] = mediaAddress;
    data['OtpValue'] = otpValue;
    data['OS'] = os;
    data['Browser'] = browser;

    return data;
  }
}
//reponse is CommonGlobalResponse