/*Get Card Category List*/
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/card_offer_erchant_list_response_dom.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/card_offer_merchant_list_request_dom.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/offer_category_list_response.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardOfferViewModel {
  final Ref ref;

  CardOfferViewModel(this.ref);

  Future<OfferCategoryListResponse> getCardOfferCategoryList() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequestInnerModel request =
        GlobalRequestInnerModel(globalRequest: result);

    return ref.watch(apiServiceProvider).getCardOfferCategoryList(request);
    }

  //Get Merchant List card offer
  Future<CardOfferMerchantListResponseDom> getCardOfferMerchantList(
      CategoryList categoryList) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    CardOfferMerchantListRequestData data = CardOfferMerchantListRequestData(
        merchantId: categoryList.categoryId.toString(), parentCategory: categoryList.name);
    CardOfferMerchantListRequestDom requestDom =
        CardOfferMerchantListRequestDom(globalRequest: result, data: data);

    return ref.watch(apiServiceProvider).getCardOfferMerchantList(requestDom);
    }
}

final viewModelProvider = Provider((ref) => CardOfferViewModel(ref));

final cardOfferCategoryListProvider =
    FutureProvider.autoDispose<OfferCategoryListResponse>((ref) async {
  return ref.watch(viewModelProvider).getCardOfferCategoryList();
});

final cardOfferMerchatListProvider =
    FutureProvider.autoDispose.family<CardOfferMerchantListResponseDom,CategoryList>((ref,arg) async {
  return ref.watch(viewModelProvider).getCardOfferMerchantList(arg);
});
