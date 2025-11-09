import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class StepperOneResponse {
  GlobalResponse? globalResponse;
  Data? data;
  RespUploadInfo? info;

  StepperOneResponse({this.globalResponse, this.data, this.info});

  StepperOneResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
    info = json['Info'] != null ? RespUploadInfo.fromJson(json['Info']) : null;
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

class Data {
  int? trackerID;
  int? stepperID;
  String? nid;
  String? dob;
  String? sid;
  List<Document>? document;

  Data({this.trackerID, this.stepperID, this.document});

  Data.fromJson(Map<String, dynamic> json) {
    trackerID = json['TrackerID'];
    stepperID = json['StepperID'];
    nid = json['NID'];
    dob = json['Dob'];
    sid = json['SID'];
    if (json['Document'] != null) {
      document = <Document>[];
      json['Document'].forEach((v) {
        document!.add(Document.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TrackerID'] = trackerID;
    data['StepperID'] = stepperID;
    data['NID'] = nid;
    data['Dob'] = dob;
    data['SID'] = sid;
    if (document != null) {
      data['Document'] = document!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
