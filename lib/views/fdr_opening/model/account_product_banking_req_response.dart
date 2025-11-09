import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AccountProductBankingRequestModel{
  GlobalRequest? globalRequest;
  LoadAccountProductBankingRequestData? data;

  AccountProductBankingRequestModel({this.globalRequest, this.data});

  AccountProductBankingRequestModel .fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? LoadAccountProductBankingRequestData.fromJson(json['Data']) : null;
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

class LoadAccountProductBankingRequestData {
  String? prodType;
  LoadAccountProductBankingRequestData({this.prodType});

  LoadAccountProductBankingRequestData.fromJson(Map<String, dynamic> json) {
    prodType = json['ProdType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProdType'] = prodType;
    return data;
  }
}

//Response data

class AccountProductBankingReqponseModel {
  GlobalResponse? globalResponse;
  List<LoadAccountProductBankingResponseData>? data;

  AccountProductBankingReqponseModel({this.globalResponse, this.data});

  AccountProductBankingReqponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <LoadAccountProductBankingResponseData>[];
      json['Data'].forEach((v) {
        data!.add(LoadAccountProductBankingResponseData.fromJson(v));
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

class LoadAccountProductBankingResponseData {
  String? prodType;
  String? cbsType;
  String? cbsTypeName;

  LoadAccountProductBankingResponseData({ this.prodType,  this.cbsType, this.cbsTypeName});

  factory LoadAccountProductBankingResponseData.fromJson(Map<String, dynamic> json) {
    return LoadAccountProductBankingResponseData(
        prodType: json['ProdType'],
        cbsType: json['CbsType'],
        cbsTypeName: json['CbsTypeName']);
        
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProdType'] = prodType;
    data['CbsType'] = cbsType;
    data['CbsTypeName'] = cbsType;
    return data;
  }
}