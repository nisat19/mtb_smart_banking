import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/currency/model/currency_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class CurrencyViewModel {
  final Ref ref;
  CurrencyViewModel(this.ref);

  Future<CurrencyRateRes> fetchCurrencyRate() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getCurrencyRate(commonGlobalRequest);
  }
}

final viewModelProvider = Provider((ref) => CurrencyViewModel(ref));

final currencyRateProvider =
    FutureProvider.autoDispose<CurrencyRateRes>((ref) async {
  return ref.watch(viewModelProvider).fetchCurrencyRate();
});
