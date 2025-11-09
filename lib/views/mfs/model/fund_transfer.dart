import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

/* Created by Nadia Akbar tumpa 18/1/2024 */

class FundTransferRequest {
  GlobalRequest? globalRequest;
  FundTransferRequestData? data;
  String? serviceType;

  FundTransferRequest({this.globalRequest, this.data, this.serviceType});

    FundTransferRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? FundTransferRequestData.fromJson(json['Data']) : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class FundTransferRequestData{
  String? beneficiaryId;
  String? beneficiaryName;
  String? drAccountNo;
  String? beneficiaryNickName;
  String? crAccountBankId;
  String? crAccountBranchId;
  String? drAccountType;
  String? crAccountNo;
  String? crAccountType;
  String? crAccountBankCode;
  String? crAccontBranchCode;
  String? crAccontRoutingNo;
  String? transferAmount;
  String? serviceCharge;
  String? vat;
  String? remarks;
  String? mobileNo;
  String? email;
  String? operatorId;
  String? connectionType;
  String? paymentCurrency;
  String? beneficiaryBankCode;
  String? isOnetimeBen;
  bool?  isSavedAsBeneficiary;
  String? clientId;
  OTPServiceVerification? oTPServiceVerification;

FundTransferRequestData(
  {this.beneficiaryId,
    this.beneficiaryName,
    this.drAccountNo,
    this.beneficiaryNickName,
    this.crAccountBankId,
    this.crAccountBranchId,
    this.drAccountType,
    this.crAccountNo,
    this.crAccountType,
    this.crAccountBankCode,
    this.crAccontBranchCode,
    this.crAccontRoutingNo,
    this.transferAmount,
    this.serviceCharge,
    this.vat,
    this.remarks,
    this.mobileNo,
    this.email,
    this.operatorId,
    this.connectionType,
    this.paymentCurrency,
    this.beneficiaryBankCode,
    this.isOnetimeBen,
    this.isSavedAsBeneficiary,
    this.clientId,
    this.oTPServiceVerification});


    FundTransferRequestData.fromJson(Map<String, dynamic> json) {
      beneficiaryId = json['BeneficiaryId'];
      beneficiaryName = json['BeneficiaryName'];
      drAccountNo = json['DrAccountNo'];
      beneficiaryNickName = json['BeneficiaryNickName'];
      crAccountBankId = json['CrAccountBankId'];
      crAccountBranchId = json['CrAccountBranchId'];
      drAccountType = json['DrAccountType'];
      crAccountNo = json['CrAccountNo'];
      crAccountType = json['CrAccountType'];
      crAccountBankCode = json['CrAccountBankCode'];
      crAccontBranchCode = json['CrAccontBranchCode'];
      crAccontRoutingNo = json['CrAccontRoutingNo'];
      transferAmount = json['TransferAmount'];
      serviceCharge = json['ServiceCharge'];
      vat = json['VAT'];
      remarks = json['Remarks'];
      mobileNo = json['MobileNo'];
      email = json['Email'];
      operatorId = json['OperatorId'];
      connectionType = json['ConnectionType'];
      paymentCurrency = json['PaymentCurrency'];
      beneficiaryBankCode = json['BeneficiaryBankCode'];
      isOnetimeBen = json['IsOnetimeBen'];
      isSavedAsBeneficiary = json['IsSavedAsBeneficiary'];
      clientId = json['ClientId'];
      oTPServiceVerification = json['OTPServiceVerification'];
    }

    Map<String, dynamic> toJson() {
      final Map<String, dynamic> data = <String, dynamic>{};
      data['BeneficiaryId'] = beneficiaryId;
      data['BeneficiaryName'] = beneficiaryName;
      data['DrAccountNo'] = drAccountNo;
      data['BeneficiaryNickName'] = beneficiaryNickName;
      data['CrAccountBankId'] = crAccountBankId;
      data['CrAccountBranchId'] = crAccountBranchId;
      data['DrAccountType'] = drAccountType;
      data['CrAccountNo'] = crAccountNo;
      data['CrAccountType'] = crAccountType;
      data['CrAccountBankCode'] = crAccountBankCode;
      data['CrAccontBranchCode'] = crAccontBranchCode;
      data['CrAccontRoutingNo'] = crAccontRoutingNo;
      data['TransferAmount'] = transferAmount;
      data['ServiceCharge'] = serviceCharge;
      data['VAT'] = vat;
      data['Remarks'] = remarks;
      data['MobileNo'] = mobileNo;
      data['Email'] = email;
      data['OperatorId'] = operatorId;
      data['ConnectionType'] = connectionType;
      data['PaymentCurrency'] = paymentCurrency;
      data['BeneficiaryBankCode'] = beneficiaryBankCode;
      data['IsOnetimeBen'] = isOnetimeBen;
      data['IsSavedAsBeneficiary'] = isSavedAsBeneficiary;
      data['ClientId'] = clientId;
      data['OTPServiceVerification'] = oTPServiceVerification;
      return data;
    }

}

class FundTransferResponse{
  GlobalResponse? globalResponse;
  FundTransferResponseData? data;

  FundTransferResponse({this.globalResponse, this.data});

  FundTransferResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? FundTransferResponseData.fromJson(json['Data']) : null;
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

class FundTransferResponseData {
  bool? isFTSuccess;
  bool? isAutoRefund;
  String? txnRefNo;
  String? issuerTxnId;
  String? cbsJournalNo;
  String? destinationName;
  String? destinationAccount;
  String? transactionReference;
  String? transactionAmountUSD;
  String? transactionAmountBDT;
  String? transactionId;
  
  //bool

  FundTransferResponseData(
    {
    this.isFTSuccess,
    this.isAutoRefund,
    this.txnRefNo, 
    this.issuerTxnId, 
    this.cbsJournalNo,
    this.destinationName,
    this.destinationAccount,
    this.transactionReference,
    this.transactionAmountUSD,
    this.transactionAmountBDT,
    this.transactionId
    });

  FundTransferResponseData.fromJson(Map<String, dynamic> json) {
    isFTSuccess = json['IsFTSuccess'];
    isAutoRefund = json['IsAutoRefund'];
    txnRefNo = json['TxnRefNo'];
    issuerTxnId = json['IssuerTxnId'];
    cbsJournalNo = json['CBSJournalNo'];
    destinationName = json['DestinationName'];
    destinationAccount = json['DestinationAccount'];
    transactionReference = json['TransactionReference'];
    transactionAmountUSD = json['transactionAmountUSD'];
    transactionAmountBDT = json['TransactionAmountBDT'];
    transactionId = json['TransactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsFTSuccess'] = isFTSuccess;
    data['IsAutoRefund'] = isAutoRefund;
    data['TxnRefNo'] = txnRefNo;
    data['IssuerTxnId'] = issuerTxnId;
    data['CBSJournalNo'] = cbsJournalNo;
    data['DestinationName'] = destinationName;
    data['DestinationAccount'] = destinationAccount;
    data['TransactionReference'] = transactionReference;
    data['transactionAmountUSD'] = transactionAmountUSD;
    data['TransactionAmountBDT'] = transactionAmountBDT;
    data['TransactionId'] = transactionId;
    return data;
  }
}