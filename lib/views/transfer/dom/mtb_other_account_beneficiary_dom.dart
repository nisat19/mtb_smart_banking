/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class MTBOtherAccountBeneficiaryResponseDOM {
  List<MTBOtherAccountBeneficiaryResponseData>? data;
  late GlobalResponse globalResponse;

  MTBOtherAccountBeneficiaryResponseDOM(
      {this.data, required this.globalResponse});

  MTBOtherAccountBeneficiaryResponseDOM.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <MTBOtherAccountBeneficiaryResponseData>[];
      json['Data'].forEach((v) {
        data!.add(MTBOtherAccountBeneficiaryResponseData.fromJson(v));
      });
    } else {
      data = json['Data'];
    }
    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['GlobalResponse'] = globalResponse!.toJson();
      return data;
  }
}

class MTBOtherAccountBeneficiaryResponseData {
  String? checksum;
  int? districtId;
  int? branchId;
  int? beneficiaryId;
  String? beneficiaryName;
  String? isDeleted;
  int? bankId;
  String? mobileNo;
  String? beneficiaryStatus;
  String? beneficiaryType;
  String? beneficiaryAccountNo;
  String? bankCode;
  String? routingNo;
  String? branchName;
  int? userId;
  String? districtName;
  String? emailAddress;
  String? accountTypeId;
  String? isChequeBookEnable;
  String? bankName;
  String? nickName;
  String? bankImage;
  String? purpose;
  int? otpId;
  String? beneficiaryImage; 

  MTBOtherAccountBeneficiaryResponseData(
      {this.checksum,
      this.districtId,
      this.branchId,
      this.beneficiaryId,
      this.beneficiaryName,
      this.isDeleted,
      this.bankId,
      this.mobileNo,
      this.beneficiaryStatus,
      this.beneficiaryType,
      this.beneficiaryAccountNo,
      this.bankCode,
      this.routingNo,
      this.branchName,
      this.userId,
      this.districtName,
      this.emailAddress,
      this.accountTypeId,
      this.isChequeBookEnable,
      this.bankName,
      this.nickName,
      this.bankImage,
      this.purpose,
      this.otpId,
      this.beneficiaryImage});

  MTBOtherAccountBeneficiaryResponseData.fromJson(Map<String, dynamic> json) {
    checksum = json['checksum'];
    districtId = json['DistrictId'];
    branchId = json['BranchId'];
    beneficiaryId = json['BeneficiaryId'];
    beneficiaryName = json['BeneficiaryName'];
    isDeleted = json['IsDeleted'];
    bankId = json['BankId'];
    mobileNo = json['MobileNo'];
    beneficiaryStatus = json['BeneficiaryStatus'];
    beneficiaryType = json['BeneficiaryType'];
    beneficiaryAccountNo = json['BeneficiaryAccountNo'];
    bankCode = json['BankCode'];
    routingNo = json['RoutingNo'];
    branchName = json['BranchName'];
    userId = json['UserId'];
    districtName = json['DistrictName'];
    emailAddress = json['EmailAddress'];
    accountTypeId = json['AccountTypeId'];
    isChequeBookEnable = json['IsChequeBookEnable'];
    bankName = json['BankName'];
    nickName = json['NickName'];
    bankImage = json['BankImage'];
    purpose = json['Purpose'];
    otpId = json['OTPId'];
    beneficiaryImage = json['BeneficiaryImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['checksum'] = checksum;
    data['DistrictId'] = districtId;
    data['BranchId'] = branchId;
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficiaryName'] = beneficiaryName;
    data['IsDeleted'] = isDeleted;
    data['BankId'] = bankId;
    data['MobileNo'] = mobileNo;
    data['BeneficiaryStatus'] = beneficiaryStatus;
    data['BeneficiaryType'] = beneficiaryType;
    data['BeneficiaryAccountNo'] = beneficiaryAccountNo;
    data['BankCode'] = bankCode;
    data['RoutingNo'] = routingNo;
    data['BranchName'] = branchName;
    data['UserId'] = userId;
    data['DistrictName'] = districtName;
    data['EmailAddress'] = emailAddress;
    data['AccountTypeId'] = accountTypeId;
    data['IsChequeBookEnable'] = isChequeBookEnable;
    data['BankName'] = bankName;
    data['NickName'] = nickName;
    data['BankImage'] = bankImage;
    data['Purpose'] = purpose;
    data['OTPId'] = otpId;
    data['BeneficiaryImage'] = beneficiaryImage;
    return data;
  }
}

//Request DOM
class MTBOtherAccountBeneficiaryRequestDOM {
  GlobalRequest? globalRequest;
  MTBOtherAccountBeneficiaryRequestData? data;
  String? serviceType;

  MTBOtherAccountBeneficiaryRequestDOM(
      {this.globalRequest, this.data, this.serviceType});

  MTBOtherAccountBeneficiaryRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? MTBOtherAccountBeneficiaryRequestData.fromJson(json['Data'])
        : null;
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

class MTBOtherAccountBeneficiaryRequestData {
  BeneficiaryRequestModel? beneficiaryRequestModel;

  MTBOtherAccountBeneficiaryRequestData({this.beneficiaryRequestModel});

  MTBOtherAccountBeneficiaryRequestData.fromJson(Map<String, dynamic> json) {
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
  String? beneficiaryFor;

  BeneficiaryRequestModel({this.beneficiaryFor});

  BeneficiaryRequestModel.fromJson(Map<String, dynamic> json) {
    beneficiaryFor = json['BeneficiaryFor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryFor'] = beneficiaryFor;
    return data;
  }
}
