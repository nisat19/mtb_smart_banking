/*
 * Created on Mon Jan 13 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class BinimoyAcceptRejectRtpDom {
  GlobalRequest? globalRequest;
  IDTPGetRequestToPay? iDTPGetRequestToPay;
  OTPServiceVerification? oTPServiceVerification;

  BinimoyAcceptRejectRtpDom(
      {this.globalRequest,
      this.iDTPGetRequestToPay,
      this.oTPServiceVerification});

  BinimoyAcceptRejectRtpDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    iDTPGetRequestToPay = json['IDTPGetRequestToPay'] != null
        ? IDTPGetRequestToPay.fromJson(json['IDTPGetRequestToPay'])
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
    if (iDTPGetRequestToPay != null) {
      data['IDTPGetRequestToPay'] = iDTPGetRequestToPay!.toJson();
    }
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class IDTPGetRequestToPay {
  String? requestToPayID;
  String? debitAccount;
  String? senderIDTPID;
  String? senderMobileNo;
  String? receiverIDTPID;
  String? referenceNo;
  String? requestAmount;
  String? purpose;
  String? requestDateTime;
  String? expiryDateTime;
  String? requestProcessStatus;
  String? location;
  String? senderIP;
  String? senderPIN;
  String? deviceId;
  String? receiverMobileNo;
  String? debitAccountNo;

  IDTPGetRequestToPay(
      {this.requestToPayID,
      this.debitAccount,
      this.senderIDTPID,
      this.senderMobileNo,
      this.receiverIDTPID,
      this.referenceNo,
      this.requestAmount,
      this.purpose,
      this.requestDateTime,
      this.expiryDateTime,
      this.requestProcessStatus,
      this.location,
      this.senderIP,
      this.senderPIN,
      this.deviceId,
      this.receiverMobileNo,
      this.debitAccountNo});

  IDTPGetRequestToPay.fromJson(Map<String, dynamic> json) {
    requestToPayID = json['RequestToPayID'];
    debitAccount = json['DebitAccount'];
    senderIDTPID = json['SenderIDTPID'];
    senderMobileNo = json['SenderMobileNo'];
    receiverIDTPID = json['ReceiverIDTPID'];
    referenceNo = json['ReferenceNo'];
    requestAmount = json['RequestAmount'];
    purpose = json['Purpose'];
    requestDateTime = json['RequestDateTime'];
    expiryDateTime = json['ExpiryDateTime'];
    requestProcessStatus = json['RequestProcessStatus'];
    location = json['Location'];
    senderIP = json['SenderIP'];
    senderPIN = json['SenderPIN'];
    deviceId = json['DeviceId'];
    receiverMobileNo = json['ReceiverMobileNo'];
    debitAccountNo = json['DebitAccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['RequestToPayID'] = requestToPayID;
    data['DebitAccount'] = debitAccount;
    data['SenderIDTPID'] = senderIDTPID;
    data['SenderMobileNo'] = senderMobileNo;
    data['ReceiverIDTPID'] = receiverIDTPID;
    data['ReferenceNo'] = referenceNo;
    data['RequestAmount'] = requestAmount;
    data['Purpose'] = purpose;
    data['RequestDateTime'] = requestDateTime;
    data['ExpiryDateTime'] = expiryDateTime;
    data['RequestProcessStatus'] = requestProcessStatus;
    data['Location'] = location;
    data['SenderIP'] = senderIP;
    data['SenderPIN'] = senderPIN;
    data['DeviceId'] = deviceId;
    data['ReceiverMobileNo'] = receiverMobileNo;
    data['DebitAccountNo'] = debitAccountNo;
    return data;
  }
}
