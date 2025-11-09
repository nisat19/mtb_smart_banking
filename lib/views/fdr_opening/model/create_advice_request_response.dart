
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CreateAdviceRequestModel{ 
  GlobalRequest? globalRequest;
  CreateAdviceRequestData? data;//CreateAdviceRequestData

  CreateAdviceRequestModel({this.globalRequest, this.data});

  CreateAdviceRequestModel .fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? CreateAdviceRequestData.fromJson(json['Data']) : null;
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


class CreateAdviceRequestData {
  String? accountNo;
  String? transactionId;
  String? invoiceId;
  String? type;
  String? fromDate;
  String? todate;
  
  CreateAdviceRequestData({ this.accountNo,  this.transactionId, this.invoiceId, this.type, this.fromDate, this.todate});

  CreateAdviceRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    transactionId = json['TransactionId'];
    invoiceId = json['InvoiceId'];
    type = json['Type'];
    fromDate = json['FromDate'];
    todate = json['Todate'];
 
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['TransactionId'] = transactionId;
    data['InvoiceId'] = invoiceId;
    data['Type'] = type;
    data['FromDate'] = fromDate;
    data['Todate'] = todate;
   
    return data;
  }
}


//response of account product creation

class CreateAdviseResponseModel {
  GlobalResponse? globalResponse;
  CreateAdviseResponseData? data;

  CreateAdviseResponseModel({this.globalResponse, this.data});

  CreateAdviseResponseModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? CreateAdviseResponseData.fromJson(json['Data']) : null;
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

class CreateAdviseResponseData {
  String? advise;
  CreateAdviseResponseData({this.advise});

  CreateAdviseResponseData.fromJson(Map<String, dynamic> json) {

    advise = json['Advise'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Advise'] = advise;
    return data;
  }

}

