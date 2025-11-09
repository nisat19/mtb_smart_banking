import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class ReceiptDownloadReq {
  GlobalRequest? globalRequest;
  ReceiptDownloadData? data;

  ReceiptDownloadReq({this.globalRequest, this.data});

  ReceiptDownloadReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ReceiptDownloadData.fromJson(json['Data'])
        : null;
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

class ReceiptDownloadData {
  String? type;
  String? transactionId;

  ReceiptDownloadData({this.type, this.transactionId});

  ReceiptDownloadData.fromJson(Map<String, dynamic> json) {
    type = json['Type'];
    transactionId = json['TransactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Type'] = type;
    data['TransactionId'] = transactionId;
    return data;
  }
}

class ReceiptDownloadRes {
  GlobalResponse? globalResponse;
  ReceiptResponseData? data;

  ReceiptDownloadRes({this.globalResponse, this.data});

  ReceiptDownloadRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? ReceiptResponseData.fromJson(json['Data'])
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

class ReceiptResponseData {
  String? extension;
  String? sourceType;
  String? source;
  String? sourceUrl;

  ReceiptResponseData(
      {this.extension, this.sourceType, this.source, this.sourceUrl});

  ReceiptResponseData.fromJson(Map<String, dynamic> json) {
    extension = json['extension'];
    sourceType = json['sourceType'];
    source = json['source'];
    sourceUrl = json['source_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['extension'] = extension;
    data['sourceType'] = sourceType;
    data['source'] = source;
    data['source_url'] = sourceUrl;
    return data;
  }
}
