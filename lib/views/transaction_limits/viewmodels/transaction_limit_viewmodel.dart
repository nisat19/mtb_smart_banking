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
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_limit_details_req.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_limit_details_res.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_list_response_dom.dart';

class TransactionLimitViewmodel {
  final Ref ref;

  TransactionLimitViewmodel(this.ref);

  Future<TransactionListResponseDom> getTransactionList() async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    TransactionListResponseDom responseDOM = await ref
        .watch(apiServiceProvider)
        .getTransactionTypeListResponse(
            CommonGlobalRequest(globalRequest: globalRequest));
    return responseDOM;
  }

  //Transaction Limit Details
  Future<TransactionLimitDetailsResDom> getTransactionLimitDetails(
      String limitProfileId) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final requestData = TransactionLimitDetailsReqData(
        profileId: await limitProfileId.encrypted());

    final request = TransactionLimitDetailsReqDom(
        globalRequest: globalRequest, data: requestData);

    TransactionLimitDetailsResDom responseDOM = await ref
        .watch(apiServiceProvider)
        .getTransactionLimitDetailsResponse(request);
    return responseDOM;
  }
}

final viewModelProvider = Provider((ref) => TransactionLimitViewmodel(ref));

final transactionTypeListProvider = FutureProvider((ref) async {
  return ref.watch(viewModelProvider).getTransactionList();
});

final transactionLimitProvider = FutureProvider.autoDispose
    .family<TransactionLimitDetailsResDom, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getTransactionLimitDetails(arg);
});
