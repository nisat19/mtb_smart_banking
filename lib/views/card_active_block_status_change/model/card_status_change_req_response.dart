import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';

/* Nadia Akbar Tumpa */

class CardStatusChangeRequestModel {
  GlobalRequest? globalRequest;
  CardStatusChangeData? data;

  CardStatusChangeRequestModel({this.globalRequest, this.data});

  CardStatusChangeRequestModel.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardStatusChangeData.fromJson(json['Data'])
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

class CardStatusChangeData {
  String? cardNumber;
  String? status;
  String? reason;
  OTPServiceVerification? oTPServiceVerification;

  CardStatusChangeData(
      {this.cardNumber, this.status, this.reason, this.oTPServiceVerification});
  CardStatusChangeData.fromJson(Map<String, dynamic> json) {
    cardNumber = json['CardNumber'];
    status = json['Status'];
    reason = json['Reason'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardNumber'] = cardNumber;
    data['Status'] = status;
    data['InvoiceId'] = reason;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }

    return data;
  }
}

//Response
//CommonGlobalResponse




