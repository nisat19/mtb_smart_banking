import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/create_advice_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/customer_nominee_info_request.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';

class FdrOpeningViewModel {
  final Ref ref;
  FdrOpeningViewModel(this.ref);

  Future<DepositLinkAccountResponseModel> getDepositInfoDetailsResponse(
      DepositLinkAccountRequestData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    DepositLinkAccountRequestModel req = DepositLinkAccountRequestModel(
        globalRequest: globalRequest, data: data);
    return ref.watch(apiServiceProvider).getDepositLinkAccountDetails(req);
  }

  Future<DepositAccountProductInfoV2Response>
      getAccountProductInfoV2DetailsResponse(
          DepositProductInfoRequestData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getAccountProductInfoV2Details(
        DepositAccountProductInfoRequestModel(
            globalRequest: globalRequest, data: data));
  }

  Future<CustomerAndNomineeInfoResponseModel>
      getCustomerNomineeInfoDetailsResponse(
          CustomerAndNomineeInfoData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCustomerNomineeInfoDetails(
        CustomerAndNomineeInfoRequestModel(
            globalRequest: globalRequest, data: data));
  }

  Future<AccountProductBankingReqponseModel>
      getLoadAccountProductBankingResponse(
          LoadAccountProductBankingRequestData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getLoadAccountProductBanking(
        AccountProductBankingRequestModel(
            globalRequest: globalRequest, data: data));
  }

  Future<CreateAccountProductResponseModel>
      getCreateAccountProductInfoResponse(
          CreateAccountRequestData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCreateAccountProductInfo(
        DepositCreationRequestModel(
            globalRequest: globalRequest, data: data));
  }

  Future<CreateAdviseResponseModel>
      getCreateAdvicetInfoResponse(
          CreateAdviceRequestData data) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCreateAdvicetInfo(
        CreateAdviceRequestModel(
            globalRequest: globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => FdrOpeningViewModel(ref));

final depositInfoProvider = FutureProvider.autoDispose
    .family<DepositLinkAccountResponseModel, DepositLinkAccountRequestData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getDepositInfoDetailsResponse(arg);
});

final accountProductInfoProvider = FutureProvider.autoDispose
    .family<DepositAccountProductInfoV2Response, DepositProductInfoRequestData>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getAccountProductInfoV2DetailsResponse(arg);
});

final customerNomineeInfoProvider = FutureProvider.autoDispose
    .family<CustomerAndNomineeInfoResponseModel, CustomerAndNomineeInfoData>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getCustomerNomineeInfoDetailsResponse(arg);
});

final loadAccountProductBankingProvider = FutureProvider.autoDispose
    .family<AccountProductBankingReqponseModel, LoadAccountProductBankingRequestData>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getLoadAccountProductBankingResponse(arg);
});

final createDepositProductResProvider = FutureProvider.autoDispose
    .family<CreateAccountProductResponseModel, CreateAccountRequestData>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getCreateAccountProductInfoResponse(arg);
});

final createAdviceProvider = FutureProvider.autoDispose
    .family<CreateAdviseResponseModel, CreateAdviceRequestData>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getCreateAdvicetInfoResponse(arg);
});