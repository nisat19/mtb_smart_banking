/*
 * Created on Mon Jan 13 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class RtpListResponseModel {
  GlobalResponse? globalResponse;
  List<RtpRequestListSingleModel>? rtpRequestListModel;
  String? responseCode;

  RtpListResponseModel({
    this.globalResponse,
    this.rtpRequestListModel,
    this.responseCode,
  });

  RtpListResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['IDTPGetRequestToPayList'] != null) {
      rtpRequestListModel = (json['IDTPGetRequestToPayList'] as List)
          .map((item) => RtpRequestListSingleModel.fromJson(item))
          .toList();
    }
    responseCode = json['ResponseCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (rtpRequestListModel != null) {
      data['IDTPGetRequestToPayList'] =
          rtpRequestListModel!.map((item) => item.toJson()).toList();
    }
    data['ResponseCode'] = responseCode;
    return data;
  }
}

class RtpRequestListSingleModel {
  String? purpose;
  String? receiverIDTPID;
  String? referenceNo;
  String? requestAmount;
  String? requestDateTime;
  String? expiryDateTime;
  String? requestProcessStatus;
  String? requestToPayID;
  String? senderIDTPID;
  String? sourceAccount;
  String? senderIP;
  String? senderMobileNo;
  String? receiverMobileNo;
  String? senderPIN;
  String? deviceId;
  String? location;
  String? debitAccountNo;

  RtpRequestListSingleModel({
    this.purpose,
    this.receiverIDTPID,
    this.referenceNo,
    this.requestAmount,
    this.requestDateTime,
    this.expiryDateTime,
    this.requestProcessStatus,
    this.requestToPayID,
    this.senderIDTPID,
    this.sourceAccount,
    this.senderIP,
    this.senderMobileNo,
    this.receiverMobileNo,
    this.senderPIN,
    this.deviceId,
    this.location,
    this.debitAccountNo,
  });

  RtpRequestListSingleModel.fromJson(Map<String, dynamic> json) {
    purpose = json['Purpose'];
    receiverIDTPID = json['ReceiverIDTPID'];
    referenceNo = json['ReferenceNo'];
    requestAmount = json['RequestAmount'];
    requestDateTime = json['RequestDateTime'];
    expiryDateTime = json['ExpiryDateTime'];
    requestProcessStatus = json['RequestProcessStatus'];
    requestToPayID = json['RequestToPayID'];
    senderIDTPID = json['SenderIDTPID'];
    sourceAccount = json['DebitAccount'];
    senderIP = json['SenderIP'];
    senderMobileNo = json['SenderMobileNo'];
    receiverMobileNo = json['ReceiverMobileNo'];
    senderPIN = json['SenderPIN'];
    deviceId = json['DeviceId'];
    location = json['Location'];
    debitAccountNo = json['DebitAccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Purpose'] = purpose;
    data['ReceiverIDTPID'] = receiverIDTPID;
    data['ReferenceNo'] = referenceNo;
    data['RequestAmount'] = requestAmount;
    data['RequestDateTime'] = requestDateTime;
    data['ExpiryDateTime'] = expiryDateTime;
    data['RequestProcessStatus'] = requestProcessStatus;
    data['RequestToPayID'] = requestToPayID;
    data['SenderIDTPID'] = senderIDTPID;
    data['DebitAccount'] = sourceAccount;
    data['SenderIP'] = senderIP;
    data['SenderMobileNo'] = senderMobileNo;
    data['ReceiverMobileNo'] = receiverMobileNo;
    data['SenderPIN'] = senderPIN;
    data['DeviceId'] = deviceId;
    data['Location'] = location;
    data['DebitAccountNo'] = debitAccountNo;
    return data;
  }
}
