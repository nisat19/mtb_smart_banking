import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UploadDocumentReq {
  GlobalRequest? globalRequest;
  UploadDocumentData? data;

  UploadDocumentReq({this.globalRequest, this.data});

  UploadDocumentReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? UploadDocumentData.fromJson(json['Data']) : null;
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

class UploadDocumentData {
  String? nid;
  String? dob;
  String? stepperId;
  List<Document>? document;

  UploadDocumentData(
      {this.nid, this.dob, this.stepperId, this.document});

  UploadDocumentData.fromJson(Map<String, dynamic> json) {
    nid = json['Nid'];
    dob = json['Dob'];
    stepperId = json['StepperId'];
    if (json['Document'] != null) {
      document = <Document>[];
      json['Document'].forEach((v) {
        document!.add(Document.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['Dob'] = dob;
    data['StepperId'] = stepperId;
    if (document != null) {
      data['Document'] = document!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UploadDocumentRes {
  GlobalResponse? globalResponse;
  PersonDetailsModel? data;
  RespUploadInfo? info;

  UploadDocumentRes({this.globalResponse, this.data, this.info});

  UploadDocumentRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data =
        json['Data'] != null ? PersonDetailsModel.fromJson(json['Data']) : null;
    info =
        json['Info'] != null ? RespUploadInfo.fromJson(json['Info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (info != null) {
      data['Info'] = info!.toJson();
    }
    return data;
  }
}

