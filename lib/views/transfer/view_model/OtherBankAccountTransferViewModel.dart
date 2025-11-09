/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/transfer/dom/bank_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_request_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_request_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/other_bank_account_transfer.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:tuple/tuple.dart';

class OtherBankAccountTransferViewModel {
  final Ref ref;

  OtherBankAccountTransferViewModel(this.ref);

  Future<TransferTypeResponseDOM> getTransferType(String transferType, String beneficiaryId, String bankCode, String sourceType) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    TransferTypeRequestData requestData =
        TransferTypeRequestData(transferType: await transferType.encrypted(), beneficiaryId: await beneficiaryId.encrypted(), bankCode: await bankCode.encrypted(), drAccountType: await sourceType.encrypted());

    TransferTypeRequestDOM requestDOM =
        TransferTypeRequestDOM(globalRequest: result, data: requestData);

    TransferTypeResponseDOM responseDOM =
        await ref.watch(apiServiceProvider).getTransferTypeList(requestDOM);
    return responseDOM;
  }

  //Get District List New IBMW Service
  Future<DistrictResponseDOM> getDistrictList(String serviceType) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    DistrictRequestDOM requestDOM =
        DistrictRequestDOM(globalRequest: result, serviceType: serviceType);
    DistrictResponseDOM responseDOM = await ref
        .watch(apiServiceProvider)
        .getOtherBankDistrictList(requestDOM);
    return responseDOM;
  }

  //Get Bank List New IBMW Service
  Future<BankResponseDOM> getBankList(String serviceType) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    DistrictRequestDOM requestDOM =
        DistrictRequestDOM(globalRequest: result, serviceType: serviceType);
    BankResponseDOM responseDOM =
        await ref.watch(apiServiceProvider).getOtherBanktList(requestDOM);
    return responseDOM;
  }

  //Get Bank List New IBMW Service
  Future<BranchResponseDOM> getBranchList(
      String serviceType, String disId, String bankId) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    BranchRequestData requestData =
        BranchRequestData(districtId: disId, bankId: bankId, bankType: '');
    BranchRequestDOM requestDOM = BranchRequestDOM(
        globalRequest: result, serviceType: serviceType, data: requestData);
    BranchResponseDOM responseDOM =
        await ref.watch(apiServiceProvider).getOtherBankBranchList(requestDOM);
    return responseDOM;
  }

  //? Get Other Bank Account Transfer
  Future<OtherBankTransferResponseDOM> getOtherBankAccountFTResponse(
      Tuple2<OtherBankTransferRequestData, String> request) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    OtherBankTransferRequestDOM requestDOM = OtherBankTransferRequestDOM(
        globalRequest: result,
        data: request.item1,
        serviceType: await request.item2.encrypted());
    return ref
        .watch(apiServiceProvider)
        .getOtherBankTransferResponse(requestDOM);
  }

  //? Get Other Bank Beneficiary List

  Future<MTBOtherAccountBeneficiaryResponseDOM>
      getOtherBankBeneficiary(String beneficiaryFor) async {
    final beneficiaryForObj = BeneficiaryRequestModel(
        beneficiaryFor: await AppHelper.getEncypted(beneficiaryFor));
    final requestData = MTBOtherAccountBeneficiaryRequestData(
        beneficiaryRequestModel: beneficiaryForObj);
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String serviceType = await AppHelper.getEncypted(beneficiaryFor);
    MTBOtherAccountBeneficiaryRequestDOM requestDOM =
        MTBOtherAccountBeneficiaryRequestDOM(
            globalRequest: result, data: requestData, serviceType: serviceType);

    MTBOtherAccountBeneficiaryResponseDOM responseDOM = await ref
        .watch(apiServiceProvider)
        .getMtbAccountBeneficiary(requestDOM);
    return responseDOM;
  }
}

final viewModelProvider =
    Provider((ref) => OtherBankAccountTransferViewModel(ref));

final getDistrictListProvider =
    FutureProvider.autoDispose.family<DistrictResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getDistrictList(arg);
});

final getBankListProvider =
    FutureProvider.autoDispose.family<BankResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getBankList(arg);
});

final getBranchListProvider = FutureProvider.autoDispose.family
    <BranchResponseDOM, Tuple3<String, String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getBranchList(arg.item1, arg.item2, arg.item3);
});

final getTransferTypeListProvider =
    FutureProvider.autoDispose.family<TransferTypeResponseDOM, Tuple4<String,String,String,String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getTransferType(arg.item1,arg.item2,arg.item3,arg.item4);
});
final getOtherBankTransferResponse = FutureProvider.autoDispose.family<
    OtherBankTransferResponseDOM,
    Tuple2<OtherBankTransferRequestData, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getOtherBankAccountFTResponse(arg);
});

final otherBankBeneficiaryListProvider = FutureProvider.autoDispose.family<
    MTBOtherAccountBeneficiaryResponseDOM,
    String>((ref, arg) async {
  return ref.watch(viewModelProvider).getOtherBankBeneficiary(arg);
});
