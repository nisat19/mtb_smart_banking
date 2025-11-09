/*
 * Update on Wed Oct 23 2024
 *
 * Update by : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/customer_nominee_info_request.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/view_model/fdr_opening_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

class FdrAccountDetails extends ConsumerStatefulWidget {
  // late double fdrOrDpsAmount;
  // late int tenor;
  // late double rateOfInterest;
  // late double maturityAmount;
  final FdrCreationInfo depositCreationInfo;

  // late Tuple6<AccountInfoModel, String, String, int, AccInfoList,
  //     ProductInfoModel> selectedFdrDetailsData;
  const FdrAccountDetails({super.key, required this.depositCreationInfo});

  @override
  ConsumerState<FdrAccountDetails> createState() => _FdrAccountDetails();
}

class _FdrAccountDetails extends ConsumerState<FdrAccountDetails>
    implements StringValueSelectionBottomSheetCallback, OTPInputWidgetCallback {
  String accountType = '';
  String customerName = '';
  String mobileNo = '';
  String branchName = '';
  final isAgreed = StateProvider((ref) => false);
  late AccountInfoModel accInfoObj;
  late String fdrOrDpsAmount;
  late String depositType = ''; //dps/fdr
  late String depositBankingTypeStr = '';
  late int tenor;
  late AccInfoList accInfoList;
  late ProductInfoModel productInfoObj;
  var customerObj = CustomerInfoModel();
  late List<NomineeInfoModel>? nomineeInfoList = [];
  bool nomineeInfoIsFound = false;
  late OverlayEntry loader;
  String userOtpRefCode = '';
  String userOtpValue = '';
  String appSignature = "";
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  final List<String> titles = ["Nominee Name", "Relationship", "Percentage"];
  late List<List<String?>> subtitles = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    // Future.delayed(Duration(seconds: 2), () {

    // });
    if (Platform.isAndroid) {
      getSignature();
    }
    getCustomerNomineeInfo(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    depositType = widget.depositCreationInfo.depositCreationTypeStr;
    accInfoObj = widget.depositCreationInfo.accountInfoModel;
    fdrOrDpsAmount = widget.depositCreationInfo.totalDepositOpeningAmount;
    depositBankingTypeStr = widget.depositCreationInfo.depositBankingTypeStr;
    tenor = widget.depositCreationInfo.depositTenor;
    accInfoList = widget.depositCreationInfo.accInfoListObj;
    productInfoObj = widget.depositCreationInfo.productInfoModelObj;

    // TODO: implement build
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
            children: [
              extendedAppbar(
                  context, S.of(context).linked_account_details, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Form(
                            key: _formKey,
                            onChanged: () => setState(() => _enableSubmit =
                                _formKey.currentState != null &&
                                    _formKey.currentState!.validate()),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    padding: const EdgeInsets.all(18.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Customer Information',
                                            style: textBody.copyWith(
                                                fontWeight: FontWeight
                                                    .bold)), //textMedium.copyWith(fontWeight: FontWeight.bold),

                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                             Text(
                                              'Account Type',
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                            Text(
                                              accountType,
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),

                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                             Text(
                                              'Account Name',
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                            Text(
                                              customerName,
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          color: Colors.grey,
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                             Text(
                                              'Mobile',
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                            Text(
                                              mobileNo,
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            ),
                                          ],
                                        ),
                                        if (branchName != '')
                                          const Divider(
                                            color: Colors.grey,
                                          ),
                                        if (branchName != '')
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                               Text(
                                                'Branch Name',
                                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                              ),
                                              Text(
                                                branchName,
                                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15.0,
                                  ),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    padding: const EdgeInsets.all(16.0),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Nominee Information',
                                            style: textBody.copyWith(
                                                fontWeight: FontWeight
                                                    .bold), //textMedium.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          const Divider(
                                            color: Colors.grey,
                                          ),
                                          ListView.separated(
                                            padding: EdgeInsets.zero,
                                            itemCount: subtitles.length,
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            separatorBuilder:
                                                (context, index) =>
                                                    const Divider(),
                                            itemBuilder: (context, index) {
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "# ${index + 1}",
                                                    style: textBodyBold,
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          titles[0],
                                                          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                        ),
                                                        Text(
                                                          subtitles[index][0]!,
                                                          style: textBodyBold,
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
                                                      height: 1.0,
                                                      color: Colors.grey),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          titles[1],
                                                          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                        ),
                                                        Text(
                                                          subtitles[index][1]!,
                                                          style: textBodyBold,
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
                                                      height: 1.0,
                                                      color: Colors.grey),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          titles[2],
                                                          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                        ),
                                                        Text(
                                                          subtitles[index][2]!,
                                                          style: textBodyBold,
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                          /*ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount: nomineeInfoList?.length,
                                            itemBuilder: (context, index) {
                                              return ListTile(
                                                title: Text(nomineeInfoList![index]
                                                    .nomNameStr!),
                                                subtitle: Text(nomineeInfoList![index]
                                                    .nomRelnTextStr!),
                                              );
                                            },
                                          ),*/
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Checkbox(
                            value: ref.watch(isAgreed),
                            activeColor: Theme.of(context)
                                .colorScheme
                                .primary, // Color when checked
                            checkColor: Colors.white,
                            onChanged: (value) {
                              ref.read(isAgreed.notifier).state = value!;
                              _enableSubmit = ref.read(isAgreed);
                            },
                          ),
                          Expanded(
                            child: Text(S.of(context).terms_condition_nominee,
                                style: textSmall),
                          )
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: S.of(context).back_arrow,
                            isDefault: false,
                            color: Theme.of(context).colorScheme.secondary,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            isDefault: true,
                            onPressed: _enableSubmit //nomineeInfoIsFound
                                ? () async {
                                    // print("nadia total deposited amount is: ${totalDepositedAmount.toString()}");
                                    if (depositType == "DPS") {
                                      submitForm();
                                    } else {
                                      submitFormForFDR();
                                      /*Navigator.of(context).pushNamed(
                                          '/FdrDpsOpeningTermCondition',
                                          arguments: Tuple6(
                                              accInfoObj,
                                              fdrOrDpsAmount,
                                              depositType,
                                              tenor,
                                              accInfoList,
                                              productInfoObj)); */
                                    }
                                  }
                                : null,
                            text: S.of(context).complete_arrow,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  List<List<String?>> extractValues(List<NomineeInfoModel> nominees) {
    return nominees.map((nominee) {
      return [
        nominee.nomNameStr,
        nominee.nomRelnTextStr,
        nominee.npctgStr,
      ];
    }).toList();
  }

  // load link account selection Bottom Sheet
  Future<void> getCustomerNomineeInfo(context) async {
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

    CustomerAndNomineeInfoResponseModel data = await ref.read(
        customerNomineeInfoProvider(CustomerAndNomineeInfoData(
                accountNo: await accInfoObj.accountNo!.encrypted()))
            .future);

    AppHelper.hideLoader(loader);
    if (data.globalResponse != null &&
        data.globalResponse!.isValid! &&
        data.data != null) {
      if (data.data!.nomineeInfoList != null) {
        nomineeInfoList = data.data!.nomineeInfoList;
      }
      if (data.data!.customerData != null) {
        customerObj = data.data!.customerData!;
        if (nomineeInfoList!.isNotEmpty) {
          nomineeInfoIsFound = true;
          subtitles = extractValues(nomineeInfoList!);
        }
        setState(() {
          accountType = customerObj.productNameStr!;
          customerName = customerObj.accNameStr!;
          mobileNo = customerObj.phoneStr!;
          branchName = customerObj.branchNameStr!;
        });
      }
    } else {
      showCustomSnackBar(
          context, await data.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> submitFormForFDR() async {
    if (ref.read(isAgreed) == false) {
      showCustomSnackBar(
          context, "You need to agree or accept nominne information.",
          isWarning: true);
      return;
    }
    if (!nomineeInfoIsFound) {
      showCustomSnackBar(context,
          "Without nominee $depositType account can not be opened.", //DPS FDR
          isWarning: true);
      return;
    }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose:
            await "FDR Creation".encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "79".encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await accInfoObj.accountNo!.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await ''.encrypted(),
            amount: await fdrOrDpsAmount.encrypted(),
            txnType: await depositType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Linked Account', value: accInfoObj.accountNo!),
          NameValuePairModel(
              name: '$depositType Opening Amount',
              value:
                  'BDT ${double.parse(fdrOrDpsAmount).formatWithCommasAndTwoDecimals()}'),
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

  List<AccountNomineeInfoModel> transformNomineeArray(
      //convert nominee array tumpa
      List<NomineeInfoModel> originalArray) {
    return originalArray.map((nominee) {
      return AccountNomineeInfoModel(
        customerCIF: nominee.nomShortCIF,
        nomineeId: nominee.nomNumber,
        nomineePercentage: nominee.npctgStr,
        nomineeRelation: nominee.nomRelnTextStr,
        nomineeType: nominee.nomCIFType,
      );
    }).toList();
  }

//  List<AccountNomineeInfoModel>? transformNomineeArray( //convert nominee array tumpa
//    List<NomineeInfoModel> originalArray) {
//   return originalArray.map((nominee) {
//     return {
//       'CustomerCIF': nominee['nomShortCIF'],
//       'NomineeId': nominee['nomNumber'],
//       'NomineePercentage': nominee['npctg'],
//       'NomineeRelation': nominee['nomRelnText'],
//       'NomineeType': nominee['nomCIFType'],
//       'type': 'Nominee'
//     };
//   }).toList();
// }

  Future<void> submitForm() async {
    if (ref.read(isAgreed) == false) {
      showCustomSnackBar(
          context, "You need to agree or accept nominne information.",
          isWarning: true);
      return;
    }
    if (!nomineeInfoIsFound) {
      showCustomSnackBar(context,
          "Without nominee $depositType account can not be opened.", //DPS FDR
          isWarning: true);
      return;
    }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await "Deposit Creation"
            .encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "79".encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await accInfoObj.accountNo!.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await ''.encrypted(),
            amount: await fdrOrDpsAmount.encrypted(),
            txnType: await depositType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Linked Account', value: accInfoObj.accountNo!),
          NameValuePairModel(
              name: '$depositType Opening Amount',
              value:
                  'BDT ${double.parse(fdrOrDpsAmount).formatWithCommasAndTwoDecimals()}'),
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

  @override
  void onStringValueSelected(String value, int intPosition) {
    // TODO: implement onStringValueSelected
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
      print("user otp reference code is 3: $userOtpRefCode");
    }
    if (depositType == "DPS") {
      depositProductOpeningTransferRequest();
    } else {
      FDROpeningTransferRequest();
    }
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

  Future<void> FDROpeningTransferRequest() async {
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

    // FdrCreationInfo fdrCreationInfo = FdrCreationInfo(
    //     tenureType: '',
    //     paymentMethod: '',
    //     transferAccount: '',
    //     accNomineeInfoList: []);
    //print('nadia interest rate: ${ref.read(interestRate)}');
    // print('nadia maturity amount: ${ref.read(maturityAmount)}');
    /*
"TenureType": "D",
"PaymentMethod": "R", //T = Transfer, R = Renewal
"TransferAccount": "1311000758695", //mandatory if Renewal
            "AccountNominee": [
                {
                    "CustomerCIF": "1324464",
                    "NomineeId": "4631324",
                    "NomineePercentage": "100",
                    "NomineeRelation": "Son",
                     "NomineeType": "E"
                }
            ]

*/
    List<AccountNomineeInfoModel> transformedNomineeArray =
        transformNomineeArray(nomineeInfoList!);

    OTPServiceVerification? otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await "FDR Creation".encrypted());

    CreateAccountProductModel createAccountProductModel =
        CreateAccountProductModel(
            sourceAccountNo: await accInfoObj.accountNo!.encrypted(),
            accountProductType: await depositType.encrypted(),
            amount: await fdrOrDpsAmount.encrypted(),
            tenure: await tenor.toString().encrypted(),
            interestRate:
                await widget.depositCreationInfo.fdrInterestRate!.encrypted(),
            maturityAmount:
                await widget.depositCreationInfo.fdrMaturityAmount!.encrypted(),
            productCode: await productInfoObj.productCode!.encrypted(),
            subProductCode: await productInfoObj.productSubCode!.encrypted(),
            tenureType:
                await widget.depositCreationInfo.tenureType!.encrypted(), //'D',
            paymentMethod:
                await widget.depositCreationInfo.paymentMethod!.encrypted(),
            transferAccount:
                await widget.depositCreationInfo.transferAccount!.encrypted(),
            accNomineeInfoList: transformedNomineeArray);
    CreateAccountProductResponseModel response = await ref.read(
        createDepositProductResProvider(CreateAccountRequestData(
                createAccountProductData: createAccountProductModel,
                oTPServiceVerification: otpData))
            .future);

    AppHelper.hideLoader(loader);
    paymentResult.source = accInfoObj.accountNo;
    paymentResult.amount = fdrOrDpsAmount;

    paymentResult.balance = (accInfoObj.balance!.toDoubleWithTwoDecimals() -
            fdrOrDpsAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response.globalResponse!.isValid!) {
      paymentResult.success =
          true; // ref.read(transactionType) "Transfer Success",Transfer Failed"
      String titleResult =
          S.of(context).your_deposit_account_creation_successful;
      paymentResult.title = titleResult;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = '';
      paymentResult.onSharePressed = () {};
      paymentResult.buttonName = 'Advice';
      paymentResult.onInvoicePressed = () async {
        late OverlayEntry loader = AppHelper.overlayLoader(context);

        AppHelper.showLoader(context, loader);

        DownloadReceiptReqData reqData = DownloadReceiptReqData(
            accountOrCardNo:
                response.data?.accountNumber!, //accInfoObj.accountNo,
            downloadType: 'FdrAdvice',
            fromDate: '',
            toDate: '',
            month: '',
            year: '');
        DownloadReceiptResDOM receiptResDOM =
            await ref.read(downloadAdviceProvider(reqData).future);

        AppHelper.hideLoader(loader);

        if (receiptResDOM.globalResponse!.isValid! &&
            receiptResDOM.data != null) {
          AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
        } else {
          showCustomSnackBar(context,
              await receiptResDOM.globalResponse!.executionMessage!.decrypted(),
              isError: true);
        }
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (!response.globalResponse!.isValid!) {
      paymentResult.success = false;
      String titleResult = S.of(context).your_fdr_account_creation_failed;
      paymentResult.title = titleResult;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = '';
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      String titleResult = S.of(context).your_fdr_account_creation_failed;
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = "";
      paymentResult.remarks = '';
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () {
      try {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/DashboardView',
          (Route<dynamic> route) => false,
        );
      } catch (e) {
        if (depositType == 'FDR') {
          Navigator.of(context).popAndPushNamed('/FdrSelectionWidget');
        } else {
          Navigator.of(context).popAndPushNamed('/DpsSelectionWidget');
        }
      }
    };

    Navigator.of(context).pushNamed('/SchoolSuccessFailed');
  }

  Future<void> depositProductOpeningTransferRequest() async {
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

    OTPServiceVerification? otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await "Deposit Creation".encrypted());

    CreateAccountProductModel createAccountProductModel =
        CreateAccountProductModel(
      sourceAccountNo: await accInfoObj.accountNo!.encrypted(),
      accountProductType: await depositType.encrypted(), //depositType
      amount: await fdrOrDpsAmount.encrypted(),
      tenure: await tenor.toString().encrypted(),
      interestRate: await accInfoList.interestRate!.encrypted(),
      maturityAmount: await accInfoList.maturityAmount!.encrypted(),
      productCode: await productInfoObj.productCode!.encrypted(),
      subProductCode: await productInfoObj.productSubCode!.encrypted(),
    );
    CreateAccountProductResponseModel response = await ref.read(
        createDepositProductResProvider(CreateAccountRequestData(
                createAccountProductData: createAccountProductModel,
                oTPServiceVerification: otpData))
            .future);

    AppHelper.hideLoader(loader);
    paymentResult.source = accInfoObj.accountNo;
    paymentResult.amount = fdrOrDpsAmount;

    paymentResult.balance = (accInfoObj.balance!.toDoubleWithTwoDecimals() -
            fdrOrDpsAmount.toDoubleWithTwoDecimals())
        .toString();
    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response.globalResponse!.isValid!) {
      paymentResult.success =
          true; // ref.read(transactionType) "Transfer Success",Transfer Failed"
      String titleResult =
          S.of(context).your_deposit_account_creation_successful;
      paymentResult.title = titleResult;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = '';
      paymentResult.onSharePressed = () {};

      paymentResult.buttonName = 'Advice';
      paymentResult.onInvoicePressed = () async {
        late OverlayEntry loader = AppHelper.overlayLoader(context);

        AppHelper.showLoader(context, loader);

        DownloadReceiptReqData reqData = DownloadReceiptReqData(
            accountOrCardNo: response.data?.accountNumber!,
            downloadType: 'DpsAdvice',
            fromDate: '',
            toDate: '',
            month: '',
            year: '');
        DownloadReceiptResDOM receiptResDOM =
            await ref.read(downloadAdviceProvider(reqData).future);

        AppHelper.hideLoader(loader);

        if (receiptResDOM.globalResponse!.isValid! &&
            receiptResDOM.data != null) {
          AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
        } else {
          showCustomSnackBar(context,
              await receiptResDOM.globalResponse!.executionMessage!.decrypted(),
              isError: true);
        }
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (!response.globalResponse!.isValid!) {
      paymentResult.success = false;
      String titleResult = S.of(context).your_deposit_account_creation_failed;
      paymentResult.title = titleResult;
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      paymentResult.remarks = '';
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      String titleResult = S.of(context).your_deposit_account_creation_failed;
      paymentResult.title = titleResult; //S.of(context).transfer_failed;
      paymentResult.subTitle = "";
      paymentResult.remarks = '';
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () {
      try {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/DashboardView',
          (Route<dynamic> route) => false,
        );
      } catch (e) {
        if (depositType == 'FDR') {
          Navigator.of(context).popAndPushNamed('/FdrSelectionWidget');
        } else {
          Navigator.of(context).popAndPushNamed('/DpsSelectionWidget');
        }
      }
    };

    Navigator.of(context).pushNamed('/SchoolSuccessFailed');
  }
}
