import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CashByCodeGenerateResponse {
  GlobalResponse? globalResponse;
  GeneratedCode? data;

  CashByCodeGenerateResponse({this.data, this.globalResponse});

  CashByCodeGenerateResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? GeneratedCode.fromJson(json['Data']) : null;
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

class GeneratedCode {
  String? code;

  GeneratedCode({this.code});
  GeneratedCode.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Code'] = code;

    return data;
  }
}
