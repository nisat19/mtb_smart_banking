/*
 * Created on Mon Jan 13 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

// Binimoy Direct Pay Request DOM
class BinimoyDirectPayRequestDOM {
  GlobalRequest? globalRequest;
  MFSFundTransfer? mFSFundTransfer;
  OTPServiceVerification? oTPServiceVerification;

  BinimoyDirectPayRequestDOM(
      {this.globalRequest, this.mFSFundTransfer, this.oTPServiceVerification});

  BinimoyDirectPayRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    mFSFundTransfer = json['MFSFundTransfer'] != null
        ? MFSFundTransfer.fromJson(json['MFSFundTransfer'])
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
    if (mFSFundTransfer != null) {
      data['MFSFundTransfer'] = mFSFundTransfer!.toJson();
    }
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}


//Request Data Object Model
class MFSFundTransfer {
  MFSBeneficiary? mFSBeneficiary;
  Transaction? transaction;
  String? iD;
  String? mTBReferenecNo;
  String? senderID;
  String? senderPIN;
  String? fromAccount;
  String? transferAmount;
  String? entryDate;
  String? transferRemarks;
  int? mFSTypeId;
  int? logId;
  String? transferStatus;
  String? mFSReferenecNo;
  String? deviceId;
  String? senderMobileNo;
  String? receiverMobileNo;

  MFSFundTransfer(
      {this.mFSBeneficiary,
      this.transaction,
      this.iD,
      this.mTBReferenecNo,
      this.senderID,
      this.senderPIN,
      this.fromAccount,
      this.transferAmount,
      this.entryDate,
      this.transferRemarks,
      this.mFSTypeId,
      this.logId,
      this.transferStatus,
      this.mFSReferenecNo,
      this.deviceId,
      this.senderMobileNo,
      this.receiverMobileNo});

  MFSFundTransfer.fromJson(Map<String, dynamic> json) {
    mFSBeneficiary = json['MFSBeneficiary'] != null
        ? MFSBeneficiary.fromJson(json['MFSBeneficiary'])
        : null;
    transaction = json['Transaction'] != null
        ? Transaction.fromJson(json['Transaction'])
        : null;
    iD = json['ID'];
    mTBReferenecNo = json['MTBReferenecNo'];
    senderID = json['SenderID'];
    senderPIN = json['SenderPIN'];
    fromAccount = json['FromAccount'];
    transferAmount = json['TransferAmount'];
    entryDate = json['EntryDate'];
    transferRemarks = json['TransferRemarks'];
    mFSTypeId = json['MFSTypeId'];
    logId = json['LogId'];
    transferStatus = json['TransferStatus'];
    mFSReferenecNo = json['MFSReferenecNo'];
    deviceId = json['DeviceId'];
    senderMobileNo = json['SenderMobileNo'];
    receiverMobileNo = json['ReceiverMobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (mFSBeneficiary != null) {
      data['MFSBeneficiary'] = mFSBeneficiary!.toJson();
    }
    if (transaction != null) {
      data['Transaction'] = transaction!.toJson();
    }
    data['ID'] = iD;
    data['MTBReferenecNo'] = mTBReferenecNo;
    data['SenderID'] = senderID;
    data['SenderPIN'] = senderPIN;
    data['FromAccount'] = fromAccount;
    data['TransferAmount'] = transferAmount;
    data['EntryDate'] = entryDate;
    data['TransferRemarks'] = transferRemarks;
    data['MFSTypeId'] = mFSTypeId;
    data['LogId'] = logId;
    data['TransferStatus'] = transferStatus;
    data['MFSReferenecNo'] = mFSReferenecNo;
    data['DeviceId'] = deviceId;
    data['SenderMobileNo'] = senderMobileNo;
    data['ReceiverMobileNo'] = receiverMobileNo;
    return data;
  }
}

//Beneficiary Data Object Model
class MFSBeneficiary {
  String? benId;
  String? userId;
  String? benNickName;
  String? mFSAccount;
  String? mFSBenAccountName;
  String? mFSTypeId;
  String? mFSBenEmail;
  String? mFSBenNID;

  MFSBeneficiary(
      {this.benId,
      this.userId,
      this.benNickName,
      this.mFSAccount,
      this.mFSBenAccountName,
      this.mFSTypeId,
      this.mFSBenEmail,
      this.mFSBenNID});

  MFSBeneficiary.fromJson(Map<String, dynamic> json) {
    benId = json['BenId'];
    userId = json['UserId'];
    benNickName = json['BenNickName'];
    mFSAccount = json['MFSAccount'];
    mFSBenAccountName = json['MFSBenAccountName'];
    mFSTypeId = json['MFSTypeId'];
    mFSBenEmail = json['MFSBenEmail'];
    mFSBenNID = json['MFSBenNID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['BenId'] = benId;
    data['UserId'] = userId;
    data['BenNickName'] = benNickName;
    data['MFSAccount'] = mFSAccount;
    data['MFSBenAccountName'] = mFSBenAccountName;
    data['MFSTypeId'] = mFSTypeId;
    data['MFSBenEmail'] = mFSBenEmail;
    data['MFSBenNID'] = mFSBenNID;
    return data;
  }
}

//Transaction Data Object Model
class Transaction {
  int? transactionId;
  String? drAccountNo;
  String? crAccountNo;
  String? transactionType;
  String? amount;
  bool? isSuccessful;
  String? cBSTransactionCode;
  String? cBSResponse;
  String? transactionDate;
  int? logId;
  int? channelId;
  String? remark;

  Transaction(
      {this.transactionId,
      this.drAccountNo,
      this.crAccountNo,
      this.transactionType,
      this.amount,
      this.isSuccessful,
      this.cBSTransactionCode,
      this.cBSResponse,
      this.transactionDate,
      this.logId,
      this.channelId,
      this.remark});

  Transaction.fromJson(Map<String, dynamic> json) {
    transactionId = json['TransactionId'];
    drAccountNo = json['DrAccountNo'];
    crAccountNo = json['CrAccountNo'];
    transactionType = json['TransactionType'];
    amount = json['Amount'];
    isSuccessful = json['IsSuccessful'];
    cBSTransactionCode = json['CBSTransactionCode'];
    cBSResponse = json['CBSResponse'];
    transactionDate = json['TransactionDate'];
    logId = json['LogId'];
    channelId = json['ChannelId'];
    remark = json['Remark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['TransactionId'] = transactionId;
    data['DrAccountNo'] = drAccountNo;
    data['CrAccountNo'] = crAccountNo;
    data['TransactionType'] = transactionType;
    data['Amount'] = amount;
    data['IsSuccessful'] = isSuccessful;
    data['CBSTransactionCode'] = cBSTransactionCode;
    data['CBSResponse'] = cBSResponse;
    data['TransactionDate'] = transactionDate;
    data['LogId'] = logId;
    data['ChannelId'] = channelId;
    data['Remark'] = remark;
    return data;
  }
}
