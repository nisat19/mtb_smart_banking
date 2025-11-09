import '../../model/personal_info/personal_data.dart';

class SanchayapatraDownloadResponse {
  GlobalResponse? globalResponse;
  SanchayapatraSourceDownloadData? data;

  SanchayapatraDownloadResponse({this.globalResponse, this.data});

  SanchayapatraDownloadResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? SanchayapatraSourceDownloadData.fromJson(json['Data'])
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

class SanchayapatraSourceDownloadData {
  String? dataExtension;
  String? sourceType; 
  String? source;
  String? sourceUrl;

  SanchayapatraSourceDownloadData(
      {this.dataExtension, this.sourceType, this.source, this.sourceUrl});

  SanchayapatraSourceDownloadData.fromJson(Map<String, dynamic> json) {
    dataExtension = json['extension'];
    sourceType = json['sourceType'];
    source = json['source'];
    sourceUrl = json['source_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['extension'] = dataExtension;
    data['sourceType'] = sourceType;
    data['source'] = source;
    data['source_url'] = sourceUrl;
    return data;
  }
}
