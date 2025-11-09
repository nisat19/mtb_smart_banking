import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class EcommerceSelectedAccountResponseDOM {
  GlobalResponse? globalResponse;
  EcommerceSelectedAccountResponseData? data;

  EcommerceSelectedAccountResponseDOM({this.globalResponse, this.data});

  EcommerceSelectedAccountResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? EcommerceSelectedAccountResponseData.fromJson(json['Data'])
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

class EcommerceSelectedAccountResponseData {
  bool? isAllAccountSelected;
  List<SourceAccountsData>? sourceAccounts;
  List<SourceAccountsData>? selectedAccounts;

  EcommerceSelectedAccountResponseData(
      {this.isAllAccountSelected, this.sourceAccounts, this.selectedAccounts});

  EcommerceSelectedAccountResponseData.fromJson(Map<String, dynamic> json) {
    isAllAccountSelected = json['IsAllAccountSelected'];
    if (json['SourceAccounts'] != null) {
      sourceAccounts = <SourceAccountsData>[];
      json['SourceAccounts'].forEach((v) {
        sourceAccounts!.add(SourceAccountsData.fromJson(v));
      });
    }
    if (json['SelectedAccounts'] != null) {
      selectedAccounts = <SourceAccountsData>[];
      json['SelectedAccounts'].forEach((v) {
        selectedAccounts!.add(SourceAccountsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsAllAccountSelected'] = isAllAccountSelected;
    if (sourceAccounts != null) {
      data['SourceAccounts'] = sourceAccounts!.map((v) => v.toJson()).toList();
    }
    if (selectedAccounts != null) {
      data['SelectedAccounts'] =
          selectedAccounts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SourceAccountsData {
  String? accountNo;
  String? accountName;
  String? balance;
  String? accountProductName;
  String? eligibleFor;
  String? isKYC;
  String? accountType;
  String? accountSubType;
  String? accountStatus;

  bool? isSelected = false;

  SourceAccountsData(
      {this.accountNo,
      this.accountName,
      this.balance,
      this.accountProductName,
      this.eligibleFor,
      this.isKYC,
      this.accountType,
      this.accountSubType,
      this.accountStatus,
      this.isSelected});

  SourceAccountsData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    accountName = json['AccountName'];
    balance = json['Balance'];
    accountProductName = json['AccountProductName'];
    eligibleFor = json['EligibleFor'];
    isKYC = json['IsKYC'];
    accountType = json['AccountType'];
    accountSubType = json['AccountSubType'];
    accountStatus = json['AccountStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['AccountName'] = accountName;
    data['Balance'] = balance;
    data['AccountProductName'] = accountProductName;
    data['EligibleFor'] = eligibleFor;
    data['IsKYC'] = isKYC;
    data['AccountType'] = accountType;
    data['AccountSubType'] = accountSubType;
    data['AccountStatus'] = accountStatus;
    return data;
  }
}
