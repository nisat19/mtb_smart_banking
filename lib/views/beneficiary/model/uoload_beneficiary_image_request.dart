/*
 * Created on Mon Feb 17 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class UploadBeneficiaryImageRequest {
  GlobalRequest? globalRequest;
  BeneficiaryImageData? data;

  UploadBeneficiaryImageRequest({this.globalRequest, this.data});

  UploadBeneficiaryImageRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? BeneficiaryImageData.fromJson(json['Data'])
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

class BeneficiaryImageData {
  String? beneficiaryImage;
  String? beneficiaryId;
  String? beneficaryType;

  BeneficiaryImageData(
      {this.beneficiaryImage,
      this.beneficiaryId,
      required this.beneficaryType});

  BeneficiaryImageData.fromJson(Map<String, dynamic> json) {
    beneficiaryImage = json['BeneficiaryImage'];
    beneficiaryId = json['BeneficiaryId'];
    beneficaryType = json['BeneficaryType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryImage'] = beneficiaryImage;
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficaryType'] = beneficaryType;
    return data;
  }
}

//response is CommonGlobalResponse