import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class FetchUserEmail {
  GlobalResponse? globalResponse;
  FetchUserEmailData? data;

  FetchUserEmail({this.globalResponse, this.data});

  FetchUserEmail.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? FetchUserEmailData.fromJson(json['Data'])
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

class FetchUserEmailData {
  String? email;
  String? requestReferenceNo;

  FetchUserEmailData({this.email, this.requestReferenceNo});

  FetchUserEmailData.fromJson(Map<String, dynamic> json) {
    email = json['Email'];
    requestReferenceNo = json['RequestReferenceNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Email'] = email;
    data['RequestReferenceNo'] = requestReferenceNo;
    return data;
  }
}

// Verification Code

class EmailVerificationCodeReq {
  GlobalRequest? globalRequest;
  EmailVerificationCodeReqData? data;

  EmailVerificationCodeReq({this.globalRequest, this.data});

  EmailVerificationCodeReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? EmailVerificationCodeReqData.fromJson(json['Data'])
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

class EmailVerificationCodeReqData {
  String? email;
  String? requestReferenceNo;
  bool? isResent;
  String? oTPReferenceCode;

  EmailVerificationCodeReqData(
      {this.email,
      this.requestReferenceNo,
      this.isResent,
      this.oTPReferenceCode});

  EmailVerificationCodeReqData.fromJson(Map<String, dynamic> json) {
    email = json['Email'];
    requestReferenceNo = json['RequestReferenceNo'];
    isResent = json['IsResent'];
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Email'] = email;
    data['RequestReferenceNo'] = requestReferenceNo;
    data['IsResent'] = isResent;
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
} 

class EmailVerificationCodeRes {
  GlobalResponse? globalResponse;
  EmailVerificationCodeResData? data;

  EmailVerificationCodeRes({this.globalResponse, this.data});

  EmailVerificationCodeRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? EmailVerificationCodeResData.fromJson(json['Data'])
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

class EmailVerificationCodeResData {
  String? oTPReferenceCode;

  EmailVerificationCodeResData({this.oTPReferenceCode});

  EmailVerificationCodeResData.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}

//

class AddUserEmailReq {
  GlobalRequest? globalRequest;
  AddUserEmailReqData? data;

  AddUserEmailReq({this.globalRequest, this.data});

  AddUserEmailReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AddUserEmailReqData.fromJson(json['Data'])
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

class AddUserEmailReqData {
  String? email;
  String? requestReferenceNo;
  String? password;
  bool? correctEmail;
  OTPServiceVerification? oTPServiceVerification;

  AddUserEmailReqData(
      {this.email,
      this.requestReferenceNo,
      this.password,
      this.correctEmail,
      this.oTPServiceVerification});

  AddUserEmailReqData.fromJson(Map<String, dynamic> json) {
    email = json['Email'];
    requestReferenceNo = json['RequestReferenceNo'];
    password = json['Password'];
    correctEmail = json['IsCorrectEmail'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Email'] = email;
    data['RequestReferenceNo'] = requestReferenceNo;
    data['Password'] = password;
    data['IsCorrectEmail'] = correctEmail;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class AddUserEmailRes {
  GlobalResponse? globalResponse;
  String? data;

  AddUserEmailRes({this.globalResponse, this.data});

  AddUserEmailRes.fromJson(Map<String, dynamic> json) {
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
