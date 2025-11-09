import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/loan_info/model/loan_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class FundTxnViewModel {
  final Ref ref;
  FundTxnViewModel(this.ref);

  Future<FundTxnHistory> fetchFundTxnHistory() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getFundTxnHistory(commonGlobalRequest);
  }

  Future<FundTxnAccountInfo> fetchFundTxnAccount() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref
        .watch(apiServiceProvider)
        .getFundTxnAccountInfo(commonGlobalRequest);
  }

  Future<FundTxnDisburseRes> fetchFundTxnDisburse(DisburseReqData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).getFundTxnDisburse(FundTxnDisburseReq(
        data: data, globalRequest: commonGlobalRequest.globalRequest));
  }
}

final viewModelProvider = Provider((ref) => FundTxnViewModel(ref));

final fundTxnHistoryProvider =
    FutureProvider.autoDispose<FundTxnHistory>((ref) async {
  return ref.watch(viewModelProvider).fetchFundTxnHistory();
});

final fundTxnAccountProvider =
    FutureProvider.autoDispose<FundTxnAccountInfo>((ref) async {
  return ref.watch(viewModelProvider).fetchFundTxnAccount();
});

final fundTxnDisbursProvider =
    FutureProvider.autoDispose.family<FundTxnDisburseRes, DisburseReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchFundTxnDisburse(arg);
});
