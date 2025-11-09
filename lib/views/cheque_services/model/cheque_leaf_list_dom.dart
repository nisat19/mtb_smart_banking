/*
 * Created on Mon Oct 07 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Request DOM
class ChequeLeafListRequest {
  GlobalRequest? globalRequest;
  ChequeLeafListRequestData? data;

  ChequeLeafListRequest({this.globalRequest, this.data});

  ChequeLeafListRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ChequeLeafListRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class ChequeLeafListRequestData {
  String? accountNo;
  String? chequeNo;

  ChequeLeafListRequestData({this.accountNo, this.chequeNo});

  ChequeLeafListRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeNo = json['ChequeNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['ChequeNo'] = chequeNo;
    return data;
  }
}

//Response DOM

class ChequeLeafListResponse {
  GlobalResponse? globalResponse;
  ChequeLeafListResponseData? data;

  ChequeLeafListResponse({this.globalResponse, this.data});

  ChequeLeafListResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? ChequeLeafListResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class ChequeLeafListResponseData {
  List<ChequeBookLeafDetails>? chequeBookLeafDetails;
  List<ChequeStopReasons>? chequeStopReasons;

  ChequeLeafListResponseData(
      {this.chequeBookLeafDetails, this.chequeStopReasons});

  ChequeLeafListResponseData.fromJson(Map<String, dynamic> json) {
    if (json['ChequeBookLeafDetails'] != null) {
      chequeBookLeafDetails = <ChequeBookLeafDetails>[];
      json['ChequeBookLeafDetails'].forEach((v) {
        chequeBookLeafDetails!.add(ChequeBookLeafDetails.fromJson(v));
      });
    }
    if (json['ChequeStopReasons'] != null) {
      chequeStopReasons = <ChequeStopReasons>[];
      json['ChequeStopReasons'].forEach((v) {
        chequeStopReasons!.add(ChequeStopReasons.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (chequeBookLeafDetails != null) {
      data['ChequeBookLeafDetails'] =
          chequeBookLeafDetails!.map((v) => v.toJson()).toList();
    }
    if (chequeStopReasons != null) {
      data['ChequeStopReasons'] =
          chequeStopReasons!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChequeBookLeafDetails {
  String? leafNumber;
  String? status;
  String? paymentDate;
  String? chequeAmount;
  String? chequeBookNo;
  String? paymentBranch;

  ChequeBookLeafDetails(
      {this.leafNumber,
      this.status,
      this.paymentDate,
      this.chequeAmount,
      this.chequeBookNo,
      this.paymentBranch});

  ChequeBookLeafDetails.fromJson(Map<String, dynamic> json) {
    leafNumber = json['LeafNumber'];
    status = json['Status'];
    paymentDate = json['PaymentDate'];
    chequeAmount = json['ChequeAmount'];
    chequeBookNo = json['ChequeBookNo'];
    paymentBranch = json['PaymentBranch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['LeafNumber'] = leafNumber;
    data['Status'] = status;
    data['PaymentDate'] = paymentDate;
    data['ChequeAmount'] = chequeAmount;
    data['ChequeBookNo'] = chequeBookNo;
    data['PaymentBranch'] = paymentBranch;
    return data;
  }
}

class ChequeStopReasons {
  String? keyName;
  String? keyValue;

  ChequeStopReasons({this.keyName, this.keyValue});

  ChequeStopReasons.fromJson(Map<String, dynamic> json) {
    keyName = json['KeyName'];
    keyValue = json['KeyValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['KeyName'] = keyName;
    data['KeyValue'] = keyValue;
    return data;
  }
}
