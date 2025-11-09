import 'package:mtb_smart_banking/views/model/global_request.dart';

class EcommerceAccountUpdateReqDOM {
  GlobalRequest? globalRequest;
  EcommerceAccountUpdateReqData? data;

  EcommerceAccountUpdateReqDOM({this.globalRequest, this.data});

  EcommerceAccountUpdateReqDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? EcommerceAccountUpdateReqData.fromJson(json['Data'])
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

class EcommerceAccountUpdateReqData {
  bool? isAllAccountSelected;
  String? selectedAccounts;

  EcommerceAccountUpdateReqData(
      {this.isAllAccountSelected, this.selectedAccounts});

  EcommerceAccountUpdateReqData.fromJson(Map<String, dynamic> json) {
    isAllAccountSelected = json['IsAllAccountSelected'];
    selectedAccounts = json['SelectedAccounts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsAllAccountSelected'] = isAllAccountSelected;
    data['SelectedAccounts'] = selectedAccounts;
    return data;
  }
}
