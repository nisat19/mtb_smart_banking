/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/last_sixmonth_transaction_response.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_request.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_response.dart';
import 'package:tuple/tuple.dart';

class TransactionTrackerViewModel {
  final Ref ref;
  TransactionTrackerViewModel({
    required this.ref,
  });

  /*Get Transferrable Source Cards*/
  Future<LastSixMonthTransactionResponse>
      getLastSixMonthTransactionData() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    CommonGlobalRequest requestData =
        CommonGlobalRequest(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .getLastSixMonthTransactionData(requestData);
    }

  /*
  Get Transaction Monthly Details */
  /*Get Transferrable Source Cards*/
  Future<MonthlyTransactionDetalisResponseDOM> getMonthlyTransactionDetails(
      String month, String year) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    MonthlyTransactionDetalisRequestData data =
        MonthlyTransactionDetalisRequestData(
            month: await month.encrypted(), year: await year.encrypted());
    MonthlyTransactionDetalisRequestDOM requestData =
        MonthlyTransactionDetalisRequestDOM(
            globalRequest: result, data: data);

    return ref
        .watch(apiServiceProvider)
        .getMonthlyTransactionDetails(requestData);
    }
}

final viewModelProvider =
    Provider((ref) => TransactionTrackerViewModel(ref: ref));

final getLastSixMonthTransactionData =
    FutureProvider.autoDispose<LastSixMonthTransactionResponse>((ref) async {
  return ref.watch(viewModelProvider).getLastSixMonthTransactionData();
});

final getMonthlyTranactionData = FutureProvider.autoDispose.family
    <MonthlyTransactionDetalisResponseDOM, Tuple2<String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getMonthlyTransactionDetails(arg.item1, arg.item2);
});
