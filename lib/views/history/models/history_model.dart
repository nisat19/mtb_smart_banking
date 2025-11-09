import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CommonHistoryReq {
  GlobalRequest? globalRequest;
  CommonHistoryReqData? data;

  CommonHistoryReq({this.globalRequest, this.data});

  CommonHistoryReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CommonHistoryReqData.fromJson(json['Data'])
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

class CommonHistoryReqData {
  String? dateFrom;
  String? dateTo;
  String? historyFor;

  CommonHistoryReqData({this.dateFrom, this.dateTo, this.historyFor});

  CommonHistoryReqData.fromJson(Map<String, dynamic> json) {
    dateFrom = json['DateFrom'];
    dateTo = json['DateTo'];
    historyFor = json['HistoryFor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DateFrom'] = dateFrom;
    data['DateTo'] = dateTo;
    data['HistoryFor'] = historyFor;
    return data;
  }
}

// Resp

class CommonHistoryResp {
  GlobalResponse? globalResponse;
  List<CommonHistoryRespData>? data;

  CommonHistoryResp({this.globalResponse, this.data});

  CommonHistoryResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CommonHistoryRespData>[];
      json['Data'].forEach((v) {
        data!.add(CommonHistoryRespData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CommonHistoryRespData {
  String? fromAccountNo;
  String? toAccountNo;
  String? transactionAmount;
  String? charge;
  String? vAT;
  String? totalAmount;
  String? transactionDate;
  String? beneficiaryName;
  String? bank;
  String? branch;
  String? transactionId;
  String? txnRefNo;
  String? currency;
  String? remarks;
  String? bankImage;
  String? beneficiaryImage;

  CommonHistoryRespData(
      {this.fromAccountNo,
      this.toAccountNo,
      this.transactionAmount,
      this.charge,
      this.vAT,
      this.totalAmount,
      this.transactionDate,
      this.beneficiaryName,
      this.bank,
      this.branch,
      this.transactionId,
      this.txnRefNo,
      this.currency,
      this.remarks,
      this.bankImage,
      this.beneficiaryImage});

  CommonHistoryRespData.fromJson(Map<String, dynamic> json) {
    fromAccountNo = json['FromAccountNo'];
    toAccountNo = json['ToAccountNo'];
    transactionAmount = json['TransactionAmount'];
    charge = json['Charge'];
    vAT = json['VAT'];
    totalAmount = json['TotalAmount'];
    transactionDate = json['TransactionDate'];
    beneficiaryName = json['BeneficiaryName'];
    bank = json['Bank'];
    branch = json['Branch'];
    transactionId = json['TransactionId'];
    txnRefNo = json['TxnRefNo'];
    currency = json['Currency'];
    remarks = json['Remarks'];
    bankImage = json['BankImage'];
    beneficiaryImage = json['BeneficiaryImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['FromAccountNo'] = fromAccountNo;
    data['ToAccountNo'] = toAccountNo;
    data['TransactionAmount'] = transactionAmount;
    data['Charge'] = charge;
    data['VAT'] = vAT;
    data['TotalAmount'] = totalAmount;
    data['TransactionDate'] = transactionDate;
    data['BeneficiaryName'] = beneficiaryName;
    data['Bank'] = bank;
    data['Branch'] = branch;
    data['TransactionId'] = transactionId;
    data['TxnRefNo'] = txnRefNo;
    data['Currency'] = currency;
    data['Remarks'] = remarks;
    data['BankImage'] = bankImage;
    data['BeneficiaryImage'] = beneficiaryImage;
    return data;
  }
}