import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UploadPersonalInfo {
  GlobalRequest? globalRequest;
  PersonalDataReq? data;

  UploadPersonalInfo({this.globalRequest, this.data});

  UploadPersonalInfo.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? PersonalDataReq.fromJson(json['Data']) : null;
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

class PersonalDataReq {
  String? stepperId;
  List<EmpDocument>? document;
  String? fatherName;
  String? motherName;
  String? spouseName;
  String? gender;
  String? eTin;
  String? occupation;
  String? profession;
  String? designation;
  String? monthlyIncome;
  String? organizationName;
  String? loanLimitAmount;
  String? averageMonthlySalesAmount;
  String? stockAmount;
  String? totalPaybleAmount;
  String? totalReceivableAmount;
  String? averageMonthlyProfitAmount;

  PersonalDataReq(
      {this.stepperId,
      this.document,
      this.fatherName,
      this.motherName,
      this.spouseName,
      this.gender,
      this.eTin,
      this.occupation,
      this.profession,
      this.designation,
      this.monthlyIncome,
      this.organizationName,
      this.loanLimitAmount,
      this.averageMonthlySalesAmount,
      this.stockAmount,
      this.totalPaybleAmount,
      this.totalReceivableAmount,
      this.averageMonthlyProfitAmount});

  PersonalDataReq.fromJson(Map<String, dynamic> json) {
    stepperId = json['StepperId'];
    if (json['Document'] != null) {
      document = <EmpDocument>[];
      json['Document'].forEach((v) {
        document!.add(EmpDocument.fromJson(v));
      });
    }
    fatherName = json['FatherName'];
    motherName = json['MotherName'];
    spouseName = json['SpouseName'];
    gender = json['Gender'];
    eTin = json['eTin'];
    profession = json['Occupation'];
    profession = json['Profession'];
    designation = json['Designation'];
    monthlyIncome = json['MonthlyIncome'];
    organizationName = json['OrganizationName'];
    loanLimitAmount = json['LoanLimitAmount'];
    averageMonthlySalesAmount = json['AverageMonthlySalesAmount'];
    stockAmount = json['StockAmount'];
    totalPaybleAmount = json['TotalPaybleAmount'];
    totalReceivableAmount = json['TotalReceivableAmount'];
    averageMonthlyProfitAmount = json['AverageMonthlyProfitAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StepperId'] = stepperId;
    if (document != null) {
      data['Document'] = document!.map((v) => v.toJson()).toList();
    }
    data['FatherName'] = fatherName;
    data['MotherName'] = motherName;
    data['SpouseName'] = spouseName;
    data['Gender'] = gender;
    data['eTin'] = eTin;
    data['Occupation'] = occupation;
    data['Profession'] = profession;
    data['Designation'] = designation;
    data['MonthlyIncome'] = monthlyIncome;
    data['OrganizationName'] = organizationName;
    data['LoanLimitAmount'] = loanLimitAmount;
    data['AverageMonthlySalesAmount'] = averageMonthlySalesAmount;
    data['StockAmount'] = stockAmount;
    data['TotalPaybleAmount'] = totalPaybleAmount;
    data['TotalReceivableAmount'] = totalReceivableAmount;
    data['AverageMonthlyProfitAmount'] = averageMonthlyProfitAmount;
    return data;
  }
}

class EmpDocument {
  String? docImage;
  int? docType;

  EmpDocument({this.docImage, this.docType});

  EmpDocument.fromJson(Map<String, dynamic> json) {
    docImage = json['DocImage'];
    docType = json['DocType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DocImage'] = docImage;
    data['DocType'] = docType;
    return data;
  }
}

// Profession
class ProfessionResponse {
  GlobalResponse? globalResponse;
  List<ProfessionData>? data;
  String? info;

  ProfessionResponse({this.globalResponse, this.data, this.info});

  ProfessionResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <ProfessionData>[];
      json['Data'].forEach((v) {
        data!.add(ProfessionData.fromJson(v));
      });
    }
    info = json['Info'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['Info'] = info;
    return data;
  }
}

class ProfessionData {
  String? id;
  String? name;
  String? code;
  String? status;
  int? occupationID;

  ProfessionData(
      {this.id, this.name, this.code, this.status, this.occupationID});

  ProfessionData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    code = json['Code'];
    status = json['Status'];
    occupationID = json['OccupationID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Name'] = name;
    data['Code'] = code;
    data['Status'] = status;
    data['OccupationID'] = occupationID;
    return data;
  }
}
