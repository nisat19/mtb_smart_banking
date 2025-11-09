import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SignatureResp {
  GlobalResponse? globalResponse;
  List<Document>? document;

  SignatureResp({this.globalResponse, this.document});

  SignatureResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      document = <Document>[];
      json['Data'].forEach((v) {
        document!.add(Document.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (document != null) {
      data['Data'] = document!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
