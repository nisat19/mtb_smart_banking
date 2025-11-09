/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class ChequeBookRrquest {
  GlobalRequest? globalRequest;
  Data? data;

  ChequeBookRrquest({this.globalRequest, this.data});

  ChequeBookRrquest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.globalRequest != null) {
      data['GlobalRequest'] = this.globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? accountNo;
  String? branchCode;
  int? noOfLeaf;
  String? privilege;

  Data({this.accountNo, this.branchCode, this.noOfLeaf, this.privilege});

  Data.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    branchCode = json['BranchCode'];
    noOfLeaf = json['NoOfLeaf'];
    privilege = json['Privilege'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['BranchCode'] = branchCode;
    data['NoOfLeaf'] = noOfLeaf;
    data['Privilege'] = privilege;
    return data;
  }
}