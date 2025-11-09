/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class LoanRequestDOM {
  GlobalRequest? globalRequest;
  LoanRequestData? data;

  LoanRequestDOM({this.globalRequest, this.data});

  LoanRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? LoanRequestData.fromJson(json['Data']) : null;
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

class LoanRequestData {
  String? productType;
  String? loanAmount;
  int? noOfInstallment;
  int? tenure;
  String? installmentAmount;
  String? fundingAccounts;
  String? linkedAccount;

  String? emi;
  String? interestRate;
  String? totalPay;
  OTPServiceVerification? otpServiceVerification;

  LoanRequestData(
      {this.productType,
      this.loanAmount,
      this.noOfInstallment,
      this.tenure,
      this.installmentAmount,
      this.fundingAccounts,
      this.linkedAccount,
      this.emi,
      this.interestRate,
      this.totalPay,
      this.otpServiceVerification});

  LoanRequestData.fromJson(Map<String, dynamic> json) {
    productType = json['ProductType'];
    loanAmount = json['LoanAmount'];
    noOfInstallment = json['NoOfInstallment'];
    tenure = json['Tenure'];
    installmentAmount = json['InstallmentAmount'];
    fundingAccounts = json['FundingAccounts'];
    linkedAccount = json['LinkedAccount'];
    otpServiceVerification = json["OTPServiceVerification"] == null
        ? null
        : OTPServiceVerification.fromJson(json["OTPServiceVerification"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProductType'] = productType;
    data['LoanAmount'] = loanAmount;
    data['NoOfInstallment'] = noOfInstallment;
    data['Tenure'] = tenure;
    data['InstallmentAmount'] = installmentAmount;
    data['FundingAccounts'] = fundingAccounts;
    data['LinkedAccount'] = linkedAccount;
    data['OTPServiceVerification'] = otpServiceVerification?.toJson();
    return data;
  }
}
