/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Receipt Download Request Data Object
class DownloadReceiptReqDOM {
  DownloadReceiptReqData? data;
  GlobalRequest? globalRequest;

  DownloadReceiptReqDOM({this.data, this.globalRequest});

  DownloadReceiptReqDOM.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? DownloadReceiptReqData.fromJson(json['Data'])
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

class DownloadReceiptReqData {
  String? accountOrCardNo;
  String? downloadType;
  String? fromDate;
  String? month;
  String? toDate;
  String? year;
  String? params;
  String? currency;

  DownloadReceiptReqData(
      {this.accountOrCardNo,
      this.downloadType,
      this.fromDate,
      this.month,
      this.toDate,
      this.year,
      this.params,
      this.currency});

  DownloadReceiptReqData.fromJson(Map<String, dynamic> json) {
    accountOrCardNo = json['AccountOrCardNo'];
    downloadType = json['DownloadType'];
    fromDate = json['FromDate'];
    month = json['Month'];
    toDate = json['ToDate'];
    year = json['Year'];
    params = json['Params'];
    currency = json['Currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountOrCardNo'] = accountOrCardNo;
    data['DownloadType'] = downloadType;
    data['FromDate'] = fromDate;
    data['Month'] = month;
    data['ToDate'] = toDate;
    data['Year'] = year;
    data['Params'] = params;
    data['Currency'] = currency;
    return data;
  }
}

//Receipt Download Response Data Object
class DownloadReceiptResDOM {
  GlobalResponse? globalResponse;
  DownloadReceiptResData? data;

  DownloadReceiptResDOM({this.globalResponse, this.data});

  DownloadReceiptResDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? DownloadReceiptResData.fromJson(json['Data'])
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

class DownloadReceiptResData {
  String? extension;
  String? sourceType;
  String? source;
  String? sourceUrl;

  DownloadReceiptResData(
      {this.extension, this.sourceType, this.source, this.sourceUrl});

  DownloadReceiptResData.fromJson(Map<String, dynamic> json) {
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
