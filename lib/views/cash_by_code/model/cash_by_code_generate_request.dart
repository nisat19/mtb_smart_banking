import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

/* Nadia Akbar Tumpa */

class CashByCodeGenerateRequest {
  GlobalRequest? globalRequest;
  CashByCodeData? data;

  CashByCodeGenerateRequest({this.globalRequest, this.data});

  CashByCodeGenerateRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? CashByCodeData.fromJson(json['Data']) : null;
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

class CashByCodeData {
  String? drAccountNo;
  String? amount;
  String? benMobileNo;
  String? benName;
  String? benAddress;
  OTPServiceVerification? oTPServiceVerification;

  CashByCodeData(
      {this.drAccountNo,
      this.amount,
      this.benMobileNo,
      this.benName,
      this.benAddress,
      this.oTPServiceVerification});
  CashByCodeData.fromJson(Map<String, dynamic> json) {
    drAccountNo = json['DrAccountNo'];
    amount = json['Amount'];
    benMobileNo = json['BenMobileNo'];
    benName = json['BenName'];
    benAddress = json['BenAddress'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DrAccountNo'] = drAccountNo;
    data['Amount'] = amount;
    data['BenMobileNo'] = benMobileNo;
    data['BenName'] = benName;
    data['BenAddress'] = benAddress;

    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }

    return data;
  }
}
