/*
 * Created on Wed Dec 11 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_response.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_stop_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_final.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_list_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:tuple/tuple.dart';

class Airportserviceviewmodel {
  final Ref ref;

  Airportserviceviewmodel(this.ref);

  Future<AirportServiceRequestListResponseDom> getRequestedAirportServiceList(
      AirportServiceType airportServiceType) async {
    log('API Call Begin >>>>>>>>>');
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequestInnerModel globalRequestInnerModel =
        GlobalRequestInnerModel(globalRequest: globalRequest);

    return ref
        .watch(apiServiceProvider)
        .getAirportRequestedList(globalRequestInnerModel, airportServiceType);
  }

  //Cancel Airport Service Request
  Future<CommonGlobalResponse> getRequestedAirportServiceCancelRequest(
      String serviceId, String cancelReason) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final requestData = AirportRequestStopReqData(
        id: await serviceId.encrypted(),
        reason: await cancelReason.encrypted());

    final request =
        AirportRequestStopReq(globalRequest: globalRequest, data: requestData);

    return ref.watch(apiServiceProvider).getAirportServiceRequestDOM(request);
  }

  //Get Airport Service Request Data
  Future<AirportServiceRequestDataDOM> getAirportServiceData() async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final request = GlobalRequestInnerModel(globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getAirportServiceRequestData(request);
  }

  //Get Airport Service Request Final Data
  Future<AirportRequestResponseDom> getAirportServiceFinalRequestData(
      AirportServiceRequestFinalData airportServiceRequestFinalData,
      AirportServiceType airportServiceType) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final finalRequest = AirportServiceRequestFinal(
        globalRequest: globalRequest, data: airportServiceRequestFinalData);

    return ref
        .watch(apiServiceProvider)
        .getAirportServicePlaceRequest(finalRequest, airportServiceType);
  }
}

final viewModelProvider = Provider((ref) => Airportserviceviewmodel(ref));

final isAirportRequestListRefreshProvider = StateProvider<int>((ref) => 0);
final airportServiceRequestedListProvider = FutureProvider.autoDispose.family<
    AirportServiceRequestListResponseDom?,
    Tuple2<AirportServiceType, int>>((ref, arg) async {
  return ref.watch(viewModelProvider).getRequestedAirportServiceList(arg.item1);
}, dependencies: [isAirportRequestListRefreshProvider]);

final airportServiceRequestCancelProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getRequestedAirportServiceCancelRequest(arg.item1, arg.item2);
});

final airportServiceRequestDataProvider =
    FutureProvider.autoDispose<AirportServiceRequestDataDOM>((ref) async {
  return ref.watch(viewModelProvider).getAirportServiceData();
});

final airportServiceFinalRequestProvider = FutureProvider.autoDispose.family<
        AirportRequestResponseDom,
        Tuple2<AirportServiceRequestFinalData, AirportServiceType>>(
    (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getAirportServiceFinalRequestData(arg.item1, arg.item2);
});
