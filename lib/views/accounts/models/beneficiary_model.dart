/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class GetBeneficiaryReq {
  GetBeneficiaryReqData? data;
  GlobalRequest? globalRequest;
  String? serviceType;

  GetBeneficiaryReq({this.data, this.globalRequest, this.serviceType});

  GetBeneficiaryReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? GetBeneficiaryReqData.fromJson(json['Data']) : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class GetBeneficiaryReqData {
  BeneficiaryRequestModel? beneficiaryRequestModel;

  GetBeneficiaryReqData({this.beneficiaryRequestModel});

  GetBeneficiaryReqData.fromJson(Map<String, dynamic> json) {
    beneficiaryRequestModel = json['BeneficiaryRequestModel'] != null
        ? BeneficiaryRequestModel.fromJson(json['BeneficiaryRequestModel'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (beneficiaryRequestModel != null) {
      data['BeneficiaryRequestModel'] = beneficiaryRequestModel!.toJson();
    }
    return data;
  }
}

class BeneficiaryRequestModel {
  String? beneficiaryAccountName;
  String? beneficiaryAccountNickName;
  String? beneficiaryAccountNo;
  String? beneficiaryBankCode;
  String? beneficiaryBankId;
  String? beneficiaryBranchId;
  String? beneficiaryDistrictId;
  String? beneficiaryEmailAddress;
  String? beneficiaryFor;
  String? beneficiaryId;
  String? beneficiaryIdentificationNo;
  String? beneficiaryMobileNo;
  String? beneficiaryRoutingNo;
  String? beneficiaryServiceTypeId;
  String? beneficiaryStatus;
  String? beneficiaryType;

  BeneficiaryRequestModel(
      {this.beneficiaryAccountName,
      this.beneficiaryAccountNickName,
      this.beneficiaryAccountNo,
      this.beneficiaryBankCode,
      this.beneficiaryBankId,
      this.beneficiaryBranchId,
      this.beneficiaryDistrictId,
      this.beneficiaryEmailAddress,
      this.beneficiaryFor,
      this.beneficiaryId,
      this.beneficiaryIdentificationNo,
      this.beneficiaryMobileNo,
      this.beneficiaryRoutingNo,
      this.beneficiaryServiceTypeId,
      this.beneficiaryStatus,
      this.beneficiaryType});

  BeneficiaryRequestModel.fromJson(Map<String, dynamic> json) {
    beneficiaryAccountName = json['BeneficiaryAccountName'];
    beneficiaryAccountNickName = json['BeneficiaryAccountNickName'];
    beneficiaryAccountNo = json['BeneficiaryAccountNo'];
    beneficiaryBankCode = json['BeneficiaryBankCode'];
    beneficiaryBankId = json['BeneficiaryBankId'];
    beneficiaryBranchId = json['BeneficiaryBranchId'];
    beneficiaryDistrictId = json['BeneficiaryDistrictId'];
    beneficiaryEmailAddress = json['BeneficiaryEmailAddress'];
    beneficiaryFor = json['BeneficiaryFor'];
    beneficiaryId = json['BeneficiaryId'];
    beneficiaryIdentificationNo = json['BeneficiaryIdentificationNo'];
    beneficiaryMobileNo = json['BeneficiaryMobileNo'];
    beneficiaryRoutingNo = json['BeneficiaryRoutingNo'];
    beneficiaryServiceTypeId = json['BeneficiaryServiceTypeId'];
    beneficiaryStatus = json['BeneficiaryStatus'];
    beneficiaryType = json['BeneficiaryType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryAccountName'] = beneficiaryAccountName;
    data['BeneficiaryAccountNickName'] = beneficiaryAccountNickName;
    data['BeneficiaryAccountNo'] = beneficiaryAccountNo;
    data['BeneficiaryBankCode'] = beneficiaryBankCode;
    data['BeneficiaryBankId'] = beneficiaryBankId;
    data['BeneficiaryBranchId'] = beneficiaryBranchId;
    data['BeneficiaryDistrictId'] = beneficiaryDistrictId;
    data['BeneficiaryEmailAddress'] = beneficiaryEmailAddress;
    data['BeneficiaryFor'] = beneficiaryFor;
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficiaryIdentificationNo'] = beneficiaryIdentificationNo;
    data['BeneficiaryMobileNo'] = beneficiaryMobileNo;
    data['BeneficiaryRoutingNo'] = beneficiaryRoutingNo;
    data['BeneficiaryServiceTypeId'] = beneficiaryServiceTypeId;
    data['BeneficiaryStatus'] = beneficiaryStatus;
    data['BeneficiaryType'] = beneficiaryType;
    return data;
  }
}


// Respose

class GetBeneficiaryResp {
  GlobalResponse? globalResponse;
  List<GetBeneficiaryRespData>? data;

  GetBeneficiaryResp({this.globalResponse, this.data});

  GetBeneficiaryResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? new GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <GetBeneficiaryRespData>[];
      json['Data'].forEach((v) {
        data!.add(new GetBeneficiaryRespData.fromJson(v));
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

class GetBeneficiaryRespData {
  int? beneficiaryId;
  int? userId;
  String? beneficiaryName;
  String? beneficiaryAccountNo;
  int? districtId;
  String? districtName;
  int? bankId;
  String? bankName;
  int? branchId;
  String? branchName;
  String? routingNo;
  String? mobileNo;
  String? emailAddress;
  String? accountTypeId;
  String? checksum;
  String? beneficiaryStatus;
  String? nickName;
  String? isDeleted;
  String? bankCode;
  String? beneficiaryType;
  String? isChequeBookEnable;
  String? bankImage;
  int? oTPId;
  String? purpose;

  GetBeneficiaryRespData(
      {this.beneficiaryId,
      this.userId,
      this.beneficiaryName,
      this.beneficiaryAccountNo,
      this.districtId,
      this.districtName,
      this.bankId,
      this.bankName,
      this.branchId,
      this.branchName,
      this.routingNo,
      this.mobileNo,
      this.emailAddress,
      this.accountTypeId,
      this.checksum,
      this.beneficiaryStatus,
      this.nickName,
      this.isDeleted,
      this.bankCode,
      this.beneficiaryType,
      this.isChequeBookEnable,
      this.bankImage,
      this.oTPId,
      this.purpose});

  GetBeneficiaryRespData.fromJson(Map<String, dynamic> json) {
    beneficiaryId = json['BeneficiaryId'];
    userId = json['UserId'];
    beneficiaryName = json['BeneficiaryName'];
    beneficiaryAccountNo = json['BeneficiaryAccountNo'];
    districtId = json['DistrictId'];
    districtName = json['DistrictName'];
    bankId = json['BankId'];
    bankName = json['BankName'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    routingNo = json['RoutingNo'];
    mobileNo = json['MobileNo'];
    emailAddress = json['EmailAddress'];
    accountTypeId = json['AccountTypeId'];
    checksum = json['checksum'];
    beneficiaryStatus = json['BeneficiaryStatus'];
    nickName = json['NickName'];
    isDeleted = json['IsDeleted'];
    bankCode = json['BankCode'];
    beneficiaryType = json['BeneficiaryType'];
    isChequeBookEnable = json['IsChequeBookEnable'];
    bankImage = json['BankImage'];
    oTPId = json['OTPId'];
    purpose = json['Purpose'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryId'] = beneficiaryId;
    data['UserId'] = userId;
    data['BeneficiaryName'] = beneficiaryName;
    data['BeneficiaryAccountNo'] = beneficiaryAccountNo;
    data['DistrictId'] = districtId;
    data['DistrictName'] = districtName;
    data['BankId'] = bankId;
    data['BankName'] = bankName;
    data['BranchId'] = branchId;
    data['BranchName'] = branchName;
    data['RoutingNo'] = routingNo;
    data['MobileNo'] = mobileNo;
    data['EmailAddress'] = emailAddress;
    data['AccountTypeId'] = accountTypeId;
    data['checksum'] = checksum;
    data['BeneficiaryStatus'] = beneficiaryStatus;
    data['NickName'] = nickName;
    data['IsDeleted'] = isDeleted;
    data['BankCode'] = bankCode;
    data['BeneficiaryType'] = beneficiaryType;
    data['IsChequeBookEnable'] = isChequeBookEnable;
    data['BankImage'] = bankImage;
    data['OTPId'] = oTPId;
    data['Purpose'] = purpose;
    return data;
  }
}
