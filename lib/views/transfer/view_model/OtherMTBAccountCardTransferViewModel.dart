/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/transfer/dom/account_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/card_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:tuple/tuple.dart';

class OtherMTBAccountCardTransferViewModel {
  final Ref ref;

  OtherMTBAccountCardTransferViewModel(this.ref);

  /*Get MTB  Accounts Beneficiary*/
  Future<Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>>
      getMtbAccountBenProvider(String beneficiaryFor) async {
    final beneficiaryForObj = BeneficiaryRequestModel(
        beneficiaryFor: await AppHelper.getEncypted(beneficiaryFor));
    final requestData = MTBOtherAccountBeneficiaryRequestData(
        beneficiaryRequestModel: beneficiaryForObj);
    final result =
        await AppHelper.getGlobalRequestModel(ref, '');

    String serviceType = await AppHelper.getEncypted(beneficiaryFor);
    MTBOtherAccountBeneficiaryRequestDOM requestDOM =
        MTBOtherAccountBeneficiaryRequestDOM(
            globalRequest: result,
            data: requestData,
            serviceType: serviceType);

    MTBOtherAccountBeneficiaryResponseDOM responseDOM = await ref
        .watch(apiServiceProvider)
        .getMtbAccountBeneficiary(requestDOM);
    return Tuple2(
        responseDOM.data ?? [],
        await AppHelper.getDecrypted(
            responseDOM.globalResponse.executionMessage ?? ""));
    }

  Future<AccountHolderNameResponseDOM?> getAccountHolderNameProvider(
      String accountNumber) async {
    final globalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');

    String accountNo = await AppHelper.getEncypted(accountNumber);
    
    AccountHolderNameRequestDOM requestDOM = AccountHolderNameRequestDOM(
        accountNumber: accountNo,
        channelId: globalRequest.channelId,
        sID: globalRequest.sID,
        encryptedToken: globalRequest.encryptedToken);

    AccountHolderNameResponseDOM? responseDOM =
        await ref.watch(apiServiceProvider).getAccountHolderName(requestDOM);
    return responseDOM;
    }
  //Get Account Holder Name New IBMW Service
Future<AccountHolderNameServiceResponseDOM> getAccountHolderNameNewService(
    String accountNo) async {
  final accountData = AccountHolderNewServiceData(
      accountNo: await AppHelper.getEncypted(accountNo));

  final result =
      await AppHelper.getGlobalRequestModel(ref, '');

  AccountHolderNameNewRequestDOM requestDOM = AccountHolderNameNewRequestDOM(
      globalRequest: result,
      data: accountData);

  AccountHolderNameServiceResponseDOM responseDOM = await ref
      .watch(apiServiceProvider)
      .getAccountHolderNameIBMW(requestDOM);
  return responseDOM;
}


  //Get Card Holder Name New IBMW Service
Future<CardHolderNameNewResponsetDOM> getCardHolderNameNewService(
    String cardNo,String bankType) async {
  final cardData = CardHolderNameNewResquestData(
      cardNo: await AppHelper.getEncypted(cardNo),bankType: await AppHelper.getEncypted(bankType));

  final result =
      await AppHelper.getGlobalRequestModel(ref, '');

  CardHolderNameNewRequestDOM requestDOM = CardHolderNameNewRequestDOM(
      globalRequest: result,
      data: cardData);

  CardHolderNameNewResponsetDOM responseDOM = await ref
      .watch(apiServiceProvider)
      .getCardHolderNameIBMW(requestDOM);
  return responseDOM;
}
}



final viewModelProvider =
    Provider((ref) => OtherMTBAccountCardTransferViewModel(ref));

final mtbAccountBenProvider = FutureProvider.autoDispose.family<
    Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>,
    String>((ref, arg) async {
  return ref.watch(viewModelProvider).getMtbAccountBenProvider(arg);
});

final mtbAccountHolderNameProvider = FutureProvider.autoDispose
    .family<AccountHolderNameResponseDOM?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getAccountHolderNameProvider(arg);
});

final mtbAccountHolderNameIBMWProvider = FutureProvider.autoDispose
    .family<AccountHolderNameServiceResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getAccountHolderNameNewService(arg);
});

final mtbCardHolderNameIBMWProvider = FutureProvider.autoDispose
    .family<CardHolderNameNewResponsetDOM, Tuple2<String,String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardHolderNameNewService(arg.item1,arg.item2);
});
