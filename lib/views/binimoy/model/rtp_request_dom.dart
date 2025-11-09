/*
 * Created on Sun Jan 12 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

//RTP Create Request Model
//Request
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class RTPRequestModel {
  GlobalRequest? globalRequest;
  RTPRequestDataModel? data;
  OTPServiceVerification? oTPServiceVerification;

  RTPRequestModel({this.globalRequest, this.data, this.oTPServiceVerification});

  RTPRequestModel.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['IDTPCreateRTP'] != null
        ? RTPRequestDataModel.fromJson(json['IDTPCreateRTP'])
        : null;
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['IDTPCreateRTP'] = this.data!.toJson();
    }
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

//RTP Create Request Data Model
//Request Data
class RTPRequestDataModel {
  String? requestAmount;
  String? purpose;
  String? receiverIDTPID;
  String? senderIDTPID;
  String? senderMobileNo;
  String? senderPIN;

  RTPRequestDataModel({
    this.requestAmount,
    this.purpose,
    this.receiverIDTPID,
    this.senderIDTPID,
    this.senderMobileNo,
    this.senderPIN,
  });

  RTPRequestDataModel.fromJson(Map<String, dynamic> json) {
    requestAmount = json['RequestAmount'];
    purpose = json['Purpose'];
    receiverIDTPID = json['ReceiverIDTPID'];
    senderIDTPID = json['SenderIDTPID'];
    senderMobileNo = json['SenderMobileNo'];
    senderPIN = json['SenderPIN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['RequestAmount'] = requestAmount;
    data['Purpose'] = purpose;
    data['ReceiverIDTPID'] = receiverIDTPID;
    data['SenderIDTPID'] = senderIDTPID;
    data['SenderMobileNo'] = senderMobileNo;
    data['SenderPIN'] = senderPIN;
    return data;
  }
}

//RTP Create Response Model
// Device Registration Response
class RtpCreateResponseModel {
  GlobalResponse? globalResponse;
  String? rTPId;
  String? responseCode;

  RtpCreateResponseModel({this.globalResponse, this.rTPId, this.responseCode});

  RtpCreateResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    rTPId = json['RTPId'];
    responseCode = json['ResponseCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['RTPId'] = rTPId;
    data['ResponseCode'] = responseCode;
    return data;
  }
}
