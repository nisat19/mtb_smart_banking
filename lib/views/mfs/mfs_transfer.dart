import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/beneficiary_mfs_selection_widget.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_onetime.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget_mfs.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';
import '../../generated/l10n.dart';

class MFSTransfer extends ConsumerStatefulWidget {
  late String type;
  late String? benSelectedMobileNo;
  late String? benSelectedName;
  MFSTransfer(
      {super.key,
      required this.type,
      this.benSelectedMobileNo,
      this.benSelectedName});

  @override
  ConsumerState<MFSTransfer> createState() => _MFSTransferState();
}

class _MFSTransferState extends ConsumerState<MFSTransfer>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  //final _formKey = GlobalKey<FormState>();

  late TabController _tabController;

  @override
  void initState() {
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addObserver(this);
    _tabController = TabController(length: 2, vsync: this);

    super.initState();

    // if (widget.type != 'MFSMenu') {
    //   _tabController.animateTo(0);
    // } else {
    //   _tabController.animateTo(1);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
          body: Column(
            children: [
              extendedAppbar(context,
                  S.of(context).mfs_onetime_beneficiary_transfer, false,
                  actions: [
                    IconButton(
                      icon: Icon(FontAwesomeIcons.userPlus,
                          size: 18,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerText ??
                              Theme.of(context).colorScheme.primary),
                      tooltip: 'Add Beneficiary',
                      onPressed: () async {
                        ref.read(mfsNameStrValue.notifier).state = '';
                        ref.read(selectedBenNickName.notifier).state = '';
                        ref.read(selectedBenMobNo.notifier).state = '';
                        ref.read(selectedMfsText.notifier).state = '';
                        ref.read(transactionType.notifier).state = '';
                        ref.read(mfsNameStr.notifier).state = '';
                        ref.read(mfsTypeIdInt.notifier).state = 0;
                        ref.read(mfsPurposeStr.notifier).state = '';
                        ref.read(mfsPurposeId.notifier).state = 0;
          
                        Navigator.of(context)
                            .pushNamed("/MfsBeneficiaryAddWidget");
                      },
                    ),
                  ]),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.bottomNavigationBarColor ??
                          Theme.of(context).colorScheme.primary,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TabBar(
                          padding: EdgeInsets.zero,
                          indicatorPadding: EdgeInsets.zero,
                          labelPadding: EdgeInsets.zero,
                          controller: _tabController,
                          tabs: const [
                            Tab(
                              height: 42,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text("Saved Beneficiary")),
                            ),
                            Tab(
                              height: 42,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text("One Time Transfer")),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: const [MFSSaved(), MFSOneTime()],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MFSSaved extends ConsumerStatefulWidget {
  const MFSSaved({super.key});

  @override
  ConsumerState<MFSSaved> createState() => _MFSSavedState();
}

class _MFSSavedState extends ConsumerState<MFSSaved>
    with WidgetsBindingObserver
    implements
        MfsAmountCallbacks,
        SourceDestinationCallbacks,
        MFSSelectionCallbacks,
        MFSSaveBenSelectionCallbacks,
        OTPInputWidgetCallback {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  double appHeight = AppBar().preferredSize.height;

  String mfsName = '';
  String transferAmount = '';
  String remarks = '';
  double serviceCharge = 0;
  double vat = 0;
  String receiverBeneficiaryNo = '';
  String receiverType = '';
  late OverlayEntry loader;
  String sourceAccCardNo = '';
  String sourceAvailableBalance = '';
  String sourceType = '';
  String sourceCardClientId = '';
  String userOtpRefCode = '';
  String userOtpValue = '';
  late String savedBenName = '';
  late String savedBenIdValue = '';
  late String savedBenMobileNumber = '';
  String appSignature = "";

  final mobileText = StateProvider<String>((ref) => "");
  final nameText = StateProvider<String>((ref) => "");

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    savedBenName = ref.read(selectedBenNickName);
    savedBenMobileNumber = ref.read(selectedBenMobNo);
    savedBenIdValue = ref.read(selectedBeneficiaryId);
    receiverBeneficiaryNo = ref.read(selectedBenMobNo);

    SizeConfig().init(context);
    return Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            Expanded(
              child: Form(
                key: _formKey,
                onChanged: () => setState(() => _enableSubmit =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SourceDestinationAccountCardSelectionWidget(
                                    sourceOrDestination:
                                        SourceOrDestination.source,
                                    sourceDestinationCallbacks: this,
                                    transactionType: 'MFS',
                                  ),
                                  Wrap(
                                    children: [
                                      MFSTypeSelectionWidget(
                                        mfsSelectionCallbacks: this,
                                      ),
                                      SizedBox(
                                        height: minHeight * 2,
                                      ),
                                    ],
                                  ),
                                  Wrap(
                                    children: [
                                      MFSSavedBenSelectionWidget(
                                        mfsSaveBenSelectionCallbacks: this,
                                      ),
                                      SizedBox(
                                        height: minHeight * 2,
                                      ),
                                    ],
                                  ),
                                  AmountPickerWidgetMfs(
                                      mfsAmountCallbacks: this,
                                      showAmount: true,
                                      showRemarks: true),
                                  SizedBox(
                                    height: minHeight * 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onPressed:
                                _enableSubmit && sourceAccCardNo.isNotEmpty
                                    ? () async {
                                        AppHelper.unfocus();
                                        submitForm();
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
            ),
          ],
        ));
    // );
  }

  // InputDecoration buildMobileInputDecoration() {
  //   // Customize InputDecoration based on conditions
  //   if (savedBenMobileNumber != '') {
  //     return InputDecoration(
  //       labelText: savedBenMobileNumber,

  //       //hintText: 'Hint 1',
  //       // Add more properties based on condition1
  //     );
  //   } else {
  //     return const InputDecoration(
  //       labelText: 'Mobile Number',
  //       hintText: "01 ___ ___ __ __",
  //       // Add more properties based on condition2
  //     );
  //   }
  // }

  // InputDecoration buildNameInputDecoration() {
  //   // Customize InputDecoration based on conditions
  //   if (savedBenName != '') {
  //     return InputDecoration(
  //       labelText: savedBenName,

  //       //hintText: 'Hint 1',
  //       // Add more properties based on condition1
  //     );
  //   } else {
  //     return const InputDecoration(
  //       labelText: 'Nick Name',
  //       hintText: "___ ___ ____",
  //       // Add more properties based on condition2
  //     );
  //   }
  // }

  Future<void> submitForm() async {
    if (ref.read(transactionType) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    }
    if (sourceAccCardNo.isEmpty) {
      showCustomSnackBar(context, S.of(context).select_source_acc_card,
          isWarning: true);
      return;
    }
    if (receiverBeneficiaryNo.isEmpty) {
      // && userMobController.text.isEmpty
      showCustomSnackBar(context, S.of(context).select_receiver_beneficiary,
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

    double i = transferAmount.toDoubleWithTwoDecimals();

    /* if (ref.read(transactionType) == ("BKASH") && i < 50 ||
        ref.read(transactionType) == ("NAGAD") && i < 50 ||
        ref.read(transactionType) == ("OKWALLET") && i < 100 ||
        ref.read(transactionType) == ("ROCKET") && i < 100) {
      if (ref.read(transactionType) == ("BKASH") ||
          ref.read(transactionType) == ("NAGAD")) {
        showCustomSnackBar(context,
            "Payment amount is less than minimum transfer limit of 50 Taka.",
            isWarning: true);
      } else {
        showCustomSnackBar(context,
            "Payment amount is less than minimum transfer limit of 100 Taka.",
            isWarning: true);
      }
      //etAmount.requestFocus();
      return;
    } */

    if (ref.read(transactionType) == ("OKWALLET") && i < 100 ||
        ref.read(transactionType) == ("ROCKET") && i < 100) {
      showCustomSnackBar(context,
          "Payment amount is less than minimum transfer limit of 100 Taka.",
          isWarning: true);
      return;
    } else if (i < 50) {
      showCustomSnackBar(context,
          "Payment amount is less than minimum transfer limit of 50 Taka.",
          isWarning: true);
      return;
    }

    if (ref.read(transactionType) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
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

    /*OTPPurposeTypeForMfsType stringIntMethod =
        OTPPurposeTypeForMfsType(mfsTypeId: ref.read(mfsTypeIdInt));

    // Calling the method to get the returned values
    Map<String, dynamic> values = stringIntMethod.returnStringAndInt();

    // Accessing the returned string and integer
    String purposeString = values['stringValue'];
    int purposeInt = values['intValue']; */

    SendOTPData otpRequest = SendOTPData(
        purpose: await ref.read(mfsPurposeStr).encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await ref.read(mfsPurposeId).toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await sourceAccCardNo.encrypted(),
            drAccountType: await sourceType.encrypted(),
            crAccountNo: await receiverBeneficiaryNo.encrypted(),
            amount: await transferAmount.encrypted(),
            beneficiaryID: receiverBeneficiaryNo,
            txnType: await ref.read(transactionType).encrypted()));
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
          NameValuePairModel(name: 'Transfer To', value: receiverBeneficiaryNo),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  'BDT ${(double.parse(transferAmount) + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'MFS Type', value: ref.read(mfsNameStr)),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(
            context,
            (await response?.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
    }
  }

  checkFormValidation() {
    return _formKey.currentState != null && !_formKey.currentState!.validate();
  }

  @override
  void onAmountListen(String amount) {
    // TODO: implement onAmountListen
    transferAmount = amount.replaceCommasBdt();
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
    // TODO: implement onSourceDestinationAccCardSelect

    if (sourceOrDestination == SourceOrDestination.source) {
      sourceAccCardNo = selectedAccCardNumber;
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

  @override
  void onMFSTypeSelection(
      TransferTypeResponseData mfsData, String mfsName, int mfsId) {
    // TODO: implement onMFSTypeSelection
    setState(() {
      this.mfsName = mfsName;
      ref.read(transactionType.notifier).state = mfsData.serviceType ?? '';
      ref.read(mfsNameStr.notifier).state = mfsData.name ?? '';
      ref.read(mfsTypeIdInt.notifier).state = mfsId;
      ref.read(mfsPurposeStr.notifier).state = mfsData.purpose ?? '';
      ref.read(mfsPurposeId.notifier).state = mfsData.oTPId ?? 0;
    });
  }

  @override
  void onMFSSaveBenSelection(
      MTBOtherAccountBeneficiaryResponseData mfsBenSelection,
      String beneficiaryNo) {
    setState(() {
      receiverBeneficiaryNo = beneficiaryNo;
      ref.read(selectedBenNickName.notifier).state =
          mfsBenSelection.nickName ?? "";
      ref.read(selectedBenMobNo.notifier).state = beneficiaryNo;
      ref.read(selectedBeneficiaryId.notifier).state =
          mfsBenSelection.beneficiaryId.toString();
    });
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    // TODO: implement onSubmitOTP
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    mfsTransferRequest();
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
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  Future<void> mfsTransferRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    PaymentResult paymentResult = PaymentResult();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (ref.read(transactionType) == "") {
      if (context.mounted) {
        showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await ref.read(mfsPurposeStr).encrypted());

    FundTransferRequestData transferRequestData = FundTransferRequestData(
      beneficiaryId: savedBenIdValue,
      beneficiaryName: savedBenName,
      drAccountNo: sourceAccCardNo,
      beneficiaryNickName: savedBenName,
      crAccountBranchId: "",
      drAccountType: sourceType,
      crAccountNo: receiverBeneficiaryNo,
      crAccountBankId: "",
      crAccountType: receiverType,
      crAccountBankCode: "",
      crAccontBranchCode: "",
      crAccontRoutingNo: "",
      transferAmount: transferAmount,
      serviceCharge: '$serviceCharge',
      vat: '$vat',
      remarks: remarks,
      mobileNo: receiverBeneficiaryNo,
      email: "",
      operatorId: "",
      connectionType: "",
      paymentCurrency: "",
      beneficiaryBankCode: "",
      isOnetimeBen: "",
      isSavedAsBeneficiary: true,
      clientId: "",
      oTPServiceVerification: otpData,
    );

    FundTransferResponse? response = await ref.read(mfsGetTransferProvider(
            Tuple2(transferRequestData, ref.read(transactionType)))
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
      String titleResult = '${ref.read(mfsNameStr)} Transfer Successful';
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
      String titleResult = '${ref.read(mfsNameStr)} Transfer Failed';
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      String titleResult = '${ref.read(transactionType)} Transfer Failed';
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
}
