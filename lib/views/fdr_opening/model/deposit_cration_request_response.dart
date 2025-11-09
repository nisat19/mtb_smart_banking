import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class DepositCreationRequestModel {
  GlobalRequest? globalRequest;
  CreateAccountRequestData? data;

  DepositCreationRequestModel({this.globalRequest, this.data});

  DepositCreationRequestModel.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CreateAccountRequestData.fromJson(json['Data'])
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

class CreateAccountRequestData {
  CreateAccountProductModel? createAccountProductData;
  OTPServiceVerification? oTPServiceVerification;
  CreateAccountRequestData(
      {this.createAccountProductData, this.oTPServiceVerification});

  CreateAccountRequestData.fromJson(Map<String, dynamic> json) {
    createAccountProductData = json['CreateAccountProductModel'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CreateAccountProductModel'] = createAccountProductData;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class CreateAccountProductModel {
  String? sourceAccountNo;
  String? accountProductType;
  String? amount;
  String? tenure;
  String? interestRate;
  String? maturityAmount;
  String? productCode;
  String? subProductCode;
  String? tenureType;
  String? paymentMethod;
  String? transferAccount;
  List<AccountNomineeInfoModel>? accNomineeInfoList;

  CreateAccountProductModel(
      {required this.sourceAccountNo,
      required this.accountProductType,
      required this.amount,
      required this.tenure,
      required this.interestRate,
      required this.maturityAmount,
      required this.productCode,
      required this.subProductCode,
      this.tenureType,
      this.paymentMethod,
      this.transferAccount,
      this.accNomineeInfoList});

  CreateAccountProductModel.fromJson(Map<String, dynamic> json) {
    sourceAccountNo = json['SourceAccountNo'];
    accountProductType = json['AccountProductType'];
    amount = json['Amount'];
    tenure = json['Tenure'];
    interestRate = json['InterestRate'];
    maturityAmount = json['MaturityAmount'];
    productCode = json['ProductCode'];
    subProductCode = json['SubProductCode'];
    tenureType = json['TenureType'];
    paymentMethod = json['PaymentMethod'];
    transferAccount = json['TransferAccount'];
    if (json['AccountNominee'] != null) {
      accNomineeInfoList = <AccountNomineeInfoModel>[];
      json['AccountNominee'].forEach((v) {
        accNomineeInfoList!.add(AccountNomineeInfoModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SourceAccountNo'] = sourceAccountNo;
    data['AccountProductType'] = accountProductType;
    data['Amount'] = amount;
    data['Tenure'] = tenure;
    data['InterestRate'] = interestRate;
    data['MaturityAmount'] = maturityAmount;
    data['ProductCode'] = productCode;
    data['SubProductCode'] = subProductCode;
    data['TenureType'] = tenureType;
    data['PaymentMethod'] = paymentMethod;
    data['TransferAccount'] = transferAccount;

    if (accNomineeInfoList != null) {
      data['AccountNominee'] =
          accNomineeInfoList!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class AccountNomineeInfoModel {
  String? customerCIF;
  String? nomineeId;
  String? nomineePercentage;
  String? nomineeRelation;
  String? nomineeType;

  AccountNomineeInfoModel({
    this.customerCIF,
    this.nomineeId,
    this.nomineePercentage,
    this.nomineeRelation,
    this.nomineeType,
  });

  AccountNomineeInfoModel.fromJson(Map<String, dynamic> json) {
    customerCIF = json['CustomerCIF'];
    nomineeId = json['NomineeId'];
    nomineePercentage = json['NomineePercentage'];
    nomineeRelation = json['NomineeRelation'];
    nomineeType = json['NomineeType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CustomerCIF'] = customerCIF;
    data['NomineeId'] = nomineeId;
    data['NomineePercentage'] = nomineePercentage;
    data['NomineeRelation'] = nomineeRelation;
    data['NomineeType'] = nomineeType;

    return data;
  }

  toList() {}
}

//response of account product creation

class CreateAccountProductResponseModel {
  GlobalResponse? globalResponse;
  CreateAccountResponseData? data;

  CreateAccountProductResponseModel({this.globalResponse, this.data});

  CreateAccountProductResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? CreateAccountResponseData.fromJson(json['Data'])
        : null;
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

class CreateAccountResponseData {
  String? accountNumber;
  String? customerNumber;
  CreateAccountResponseData({this.accountNumber, this.customerNumber});

  CreateAccountResponseData.fromJson(Map<String, dynamic> json) {
    accountNumber = json['accNum'];
    customerNumber = json['rcptData'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accNum'] = accountNumber;
    data['rcptData'] = customerNumber;
    return data;
  }
}

/*
"TenureType": "D",
"PaymentMethod": "R", //T = Transfer, R = Renewal
"TransferAccount": "1311000758695", //mandatory if Renewal
            "AccountNominee": [
                {
                    "CustomerCIF": "1324464",
                    "NomineeId": "4631324",
                    "NomineePercentage": "100",
                    "NomineeRelation": "Son",
                     "NomineeType": "E"
                }
            ]

*/

class FdrCreationInfo {
  /*AccountInfoModel, String,
                String, int, AccInfoList, ProductInfoModel*/
  String depositCreationTypeStr;
  AccountInfoModel accountInfoModel;
  String totalDepositOpeningAmount;
  String depositBankingTypeStr;
  int depositTenor;
  AccInfoList accInfoListObj;
  ProductInfoModel productInfoModelObj;
  //last 4 parameters for FDR only
  String? fdrInterestRate;
  String? fdrMaturityAmount;
  String? tenureType;
  String? paymentMethod;
  String? transferAccount;
  List<AccountNomineeInfoModel>? accNomineeInfoList;

  FdrCreationInfo(
      {required this.depositCreationTypeStr,
      required this.accountInfoModel,
      required this.totalDepositOpeningAmount,
      required this.depositBankingTypeStr,
      required this.depositTenor,
      required this.accInfoListObj,
      required this.productInfoModelObj,
      this.fdrInterestRate,
      this.fdrMaturityAmount,
      this.tenureType,
      this.paymentMethod,
      this.transferAccount,
      this.accNomineeInfoList});
}
