import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class ModuleConfigurationResDom {
  GlobalResponse? globalResponse;
  ModuleConfigurationResData? data;

  ModuleConfigurationResDom({this.globalResponse, this.data});

  ModuleConfigurationResDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? ModuleConfigurationResData.fromJson(json['Data']) : null;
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

class ModuleConfigurationResData {
  String? configValue;

  ModuleConfigurationResData({this.configValue});

  ModuleConfigurationResData.fromJson(Map<String, dynamic> json) {
    configValue = json['ConfigValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ConfigValue'] = configValue;
    return data;
  }
}