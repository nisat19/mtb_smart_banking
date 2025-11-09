import 'package:mtb_smart_banking/views/model/global_request.dart';

class OTPRequest {
  GlobalRequest? globalRequest;
  OTPData? data;

  OTPRequest({this.globalRequest, this.data});

  factory OTPRequest.fromJson(Map<String, dynamic> json) => OTPRequest(
      globalRequest: json['GlobalRequest'] != null
          ? GlobalRequest.fromJson(json['GlobalRequest'])
          : null,
      data: json['Data'] != null ? OTPData.fromJson(json['Data']) : null);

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

class OTPData {
  String? nid;
  String? email;
  String? mobile;
  String? purpose;
  String? otpID;
  String? onboardType;
  String? productId;
  String? subProductId;
  String? appSignature;

  OTPData(
      {this.nid,
      this.email,
      this.mobile,
      this.purpose,
      this.otpID,
      this.onboardType,
      this.productId,
      this.subProductId, 
      this.appSignature});

  factory OTPData.fromJson(Map<String, dynamic> json) => OTPData(
      nid: json['Nid'],
      email: json['Email'],
      mobile: json['Mobile'],
      purpose: json['Purpose'],
      otpID: json['OtpID'],
      onboardType: json['OnboardType'],
      productId: json['ProductId'],
      subProductId: json['SubProductId'],
      appSignature: json['AppSignature']
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['Email'] = email;
    data['Mobile'] = mobile;
    data['Purpose'] = purpose;
    data['OtpID'] = otpID;
    data['OnboardType'] = onboardType;
    data['ProductId'] = productId;
    data['SubProductId'] = subProductId;
    data['AppSignature'] = appSignature;
    return data;
  }
}
