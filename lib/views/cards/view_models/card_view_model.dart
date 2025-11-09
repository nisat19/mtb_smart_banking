import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_status_change_req_response.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/models/card_reward.dart';
import 'package:mtb_smart_banking/views/cards/models/card_tap_balance.dart';
import 'package:mtb_smart_banking/views/cards/models/card_endorsment.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/school_fees/model/card_balance_model.dart';
import 'package:tuple/tuple.dart';

import '../../cash_by_code/model/cash_by_code_generate_request.dart';
import '../../cash_by_code/model/cash_by_code_generate_response.dart';

class CardViewModel {
  final Ref ref;
  CardViewModel(this.ref);

  Future<CardSummaryResponse?> getCardSummaryData(String serviceType) async {
    String serviceTypeEnc = await serviceType.encrypted();
    if (await ConnectionStatusSingleton.getInstance().checkConnection()) {
      final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
      return ref.watch(apiServiceProvider).getCardSummary(
          GlobalRequestServiceType(
              globalRequest: globalRequest, serviceType: serviceTypeEnc));
    } else {
      return CardSummaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  "Internet is not available.  Please try again"));
    }
  }

  Future<CreditCardDetailResponse?> getCardDetailData(
      String cardNo, String cardMaskNo) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCardDetail(CardDetailRequest(
        globalRequest: globalRequest,
        data:
            CardDetailRequestData(cardPAN: cardMaskNo, cardAccountNo: cardNo)));
  }

  Future<CardStatementResponse?> getCardStatementData(
      String statementType) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCardStatement(CardStatementRequest(
        globalRequest: globalRequest,
        data: CardStatementData(
            accountOrCardNo: ref.read(selectedCardSummaryInfo).accountNumber,
            fromDate: await "".encrypted(),
            month: await "".encrypted(),
            noOfTrx: await "10".encrypted(),
            statementType: await statementType.encrypted(),
            toDate: await "".encrypted(),
            year: await "".encrypted())));
  }

  Future<CardEndorsementResponse?> getCardEndorsmentInfo(
      String cardPAN, String clientId) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardEndorsementRequest requestDOM = CardEndorsementRequest(
        globalRequest: globalRequest,
        data: CardEndorsementReqData(cardPAN: cardPAN, clientId: clientId));

    CardEndorsementResponse? responseDOM =
        await ref.watch(apiServiceProvider).getCardEndorsment(requestDOM);
    return responseDOM;
  }

  Future<CardTapBalanceResponse?> getCardTapBalanceInfo(
      String balanceFor, String moduleType) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardTapBalanceRequest requestDOM = CardTapBalanceRequest(
        globalRequest: globalRequest,
        balanceFor: balanceFor,
        moduleType: moduleType);

    CardTapBalanceResponse? responseDOM =
        await ref.watch(apiServiceProvider).getCardTapBalance(requestDOM);
    return responseDOM;
  }

  Future<CardRewardRes> getCardRewardInfo(String clientId, String cardPan) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    String encClientId = await clientId.encrypted();
    CardRewardReq requestDOM = CardRewardReq(
        globalRequest: globalRequest,
        data: CardRewardReqData(
          cardPan: await cardPan.encrypted(),
          clientId: encClientId));

    CardRewardRes responseDOM =
        await ref.watch(apiServiceProvider).getCardReward(requestDOM);
    return responseDOM;
  }

  Future<AvailableCardResp> fetchAvailableCards() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    return ref
        .watch(apiServiceProvider)
        .getAvailableCards(CommonGlobalRequest(globalRequest: result));
  }

  Future<CommonGlobalResponse> addSelfCardInfo(AvailableCardData data,
      OTPServiceVerification otpServiceVerification) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    AddSelfCardReq requestDOM = AddSelfCardReq(
        globalRequest: globalRequest,
        data: AddSelfCardData(
            cardPAN: data.cardPan,
            clientId: data.clientId,
            oTPServiceVerification: otpServiceVerification));

    CommonGlobalResponse responseDOM =
        await ref.watch(apiServiceProvider).addSelfCard(requestDOM);
    return responseDOM;
  }

  // get card summary by status
  Future<CardSummaryByStatusResponseModel> getCardSummaryByStatusListResponse(
      CardSummaryByStatusReqData cardStatusData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardSummaryByStatusRequestModel requestDOM =
        CardSummaryByStatusRequestModel(
            globalRequest: globalRequest, data: cardStatusData);

    CardSummaryByStatusResponseModel responseDOM = await ref
        .watch(apiServiceProvider)
        .getCardSummaryByStatusList(requestDOM);
    return responseDOM;
  }

  //change card status
  Future<CommonGlobalResponse> getCardStatusChangeReqResponse(
      CardStatusChangeData changeData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    CardStatusChangeRequestModel requestDOM = CardStatusChangeRequestModel(
        globalRequest: globalRequest, data: changeData);

    CommonGlobalResponse responseDOM = await ref
        .watch(apiServiceProvider)
        .getCardStatusChangeResponse(requestDOM);
    return responseDOM;
  }

  Future<CashByCodeGenerateResponse?> getCashByCodeGeneratedResData(
      CashByCodeData codeData, OTPServiceVerification otpData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    return ref.watch(apiServiceProvider).getCashByCodeGeneratedResponseData(
        CashByCodeGenerateRequest(
            globalRequest: globalRequest,
            data: codeData));
  }
  //Card Balance
  Future<CardBalanceResponse?> getCardBalance(String cardPAN) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    CardBalanceRequest reqModel = CardBalanceRequest(
        globalRequest: result, data: BalanceReqData(cardPAN: cardPAN));

    return ref.watch(apiServiceProvider).getCardBalance(reqModel);
    }
}

final viewModelProvider = Provider((ref) => CardViewModel(ref));

final cardListProvider = FutureProvider.autoDispose
    .family<CardSummaryResponse?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardSummaryData(arg);
});

final cardDetailProvider = FutureProvider.autoDispose
    .family<CreditCardDetailResponse?, Tuple2>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardDetailData(arg.item1, arg.item2);
});

final cardStatementProvider = FutureProvider.autoDispose
    .family<CardStatementResponse?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardStatementData(arg);
});

final cardEndorsementProvider = FutureProvider.autoDispose
    .family<CardEndorsementResponse?, Tuple2>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getCardEndorsmentInfo(arg.item1, arg.item2);
});

final cardTapBalanceProvider = FutureProvider.autoDispose
    .family<CardTapBalanceResponse?, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getCardTapBalanceInfo(arg.item1, arg.item2);
});

final cardRewardProvider =
    FutureProvider.autoDispose.family<CardRewardRes, Tuple2<String, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardRewardInfo(arg.item1, arg.item2);
});

final availableCardsProvider =
    FutureProvider.autoDispose<AvailableCardResp>((ref) async {
  return ref.watch(viewModelProvider).fetchAvailableCards();
});

final addSelfCardProvider = FutureProvider.autoDispose.family<
    CommonGlobalResponse,
    Tuple2<AvailableCardData, OTPServiceVerification>>((ref, arg) async {
  return ref.watch(viewModelProvider).addSelfCardInfo(arg.item1, arg.item2);
});

final cardStatusChangeProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, CardStatusChangeData>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardStatusChangeReqResponse(arg);
});

final cardSummaryByStatusListProvider = FutureProvider.autoDispose
    .family<CardSummaryByStatusResponseModel, CardSummaryByStatusReqData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getCardSummaryByStatusListResponse(arg);
});


final cashByCodeGenerateProvider = FutureProvider.autoDispose
    .family<CashByCodeGenerateResponse?, Tuple2>((ref, arg) async {
  return ref.watch(viewModelProvider).getCashByCodeGeneratedResData(arg.item1, arg.item2);
});

final cardBalanceProvider = FutureProvider.autoDispose
    .family<CardBalanceResponse?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardBalance(arg);
});
