import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:tuple/tuple.dart';

class VirtualCardViewModel {
  final Ref ref;
  VirtualCardViewModel(this.ref);

  Future<VirtualCardTypeResp> getVirtualCardType() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getVirtualCardType(
        CommonGlobalRequest(globalRequest: commonGlobalRequest.globalRequest));
  }

  Future<CardPromotionResp> getCardPromotion(
      Tuple2<CardType, CardProducts> item) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getCardPromotion(CardPromotionReq(
        globalRequest: commonGlobalRequest.globalRequest,
        data: CardPromotionReqData(
            cardType: CardPromotionReqCardType(
                id: await '${item.item1.cardTypeId ?? ""}'.encrypted()),
            productType: CardPromotionReqCardType(
                id: await (item.item2.productTypeId ?? "").encrypted()))));
  }

  Future<VirtualCardCustomerRes> getVirtualCustomerDetails(
      Tuple2<AccountInfoData?, CardProducts> arg) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getVirtualCustomerDetails(
        VirtualCardCustomerReq(
            globalRequest: commonGlobalRequest.globalRequest,
            data: VirtualCardCustomerReqData(
                acctNum:
                    await '${arg.item1 != null ? arg.item1!.accountNo : ""}'
                        .encrypted(),
                productType: VirtualCardCustomerReqProductType(
                    id: await '${arg.item2.productTypeId}'.encrypted()))));
  }

  Future<CreateVirtualCardResp> createVirtualCard(
      CreateVirtualCardReqData arg) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).createVirtualCard(CreateVirtualCardReq(
        globalRequest: commonGlobalRequest.globalRequest, data: arg));
  }

  Future<VirtualCardListResp> getVirtualCard() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getVirtualCard(commonGlobalRequest);
  }

  Future<VirtualCardDetailResp> getVirtualCardDetail(
      VirtualCardDetailReqData detailData) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getVirtualCardDetail(
        VirtualCardDetailReq(
            globalRequest: commonGlobalRequest.globalRequest,
            data: detailData));
  }

  Future<CommonGlobalResponse> activeVirtualCard(
      VirtualCardActiveReqData detailData) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getActiveVirtualCard(
        VirtualCardActiveReq(
            globalRequest: commonGlobalRequest.globalRequest,
            data: detailData));
  }

  Future<CommonGlobalResponse> setPinVirtualCard(
      VirtualCardPinReqData detailData) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).getVirtualCardPinUpdate(
        VirtualCardPinReq(
            globalRequest: commonGlobalRequest.globalRequest,
            data: detailData));
  }
}

final viewModelProvider = Provider((ref) => VirtualCardViewModel(ref));

final getVirtualCardTypeProvider =
    FutureProvider.autoDispose<VirtualCardTypeResp>((ref) async {
  return ref.watch(viewModelProvider).getVirtualCardType();
});

final getCardPromotionProvider = FutureProvider.autoDispose
    .family<CardPromotionResp, Tuple2<CardType, CardProducts>>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getCardPromotion(arg);
});

final virtualCustomerDetails = FutureProvider.autoDispose
    .family<VirtualCardCustomerRes, Tuple2<AccountInfoData?, CardProducts>>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getVirtualCustomerDetails(arg);
});

final createVirtualCardProvider = FutureProvider.autoDispose
    .family<CreateVirtualCardResp, CreateVirtualCardReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).createVirtualCard(arg);
});

final virtualCardListProvider =
    FutureProvider.autoDispose<VirtualCardListResp>((ref) async {
  return ref.watch(viewModelProvider).getVirtualCard();
});

final virtualCardDetailProvider = FutureProvider.autoDispose
    .family<VirtualCardDetailResp, VirtualCardDetailReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).getVirtualCardDetail(arg);
});

final activeVirtualCardProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, VirtualCardActiveReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).activeVirtualCard(arg);
});

final pinSetVirtualCardProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, VirtualCardPinReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).setPinVirtualCard(arg);
});
