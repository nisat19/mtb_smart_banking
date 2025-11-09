import 'package:mtb_smart_banking/views/model/global_request.dart';

class VerifyCustomerOTPReq {
  GlobalRequest? globalRequest;
  VerifyCustomerOTPData? data;

  VerifyCustomerOTPReq({this.globalRequest, this.data});

  VerifyCustomerOTPReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? VerifyCustomerOTPData.fromJson(json['Data'])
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

class VerifyCustomerOTPData {
  String? nid;
  String? mobile;
  String? email;
  String? onboardType;
  String? productId;
  String? subProductId;
  OTPServiceVerification? oTPServiceVerification;

  VerifyCustomerOTPData(
      {this.nid,
      this.mobile,
      this.email,
      this.onboardType,
      this.productId,
      this.subProductId,
      this.oTPServiceVerification});

  VerifyCustomerOTPData.fromJson(Map<String, dynamic> json) {
    nid = json['Nid'];
    mobile = json['Mobile'];
    email = json['Email'];
    onboardType = json['OnboardType'];
    productId = json['ProductId'];
    subProductId = json['SubProductId'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['Mobile'] = mobile;
    data['Email'] = email;
    data['OnboardType'] = onboardType;
    data['ProductId'] = productId;
    data['SubProductId'] = subProductId;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class OTPServiceVerification {
  String? oTPGenerationReferenceCode;
  String? purpose;
  String? userOTPValue;

  OTPServiceVerification(
      {this.oTPGenerationReferenceCode, this.purpose, this.userOTPValue});

  OTPServiceVerification.fromJson(Map<String, dynamic> json) {
    oTPGenerationReferenceCode = json['OTPGenerationReferenceCode'];
    purpose = json['Purpose'];
    userOTPValue = json['UserOTPValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPGenerationReferenceCode'] = oTPGenerationReferenceCode;
    data['Purpose'] = purpose;
    data['UserOTPValue'] = userOTPValue;
    return data;
  }
}
