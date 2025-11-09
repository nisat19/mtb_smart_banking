import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class GlobalRequestInnerModel{
  GlobalRequest? globalRequest;

  GlobalRequestInnerModel({this.globalRequest});

  GlobalRequestInnerModel.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}


class GetMfsListResponse{

  GlobalResponse? globalResponse;

  List<MFSData>? data;

  GetMfsListResponse({this.globalResponse, this.data});

  GetMfsListResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <MFSData>[];
      json['Data'].forEach((v) {
        data!.add(MFSData.fromJson(v));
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
/*
"Id": 1,
            "Name": "Nagad",
            "Image": "",
            "ServiceType": "NAGAD",
            "Purpose": "",
            "MsisdnLength": 11

*/

class MFSData {
  int? idValue;
  String? name;
  String? image;
  String? serviceType;
  String? purpose;
  int? msisdnLength;
  MFSData(
    {
    this.idValue,
    this.name,
    this.image, 
    this.serviceType, 
    this.purpose,
    this.msisdnLength
    });

  MFSData.fromJson(Map<String, dynamic> json) {
    idValue = json['Id'];
    name = json['Name'];
    image = json['Image'];
    serviceType = json['ServiceType'];
    purpose = json['Purpose'];
    msisdnLength = json['MsisdnLength'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = idValue;
    data['Name'] = name;
    data['Image'] = image;
    data['ServiceType'] = serviceType;
    data['Purpose'] = purpose;
    data['MsisdnLength'] = msisdnLength;
    return data;
  }
}

