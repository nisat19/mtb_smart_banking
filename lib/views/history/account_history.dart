import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/history/history_list.dart';
import 'package:mtb_smart_banking/views/history/models/history_item.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class AccountHistory extends ConsumerStatefulWidget {
  HistoryItem historyItem;
  AccountHistory({super.key, required this.historyItem});

  @override
  ConsumerState<AccountHistory> createState() => _AccountBeneficiaryState();
}

class _AccountBeneficiaryState extends ConsumerState<AccountHistory>
    with SingleTickerProviderStateMixin, OTPInputWidgetCallback {
  late OverlayEntry loader;

  int navCurrentIndex = 0;
  late TabController _tabController;
  String appSignature = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    _tabController =
        TabController(length: widget.historyItem.items.length, vsync: this);
    _tabController.addListener(() {
      setState(() {
        navCurrentIndex = _tabController.index;
      });
    });
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        bottomNavigationBar: BottomAppBar(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 60,
          color: Theme.of(context)
                  .extension<CustomThemes>()
                  ?.bottomNavigationBarColor ??
              Theme.of(context).colorScheme.primary,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: bottomBarLists(),
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, widget.historyItem.title, false),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: tabBarLists(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<HistoryList> tabBarLists() {
    List<HistoryList> items = [];
    for (var item in widget.historyItem.items) {
      items.add(HistoryList(beneficiaryFor: item));
    }
    return items;
  }

  List<Widget> bottomBarLists() {
    List<Widget> items = [];
    for (int i = 0; i < widget.historyItem.names.length; i++) {
      items.add(bottomBarItem(
        widget.historyItem.names.elementAt(i),
        callback: () {
          setState(() {
            navCurrentIndex = i;
          });
          _tabController.index = i;
        },
        isActive: navCurrentIndex == i,
      ));
    }
    return items;
  }

  Widget bottomBarItem(String title,
      {bool isActive = false, VoidCallback? callback}) {
    return InkWell(
      onTap: callback,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(title.replaceAll("_", " ").trim(),
                  style: textBody.copyWith(
                      color: isActive
                          ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextActive ??
                              Colors.white
                          : Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextInactive ??
                              Colors.grey,
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.normal)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onHistoryRemove(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor) {
    submitFormForOtp(data, beneficiaryFor, false);
  }

  String userOtpRefCode = '';
  MTBOtherAccountBeneficiaryResponseData deletedBen =
      MTBOtherAccountBeneficiaryResponseData();
  String beneficiaryFor = '';

  void submitFormForOtp(MTBOtherAccountBeneficiaryResponseData data,
      String beneficiaryFor, bool isResent) async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
      purpose: await 'Remove Beneficiary'
          .encrypted(), //await purposeString.encrypted(),
      oTPType: await AppHelper.getEncypted("1"),
      oTPId: await '19'.encrypted(), //purposeInt.toString().encrypted(),
      isOTPForCardMobile: false,
      isResent: isResent,
      appsReferenceCode: await appSignature.encrypted(),
      oTPReferenceCode:
          userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
    );
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (!isResent && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      deletedBen = data;
      this.beneficiaryFor = beneficiaryFor;

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Account Name', value: data.beneficiaryName ?? ''),
          NameValuePairModel(
              name: 'Account Number', value: data.beneficiaryAccountNo ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String value, String refCode) {
    log("refCode 1 : $refCode");
    removeBeneficiary(value);
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitFormForOtp(deletedBen, beneficiaryFor, true);
  }

  Future<void> removeBeneficiary(String otpValue) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await otpValue.encrypted(),
        purpose: await 'Remove Beneficiary'.encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: deletedBen.beneficiaryType,
        beneficiaryType: deletedBen.accountTypeId!,
        beneficiaryAccountNo: deletedBen.mobileNo ?? '',
        beneficiaryAccountNickName: deletedBen.nickName ??
            '', //mfsBeneficiaryList![position].nickName!,
        beneficiaryAccountName: deletedBen.nickName ?? '',
        beneficiaryMobileNo: deletedBen.mobileNo ?? '',
        beneficiaryEmailAddress: deletedBen.emailAddress ?? '',
        beneficiaryId: await deletedBen.beneficiaryId.toString().encrypted(),
        beneficiaryBankId: '',
        beneficiaryBankCode: '',
        beneficiaryDistrictId: '',
        beneficiaryBranchId: '',
        beneficiaryRoutingNo: '',
        beneficiaryIdentificationNo: '',
        beneficiaryServiceTypeId: deletedBen.accountTypeId!,
        beneficiaryStatus: '');

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                ref.read(mfsServiceTypeStrValue), 'Delete'))
            .future);
    AppHelper.hideLoader(loader);

    String msg = S.of(context).failed_process;
    if (response != null && response.globalResponse != null) {
      msg = await response.globalResponse!.executionMessage!.decrypted();
    }

    showCustomSnackBar(context, msg);
  }
}
