import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_add_req_response.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_info_response.dart';

class TaxReturnSubmitViewModel {
  final Ref ref;
  TaxReturnSubmitViewModel(this.ref);
  // tax return details
  Future<TaxReturnInfoResponse> getTaxInfoSubmitDetailsResponse() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .getTaxInfoDetailsResponse(requestInnerModel);
  }

   // tax return Summary
  Future<TaxSummaryResponse> getTaxReturnSummaryListResponse() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .getTaxReturnSummaryResponse(requestInnerModel);
  }

  Future<TaxReturnAddResponseData> getTaxReturnSubmitResponse(
      TaxReturnAddRequestData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).addTaxReturnRequest(
        TaxReturnAddRequest(globalRequest: globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => TaxReturnSubmitViewModel(ref));

final taxInfoDetailsProvider =
    FutureProvider.autoDispose<TaxReturnInfoResponse>((ref) async {
  return ref
      .watch(viewModelProvider)
      .getTaxInfoSubmitDetailsResponse(); //tumpa
});

final taxReturnSummaryProvider =
    FutureProvider.autoDispose<TaxSummaryResponse>((ref) async {
  return ref
      .watch(viewModelProvider)
      .getTaxReturnSummaryListResponse(); //tumpa
});

final taxReturnSubmitProvider = FutureProvider.autoDispose
    .family<TaxReturnAddResponseData, TaxReturnAddRequestData>((ref, args) async {
  return ref.watch(viewModelProvider).getTaxReturnSubmitResponse(args);
});