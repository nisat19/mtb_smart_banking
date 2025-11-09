import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class FundTxnHistory {
  GlobalResponse? globalResponse;
  late List<LoanModel> data;

  FundTxnHistory({this.globalResponse, required this.data});

  FundTxnHistory.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = <LoanModel>[];
    if (json['Data'] != null) {
      json['Data'].forEach((v) {
        data.add(LoanModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['Data'] = this.data.map((v) => v.toJson()).toList();
    return data;
  }
}

class LoanModel {
  String? currentBalance;
  String? currencyName;
  String? transactionDate;
  String? postDate;
  String? withdrawal;
  String? deposit;
  String? transactionType;
  String? narration;
  String? description;
  String? branchCodee;
  String? checkNo;

  LoanModel(
      {this.currentBalance,
      this.currencyName,
      this.transactionDate,
      this.postDate,
      this.withdrawal,
      this.deposit,
      this.transactionType,
      this.narration,
      this.description,
      this.branchCodee,
      this.checkNo});

  LoanModel.fromJson(Map<String, dynamic> json) {
    currentBalance = json['currentBalance'];
    currencyName = json['currencyName'];
    transactionDate = json['transactionDate'];
    postDate = json['postDate'];
    withdrawal = json['withdrawal'];
    deposit = json['deposit'];
    transactionType = json['transactionType'];
    narration = json['narration'];
    description = json['description'];
    branchCodee = json['branchCodee'];
    checkNo = json['checkNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentBalance'] = currentBalance;
    data['currencyName'] = currencyName;
    data['transactionDate'] = transactionDate;
    data['postDate'] = postDate;
    data['withdrawal'] = withdrawal;
    data['deposit'] = deposit;
    data['transactionType'] = transactionType;
    data['narration'] = narration;
    data['description'] = description;
    data['branchCodee'] = branchCodee;
    data['checkNo'] = checkNo;
    return data;
  }
}

// Account Info
class FundTxnAccountInfo {
  GlobalResponse? globalResponse;
  TxnAccountData? data;
  TxnAccountInfo? info;

  FundTxnAccountInfo({this.globalResponse, this.data, this.info});

  FundTxnAccountInfo.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? TxnAccountData.fromJson(json['Data']) : null;
    info = json['Info'] != null ? TxnAccountInfo.fromJson(json['Info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (info != null) {
      data['Info'] = info!.toJson();
    }
    return data;
  }
}

class TxnAccountData {
  String? accNo;
  String? accName;
  String? accOpenDate;
  String? accStatus;
  String? currentBalance;
  String? availableBalance;
  String? customerCIF;
  String? phone;
  String? permanentAddress1;
  String? permanentAddress2;
  String? accType;
  String? currencyName;
  String? productName;
  String? accSubType;
  String? branchCode;
  String? moduleName;
  String? dob;
  String? gender;
  String? limitAmt;
  String? expDate;

  TxnAccountData(
      {this.accNo,
      this.accName,
      this.accOpenDate,
      this.accStatus,
      this.currentBalance,
      this.availableBalance,
      this.customerCIF,
      this.phone,
      this.permanentAddress1,
      this.permanentAddress2,
      this.accType,
      this.currencyName,
      this.productName,
      this.accSubType,
      this.branchCode,
      this.moduleName,
      this.dob,
      this.gender,
      this.limitAmt,
      this.expDate});

  TxnAccountData.fromJson(Map<String, dynamic> json) {
    accNo = json['accNo'];
    accName = json['accName'];
    accOpenDate = json['accOpenDate'];
    accStatus = json['accStatus'];
    currentBalance = json['currentBalance'];
    availableBalance = json['availableBalance'];
    customerCIF = json['customerCIF'];
    phone = json['phone'];
    permanentAddress1 = json['permanentAddress1'];
    permanentAddress2 = json['permanentAddress2'];
    accType = json['accType'];
    currencyName = json['currencyName'];
    productName = json['productName'];
    accSubType = json['accSubType'];
    branchCode = json['branchCode'];
    moduleName = json['moduleName'];
    dob = json['dob'];
    gender = json['gender'];
    limitAmt = json['limitAmt'];
    expDate = json['expDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accNo'] = accNo;
    data['accName'] = accName;
    data['accOpenDate'] = accOpenDate;
    data['accStatus'] = accStatus;
    data['currentBalance'] = currentBalance;
    data['availableBalance'] = availableBalance;
    data['customerCIF'] = customerCIF;
    data['phone'] = phone;
    data['permanentAddress1'] = permanentAddress1;
    data['permanentAddress2'] = permanentAddress2;
    data['accType'] = accType;
    data['currencyName'] = currencyName;
    data['productName'] = productName;
    data['accSubType'] = accSubType;
    data['branchCode'] = branchCode;
    data['moduleName'] = moduleName;
    data['dob'] = dob;
    data['gender'] = gender;
    data['limitAmt'] = limitAmt;
    data['expDate'] = expDate;
    return data;
  }
}

class TxnAccountInfo {
  String? chargeAmount;
  String? vatAmount;

  TxnAccountInfo({this.chargeAmount, this.vatAmount});

  TxnAccountInfo.fromJson(Map<String, dynamic> json) {
    chargeAmount = json['ChargeAmount'];
    vatAmount = json['VatAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ChargeAmount'] = chargeAmount;
    data['VatAmount'] = vatAmount;
    return data;
  }
}

// Disburse
class FundTxnDisburseReq {
  GlobalRequest? globalRequest;
  DisburseReqData? data;

  FundTxnDisburseReq({this.globalRequest, this.data});

  FundTxnDisburseReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? DisburseReqData.fromJson(json['Data']) : null;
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

class DisburseReqData {
  String? txnAmount;
  String? drAcc;
  String? remarks;

  DisburseReqData({this.txnAmount, this.drAcc, this.remarks});

  DisburseReqData.fromJson(Map<String, dynamic> json) {
    txnAmount = json['txnAmount'];
    drAcc = json['drAcc'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['txnAmount'] = txnAmount;
    data['drAcc'] = drAcc;
    data['remarks'] = remarks;
    return data;
  }
}

// Disburse Response

class FundTxnDisburseRes {
  GlobalResponse? globalResponse;
  DisburseResData? data;

  FundTxnDisburseRes({this.globalResponse, this.data});

  FundTxnDisburseRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? DisburseResData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class DisburseResData {
  String? resCode;
  String? resMsg;
  int? logId;
  String? serviceId;
  DisburseResData? data;

  DisburseResData(
      {this.resCode, this.resMsg, this.logId, this.serviceId, this.data});

  DisburseResData.fromJson(Map<String, dynamic> json) {
    resCode = json['resCode'];
    resMsg = json['resMsg'];
    logId = json['logId'];
    serviceId = json['serviceId'];
    data = json['data'] != null ? DisburseResData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['resCode'] = resCode;
    data['resMsg'] = resMsg;
    data['logId'] = logId;
    data['serviceId'] = serviceId;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? cbsJournalNo;
  String? cbsTxnID;
  String? cbsCode;
  String? cbsResDate;
  String? cbsUUID;

  Data(
      {this.cbsJournalNo,
      this.cbsTxnID,
      this.cbsCode,
      this.cbsResDate,
      this.cbsUUID});

  Data.fromJson(Map<String, dynamic> json) {
    cbsJournalNo = json['cbsJournalNo'];
    cbsTxnID = json['cbsTxnID'];
    cbsCode = json['cbsCode'];
    cbsResDate = json['cbsResDate'];
    cbsUUID = json['cbsUUID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cbsJournalNo'] = cbsJournalNo;
    data['cbsTxnID'] = cbsTxnID;
    data['cbsCode'] = cbsCode;
    data['cbsResDate'] = cbsResDate;
    data['cbsUUID'] = cbsUUID;
    return data;
  }
}
