import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class InstituteReq {
  GlobalRequest? globalRequest;
  InstituteData? data;

  InstituteReq({this.globalRequest, this.data});

  InstituteReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? InstituteData.fromJson(json['Data']) : null;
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

class InstituteData {
  String? type;

  InstituteData({this.type});

  InstituteData.fromJson(Map<String, dynamic> json) {
    type = json['Type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Type'] = type;
    return data;
  }
}

class InstituteModel {
  GlobalResponse? globalResponse;
  List<InstituteInfo>? data;

  InstituteModel({this.globalResponse, this.data});

  InstituteModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <InstituteInfo>[];
      json['Data'].forEach((v) {
        data!.add(InstituteInfo.fromJson(v));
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

class InstituteInfo {
  String? id;
  String? instituteName;
  String? instituteCode;
  String? serviceType;
  String? image;
  String? inputFields;

  InstituteInfo(
      {this.id,
      this.instituteName,
      this.instituteCode,
      this.serviceType,
      this.image,
      this.inputFields});

  InstituteInfo.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    instituteName = json['InstituteName'];
    instituteCode = json['InstituteCode'];
    serviceType = json['ServiceType'];
    image = json['Image'];
    inputFields = json['InputFields'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['InstituteName'] = instituteName;
    data['InstituteCode'] = instituteCode;
    data['ServiceType'] = serviceType;
    data['Image'] = image;
    data['InputFields'] = inputFields;
    return data;
  }
}
