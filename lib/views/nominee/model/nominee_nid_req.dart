import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class NomineeNIDReq {
  GlobalRequest? globalRequest;
  NIDReqData? data;

  NomineeNIDReq({this.globalRequest, this.data});

  NomineeNIDReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? NIDReqData.fromJson(json['Data']) : null;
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

class NIDReqData {
  String? nid;
  String? dob;

  NIDReqData({this.nid, this.dob});

  NIDReqData.fromJson(Map<String, dynamic> json) {
    nid = json['Nid'];
    dob = json['Dob'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['Dob'] = dob;
    return data;
  }
}

class NomineeNIDRes {
  GlobalResponse? globalResponse;
  NIDResData? data;

  NomineeNIDRes({this.globalResponse, this.data});

  NomineeNIDRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? NIDResData.fromJson(json['Data']) : null;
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

class NIDResData {
  String? name;
  String? nameEn;
  String? father;
  String? mother;
  String? gender;
  String? profession;
  String? spouse;
  String? dob;
  String? permanentAddress;
  String? presentAddress;
  String? nationalId;
  String? oldNationalId;
  String? photo;
  String? fatherEn;
  String? motherEn;
  String? spouseEn;
  String? permanentAddressEn;
  String? presentAddressEn;
  PresentAddressModel? presentAddressModel;
  String? faceMatchResult;

  NIDResData(
      {this.name,
      this.nameEn,
      this.father,
      this.mother,
      this.gender,
      this.profession,
      this.spouse,
      this.dob,
      this.permanentAddress,
      this.presentAddress,
      this.nationalId,
      this.oldNationalId,
      this.photo,
      this.fatherEn,
      this.motherEn,
      this.spouseEn,
      this.permanentAddressEn,
      this.presentAddressEn,
      this.presentAddressModel,
      this.faceMatchResult});

  NIDResData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    nameEn = json['nameEn'];
    father = json['father'];
    mother = json['mother'];
    gender = json['gender'];
    profession = json['profession'];
    spouse = json['spouse'];
    dob = json['dob'];
    permanentAddress = json['permanentAddress'];
    presentAddress = json['presentAddress'];
    nationalId = json['nationalId'];
    oldNationalId = json['oldNationalId'];
    photo = json['photo'];
    fatherEn = json['fatherEn'];
    motherEn = json['motherEn'];
    spouseEn = json['spouseEn'];
    permanentAddressEn = json['permanentAddressEn'];
    presentAddressEn = json['presentAddressEn'];
    presentAddressModel = json['presentAddressModel'] != null
        ? PresentAddressModel.fromJson(json['presentAddressModel'])
        : null;
    faceMatchResult = json['faceMatchResult'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['nameEn'] = nameEn;
    data['father'] = father;
    data['mother'] = mother;
    data['gender'] = gender;
    data['profession'] = profession;
    data['spouse'] = spouse;
    data['dob'] = dob;
    data['permanentAddress'] = permanentAddress;
    data['presentAddress'] = presentAddress;
    data['nationalId'] = nationalId;
    data['oldNationalId'] = oldNationalId;
    data['photo'] = photo;
    data['fatherEn'] = fatherEn;
    data['motherEn'] = motherEn;
    data['spouseEn'] = spouseEn;
    data['permanentAddressEn'] = permanentAddressEn;
    data['presentAddressEn'] = presentAddressEn;
    if (presentAddressModel != null) {
      data['presentAddressModel'] = presentAddressModel!.toJson();
    }
    data['faceMatchResult'] = faceMatchResult;
    return data;
  }
}

class PresentAddressModel {
  String? adrressLine1;
  String? adrressLine2;
  String? postCode;
  String? division;
  String? district;
  String? upazillaThana;
  String? country;

  PresentAddressModel(
      {this.adrressLine1,
      this.adrressLine2,
      this.postCode,
      this.division,
      this.district,
      this.upazillaThana,
      this.country});

  PresentAddressModel.fromJson(Map<String, dynamic> json) {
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
