import 'dart:convert';

import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';

class ServiceHepler {
  static Future<List<AccountData>> getDeceyptedAccountList(
      List<AccountData> data) async {
    List<AccountData> tempData = [];
    if (data.isNotEmpty) {
      for (int i = 0; i < data.length; i++) {
        AccountData accountData = data[i];
        if (accountData.accountModule == "CARD") {
          accountData.accountNumber = accountData.accountNumber != null
              ? await accountData.accountNumber!.decrypted()
              : accountData.accountNumber;
        }
        tempData.add(accountData);
      }
    }
    return tempData;
  }

  static Future<VirtualCardDetailResp> getDeceyptedVirtualCardDetail(
      VirtualCardDetailResp data) async {
    if (data.data == null) return data;

    return VirtualCardDetailResp(
        globalResponse: data.globalResponse,
        data: VirtualCardListRespData(
          nameOnCard: await data.data!.nameOnCard!.decrypted(),
          cardNum: await data.data!.cardNum!.decrypted(),
          clientId: await data.data!.clientId!.decrypted(),
          status: await data.data!.status!.decrypted(),
          cvv: await data.data!.cvv!.decrypted(),
          expDate: await data.data!.expDate!.decrypted(),
          cardTypeId: await data.data!.cardTypeId!.decrypted(),
          prodTypeId: await data.data!.prodTypeId!.decrypted(),
        ));
  }

  static Future<UserProfileResult> getUserProfileResult(
      UserProfileResult data) async {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);

    if (data.data == null) return data;

    return UserProfileResult(
        globalResponse: data.globalResponse,
        data: UserProfileResultData(
          userOTPProfile: data.data!.userOTPProfile,
          ecommerceProfile: data.data!.ecommerceProfile,
          profileImage: stringToBase64.decode(data.data!.profileImage!),
          profileThumbnail: stringToBase64.decode(data.data!.profileThumbnail!),
          userTypeId: await data.data!.userTypeId!.decrypted(),
          userReadOnly: await data.data!.userReadOnly!.decrypted(),
          emailId: await data.data!.emailId!.decrypted(),
          mobileNo: await data.data!.mobileNo!.decrypted(),
          custName: await data.data!.custName!.decrypted(),
          userBiometric: await data.data!.userBiometric!.decrypted(),
        ));
  }
}
