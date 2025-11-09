
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class DepositLinkAccountRequestModel{
  GlobalRequest? globalRequest;
  DepositLinkAccountRequestData? data;

  DepositLinkAccountRequestModel({this.globalRequest, this.data});

  DepositLinkAccountRequestModel .fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? DepositLinkAccountRequestData.fromJson(json['Data']) : null;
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


class DepositLinkAccountRequestData {
  String? prodType;
  String? cbsType;
  DepositLinkAccountRequestData({this.prodType, this.cbsType});

  DepositLinkAccountRequestData.fromJson(Map<String, dynamic> json) {
    prodType = json['ProdType'];
    cbsType = json['CbsType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProdType'] = prodType;
    data['CbsType'] = cbsType;
    return data;
  }
}



class DepositLinkAccountResponseModel {
  GlobalResponse? globalResponse;
  DepositLinkAccountProductData? data;

  DepositLinkAccountResponseModel({this.globalResponse, this.data});

  DepositLinkAccountResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? DepositLinkAccountProductData.fromJson(json['Data']) : null;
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

class DepositLinkAccountProductData {
  List<AccountInfoModel>? accountInfoList;
  List<ProductInfoModel>? productInfoList;

  DepositLinkAccountProductData({this.accountInfoList, this.productInfoList});

  DepositLinkAccountProductData.fromJson(Map<String, dynamic> json) {

    if (json['AccountList'] != null) {
      accountInfoList = <AccountInfoModel>[];
      json['AccountList'].forEach((v) {
        accountInfoList!.add(AccountInfoModel.fromJson(v));
      });
    }
    if (json['ProductList'] != null) {
      productInfoList = <ProductInfoModel>[];
      json['ProductList'].forEach((v) {
        productInfoList!.add(ProductInfoModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (accountInfoList != null) {
      data['AccountList'] = accountInfoList!.map((v) => v.toJson()).toList();
    }
     if (productInfoList != null) {
      data['ProductList'] = productInfoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }

}

class AccountInfoModel {
  String? accountNo;
  String? accountName;
  String? balance;
  String? accountProductName;
  String? eligibleFor;
  String? isKYC;
  String? accountType;
  String? accountSubType;
  String? accountStatus;
  bool? isNomineeEnabled;

  AccountInfoModel(
      {this.accountNo,
      this.accountName,
      this.balance,
      this.accountProductName,
      this.eligibleFor,
      this.isKYC,
      this.accountType,
      this.accountSubType,
      this.accountStatus,
      this.isNomineeEnabled});

  AccountInfoModel.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    accountName = json['AccountName'];
    balance = json['Balance'];
    accountProductName = json['AccountProductName'];
    eligibleFor = json['EligibleFor'];
    isKYC = json['IsKYC'];
    accountType = json['AccountType'];
    accountSubType = json['AccountSubType'];
    accountStatus = json['AccountStatus'];
    isNomineeEnabled = json['IsNomineeEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['AccountName'] = accountName;
    data['Balance'] = balance;
    data['AccountProductName'] = accountProductName;
    data['EligibleFor'] = eligibleFor;
    data['IsKYC'] = isKYC;
    data['AccountType'] = accountType;
    data['AccountSubType'] = accountSubType;
    data['AccountStatus'] = accountStatus;
    data['IsNomineeEnabled'] = isNomineeEnabled;
    return data;
  }
}

class ProductInfoModel {
  String? productCode;
  String? productSubCode;
  String? productName;
  String? eligibleFor;
  //new for fdr
  String? minDepositAmount;
  String? maxDepositAmount;
  String? tenureType;
  List<AmountVsTenureModel>? amountVsTenureList;

  ProductInfoModel(
      {this.productCode,
      this.productSubCode,
      this.productName,
      this.eligibleFor, this.minDepositAmount, this.maxDepositAmount, this.tenureType, this.amountVsTenureList});

  ProductInfoModel.fromJson(Map<String, dynamic> json) {
    productCode = json['ProductCode'];
    productSubCode = json['ProductSubCode'];
    productName = json['ProductName'];
    eligibleFor = json['EligibleFor'];
    //new for fdr
    minDepositAmount = json['MinDepositAmount'];
    maxDepositAmount = json['MaxDepositAmount'];
    tenureType = json['TenureType'];

     if (json['AmountVsTenure'] != null) {
      amountVsTenureList = <AmountVsTenureModel>[];
      json['AmountVsTenure'].forEach((v) {
        amountVsTenureList!.add(AmountVsTenureModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProductCode'] = productCode;
    data['ProductSubCode'] = productSubCode;
    data['ProductName'] = productName;
    data['EligibleFor'] = eligibleFor;
    //new for fdr
    data['MinDepositAmount'] = minDepositAmount;
    data['MaxDepositAmount'] = maxDepositAmount;
    data['TenureType'] = tenureType;
    if (amountVsTenureList != null) {
      data['AmountVsTenure'] = amountVsTenureList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}



class AmountVsTenureModel {
  String? amount;
  String? tenure;
  String? interestRate;
  String? depositAmount;
  String? maturityAmount;
  String? tenureDescription;
  

  AmountVsTenureModel(
      {this.amount,
      this.tenure,
      this.interestRate,
      this.depositAmount, this.maturityAmount, this.tenureDescription});

  AmountVsTenureModel.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    tenure = json['Tenure'];
    interestRate = json['InterestRate'];
    depositAmount = json['DepositAmount'];
    maturityAmount = json['MaturityAmount'];
    tenureDescription = json['TenureDescription'];
   
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Amount'] = amount;
    data['Tenure'] = tenure;
    data['InterestRate'] = interestRate;
    data['DepositAmount'] = depositAmount;
    data['MaturityAmount'] = maturityAmount;
    data['TenureDescription'] = tenureDescription;
    return data;
  }
}