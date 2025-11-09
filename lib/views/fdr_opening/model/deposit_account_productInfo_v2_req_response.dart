import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class DepositAccountProductInfoRequestModel{
  GlobalRequest? globalRequest;
  DepositProductInfoRequestData? data;

  DepositAccountProductInfoRequestModel({this.globalRequest, this.data});

  DepositAccountProductInfoRequestModel .fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? DepositProductInfoRequestData.fromJson(json['Data']) : null;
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


class DepositProductInfoRequestData {
  String? prodType;
  String? productCode;
  String? subProductCode;
  //new addition for fdr
  String? cbsType;
  String? amount;
  String? tenure;
  String? tenureType;

  DepositProductInfoRequestData({this.prodType, this.productCode, this.subProductCode, this.cbsType, this.amount, this.tenure, this.tenureType});

  DepositProductInfoRequestData.fromJson(Map<String, dynamic> json) {
    prodType = json['ProdType'];
    productCode = json['ProductCode'];
    subProductCode = json['SubProductCode'];
    cbsType = json['CbsType'];
    amount = json['Amount'];
    tenure = json['Tenure'];
    tenureType = json['SubProductCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProdType'] = prodType;
    data['ProductCode'] = productCode;
    data['SubProductCode'] = subProductCode;
    data['CbsType'] = cbsType;
    data['Amount'] = amount;
    data['Tenure'] = tenure;
    data['TenureType'] = tenureType;
    return data;
  }
}

//response Data

class DepositAccountProductInfoV2Response {
  GlobalResponse? globalResponse;
  DepositLinkAccountProductData? data;

  DepositAccountProductInfoV2Response({this.globalResponse, this.data});

  DepositAccountProductInfoV2Response.fromJson(Map<String, dynamic> json) {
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
  List<AccInfoList>? accountInfoList;
 // List<ProductInfoModel>? productInfoList;

  DepositLinkAccountProductData({this.accountInfoList});

  DepositLinkAccountProductData.fromJson(Map<String, dynamic> json) {

    if (json['AccInfoList'] != null) {
      accountInfoList = <AccInfoList>[];
      json['AccInfoList'].forEach((v) {
        accountInfoList!.add(AccInfoList.fromJson(v));
      });
    }
  
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (accountInfoList != null) {
      data['AccInfoList'] = accountInfoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }

}

class AccInfoList {
  String? amountVsTenor;
  String? interestRate;
  String? depositAmount;
  String? maturityAmount;

  AccInfoList(
      {this.amountVsTenor,
      this.interestRate,
      this.depositAmount,
      this.maturityAmount});

  AccInfoList.fromJson(Map<String, dynamic> json) {
    amountVsTenor = json['AmountVsTenor'];
    interestRate = json['InterestRate'];
    depositAmount = json['DepositAmount'];
    maturityAmount = json['MaturityAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = amountVsTenor;
    data['AccountName'] = interestRate;
    data['DepositAmount'] = depositAmount;
    data['MaturityAmount'] = maturityAmount;
    return data;
  }
}


