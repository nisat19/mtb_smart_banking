import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:tuple/tuple.dart';

class MicrositeViewModel {
  final Ref ref;

  MicrositeViewModel(this.ref);

  Future<MicroContentResp> getMicrositeURL(String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getMicrositeURL(
        GlobalRequestServiceType(
            globalRequest: globalRequest, serviceType: type));
  }

  Future<MicrositeRedirectResp> getMicrositeRedirect(
      String url, String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getMicrositeRedirect(
        MicrositeRedirectReq(
            data: MicrositeRedirectReqData(micrositeRedirectUrl: url),
            globalRequest: globalRequest,
            serviceType: await AppHelper.getEncypted(type)));
  }

  Future<MicrositeHistoryResp> fetchMicrositeHistory(String clientId) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getMicrositeHistory(
        GlobalRequestWithClientID(
            globalRequest: globalRequest,
            data: GlobalRequestWithClientIDData(
                clientId: await clientId.encrypted())));
  }

  Future<MicrositeCancelResp> fetchMicrositeCancel(
      String type, String billNo) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getMicrositeCancel(MicrositeCancelReq(
        serviceType: await type.encrypted(),
        globalRequest: globalRequest,
        data: MicrositeCancelReqData(billNo: await billNo.encrypted())));
  }

  Future<MicroPaymentResp> fetchMicroSitePayment(
      MicroPaymentReqData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getMicroSitePayment(
        MicroPaymentReq(globalRequest: globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => MicrositeViewModel(ref));

final micrositeURLProvider = FutureProvider.autoDispose
    .family<MicroContentResp, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getMicrositeURL(arg);
});

final micrositeRedirectProvider = FutureProvider.autoDispose
    .family<MicrositeRedirectResp, Tuple2>((ref, args) async {
  return ref
      .watch(viewModelProvider)
      .getMicrositeRedirect(args.item1, args.item2);
});

final micrositeHistoryProvider = FutureProvider.autoDispose
    .family<MicrositeHistoryResp, String>((ref, args) async {
  return ref.watch(viewModelProvider).fetchMicrositeHistory(args);
});

final micrositeCancelProvider = FutureProvider.autoDispose
    .family<MicrositeCancelResp, Tuple2<String, String>>((ref, args) async {
  return ref
      .watch(viewModelProvider)
      .fetchMicrositeCancel(args.item1, args.item2);
});

final micrositePaymentProvider = FutureProvider.autoDispose
    .family<MicroPaymentResp, MicroPaymentReqData>((ref, args) async {
  return ref.watch(viewModelProvider).fetchMicroSitePayment(args);
});
