import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AddressResponse {
  GlobalResponse? globalResponse;
  List<ResponseData>? data;

  AddressResponse({this.globalResponse, this.data});

  AddressResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <ResponseData>[];
      json['Data'].forEach((v) {
        data!.add(ResponseData.fromJson(v));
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

class ResponseData {
  String name;
  int code;

  ResponseData({required this.name, required this.code});

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
        name: json['Name'],
        code: json['Code'].isEmpty ? 0 : int.parse(json['Code']));
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Name'] = name;
    data['Code'] = code;
    return data;
  }
}

// Branch
class BranchListModel {
  GlobalResponse? globalResponse;
  List<BranchData>? data;

  BranchListModel({this.globalResponse, this.data});

  BranchListModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <BranchData>[];
      json['Data'].forEach((v) {
        data!.add(BranchData.fromJson(v));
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

class BranchData {
  String? zoneCode;
  String? branchCode;
  String? branchName;
  String? bankAddress;
  String? country;
  String? status;
  String? routingNo;
  String? latitude;
  String? longitude;

  BranchData(
      {this.zoneCode,
      this.branchCode,
      this.branchName,
      this.bankAddress,
      this.country,
      this.status,
      this.routingNo,
      this.latitude,
      this.longitude});

  BranchData.fromJson(Map<String, dynamic> json) {
    zoneCode = json['zoneCode'];
    branchCode = json['branchCode'];
    branchName = json['branchName'];
    bankAddress = json['bankAddress'];
    country = json['country'];
    status = json['status'];
    routingNo = json['routingNo'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zoneCode'] = zoneCode;
    data['branchCode'] = branchCode;
    data['branchName'] = branchName;
    data['bankAddress'] = bankAddress;
    data['country'] = country;
    data['status'] = status;
    data['routingNo'] = routingNo;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

// Purpose
class PurposeListModel {
  GlobalResponse? globalResponse;
  List<PurposeData>? data;

  PurposeListModel({this.globalResponse, this.data});

  PurposeListModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <PurposeData>[];
      json['Data'].forEach((v) {
        data!.add(PurposeData.fromJson(v));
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

class PurposeData {
  String? purposeID;
  String? purposeCode;
  String? purposeName;
  String? cbsCode;
  String? icbsCode;
  String? status;

  PurposeData(
      {this.purposeID,
      this.purposeCode,
      this.purposeName,
      this.cbsCode,
      this.icbsCode,
      this.status});

  PurposeData.fromJson(Map<String, dynamic> json) {
    purposeID = json['purposeID'];
    purposeCode = json['purposeCode'];
    purposeName = json['purposeName'];
    cbsCode = json['cbsCode'];
    icbsCode = json['icbsCode'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['purposeID'] = purposeID;
    data['purposeCode'] = purposeCode;
    data['purposeName'] = purposeName;
    data['cbsCode'] = cbsCode;
    data['icbsCode'] = icbsCode;
    data['status'] = status;
    return data;
  }
}

// Relation
class RelationListModel {
  GlobalResponse? globalResponse;
  List<RelationData>? data;

  RelationListModel({this.globalResponse, this.data});

  RelationListModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <RelationData>[];
      json['Data'].forEach((v) {
        data!.add(RelationData.fromJson(v));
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

class RelationData {
  String? relationID;
  String? relationCode;
  String? relationName;
  String? cbsCode;
  String? icbsCode;
  String? status;

  RelationData(
      {this.relationID,
      this.relationCode,
      this.relationName,
      this.cbsCode,
      this.icbsCode,
      this.status});

  RelationData.fromJson(Map<String, dynamic> json) {
    relationID = json['relationID'];
    relationCode = json['relationCode'];
    relationName = json['relationName'];
    cbsCode = json['cbsCode'];
    icbsCode = json['icbsCode'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['relationID'] = relationID;
    data['relationCode'] = relationCode;
    data['relationName'] = relationName;
    data['cbsCode'] = cbsCode;
    data['icbsCode'] = icbsCode;
    data['status'] = status;
    return data;
  }
}
