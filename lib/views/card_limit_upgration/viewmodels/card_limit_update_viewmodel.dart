/*
 * Created on Tue Oct 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_dom.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_update_dom.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardLimitUpdateViewmodel {
  final Ref ref;

  CardLimitUpdateViewmodel(this.ref);

  //Get Existing Card Limit
  Future<CardLimitResponse> getCardLimitProfileResponse(String cardNo) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardLimitRequestData requestData = CardLimitRequestData(cardPAN: cardNo);

    final reqDom =
        CardLimitRequest(globalRequest: globalRequest, data: requestData);

    CardLimitResponse responseDOM =
        await ref.watch(apiServiceProvider).getCardCurrentLimitProfile(reqDom);
    return responseDOM;
  }

  //Update Card Limit Profile
  Future<CommonGlobalResponse> getCardLimitUpdateResponse(
      CardLimitUpdateRequestData limitData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardLimitUpdateRequest requestData =
        CardLimitUpdateRequest(globalRequest: globalRequest, data: limitData);

    CommonGlobalResponse responseDOM = await ref
        .watch(apiServiceProvider)
        .getCardCurrentLimitUpdate(requestData);
    return responseDOM;
  }
}

final viewModelProvider = Provider((ref) => CardLimitUpdateViewmodel(ref));

final cardLimitProfileProvider = FutureProvider.autoDispose
    .family<CardLimitResponse, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardLimitProfileResponse(arg);
});

final cardLimitUpdateProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, CardLimitUpdateRequestData>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardLimitUpdateResponse(arg);
});
