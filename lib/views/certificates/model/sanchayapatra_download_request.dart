import 'package:mtb_smart_banking/views/model/global_request.dart';

class SanchayapatraDownloadRequest {
  GlobalRequest? globalRequest;
  SanchayapatraSourceData? data;

  SanchayapatraDownloadRequest({this.globalRequest, this.data});

  SanchayapatraDownloadRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? SanchayapatraSourceData.fromJson(json['Data']) : null;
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

class SanchayapatraSourceData {
  String? downloadType;
  String? documentId;

  SanchayapatraSourceData({this.downloadType, this.documentId});

  SanchayapatraSourceData.fromJson(Map<String, dynamic> json) {
    downloadType = json['DownloadType'];
    documentId = json['DocumentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DownloadType'] = downloadType;
    data['DocumentId'] = documentId;
    return data;
  }
}