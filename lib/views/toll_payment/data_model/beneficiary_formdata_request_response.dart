import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BeneficiaryFormDataResponse {
  BeneficiaryFormData? benData;
  late GlobalResponse globalResponse;

  BeneficiaryFormDataResponse({this.benData, required this.globalResponse });

  

  BeneficiaryFormDataResponse.fromJson(Map<String, dynamic> json) {
   
    benData = json['Data'] != null ?  BeneficiaryFormData.fromJson(json['Data']) : null;

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
      if (benData != null) {
      data['Data'] = benData!.toJson();
    }
    return data;
  }
}

class BeneficiaryFormData {
  List<String>? cityList;
  List<Category>? categoryList;
  List<String>? typeList;
  String? customerName;
  String? customerMobile;

  BeneficiaryFormData(
      {this.cityList,
      this.categoryList,
      this.typeList,
      this.customerName,
      this.customerMobile});

  BeneficiaryFormData.fromJson(Map<String, dynamic> json) {
    cityList = json['City'].cast<String>();
    if (json['Category'] != null) {
      categoryList = <Category>[];
      json['Category'].forEach((v) {
        categoryList!.add(Category.fromJson(v));
      });
    }
    typeList = json['Type'].cast<String>();
    customerName = json['CustomerName'];
    customerMobile = json['CustomerMobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['City'] = cityList;
    if (categoryList != null) {
      data['Category'] = categoryList!.map((v) => v.toJson()).toList();
    }
    data['Type'] = typeList;
    data['CustomerName'] = customerName;
    data['CustomerMobile'] = customerMobile;
    return data;
  }
}

class Category {
  String? keyName;
  String? keyValue;

  Category({this.keyName, this.keyValue});

  Category.fromJson(Map<String, dynamic> json) {
    keyName = json['KeyName'];
    keyValue = json['KeyValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['KeyName'] = keyName;
    data['KeyValue'] = keyValue;
    return data;
  }
}
