import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class FeesGetBillReq {
  GlobalRequest? globalRequest;
  Map<String, dynamic>? data;
  String? serviceType;

  FeesGetBillReq({this.globalRequest, this.data, this.serviceType});

  FeesGetBillReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'];
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!;
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class FeesGetBillData {
  String? studentId;
  String? paymentType;

  FeesGetBillData({this.studentId, this.paymentType});

  FeesGetBillData.fromJson(Map<String, dynamic> json) {
    studentId = json['StudentId'];
    paymentType = json['PaymentType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StudentId'] = studentId;
    data['PaymentType'] = paymentType;
    return data;
  }
}

// Get Bill Response

class FeesGetBillRes {
  GlobalResponse? globalResponse;
  GetBillData? data;

  FeesGetBillRes({this.globalResponse, this.data});

  FeesGetBillRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? GetBillData.fromJson(json['Data']) : null;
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

class GetBillData {
  String? totalAmount;
  bool? isPartialAmount;
  bool? isRemarksRequired;
  List<Details>? details;

  GetBillData({this.totalAmount, this.isPartialAmount, this.details, this.isRemarksRequired});

  GetBillData.fromJson(Map<String, dynamic> json) {
    totalAmount = json['TotalAmount'];
    isPartialAmount = json['IsPartialAmount'];
    isRemarksRequired = json['IsRemarksRequired'];
    if (json['Details'] != null) {
      details = <Details>[];
      json['Details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TotalAmount'] = totalAmount;
    data['IsPartialAmount'] = isPartialAmount;
    data['IsRemarksRequired'] = isRemarksRequired;
    if (details != null) {
      data['Details'] = details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? fieldName;
  String? label;
  String? value;

  Details({this.fieldName, this.label, this.value});

  Details.fromJson(Map<String, dynamic> json) {
    fieldName = json['FieldName'];
    label = json['Label'];
    value = json['Value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FieldName'] = fieldName;
    data['Label'] = label;
    data['Value'] = value;
    return data;
  }
}
