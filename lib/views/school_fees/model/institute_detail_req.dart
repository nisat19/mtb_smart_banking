import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class InstituteDetailReq {
  GlobalRequest? globalRequest;
  InstitudeIdData? data;

  InstituteDetailReq({this.globalRequest, this.data});

  InstituteDetailReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? InstitudeIdData.fromJson(json['Data']) : null;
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

class InstitudeIdData {
  String? instituteId;

  InstitudeIdData({this.instituteId});

  InstitudeIdData.fromJson(Map<String, dynamic> json) {
    instituteId = json['InstituteId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['InstituteId'] = instituteId;
    return data;
  }
}

class InstituteDetailRes {
  GlobalResponse? globalResponse;
  InstituteDetail? data;

  InstituteDetailRes({this.globalResponse, this.data});

  InstituteDetailRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? InstituteDetail.fromJson(json['Data']) : null;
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

class InstituteDetail {
  List<InputFields>? inputFields;
  List<PaymentSummary>? paymentSummary;
  OTPGenParams? oTPGenParams;

  InstituteDetail({this.inputFields, this.oTPGenParams});

  InstituteDetail.fromJson(Map<String, dynamic> json) {
    if (json['InputFields'] != null) {
      inputFields = <InputFields>[];
      json['InputFields'].forEach((v) {
        inputFields!.add(InputFields.fromJson(v));
      });
    }
    if (json['PaymentSummary'] != null) {
      paymentSummary = <PaymentSummary>[];
      json['PaymentSummary'].forEach((v) {
        paymentSummary!.add(PaymentSummary.fromJson(v));
      });
    }
    oTPGenParams = json['OTPGenParams'] != null
        ? OTPGenParams.fromJson(json['OTPGenParams'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (inputFields != null) {
      data['InputFields'] = inputFields!.map((v) => v.toJson()).toList();
    }
    if (paymentSummary != null) {
      data['PaymentSummary'] = paymentSummary!.map((v) => v.toJson()).toList();
    }
    if (oTPGenParams != null) {
      data['OTPGenParams'] = oTPGenParams!.toJson();
    }
    return data;
  }
}

class InputFields {
  String? fieldName;
  String? label;
  String? type;
  bool? required;
  String? validationRule;
  String? validationFailedMessage;
  List<Values>? values;
  bool? visibility;
  String? accept;

  InputFields(
      {this.fieldName,
      this.label,
      this.type,
      this.required,
      this.validationRule,
      this.validationFailedMessage,
      this.visibility,
      this.accept,
      this.values});

  InputFields.fromJson(Map<String, dynamic> json) {
    fieldName = json['FieldName'];
    label = json['Label'];
    type = json['Type'];
    required = json['Required'];
    validationRule = json['ValidationRule'];
    validationFailedMessage = json['ValidationFailedMessage'];
    visibility = json['Visibility'];
    accept = json['Accept'];
    if (json['Values'] != null) {
      values = <Values>[];
      json['Values'].forEach((v) {
        values!.add(Values.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FieldName'] = fieldName;
    data['Label'] = label;
    data['Type'] = type;
    data['Required'] = required;
    data['ValidationRule'] = validationRule;
    data['ValidationFailedMessage'] = validationFailedMessage;
    data['Visibility'] = visibility;
    data['Accept'] = accept;
    if (values != null) {
      data['Values'] = values!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Values {
  String? itemValue;
  String? itemText;
  String? serviceType;
  List<ContainerData>? container;

  Values({this.itemValue, this.itemText, this.serviceType, this.container});

  Values.fromJson(Map<String, dynamic> json) {
    itemValue = json['ItemValue'];
    itemText = json['ItemText'];
    serviceType = json['ServiceType'];
    if (json['Container'] != null) {
      container = <ContainerData>[];
      json['Container'].forEach((v) {
        container!.add(ContainerData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ItemValue'] = itemValue;
    data['ItemText'] = itemText;
    data['ServiceType'] = serviceType;
    if (container != null) {
      data['Container'] = container!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ContainerData {
  String? itemType;
  String? itemText;
  String? color;
  List<ChildItems>? childItems;

  ContainerData({this.itemType, this.itemText, this.color, this.childItems});

  ContainerData.fromJson(Map<String, dynamic> json) {
    itemType = json['ItemType'];
    itemText = json['ItemText'];
    color = json['Color'];
    if (json['ChildItems'] != null) {
      childItems = <ChildItems>[];
      json['ChildItems'].forEach((v) {
        childItems!.add(ChildItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ItemType'] = itemType;
    data['ItemText'] = itemText;
    data['Color'] = color;
    if (childItems != null) {
      data['ChildItems'] = childItems!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChildItems {
  String? itemType;
  String? itemText;
  String? color;
  String? childItems;

  ChildItems({this.itemType, this.itemText, this.color, this.childItems});

  ChildItems.fromJson(Map<String, dynamic> json) {
    itemType = json['ItemType'];
    itemText = json['ItemText'];
    color = json['Color'];
    childItems = json['ChildItems'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ItemType'] = itemType;
    data['ItemText'] = itemText;
    data['Color'] = color;
    data['ChildItems'] = childItems;
    return data;
  }
}

class PaymentSummary {
  String? transactionId;
  String? billNo;
  String? amount;
  String? transactionDate;
  String? drAccount;
  String? partnerTransactionId;

  PaymentSummary(
      {this.transactionId,
      this.billNo,
      this.amount,
      this.transactionDate,
      this.drAccount,
      this.partnerTransactionId});

  PaymentSummary.fromJson(Map<String, dynamic> json) {
    transactionId = json['TransactionId'];
    billNo = json['BillNo'];
    amount = json['Amount'];
    transactionDate = json['TransactionDate'];
    drAccount = json['DrAccount'];
    partnerTransactionId = json['PartnerTransactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TransactionId'] = transactionId;
    data['BillNo'] = billNo;
    data['Amount'] = amount;
    data['TransactionDate'] = transactionDate;
    data['DrAccount'] = drAccount;
    data['PartnerTransactionId'] = partnerTransactionId;
    return data;
  }
}

class OTPGenParams {
  String? oTPGenerationReferenceCode;
  String? purpose;
  String? userOTPValue;
  String? oTPId;

  OTPGenParams(
      {this.oTPGenerationReferenceCode,
      this.purpose,
      this.userOTPValue,
      this.oTPId});

  OTPGenParams.fromJson(Map<String, dynamic> json) {
    oTPGenerationReferenceCode = json['OTPGenerationReferenceCode'];
    purpose = json['Purpose'];
    userOTPValue = json['UserOTPValue'];
    oTPId = json['OTPId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPGenerationReferenceCode'] = oTPGenerationReferenceCode;
    data['Purpose'] = purpose;
    data['UserOTPValue'] = userOTPValue;
    data['OTPId'] = oTPId;
    return data;
  }
}
