import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class TaxReturnInfoResponse {
  TaxInfoData? taxInfoData;
  late GlobalResponse globalResponse;

  TaxReturnInfoResponse({this.taxInfoData, required this.globalResponse});

  TaxReturnInfoResponse.fromJson(Map<String, dynamic> json) {
    taxInfoData = json['Data'] != null ? TaxInfoData.fromJson(json['Data']) : null;

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    if (taxInfoData != null) {
      data['Data'] = taxInfoData!.toJson();
    }
    return data;
  }
}

class TaxInfoData {
  List<String>? assessmentYearsList;
  List<String>? documentTypeList;
  String? tin;
  TaxInfoData({this.assessmentYearsList, this.documentTypeList, this.tin});

  TaxInfoData.fromJson(Map<String, dynamic> json) {
    assessmentYearsList = json['AssessmentYears'].cast<String>();
    documentTypeList = json['DocumentType'].cast<String>();
    tin = json['TIN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AssessmentYears'] = assessmentYearsList;
    data['DocumentType'] = documentTypeList;
    data['TIN'] = tin;
    return data;
  }
}


class TaxSubmitInfo {
  String assesmentYear;
  String documentType;
  String tin;
  String circle;
  String zone;

  TaxSubmitInfo(
      {required this.assesmentYear,
      required this.documentType,
      required this.tin,
      required this.circle,
      required this.zone,
      });
}
