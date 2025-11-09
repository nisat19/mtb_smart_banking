/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/transfer/dom/AccountsCardsDOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/get_card_service_charge_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:tuple/tuple.dart';
import '../../../res/util/app_helper.dart';
import '../../../res/widget/common_widget.dart';
import '../../../services/services_impl.dart';
import '../../model/source_card_model.dart';
import '../../school_fees/model/send_otp_model.dart';

class OwnAccountCardTransferViewModel {
  final Ref ref;

  OwnAccountCardTransferViewModel(this.ref);

  Future<List<CommonModel>> transferType() async {
    final sourceType = [
      CommonModel(id: 0, name: "Account"),
      CommonModel(id: 1, name: "Card")
    ];
    return sourceType;
  }

  Future<List<AccountsCardsDOM>> accountCardList(String sourceType) async {
    List<AccountsCardsDOM> sourceList;
    if (sourceType == 'Account') {
      sourceList = [
        AccountsCardsDOM(
            'MTB Regular Saving', '1311000123325', '12023.56', 'Account'),
        AccountsCardsDOM(
            'MTB Regular Saving Two', '1311000123325', '12023.56', 'Account'),
        AccountsCardsDOM(
            'MTB Regular Saving Three', '1311000123325', '12023.56', 'Account'),
        AccountsCardsDOM(
            'MTB Regular Saving Four', '1311000123325', '12023.56', 'Account')
      ];
    } else {
      sourceList = [
        AccountsCardsDOM(
            'STAFF Credit Card', '4988500002035597', '91248459.56', 'Credit'),
        AccountsCardsDOM('STAFF Prepaid Card Two', '4988500002035597',
            '91248459.56', 'Prepaid'),
        AccountsCardsDOM('STAFF Debit Card Three', '4988500002035597',
            '91248459.56', 'Debit'),
        AccountsCardsDOM('STAFF Credit Card Four', '4988500002035597',
            '91248459.56', 'Credit'),
        AccountsCardsDOM(
            'STAFF Debit Card Five', '4988500002035597', '91248459.56', 'Debit')
      ];
    }
    return sourceList;
  }

  /*Get Transferrable Accounts*/
  Future<Tuple2<List<AccountInfoData>, String>> getTransferableAccounts(
      String type) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String encType = await AppHelper.getEncypted(type);
    SourceAccountReq accountReq = SourceAccountReq(
        globalRequest: result, data: SourceAccountData(prodType: encType));

    return ref.watch(apiServiceProvider).getTransferableAccounts(accountReq);
  }

  /*Get Transferrable Source Cards*/
  Future<Tuple2<List<SourceCardData>, String>> getTransferableCards(
      String type) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    SourceCardReq accountReq =
        SourceCardReq(globalRequest: result, serviceType: await type.encrypted());

    return ref.watch(apiServiceProvider).getTransferableCards(accountReq);
  }

  //Get Selected Card Charges by Arifur Rahaman on 2nd Nov 2023
  /*Get Transferrable Source Cards*/
  Future<GetCardServiceChargeResponseDOM> getCardServiceCharges(
      GetCardServiceChargeRequestData requestData) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    GetCardServiceChargeRequestData rData = GetCardServiceChargeRequestData(
        transactionType:
            await AppHelper.getEncypted(requestData.transactionType),
        maskedCard: await AppHelper.getEncypted(requestData.maskedCard),
        productBin: await AppHelper.getEncypted(requestData.productBin),
        cardAccountNumber:
            await AppHelper.getEncypted(requestData.cardAccountNumber),
        amount: await AppHelper.getEncypted(requestData.amount));
    GetCardServiceChargeRequestDOM accountReq =
        GetCardServiceChargeRequestDOM(globalRequest: result, data: rData);

    return ref.watch(apiServiceProvider).getCardServiceCharge(accountReq);
  }

  //Get OtpResponse
  Future<SendOTPRes?> getOwnFtOTP(SendOTPData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    SendOTPReq req = SendOTPReq(globalRequest: result, data: data);
    return ref.watch(apiServiceProvider).getFeesOTP(req);
  }

  //Request For MTB FT
  //Get OtpResponse
  Future<OwnTransferResponseDOM?> getOwnFTRequestResponse(
      Tuple2<OwnTransferRequestData, String> request) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    OwnTransferRequestDOM req = OwnTransferRequestDOM(
        globalRequest: result,
        data: OwnTransferRequestData(
            beneficiaryId:
                await request.item1.beneficiaryId.toString().encrypted(),
            beneficiaryName:
                await request.item1.beneficiaryName.toString().encrypted(),
            beneficiaryNickName:
                await request.item1.beneficiaryNickName.toString().encrypted(),
            isSavedAsBeneficiary: request.item1.isSavedAsBeneficiary,
            drAccountNo: await request.item1.drAccountNo.toString().encrypted(),
            drAccountType:
                await request.item1.drAccountType.toString().encrypted(),
            crAccountNo: await request.item1.crAccountNo.toString().encrypted(),
            crAccountType:
                await request.item1.crAccountType.toString().encrypted(),
            transferAmount:
                await request.item1.transferAmount.toString().encrypted(),
            vat: await request.item1.vat.toString().encrypted(),
            serviceCharge:
                await request.item1.serviceCharge.toString().encrypted(),
            remarks: await request.item1.remarks.toString().encrypted(),
            currency: await request.item1.currency.toString().encrypted(),
            clientID: await request.item1.clientID.toString().encrypted(),
            otpServiceVerification: request.item1.otpServiceVerification),
        serviceType: request.item2);
    return ref.watch(apiServiceProvider).getOwnTransferResponse(req);
  }
}

final viewModelProvider =
    Provider((ref) => OwnAccountCardTransferViewModel(ref));

final transferTypeProvider =
    FutureProvider.autoDispose<List<CommonModel>>((ref) async {
  return ref.watch(viewModelProvider).transferType();
});

final transferSourceProvider = FutureProvider.autoDispose
    .family<List<AccountsCardsDOM>, String>((ref, arg) async {
  return ref.watch(viewModelProvider).accountCardList(arg);
});
final mtbSourceAccountsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<AccountInfoData>, String>, String>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableAccounts(arg);
});

final sourceTransferrableCardsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<SourceCardData>, String>, AccountType>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableCards('fast_fund_new');
});

final destinationTransferrableCardsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<SourceCardData>, String>, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableCards(arg);
});

final getCardServiceCharge = FutureProvider.autoDispose
    .family<GetCardServiceChargeResponseDOM, GetCardServiceChargeRequestData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getCardServiceCharges(arg);
});
final transferOTPProvider = FutureProvider.autoDispose
    .family<SendOTPRes?, SendOTPData>((ref, arg) async {
  return ref.watch(viewModelProvider).getOwnFtOTP(arg);
});

final ownAccountCardTransferResponse = FutureProvider.autoDispose.family<
    OwnTransferResponseDOM?,
    Tuple2<OwnTransferRequestData, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getOwnFTRequestResponse(arg);
});

/*
final otherInfoProvider =
FutureProvider.autoDispose.family<OtherInfoResp, OtherInfoData>(
        (ref, arg) async {
      return ref.watch(viewModelProvider).addOtherInfo(arg);
    });*/
