import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CustomerAndNomineeInfoRequestModel{
  GlobalRequest? globalRequest;
  CustomerAndNomineeInfoData? data;

  CustomerAndNomineeInfoRequestModel({this.globalRequest, this.data});

  CustomerAndNomineeInfoRequestModel .fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? CustomerAndNomineeInfoData.fromJson(json['Data']) : null;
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


class CustomerAndNomineeInfoData {
  String? accountNo;

  CustomerAndNomineeInfoData({this.accountNo});

  CustomerAndNomineeInfoData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    return data;
  }
}

//Response

class CustomerAndNomineeInfoResponseModel {
  GlobalResponse? globalResponse;
  CustomerAndNomineeInformationData? data;

  CustomerAndNomineeInfoResponseModel({this.globalResponse, this.data});

  CustomerAndNomineeInfoResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? CustomerAndNomineeInformationData.fromJson(json['Data']) : null;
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

class CustomerAndNomineeInformationData {

  CustomerInfoModel? customerData;

  List<NomineeInfoModel>? nomineeInfoList;

  CustomerAndNomineeInformationData({this.customerData, this.nomineeInfoList});

  CustomerAndNomineeInformationData.fromJson(Map<String, dynamic> json) {

    customerData = json['CustomerInfo'] != null ? CustomerInfoModel.fromJson(json['CustomerInfo']) : null;

    if (json['NomineeInfoList'] != null) {
      nomineeInfoList = <NomineeInfoModel>[];
      json['NomineeInfoList'].forEach((v) {
        nomineeInfoList!.add(NomineeInfoModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (customerData != null) {
      data['CustomerInfo'] = customerData!.toJson();
    }
     if (nomineeInfoList != null) {
      data['NomineeInfoList'] = nomineeInfoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }

}

class CustomerInfoModel {
  String? productNameStr;
  String? accNameStr;
  String? phoneStr;
  String? branchCodeStr;
  String? branchNameStr;

  CustomerInfoModel(
      {this.productNameStr,
      this.accNameStr,
      this.phoneStr,
      this.branchCodeStr,
      this.branchNameStr});

  CustomerInfoModel.fromJson(Map<String, dynamic> json) {
    productNameStr = json['productName'];
    accNameStr = json['accName'];
    phoneStr = json['phone'];
    branchCodeStr = json['branchCode'];
    branchNameStr = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productName'] = productNameStr;
    data['accName'] = accNameStr;
    data['phone'] = phoneStr;
    data['branchCode'] = branchCodeStr;
    data['branchName'] = branchNameStr;
    return data;
  }
}

class NomineeInfoModel {
  String? nomNameStr;
  String? nomRelnTextStr;
  String? npctgStr;
  String? nomShortCIF;
  String? nomNumber;
  String? nomCIFType;

  NomineeInfoModel(
      {this.nomNameStr,
      this.nomRelnTextStr,
      this.npctgStr,
      this.nomShortCIF,
      this.nomNumber,
      this.nomCIFType});

  NomineeInfoModel.fromJson(Map<String, dynamic> json) {
    nomNameStr = json['nomName'];
    nomRelnTextStr = json['nomRelnText'];
    npctgStr = json['npctg'];
    nomShortCIF = json['nomShortCIF'];
    nomNumber = json['nomNumber'];
    nomCIFType = json['nomCIFType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nomName'] = nomNameStr;
    data['nomRelnText'] = nomRelnTextStr;
    data['npctg'] = npctgStr;
    data['nomShortCIF'] = nomShortCIF;
    data['nomNumber'] = nomNumber;
    data['npcnomCIFTypetg'] = nomCIFType;
    return data;
  }

  toList() {}
}