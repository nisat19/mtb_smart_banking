/*
 * Created on Wed Oct 02 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Request DOM
class InwardOutwardChequeDetailsRequest {
  GlobalRequest? globalRequest;
  InwardOutwardChequeDetailsRequestData? data;

  InwardOutwardChequeDetailsRequest({this.globalRequest, this.data});

  InwardOutwardChequeDetailsRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? InwardOutwardChequeDetailsRequestData.fromJson(json['Data'])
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

class InwardOutwardChequeDetailsRequestData {
  String? accountNo;
  String? chequeType;
  String? itemSequenceNo;
  String? transactionDate;

  InwardOutwardChequeDetailsRequestData(
      {this.accountNo,
      this.chequeType,
      this.itemSequenceNo,
      this.transactionDate});

  InwardOutwardChequeDetailsRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeType = json['ChequeType'];
    itemSequenceNo = json['ItemSequenceNo'];
    transactionDate = json['TransactionDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['ChequeType'] = chequeType;
    data['ItemSequenceNo'] = itemSequenceNo;
    data['TransactionDate'] = transactionDate;
    return data;
  }
}

//Response DOM

class InwardOutwardChequeDetailsResponse {
  GlobalResponse? globalResponse;
  InwardOutwardChequeDetailsResponseData? data;

  InwardOutwardChequeDetailsResponse({this.globalResponse, this.data});

  InwardOutwardChequeDetailsResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? InwardOutwardChequeDetailsResponseData.fromJson(json['Data'])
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

class InwardOutwardChequeDetailsResponseData {
  String? chequeFronImage;

  InwardOutwardChequeDetailsResponseData({this.chequeFronImage});

  InwardOutwardChequeDetailsResponseData.fromJson(Map<String, dynamic> json) {
    chequeFronImage = json['ChequeFronImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ChequeFronImage'] = chequeFronImage;
    return data;
  }
}
