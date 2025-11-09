/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/card_pin_service/models/card_pin_reset_change_req.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardPinServiceViewmodel {
  final Ref ref;

  CardPinServiceViewmodel(this.ref);

  Future<CommonGlobalResponse> getCardPINServiceRsponse(CardPinResetChangeReqData requestData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final reqDom =
        CardPinResetChangeReq(globalRequest: globalRequest, data: requestData);

    CommonGlobalResponse responseDOM =
        await ref.watch(apiServiceProvider).getCardPINServiceResponse(reqDom);
    return responseDOM;
  }
}

final viewModelProvider = Provider((ref) => CardPinServiceViewmodel(ref));

final cardsPinServiceProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse?, CardPinResetChangeReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardPINServiceRsponse(arg);
});
