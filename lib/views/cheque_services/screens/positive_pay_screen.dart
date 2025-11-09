/*
 * Created on Sun NOV 27 2024
 *
 * Author Name : Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_list_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/positive_pay_request_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/profiders/cheque_service_provider.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/account_cheque_book_selection_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/own_account_card_selection_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

final showChequeLefWidget = StateProvider((ref) => false);

class PositivePayScreen extends ConsumerStatefulWidget {
  const PositivePayScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PositivePayScreenState();
}

class _PositivePayScreenState extends ConsumerState<PositivePayScreen>
    implements
        AccountCardSelectionCallback,
        AccountCardChequeSelectionCallback,
        OTPInputWidgetCallback,
        AmountCallbacks {
  final selectedAccountCardNumber = StateProvider((ref) => '');
  final selectedChequeLeafPosition = StateProvider<int>((ref) {
    return -1;
  });
  final selectedStopChequePosition = StateProvider<int>((ref) {
    return -1;
  });
  final chequeLeafNo = StateProvider((ref) => '');

  String selectedAccCardType = '';
  String selectedAccCardChequebook = '';
  List<ChequeBookLeafDetails> chequeBookLeafList = [];
  String selectedDate = "Select Cheque Date";
  TextEditingController userNameController = TextEditingController();
  final dobController = TextEditingController();
  String amountStr = '';
  String remarksStr = '';
  bool _enableSubmit = false;

  late OverlayEntry loader;
  String userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initializeData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final chequeLeafNoLbl = ref.watch(chequeLeafNo);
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
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Adjust as needed
          crossAxisAlignment: CrossAxisAlignment.start, // Adjust as needed
          mainAxisSize: MainAxisSize.min,
          children: [
            extendedAppbar(context, S.of(context).positive_pay, false),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  onChanged: () => setState(() => _enableSubmit =
                      userNameController.text.isNotEmpty &&
                          amountStr.isNotEmpty &&
                          dobController.text.isNotEmpty),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OwnAccountCardSelectionWidget(
                          serviceType: 'CHEQUEBOOK', callback: this),
                      AccountChequeBookSelectionWidget(callback: this),
                      Visibility(
                        visible: ref.watch(showChequeLefWidget),
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              widgetTitle(context, 'Select Cheque Book Leaf'),
                              InkWell(
                                onTap: () => {showChequeLeafBottomSheet()},
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text(
                                            chequeLeafNoLbl.isEmpty
                                                ? 'Select Cheque Leaf'
                                                : chequeLeafNoLbl,
                                            style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ),
                                      ),
                                      const TrailingDownArrorWidget()
                                    ],
                                  ),
                                ),
                              ),

                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: FormFieldStyle(
                                    controller: dobController,
                                    label: S.of(context).cheque_date,
                                    textInputType: TextInputType.number,
                                    hint: "",
                                    readOnly: true,
                                    onTap: () {
                                      _executeCalender();
                                    },
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    onChanged: (value) =>
                                        dobController.text = value,
                                  ),
                                ),
                              ),

                              //widgetTitle('Receiver Name'),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: FormFieldStyle(
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(20),
                                    ],
                                    controller: userNameController,
                                    label: S.of(context).receiver_name,
                                    hint: S.of(context).receiver_name,
                                    textInputType: TextInputType.name,
                                    validator: (input) {
                                      if (input!.isEmpty) {
                                        return S
                                            .of(context)
                                            .fieldShouldNotBeEmpty;
                                      } else if (input.length < 2) {
                                        return 'Invalid Name';
                                      } else if (!input.contains(
                                          RegExp(r'^[a-zA-Z0-9\s]+$'))) {
                                        return 'Invalid Name';
                                      } else {
                                        return null;
                                      }
                                    },
                                    // validator: (input) => input!.isEmpty
                                    //     ? S.of(context).fieldShouldNotBeEmpty
                                    //     : null,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16.0),
                              AmountPickerWidget(
                                amountCallbacks: this,
                                showAmount: true,
                                showRemarks: true,
                                usingFor: 'PositivePay',
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: minHeight / 2,
            ),
            CustomButton(
              onPressed: _enableSubmit
                  ? () async {
                      final validationResponse = _validateRequestParams();
                      if (validationResponse.item1) {
                        generateOTPForPositivePay();
                      } else {
                        AppHelper.showSnackbar(
                            context, validationResponse.item2);
                      }
                    }
                  : null,
              text: S.of(context).next,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _executeCalender() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).extension<CustomThemes>()?.themeData ??
              ThemeData.light(),
          child: child ?? const Text(""),
        );
      },
    );
    if (pickedDate != null) {
      String formattedDate =
          DateFormat('dd-MMM-yyyy', "en_US").format(pickedDate);
      setState(() {
        dobController.text = formattedDate;
      });
    } else {
      Text(S.of(context).noDatePicked);
    }
  }

  ////Get Chequebooks Leaf List
  Future<void> getAccountCardChebookLeafList(context) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    final chequeResponse = await ref.read(accountChequeLeafListProvider(Tuple2(
            ref.read(selectedAccountCardNumber), selectedAccCardChequebook))
        .future);
    AppHelper.hideLoader(loader);
    if (chequeResponse.globalResponse!.isValid! &&
        chequeResponse.data != null) {
      chequeBookLeafList.clear();
      chequeBookLeafList.addAll(chequeResponse.data!.chequeBookLeafDetails!);
      ref.read(showChequeLefWidget.notifier).state = true;
      ref.read(chequeLeafNo.notifier).state = '';
      ref.read(selectedChequeLeafPosition.notifier).state = -1;
      dobController.text = '';
      userNameController.text = '';
    } else {
      showCustomSnackBar(context,
          await chequeResponse.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  // Cheque Leaf Selection Bottom Sheet
  void showChequeLeafBottomSheet() {
    final selectedRadio = ref.read(selectedChequeLeafPosition);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(bottomSheetCornerRadiusSize),
            topRight: Radius.circular(bottomSheetCornerRadiusSize),
          ),
        ),
        builder: (BuildContext bc) {
          return ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BottomSheetTitle(titleString: 'Select Cheque Book Leaf'),
                Flexible(
                  fit: FlexFit.loose,
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: chequeBookLeafList.length,
                      itemBuilder: (BuildContext context, int index) {
                        ChequeBookLeafDetails singleCheque =
                            chequeBookLeafList[index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            'Leaf No : ${singleCheque.leafNumber} (${singleCheque.status})',
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          // subtitle: Text(
                          //   singleCheque.chequeAmount == 'N/A'
                          //       ? ''
                          //       : 'Amount : ${singleCheque.chequeAmount}',
                          //   style: textMedium,
                          // ),
                          onTap: () {
                            Navigator.pop(context);
                            ref
                                .read(selectedChequeLeafPosition.notifier)
                                .state = index;
                            ref.read(chequeLeafNo.notifier).state =
                                singleCheque.leafNumber ?? '';
                          },
                        );
                      }),
                ),
              ],
            ),
          );
        });
  }

  //Validate Request Params
  Tuple2<bool, String> _validateRequestParams() {
    bool isValid = true;
    if (ref.read(selectedAccountCardNumber).isEmpty) {
      isValid = false;
      return Tuple2(isValid, 'Select Account/Card Number');
    }
    if (ref.read(chequeLeafNo).isEmpty) {
      isValid = false;
      return Tuple2(isValid, 'Select Cheque Leaf No');
    }
    //need to add all validation

    return Tuple2(isValid, '');
  }

  //Generate OTP For Stop Cheque
  Future<void> generateOTPForPositivePay() async {
    try {
      if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
          context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
        return;
      }
      AppHelper.showLoader(context, loader);

      SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
              purpose: await OTPPurposeTypeIdConstants.postivePayOtpPurpose
                  .encrypted(),
              oTPType: await '1'.encrypted(),
              oTPId: await OTPPurposeTypeIdConstants.positivePayOtpID
                  .toString()
                  .encrypted(),
              isOTPForCardMobile: false,
              isResent: false,
              appsReferenceCode: await AppHelper.appsReferenceCode(),
              oTPReferenceCode: "",
              preTxn: null))
          .future);
      AppHelper.hideLoader(loader);

      if (response != null && response.globalResponse!.isValid!) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Acc/Card No', value: ref.read(selectedAccountCardNumber)),
          // NameValuePairModel(
          //   name: 'Chequebook No',
          //   value: selectedAccCardChequebook,
          // ),
          NameValuePairModel(name: 'Leaf No', value: ref.read(chequeLeafNo)),
        ];
        userOtpRefCode = response.data!.oTPReferenceCode!;

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        if (context.mounted) {
          AppHelper.of(context)
              .showOTPInputDialog(this, transferData, userOtpRefCode);
        }
      } else {
        AppHelper.handleExecutionFailed(context, response!.globalResponse);
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  @override
  void onAccountCardSelection(
      String accountCardNo, String accountCard, String? cardAccountNum) {
    selectedAccCardType = accountCard;
    if (accountCard.toLowerCase() == 'account') {
      ref.read(selectedAccountCardNumber.notifier).state = accountCardNo;
      ref.read(selectedAccountCardForChequebook.notifier).state = accountCardNo;
    } else {
      ref.read(selectedAccountCardNumber.notifier).state = cardAccountNum ?? '';
      ref.read(selectedAccountCardForChequebook.notifier).state =
          cardAccountNum ?? '';
    }
  }

  @override
  void onAccountCardChequeSelection(String accountCardChequeNo) {
    selectedAccCardChequebook = accountCardChequeNo;
    ref.read(selectedAccountCardChequebook.notifier).state =
        selectedAccCardChequebook;
    getAccountCardChebookLeafList(context);
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    try {
      if (connectionStatus) {
        // ignore: use_build_context_synchronously
        AppHelper.showLoader(context, loader);

        CommonGlobalResponse response = await ref.read(positivePayProvider(
                PositivePayRequestData(
                    accountNo:
                        await ref.read(selectedAccountCardNumber).encrypted(),
                    chequeLeafNo: await ref.read(chequeLeafNo).encrypted(),
                    preFix: await 'CDC'.encrypted(),
                    amount: await amountStr.encrypted(),
                    beneficiaryName: await userNameController.text.encrypted(),
                    issueDate: await selectedDate.encrypted(),
                    remarks: await remarksStr.encrypted(),
                    oTPServiceVerification: OTPServiceVerification(
                        oTPGenerationReferenceCode: userOtpRefCode,
                        purpose: await OTPPurposeTypeIdConstants
                            .postivePayOtpPurpose
                            .encrypted(),
                        userOTPValue: await value.encrypted())))
            .future);

        AppHelper.hideLoader(loader);

        if (response.globalResponse!.isValid!) {
          final data = SuccessFailedDom(
              isSuccess: true,
              title: 'Positive Pay Request is Placed',
              message: 'Your positive pay request has been placed successfully',
              buttonType: ButtonType.home);
          Navigator.of(context)
              .pushNamed('/CommonSuccessFailedScreen', arguments: data);
        } else {
          if (context.mounted) {
            AppHelper.showSnackbar(context,
                await response.globalResponse!.executionMessage!.decrypted());
          }
        }
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.postivePayOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.positivePayOtpID
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
            preTxn: null))
        .future);
    if (response!.globalResponse!.isValid!) {
      callback.resendAction();
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_process);
    }
    AppHelper.hideLoader(loader);
  }

  void _showDatePicker() async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2100);

    // Open the Date Picker Bottom Sheet
    final pickedDate = await showModalBottomSheet<DateTime>(
      context: context,
      builder: (context) {
        DateTime tempPickedDate = initialDate;
        return SizedBox(
          height: 250,
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(context), // Close picker
                    ),
                    Text(
                      "Date Picker",
                      style: textBody.copyWith(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.done, color: Colors.green),
                      onPressed: () => Navigator.pop(
                          context, tempPickedDate), // Pass selected date
                    ),
                  ],
                ),
              ),
              const Divider(),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: initialDate,
                  minimumDate: firstDate,
                  maximumDate: lastDate,
                  onDateTimeChanged: (date) {
                    tempPickedDate = date;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    // If a date is selected, update the button label
    if (pickedDate != null) {
      setState(() {
        selectedDate = DateFormat('d MMMM yyyy').format(pickedDate);
      });
    }
  }

  @override
  void onAmountListen(String amount) {
    // TODO: implement onAmountListen
    // ..need to add amount to final response
    amountStr = amount;
  }

  @override
  void onChargeVatListen(String vat, String charge) {
    // TODO: implement onChargeVatListen
  }

  @override
  void onRemarksListen(String value) {
    // TODO: implement onRemarksListen

    remarksStr = value;
  }

  void initializeData() {
    ref.read(selectedChequeTitle.notifier).state = '';
    ref.read(selectedChequePosition.notifier).state = -1;

    ref.read(showChequeLefWidget.notifier).state = false;
    ref.read(chequeLeafNo.notifier).state = '';
    ref.read(selectedChequeLeafPosition.notifier).state = -1;
    dobController.text = '';
    userNameController.text = '';
  }
}
