/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class ChequeBookSummaryResponse {
  GlobalResponse? globalResponse;
  List<ChequeBookSummaryResponseData>? data;

  ChequeBookSummaryResponse({this.globalResponse, this.data});

  ChequeBookSummaryResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <ChequeBookSummaryResponseData>[];
      json['Data'].forEach((v) {
        data!.add(ChequeBookSummaryResponseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChequeBookSummaryResponseData {
  String? chequePrefix;
  String? chequeStatus;
  String? noOfLeaf;
  String? chequeLeaveStart;
  String? chequeLeaveEnd;
  String? issueBranch;
  String? issueDate;
  String? pickupBranch;
  String? chequeBookNo;

  ChequeBookSummaryResponseData(
      {this.chequePrefix,
      this.chequeStatus,
      this.noOfLeaf,
      this.chequeLeaveStart,
      this.chequeLeaveEnd,
      this.issueBranch,
      this.issueDate,
      this.pickupBranch,
      this.chequeBookNo});

  ChequeBookSummaryResponseData.fromJson(Map<String, dynamic> json) {
    chequePrefix = json['ChequePrefix'];
    chequeStatus = json['ChequeStatus'];
    noOfLeaf = json['NoOfLeaf'];
    chequeLeaveStart = json['ChequeLeaveStart'];
    chequeLeaveEnd = json['ChequeLeaveEnd'];
    issueBranch = json['IssueBranch'];
    issueDate = json['IssueDate'];
    pickupBranch = json['PickupBranch'];
    chequeBookNo = json['ChequeBookNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ChequePrefix'] = chequePrefix;
    data['ChequeStatus'] = chequeStatus;
    data['NoOfLeaf'] = noOfLeaf;
    data['ChequeLeaveStart'] = chequeLeaveStart;
    data['ChequeLeaveEnd'] = chequeLeaveEnd;
    data['IssueBranch'] = issueBranch;
    data['IssueDate'] = issueDate;
    data['PickupBranch'] = pickupBranch;
    data['ChequeBookNo'] = chequeBookNo;
    return data;
  }
}
