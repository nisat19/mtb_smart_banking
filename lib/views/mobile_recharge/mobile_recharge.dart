import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_recharge_confirmation.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/topup_bundle_response.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/view_model/mobile_recharge_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

final selectedBundleAmount = StateProvider<String>((ref) => '');

class MobileRecharge extends ConsumerStatefulWidget {
  late Tuple6<String, String, String, String, String, String> selectedTopUpData;

  MobileRecharge({super.key, required this.selectedTopUpData});

  @override
  ConsumerState<MobileRecharge> createState() => _MobileRecharge();
}

class _MobileRecharge extends ConsumerState<MobileRecharge>
    with
        SourceDestinationCallbacks,
        AmountCallbacks,
        OTPInputWidgetCallback,
        MobileRechargeWidgetCallback,
        SingleTickerProviderStateMixin {
  late String mobileOperatorName;
  late String mobileOperatorId;
  late String operatorTypeName;
  late String contactName;
  late String mobileNumber;
  late String operatorImagePath;
  String sourceType = '';
  String sourceCardClientId = '';
  String transferAmount = '';
  double serviceCharge = 0;
  double vat = 0;
  String remarks = '';
  String appSignature = "";
  final bool _enableSubmit = false;

  late OverlayEntry loader;
  RechargeBundleData? rechargeBundleData;
  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';
  RechargeBundleData? bundleList;
  String bundleAmount = "";

  int navCurrentIndex = 0;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initializeData();
    });

    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {
        navCurrentIndex = _tabController.index;
      });
    });

    if (Platform.isAndroid) {
      getSignature();
    }

    fetchTopupData();
  }

  void initializeData() {
    ref.read(selectedBundleAmount.notifier).state = '';
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  void fetchTopupData() async {
    //await Future.delayed(const Duration(seconds: 2));
    List<BundleObject>? bundleOffer = [];
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    TopupBundleResponse data = await ref.read(
        topUpBundleOfferProvider(Tuple2(mobileOperatorId, operatorTypeName))
            .future); //operatorTypeName, 'Prepaid',mobileOperatorId,"1"

    AppHelper.hideLoader(loader);
    if (data.data != null) {
      bundleList = data.data;
    } else if (data.globalResponse != null &&
        data.globalResponse!.isValid == false) {
      showCustomSnackBar(context, data.globalResponse!.message!, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  String cleanMobileNumber(String mobileNo) {
    // Remove all spaces and special characters
    String cleaned = mobileNo.replaceAll(RegExp(r'[^0-9]'), '');
    // Remove leading "88" or "+88" if present
    if (cleaned.startsWith('88')) {
      cleaned = cleaned.substring(2);
    }

    return cleaned;
  }

  @override
  Widget build(BuildContext context) {
    mobileOperatorName = widget.selectedTopUpData.item1;
    mobileOperatorId = widget.selectedTopUpData.item2;
    operatorTypeName = widget.selectedTopUpData.item3;
    contactName = widget.selectedTopUpData.item4;
    mobileNumber = cleanMobileNumber(widget.selectedTopUpData.item5);
    operatorImagePath = widget.selectedTopUpData.item6;
    ref.watch(selectedBundleAmount);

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
        // body: DynamicListViewExample(),
        body: Column(
          children: [
            extendedAppbar(context, "Mobile Recharge", false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SourceDestinationAccountCardSelectionWidget(
                              sourceOrDestination: SourceOrDestination.source,
                              sourceDestinationCallbacks: this,
                              transactionType: 'TOPUP',
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Left side: Title and two text fields
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Receiver',
                                            style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          SizedBox(height: minHeight / 2),
                                          Text(
                                            contactName,
                                            maxLines: 2,
                                            overflow: TextOverflow
                                                .ellipsis, // Adds ellipsis for overflow
                                            style: textMedium.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Text(
                                            mobileNumber,
                                            style: textSemiLarge.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Right side: Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(2.0),
                                      child: Image.asset(
                                        operatorImagePath,
                                        fit: BoxFit
                                            .cover, // Ensures the image scales properly
                                        width: 60,
                                        height:
                                            60, // Fixes the size of the image
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: SingleChildScrollView(
                                scrollDirection: Axis
                                    .horizontal, // Enable horizontal scrolling
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, // Align buttons to the start
                                  children: [
                                    buildCategoryButton('Amount', 0),
                                    buildCategoryButton('Internet', 1),
                                    buildCategoryButton('Minutes', 2),
                                    buildCategoryButton('Call Rate', 3),
                                    buildCategoryButton('Bundle', 4),
                                  ]
                                      .map((widget) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal:
                                                    8), // Add spacing between buttons
                                            child: widget,
                                          ))
                                      .toList(),
                                ),
                              ),
                            ),
                            // Padding(
                            //   padding: const EdgeInsets.symmetric(vertical: 8),
                            //   child: Row(
                            //     mainAxisAlignment:
                            //         MainAxisAlignment.spaceEvenly,
                            //     children: [
                            //       buildCategoryButton('Amount', 0),
                            //       buildCategoryButton('Internet', 1),
                            //       buildCategoryButton('Minutes', 2),
                            //       buildCategoryButton('Call Rate', 3),
                            //       buildCategoryButton('Bundle', 4),
                            //     ],
                            //   ),
                            // ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.5,
                              child: TabBarView(
                                controller: _tabController,
                                children: [
                                  AmountPickerWidget(
                                      amountCallbacks: this,
                                      showAmount: true,
                                      showRemarks: true,
                                      usingFor: 'TOPUP'),
                                  topUpBundleListGenerator(),
                                  topUpBundleListGenerator(),
                                  topUpBundleListGenerator(),
                                  topUpBundleListGenerator(),
                                ],
                              ),
                            ),
                            // Expanded(
                            //   child: topUpBundleListGenerator(),
                            // ),
                            // Expanded(child: topUpBundleListGenerator()),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: transferAmount.isNotEmpty &&
                                  sourceAccCardNo.isNotEmpty
                              ? () async {
                                  AppHelper.unfocus();
                                  //submitForm();
                                  AppHelper.of(context)
                                      .showMobileRechargeDialog(
                                          this,
                                          mobileNumber,
                                          contactName,
                                          transferAmount,
                                          operatorTypeName,
                                          mobileOperatorName,
                                          sourceAvailableBalance);
                                }
                              : null,
                          text: S.of(context).transfer,
                          isDefault: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build each category button
  Widget buildCategoryButton(String category, int position) {
    return TextButton(
      onPressed: () {
        navCurrentIndex = position;
        _tabController.index = position;
      },
      child: Text(
        category,
        style: textBody.copyWith(
          color: _tabController.index == position
              ? Theme.of(context)
                      .extension<CustomThemes>()
                      ?.primaryAltarColor ??
                  Theme.of(context).colorScheme.primary
              : Colors.grey,
        ),
      ),
    );
  }

  Widget topUpBundleListGenerator() {
    if (bundleList != null) {
      List<BundleObject> data = bundleList!.bundle!;
      switch (navCurrentIndex) {
        case 1:
          data = bundleList!.internet!;
          break;
        case 2:
          data = bundleList!.minute!;
          break;
        case 3:
          data = bundleList!.callRate!;
          break;
      }
      return data.isNotEmpty
          ? ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: false,
              itemCount: data.length,
              itemBuilder: (context, index) {
                return BundleOfferRow(bundle: data[index]);
              },
            )
          : AppHelper.of(context).emptyView();
    } else {
      return AppHelper.of(context).emptyView();
    }
  }

  @override
  Widget BundleOfferRow({required BundleObject bundle}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.timer,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      bundle.offerValidity!,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    _tabController.index = 0;
                    setState(() {
                      bundleAmount = bundle.amount != null &&
                              bundle.amount!.isNotEmpty
                          ? '৳ ${double.parse(bundle.amount!).formatWithCommas()}'
                          : "";
                      ref.read(selectedBundleAmount.notifier).state =
                          bundleAmount;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 6.0, horizontal: 10.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primary ??
                          Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Tk ${bundle.amount ?? "0"}',
                      style: textBody.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: minHeight),
            Row(
              children: [
                if (bundle.internet != "")
                  Icon(Icons.public,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary),
                if (bundle.internet != "") const SizedBox(width: 8.0),
                if (bundle.internet != "")
                  Text(
                    bundle.internet!,
                    style: textBody.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                if (bundle.internet != "") const SizedBox(width: 16.0),
                if (bundle.minutes != "")
                  Icon(Icons.call,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary),
                if (bundle.minutes != "") const SizedBox(width: 4),
                if (bundle.minutes != "")
                  Text(
                    bundle.minutes!,
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                if (bundle.minutes != "") const SizedBox(width: 16.0),
                if (bundle.sMS != "")
                  Icon(Icons.sms,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary),
                if (bundle.sMS != "") const SizedBox(width: 4),
                if (bundle.sMS != "")
                  Text(
                    bundle.sMS!,
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                if (bundle.sMS != "") const SizedBox(width: 16.0),
                if (bundle.callrate != "")
                  Icon(Icons.mobile_friendly_rounded,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary),
                if (bundle.callrate != "") const SizedBox(width: 4),
                if (bundle.callrate != "")
                  Text(
                    bundle.callrate!,
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
              ],
            ),
            SizedBox(height: minHeight),
            Text(
              bundle.offerDescription!,
              style: textSmall.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onAmountListen(String amount) {
    setState(() {
      transferAmount = amount.replaceCommasBdt();
      ref.read(selectedBundleAmount.notifier).state = '';
    });
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    this.vat = double.parse(vat);
  }

  @override
  void onRemarksListen(String value) {
    // TODO: implement onRemarksListen
    remarks = value;
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    if (sourceOrDestination == SourceOrDestination.source) {
      sourceAccCardNo = selectedAccCardNumber.trim();
      sourceAvailableBalance = selectedAccCardAmount.replaceCommasBdt();
      if (sourceType == SourceType.account) {
        this.sourceType = 'ACCOUNT';
      } else {
        this.sourceType = 'CARD';
        if (cardClientID!.isNotEmpty) {
          sourceCardClientId = cardClientID;
        }
      }
    }

    serviceCharge = 0;
    vat = 0;
    remarks = "";
    setState(() {});
  }

  Future<void> submitForm() async {
    if (sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_source_acc_card,
          isWarning: true);
      return;
    }

    if (transferAmount.isEmpty) {
      showCustomSnackBar(context, S.of(context).enter_amount, isWarning: true);
      return;
    }
    if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
        (double.parse(transferAmount) + serviceCharge + vat)) {
      showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
          isWarning: true);
      return;
    }

    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await 'TOPUP'.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "35".encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await "".encrypted(),
            amount: await transferAmount.encrypted(),
            txnType: await 'TOPUP'.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType == "CARD"
                  ? sourceAccCardNo.maskingCard()
                  : sourceAccCardNo),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(double.parse(transferAmount) + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Mobile Number', value: mobileNumber),
          NameValuePairModel(name: 'Operator Name', value: mobileOperatorName),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, response?.globalResponse);
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    makeMobileRechargeRequest();
  }

  @override
  void resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    SendOTPRes? response = await ref
        .read(transferOTPProvider(ref.read(otpDataStateProvider)).future);
    AppHelper.hideLoader(loader);

    if (context.mounted) {
      showCustomSnackBar(
          context,
          (await response?.globalResponse?.executionMessage
                  .toString()
                  .decrypted()) ??
              "");
      print('Resend Timer Start initiated');
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  Future<void> makeMobileRechargeRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    PaymentResult paymentResult = PaymentResult();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await 'TOPUP'.encrypted());

    FundTransferRequestData transferRequestData = FundTransferRequestData(
      beneficiaryId: await "0".encrypted(),
      beneficiaryName: await contactName.encrypted(),
      drAccountNo: await sourceAccCardNo.encrypted(),
      beneficiaryNickName: await contactName.encrypted(),
      crAccountBranchId: await "".encrypted(),
      drAccountType: await sourceType.encrypted(),
      crAccountNo: await mobileNumber.encrypted(),
      crAccountBankId: await "".encrypted(),
      crAccountType: await "".encrypted(),
      crAccountBankCode: await "".encrypted(),
      crAccontBranchCode: await "".encrypted(),
      crAccontRoutingNo: await "".encrypted(),
      transferAmount: await transferAmount.encrypted(),
      serviceCharge: await '$serviceCharge'.encrypted(),
      vat: await '$vat'.encrypted(),
      remarks: await remarks.encrypted(),
      mobileNo: await mobileNumber.encrypted(),
      email: await "".encrypted(),
      operatorId: await mobileOperatorId.encrypted(),
      connectionType: await operatorTypeName.encrypted(),
      paymentCurrency: await "".encrypted(),
      beneficiaryBankCode: await "".encrypted(),
      isOnetimeBen: await "".encrypted(),
      isSavedAsBeneficiary: true,
      clientId: await "".encrypted(),
      oTPServiceVerification: otpData,
    );

    FundTransferResponse? response = await ref.read(
        rechargeGetTransferProvider(Tuple2(transferRequestData, 'TOPUP'))
            .future);
    AppHelper.hideLoader(loader);

    if (sourceType == SourceType.card.name.toUpperCase()) {
      paymentResult.source = sourceAccCardNo.maskingCard();
    } else {
      paymentResult.source = sourceAccCardNo;
    }
    paymentResult.amount =
        '${double.parse(transferAmount) + serviceCharge + vat}';

    paymentResult.balance = (sourceAvailableBalance.toDoubleWithTwoDecimals() -
            transferAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm').format(DateTime.now());
    if (response != null && response.globalResponse!.isValid!) {
      paymentResult.success = true;
      String titleResult =
          'Top Up Transfer is Successful'; //'${ref.read(string)} Transfer Successful';
      paymentResult.title = titleResult; //S.of(context).transfer_success;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        if (context.mounted) AppHelper.showLoader(context, loader);
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'FT', transactionId: response.data!.transactionId))
                .future);

        AppHelper.hideLoader(loader);

        if (downloadRes != null) {
          AppHelper.launchURL(downloadRes.data!.sourceUrl!);
        } else {
// ignore: use_build_context_synchronously
          showCustomSnackBar(context, S.of(context).failed_report_download);
        }
        //showCustomSnackBar(context, S.of(context).not_available);
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (response != null && !response.globalResponse!.isValid!) {
      paymentResult.success = false;
      String titleResult = 'Top Up Transfer Failed';
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      String titleResult = 'Top Up Transfer Failed';
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = "";
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };

    Navigator.of(context).pushNamed('/SchoolSuccessFailed');
  }

  @override
  void rechargeCancelPressed() {}

  @override
  void rechargeConfirmPressed() {
    if (double.parse(transferAmount) >= 3000.00) {
      submitForm();
    } else {
      if (sourceAvailableBalance.toDoubleWithTwoDecimals() <
          (double.parse(transferAmount) + serviceCharge + vat)) {
        showCustomSnackBar(context, S.of(context).available_balance_warning_msg,
            isWarning: true);
        return;
      }
      makeMobileRechargeRequest();
    }
  }
}
