import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/users/model/user_id_recovery_final.dart';
import 'package:mtb_smart_banking/views/users/model/user_id_recovery_mobile_request.dart';
import 'package:mtb_smart_banking/views/users/model/user_model.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:tuple/tuple.dart';

// final userDataProvider = FutureProvider.autoDispose<List<UserModel>>((ref) async {
//   return ref.watch(apiProvider).getUsers();
// });

class UserViewModel {
  final Ref ref;
  UserViewModel(this.ref);

  Future<List<UserModel>> getUsers(int id) async {
    return ref.watch(apiServiceProvider).getUsers();
  }

  //Verify Mobile Number for User ID Recovery
  Future<UserIdRecoveryMobileResponseDOM> getVerifyMobileNumberForRecoverUserId(
      String mobileNumber, String otpRefCode) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    final data = UserIdRecoveryMobileRequestData(
        mobileNo: await mobileNumber.encrypted(),
        oTPReferenceCode: await otpRefCode.encrypted());
    final requestData =
        UserIdRecoveryMobileRequestDOM(globalRequest: result, data: data);
    return ref.watch(apiServiceProvider).getVerifyMobileNoUserId(requestData);
  }

  //Recover User ID
  Future<UserIdRecoveryFinalResponseDOM> getRecoverUserId(
      String mobileNumber, String otpRefCode, String verificationCode) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    final data = UserIdRecoveryFinalData(
        mobileNo: await mobileNumber.encrypted(),
        oTPReferenceCode: await otpRefCode.encrypted(),
        verificationCode: await verificationCode.encrypted());
    final requestData =
        UserIdRecoveryFinalRequestDOM(globalRequest: result, data: data);
    return ref.watch(apiServiceProvider).getRecoverUserIdResponse(requestData);
  }
}

final viewModelProvider = Provider((ref) => UserViewModel(ref));

// FutureProvider.autoDispose<List<UserModel>> userListProvider =
//     FutureProvider((ref) async => ref.watch(viewModelProvider).getUsers());

final userListProvider = FutureProvider.autoDispose
    .family<List<UserModel>, Tuple2<String, int>>((ref, arg) async {
  return ref.watch(viewModelProvider).getUsers(arg.item2);
});

final verifyUserMobileNoForRecoverProvider = FutureProvider.autoDispose
    .family<UserIdRecoveryMobileResponseDOM, Tuple2<String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getVerifyMobileNumberForRecoverUserId(arg.item1, arg.item2);
});

final recoverUserIdProvider = FutureProvider.autoDispose
    .family<UserIdRecoveryFinalResponseDOM, Tuple3<String, String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getRecoverUserId(arg.item1, arg.item2, arg.item3);
});
