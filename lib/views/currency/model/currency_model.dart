import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CurrencyRateRes {
  GlobalResponse? globalResponse;
  List<CurrencyRateResData>? data;

  CurrencyRateRes({this.globalResponse, this.data});

  CurrencyRateRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CurrencyRateResData>[];
      json['Data'].forEach((v) {
        data!.add(CurrencyRateResData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrencyRateResData {
  String? currency;
  String? cashSellRate;
  String? cashBuyRate;
  String? cardPaymentRate;
  String? transferSellRate;
  String? transferBuyRate;

  CurrencyRateResData(
      {this.currency,
      this.cashSellRate,
      this.cashBuyRate,
      this.cardPaymentRate,
      this.transferSellRate,
      this.transferBuyRate});

  CurrencyRateResData.fromJson(Map<String, dynamic> json) {
    currency = json['Currency'];
    cashSellRate = json['CashSellRate'];
    cashBuyRate = json['CashBuyRate'];
    cardPaymentRate = json['CardPaymentRate'];
    transferSellRate = json['TransferSellRate'];
    transferBuyRate = json['TransferBuyRate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Currency'] = currency;
    data['CashSellRate'] = cashSellRate;
    data['CashBuyRate'] = cashBuyRate;
    data['CardPaymentRate'] = cardPaymentRate;
    data['TransferSellRate'] = transferSellRate;
    data['TransferBuyRate'] = transferBuyRate;
    return data;
  }
}
