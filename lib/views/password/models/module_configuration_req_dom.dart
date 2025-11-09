import 'package:mtb_smart_banking/views/model/global_request.dart';

class ModuleConfigurationReqDom {
  GlobalRequest? globalRequest;
  ModuleConfigurationReqData? data;

  ModuleConfigurationReqDom({this.globalRequest, this.data});

  ModuleConfigurationReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? ModuleConfigurationReqData.fromJson(json['Data']) : null;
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

class ModuleConfigurationReqData {
  String? configName;

  ModuleConfigurationReqData({this.configName});

  ModuleConfigurationReqData.fromJson(Map<String, dynamic> json) {
    configName = json['ConfigName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ConfigName'] = configName;
    return data;
  }
}