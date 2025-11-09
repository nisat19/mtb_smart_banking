class VerifyCustomerOTPRes {
  GlobalResponse? globalResponse;
  VerifyCustomerData? data;

  VerifyCustomerOTPRes({this.globalResponse, this.data});

  VerifyCustomerOTPRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data =
        json['Data'] != null ? VerifyCustomerData.fromJson(json['Data']) : null;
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

class CommonGlobalResponse {
  GlobalResponse? globalResponse;
  String? data;

  CommonGlobalResponse({this.globalResponse, this.data});

  CommonGlobalResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['Data'] = this.data;
    return data;
  }
}

class GlobalResponse {
  bool? isValid;
  String? statusCode;
  String? message;
  String? executionMessage;

  GlobalResponse(
      {this.isValid, this.statusCode, this.message, this.executionMessage});

  GlobalResponse.fromJson(Map<String, dynamic> json) {
    isValid = json['IsValid'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    executionMessage = json['ExecutionMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsValid'] = isValid;
    data['StatusCode'] = statusCode;
    data['Message'] = message;
    data['ExecutionMessage'] = executionMessage;
    return data;
  }
}

class VerifyCustomerData {
  int? trackerID;
  int? stepperID;
  PersonDetailsModel? personDetailsModel;

  VerifyCustomerData({this.trackerID, this.stepperID, this.personDetailsModel});

  VerifyCustomerData.fromJson(Map<String, dynamic> json) {
    trackerID = json['TrackerID'];
    stepperID = json['StepperID'];
    personDetailsModel = json['PersonDetailsModel'] != null
        ? PersonDetailsModel.fromJson(json['PersonDetailsModel'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TrackerID'] = trackerID;
    data['StepperID'] = stepperID;
    if (personDetailsModel != null) {
      data['PersonDetailsModel'] = personDetailsModel!.toJson();
    }
    return data;
  }
}

class PersonDetailsModel {
  int? trackerID;
  String? name;
  String? mobile;
  String? email;
  String? nID;
  String? dOB;
  String? gender;
  String? fatherName;
  String? motherName;
  String? stepperID;
  String? spouseName;
  String? eTin;
  String? occupation;
  String? profession;
  String? designation;
  String? monthlyIncome;
  String? organizationName;
  PresentAddress? presentAddress;
  PresentAddress? permanentAddress;
  PresentAddress? officeAddress;
  OtherInfo? othersInfo;
  FatcaInfo? fatcaInfo;
  NomineeInfo? nomineeInfo;
  List<Document>? document;
  String? averageMonthlySalesAmount;
  String? stockAmount;
  String? totalPaybleAmount;
  String? totalReceivableAmount;
  String? averageMonthlyProfitAmount;

  PersonDetailsModel(
      {this.trackerID,
      this.name,
      this.mobile,
      this.email,
      this.nID,
      this.dOB,
      this.gender,
      this.fatherName,
      this.motherName,
      this.stepperID,
      this.spouseName,
      this.eTin,
      this.occupation,
      this.profession,
      this.designation,
      this.monthlyIncome,
      this.organizationName,
      this.presentAddress,
      this.permanentAddress,
      this.officeAddress,
      this.othersInfo,
      this.fatcaInfo,
      this.nomineeInfo,
      this.document,
      this.averageMonthlySalesAmount,
      this.stockAmount,
      this.totalPaybleAmount,
      this.totalReceivableAmount,
      this.averageMonthlyProfitAmount});

  PersonDetailsModel.fromJson(Map<String, dynamic> json) {
    trackerID = json['TrackerID'];
    name = json['Name'];
    mobile = json['Mobile'];
    email = json['Email'];
    nID = json['NID'];
    dOB = json['DOB'];
    gender = json['Gender'];
    fatherName = json['FatherName'];
    motherName = json['MotherName'];
    stepperID = json['StepperID'];
    spouseName = json['SpouseName'];
    eTin = json['eTin'];
    occupation = json['Occupation'];
    profession = json['Profession'];
    designation = json['Designation'];
    monthlyIncome = json['MonthlyIncome'];
    organizationName = json['OrganizationName'];
    presentAddress = json['PresentAddress'] != null
        ? PresentAddress.fromJson(json['PresentAddress'])
        : null;
    permanentAddress = json['PermanentAddress'] != null
        ? PresentAddress.fromJson(json['PermanentAddress'])
        : null;
    officeAddress = json['OfficeAddress'] != null
        ? PresentAddress.fromJson(json['OfficeAddress'])
        : null;
    othersInfo = json['OthersInfo'] != null
        ? OtherInfo.fromJson(json['OthersInfo'])
        : null;
    fatcaInfo = json['FatcaInfo'] != null
        ? FatcaInfo.fromJson(json['FatcaInfo'])
        : null;
    nomineeInfo = json['NomineeInfo'] != null
        ? NomineeInfo.fromJson(json['NomineeInfo'])
        : null;
    if (json['Document'] != null) {
      document = <Document>[];
      json['Document'].forEach((v) {
        document!.add(Document.fromJson(v));
      });
    }
    averageMonthlySalesAmount = json['AverageMonthlySalesAmount'];
    stockAmount = json['StockAmount'];
    totalPaybleAmount = json['TotalPaybleAmount'];
    totalReceivableAmount = json['TotalReceivableAmount'];
    averageMonthlyProfitAmount = json['AverageMonthlyProfitAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TrackerID'] = trackerID;
    data['Name'] = name;
    data['Mobile'] = mobile;
    data['Email'] = email;
    data['NID'] = nID;
    data['DOB'] = dOB;
    data['Gender'] = gender;
    data['FatherName'] = fatherName;
    data['MotherName'] = motherName;
    data['StepperID'] = stepperID;
    data['SpouseName'] = spouseName;
    data['eTin'] = eTin;
    data['Occupation'] = occupation;
    data['Profession'] = profession;
    data['Designation'] = designation;
    data['MonthlyIncome'] = monthlyIncome;
    data['OrganizationName'] = organizationName;
    if (presentAddress != null) {
      data['PresentAddress'] = presentAddress!.toJson();
    }
    if (permanentAddress != null) {
      data['PermanentAddress'] = permanentAddress!.toJson();
    }
    if (officeAddress != null) {
      data['OfficeAddress'] = officeAddress!.toJson();
    }
    if (othersInfo != null) {
      data['OthersInfo'] = othersInfo!.toJson();
    }
    if (fatcaInfo != null) {
      data['FatcaInfo'] = fatcaInfo!.toJson();
    }
    if (nomineeInfo != null) {
      data['NomineeInfo'] = nomineeInfo!.toJson();
    }
    if (document != null) {
      data['Document'] = document!.map((v) => v.toJson()).toList();
    }
    data['AverageMonthlySalesAmount'] = averageMonthlySalesAmount;
    data['StockAmount'] = stockAmount;
    data['TotalPaybleAmount'] = totalPaybleAmount;
    data['TotalReceivableAmount'] = totalReceivableAmount;
    data['AverageMonthlyProfitAmount'] = averageMonthlyProfitAmount;
    return data;
  }
}

class RespUploadInfo {
  int? trackerId;
  String? sid;
  String? msg;
  String? trackingNo;
  PersonDetailsModel? personDetailsModel;

  RespUploadInfo(
      {this.trackerId, this.msg, this.trackingNo, this.personDetailsModel});

  RespUploadInfo.fromJson(Map<String, dynamic> json) {
    trackerId = json['TrackerId'];
    sid = json['SID'];
    msg = json['Msg'];
    trackingNo = json['TrackingNo'];
    personDetailsModel = json['PersonDetailsModel'] != null
        ? PersonDetailsModel.fromJson(json['PersonDetailsModel'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TrackerId'] = trackerId;
    data['SID'] = sid;
    data['Msg'] = msg;
    data['TrackingNo'] = trackingNo;
    if (personDetailsModel != null) {
      data['PersonDetailsModel'] = personDetailsModel!.toJson();
    }
    return data;
  }
}

class PresentAddress {
  String? adrressLine1;
  String? adrressLine2;
  String? postCode;
  String? division;
  String? district;
  String? upazillaThana;
  String? country;

  PresentAddress(
      {this.adrressLine1,
      this.adrressLine2,
      this.postCode,
      this.division,
      this.district,
      this.upazillaThana,
      this.country});

  PresentAddress.fromJson(Map<String, dynamic> json) {
    adrressLine1 = json['AdrressLine1'];
    adrressLine2 = json['AdrressLine2'];
    postCode = json['PostCode'];
    division = json['Division'];
    district = json['District'];
    upazillaThana = json['UpazillaThana'];
    country = json['Country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AdrressLine1'] = adrressLine1;
    data['AdrressLine2'] = adrressLine2;
    data['PostCode'] = postCode;
    data['Division'] = division;
    data['District'] = district;
    data['UpazillaThana'] = upazillaThana;
    data['Country'] = country;
    return data;
  }
}

class OtherInfo {
  String? officeAddress;
  String? existingCustomerYN;
  String? existingAccount;
  String? purpose;
  String? preferredBranch;
  String? cardType;
  String? drCardYN;
  String? estatementYN;
  String? smsBankingYN;
  String? chequeBookYN;
  String? iBYN;
  String? communicationAddress;

  OtherInfo(
      {this.officeAddress,
      this.existingCustomerYN,
      this.existingAccount,
      this.purpose,
      this.preferredBranch,
      this.cardType,
      this.drCardYN,
      this.estatementYN,
      this.smsBankingYN,
      this.chequeBookYN,
      this.iBYN,
      this.communicationAddress});

  OtherInfo.fromJson(Map<String, dynamic> json) {
    officeAddress = json['OfficeAddress'];
    existingCustomerYN = json['ExistingCustomerYN'];
    existingAccount = json['ExistingAccount'];
    purpose = json['Purpose'];
    preferredBranch = json['PreferredBranch'];
    cardType = json['CardType'];
    drCardYN = json['DrCardYN'];
    estatementYN = json['EstatementYN'];
    smsBankingYN = json['SmsBankingYN'];
    chequeBookYN = json['ChequeBookYN'];
    iBYN = json['IBYN'];
    communicationAddress = json['CommunicationAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OfficeAddress'] = officeAddress;
    data['ExistingCustomerYN'] = existingCustomerYN;
    data['ExistingAccount'] = existingAccount;
    data['Purpose'] = purpose;
    data['PreferredBranch'] = preferredBranch;
    data['CardType'] = cardType;
    data['DrCardYN'] = drCardYN;
    data['EstatementYN'] = estatementYN;
    data['SmsBankingYN'] = smsBankingYN;
    data['ChequeBookYN'] = chequeBookYN;
    data['IBYN'] = iBYN;
    data['CommunicationAddress'] = communicationAddress;
    return data;
  }
}

class FatcaInfo {
  String? uSResidentYN;
  String? uSCitizenYN;
  String? uSGreenCardYN;
  String? uSAddressYN;
  String? uSGrantedAuthorityYN;
  String? uSReceivedPaymentYN;

  FatcaInfo(
      {this.uSResidentYN,
      this.uSCitizenYN,
      this.uSGreenCardYN,
      this.uSAddressYN,
      this.uSGrantedAuthorityYN,
      this.uSReceivedPaymentYN});

  FatcaInfo.fromJson(Map<String, dynamic> json) {
    uSResidentYN = json['USResidentYN'];
    uSCitizenYN = json['USCitizenYN'];
    uSGreenCardYN = json['USGreenCardYN'];
    uSAddressYN = json['USAddressYN'];
    uSGrantedAuthorityYN = json['USGrantedAuthorityYN'];
    uSReceivedPaymentYN = json['USReceivedPaymentYN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['USResidentYN'] = uSResidentYN;
    data['USCitizenYN'] = uSCitizenYN;
    data['USGreenCardYN'] = uSGreenCardYN;
    data['USAddressYN'] = uSAddressYN;
    data['USGrantedAuthorityYN'] = uSGrantedAuthorityYN;
    data['USReceivedPaymentYN'] = uSReceivedPaymentYN;
    return data;
  }
}

class NomineeInfo {
  String? name;
  String? fatherName;
  String? motherName;
  String? dOB;
  String? mobile;
  String? relation;
  String? sharePercent;
  String? nID;
  String? gender;
  PresentAddress? preAddress;

  NomineeInfo(
      {this.name,
      this.fatherName,
      this.motherName,
      this.dOB,
      this.mobile,
      this.relation,
      this.sharePercent,
      this.nID,
      this.gender,
      this.preAddress});

  NomineeInfo.fromJson(Map<String, dynamic> json) {
    name = json['Name'];
    fatherName = json['FatherName'];
    motherName = json['MotherName'];
    dOB = json['DOB'];
    mobile = json['Mobile'];
    relation = json['Relation'];
    sharePercent = json['SharePercent'];
    nID = json['NID'];
    gender = json['Gender'];
    preAddress = json['PreAddress'] != null
        ? PresentAddress.fromJson(json['PreAddress'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Name'] = name;
    data['FatherName'] = fatherName;
    data['MotherName'] = motherName;
    data['DOB'] = dOB;
    data['Mobile'] = mobile;
    data['Relation'] = relation;
    data['SharePercent'] = sharePercent;
    data['NID'] = nID;
    data['Gender'] = gender;
    if (preAddress != null) {
      data['PreAddress'] = preAddress!.toJson();
    }
    return data;
  }
}

class Document {
  int? docID;
  int? docType;
  String? docTypeName;
  String? docImage;
  String? docExtension = "PNG";

  Document(
      {this.docID,
      this.docType,
      this.docTypeName,
      this.docImage,
      this.docExtension});

  Document.fromJson(Map<String, dynamic> json) {
    docID = json['DocID'];
    docType = json['DocType'];
    docTypeName = json['DocTypeName'];
    docImage = json['DocImage'];
    docExtension = json['DocExt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DocID'] = docID;
    data['DocType'] = docType;
    data['DocTypeName'] = docTypeName;
    data['DocImage'] = docImage;
    data['DocExt'] = docExtension;
    return data;
  }
}
