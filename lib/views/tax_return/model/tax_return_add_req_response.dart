// Micro Payment Request
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class TaxReturnAddRequest {
  TaxReturnAddRequestData? data;
  GlobalRequest? globalRequest;

  TaxReturnAddRequest({this.data, this.globalRequest});

  TaxReturnAddRequest.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? TaxReturnAddRequestData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class TaxReturnAddRequestData {
  String? taxYear;
  String? documentType;
  String? tin;
  String? taxCircle;
  String? taxZone;
  String? receiptNo;
  String? submissionDate;
  String? frontPage;
  String? frontContentType;
  String? backPage;
  String? backContentType;
  OTPServiceVerification? oTPServiceVerification;

  TaxReturnAddRequestData({
    this.taxYear,
    this.documentType,
    this.tin,
    this.taxCircle,
    this.taxZone,
    this.receiptNo,
    this.submissionDate,
    this.frontPage,
    this.frontContentType,
    this.backPage,
    this.backContentType,
    this.oTPServiceVerification,
  });

  TaxReturnAddRequestData.fromJson(Map<String, dynamic> json) {
    taxYear = json['TaxYear'];
    documentType = json['DocumentType'];
    tin = json['TIN'];
    taxCircle = json['TaxCircle'];
    taxZone = json['TaxZone'];
    receiptNo = json['ReceiptNo'];
    submissionDate = json['SubmissionDate'];
    frontPage = json['FrontPage'];
    frontContentType = json['FrontContentType'];
    backPage = json['BackPage'];
    backContentType = json['BackContentType'];

    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TaxYear'] = taxYear;
    data['DocumentType'] = documentType;
    data['TIN'] = tin;
    data['TaxCircle'] = taxCircle;
    data['TaxZone'] = taxZone;
    data['ReceiptNo'] = receiptNo;
    data['SubmissionDate'] = submissionDate;
    data['FrontPage'] = frontPage;
    data['FrontContentType'] = frontContentType;
    data['BackPage'] = backPage;
    data['BackContentType'] = backContentType;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }

    return data;
  }
}

class TaxReturnAddResponseData {
  TaxReturnSummaryData? taxReturnSummaryData;
  late GlobalResponse globalResponse;

  TaxReturnAddResponseData(
      {this.taxReturnSummaryData, required this.globalResponse});

  TaxReturnAddResponseData.fromJson(Map<String, dynamic> json) {
    taxReturnSummaryData = json['Data'] != null
        ? TaxReturnSummaryData.fromJson(json['Data'])
        : null;

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    if (taxReturnSummaryData != null) {
      data['Data'] = taxReturnSummaryData!.toJson();
    }
    return data;
  }
}

class TaxReturnSummaryData {
  String? taxYear;
  String? customerId;
  String? taxCircle;
  String? taxZone;
  String? receiptNo;
  String? submissionDate;
  //String? notes;

  TaxReturnSummaryData({
    this.taxYear,
    this.customerId,
    this.taxCircle,
    this.taxZone,
    this.receiptNo,
    this.submissionDate,
    //this.notes
  });

  TaxReturnSummaryData.fromJson(Map<String, dynamic> json) {
    taxYear = json['TaxYear'];
    customerId = json['CustomerId'];
    taxCircle = json['TaxCircle'];
    taxZone = json['TaxZone'];
    receiptNo = json['ReceiptNo'];
    submissionDate = json['SubmissionDate'];
    // notes = json['Notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TaxYear'] = taxYear;
    data['CustomerId'] = customerId;
    data['TaxCircle'] = taxCircle;
    data['TaxZone'] = taxZone;
    data['ReceiptNo'] = receiptNo;
    data['SubmissionDate'] = submissionDate;
    // data['Notes'] = notes;
    return data;
  }
}

class TaxSummaryResponse {
  List<TaxReturnSummaryData>? data;
  late GlobalResponse globalResponse;

  TaxSummaryResponse({this.data, required this.globalResponse});

  TaxSummaryResponse.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <TaxReturnSummaryData>[];
      json['Data'].forEach((v) {
        data!.add(TaxReturnSummaryData.fromJson(v));
      });
    }
    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
