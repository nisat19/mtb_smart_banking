import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';

class DynamicViewResp {
  GlobalResponse? globalResponse;
  DynamicViewRespData? data;

  DynamicViewResp({this.globalResponse, this.data});

  DynamicViewResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? DynamicViewRespData.fromJson(json['Data'])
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

class DynamicViewRespData {
  String? id;
  String? moduleName;
  String? serviceType;
  String? image;
  bool? isOtpRequired;
  String? otpId;
  String? otpPurpose;
  bool? isHistoryAvailable;
  List<InputFields>? inputFields;
  List<Histories>? histories;

  DynamicViewRespData(
      {this.id,
      this.moduleName,
      this.serviceType,
      this.image,
      this.isOtpRequired,
      this.otpId,
      this.otpPurpose,
      this.isHistoryAvailable,
      this.inputFields,
      this.histories});

  DynamicViewRespData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    moduleName = json['ModuleName'];
    serviceType = json['ServiceType'];
    image = json['Image'];
    isOtpRequired = json['IsOtpRequired'];
    otpId = json['OtpId'];
    otpPurpose = json['OtpPurpose'];
    isHistoryAvailable = json['IsHistoryAvailable'];
    if (json['InputFields'] != null) {
      inputFields = <InputFields>[];
      json['InputFields'].forEach((v) {
        inputFields!.add(InputFields.fromJson(v));
      });
    }
    if (json['Histories'] != null) {
      histories = <Histories>[];
      json['Histories'].forEach((v) {
        histories!.add(Histories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['ModuleName'] = moduleName;
    data['ServiceType'] = serviceType;
    data['Image'] = image;
    data['IsOtpRequired'] = isOtpRequired;
    data['OtpId'] = otpId;
    data['OtpPurpose'] = otpPurpose;
    data['IsHistoryAvailable'] = isHistoryAvailable;
    if (inputFields != null) {
      data['InputFields'] = inputFields!.map((v) => v.toJson()).toList();
    }
    if (histories != null) {
      data['Histories'] = histories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Histories {
  String? uniqueId;
  bool? isRemovable;
  List<HistoryContainer>? container;

  Histories({this.uniqueId, this.isRemovable, this.container});

  Histories.fromJson(Map<String, dynamic> json) {
    uniqueId = json['UniqueId'];
    isRemovable = json['IsRemovable'];
    if (json['Container'] != null) {
      container = <HistoryContainer>[];
      json['Container'].forEach((v) {
        container!.add(HistoryContainer.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UniqueId'] = uniqueId;
    data['IsRemovable'] = isRemovable;
    if (container != null) {
      data['Container'] = container!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Values {
  String? itemValue;
  String? itemText;
  String? serviceType;
  Null? container;

  Values({this.itemValue, this.itemText, this.serviceType, this.container});

  Values.fromJson(Map<String, dynamic> json) {
    itemValue = json['ItemValue'];
    itemText = json['ItemText'];
    serviceType = json['ServiceType'];
    container = json['Container'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ItemValue'] = this.itemValue;
    data['ItemText'] = this.itemText;
    data['ServiceType'] = this.serviceType;
    data['Container'] = this.container;
    return data;
  }
}


class HistoryContainer {
  String? type;
  String? label;
  String? value;
  Null color;

  HistoryContainer({this.type, this.label, this.value, this.color});

  HistoryContainer.fromJson(Map<String, dynamic> json) {
    type = json['Type'];
    label = json['Label'];
    value = json['Value'];
    color = json['Color'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Type'] = type;
    data['Label'] = label;
    data['Value'] = value;
    data['Color'] = color;
    return data;
  }
}
