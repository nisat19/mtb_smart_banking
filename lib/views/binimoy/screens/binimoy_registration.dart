import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/address/view_model/address_view_model.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_add_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class BinimoyRegistration extends ConsumerStatefulWidget {
  const BinimoyRegistration({super.key});

  @override
  ConsumerState<BinimoyRegistration> createState() =>
      _BinimoyRegistrationState();
}

class _BinimoyRegistrationState extends ConsumerState<BinimoyRegistration>
    with
        AccountSelectionCallback,
        BinimoyRegistrationCallBack,
        OTPInputWidgetCallback {
  final aliasController = TextEditingController();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final binimoyIdController = TextEditingController();
  final dobController = TextEditingController();
  final emailController = TextEditingController();
  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();
  final postalController = TextEditingController();
  final nidController = TextEditingController();
  final tinController = TextEditingController();
  String sourceAccCardNo = '';
  final selectedDistrictPosi = StateProvider((ref) => -1);
  final selectedDistrict = StateProvider((ref) => 'Select District');
  final _formKey = GlobalKey<FormState>();
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';
  String idptRegValue = '';
  bool isValidMFS = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    final district = ref.watch(selectedDistrict);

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
            extendedAppbar(context, S.of(context).binimoy_registration, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // widgetTitleBackground(
                              //     context, S.of(context).financial_information, null),
                              SourceAccountSelectionWidget(
                                accountSelectionCallback: this,
                                sourceOrDestination: SourceOrDestination.source,
                                title: S.of(context).select_default_account,
                                showBalance: false,
                                index: 0,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: aliasController,
                                  textInputType: TextInputType.name,
                                  label:
                                      S.of(context).set_alias_for_this_account,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  hint: "",
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              // SizedBox(
                              //   height: minHeight,
                              // ),
                              // widgetTitleBackground(
                              //     context, S.of(context).personal_info, null),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: nameController,
                              //     textInputType: TextInputType.name,
                              //     label: S.of(context).name,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FormFieldStyle(
                                  controller: mobileController,
                                  textInputType: TextInputType.number,
                                  label: S.of(context).mobileNumber,
                                  hasBottomBorder: true,
                                  contentPadding: 0,
                                  maxLength: 14,
                                  hint: "",
                                  maxLines: 0,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: emailController,
                              //     textInputType: TextInputType.emailAddress,
                              //     label: S.of(context).email,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: FormFieldStyle(
                                        controller: binimoyIdController,
                                        label: S.of(context).binimoy_vid,
                                        hasBottomBorder: true,
                                        contentPadding: 0,
                                        hint: "exampl@binimoy",
                                        maxLines: 0,
                                        validator: (input) => input!.isEmpty
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : null,
                                      ),
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          checkValidMFSUser();
                                        },
                                        icon: Icon(FontAwesomeIcons.userCheck,
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary))
                                  ],
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  "Check the availability of the Binimoy VID",
                                  style: textSmall.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                ),
                              ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: dobController,
                              //     label: S.of(context).date_birth,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     readOnly: true,
                              //     onTap: () {
                              //       _executeCalender();
                              //     },
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: minHeight,
                              // ),
                              // widgetTitleBackground(
                              //     context, S.of(context).contatcs_informations, null),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: address1Controller,
                              //     label: S.of(context).address_1,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: address2Controller,
                              //     label: S.of(context).address_2,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  S.of(context).select_district,
                                  style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              ),
                              Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: InkWell(
                                  onTap: () => {getDistrictList(context, ref)},
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0, horizontal: 8.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            district,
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
                                        const TrailingDownArrorWidget()
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: postalController,
                              //     label: S.of(context).postal_code,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: nidController,
                              //     label: S.of(context).nid,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: FormFieldStyle(
                              //     controller: tinController,
                              //     label: S.of(context).tin,
                              //     hasBottomBorder: true,
                              //     contentPadding: 0,
                              //     hint: "",
                              //     maxLines: 0,
                              //     validator: (input) => input!.isEmpty
                              //         ? S.of(context).fieldShouldNotBeEmpty
                              //         : null,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: minHeight,
                              // ),
                              // widgetTitleBackground(
                              //     context, S.of(context).pin_setup, null),
                              // Padding(
                              //   padding: const EdgeInsets.symmetric(vertical: 8.0),
                              //   child: Text(S.of(context).binimoy_pin),
                              // ),
                              // MiniButton(
                              //   text: S.of(context).idtp_pin,
                              //   onPressed: isValidMFS ? () {} : null,
                              // ),
                              SizedBox(
                                height: minHeight * 2,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                            text: S.of(context).cancel,
                            isDefault: false,
                            onPressed: () {
                              Navigator.of(context).pop();
                            }),
                      ),
                      Expanded(
                        child: CustomButton(
                            text: S.of(context).submit,
                            onPressed: isValidMFS
                                ? () {
                                    binimoyRegistationSetup();
                                  }
                                : null),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getDistrictList(context, WidgetRef ref) async {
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
    DistrictResponseDOM data =
        await ref.read(getDistrictListProvider('BEFTN').future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            return Column(
              children: [
                const BottomSheetTitle(titleString: 'Select District'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      // physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        // final selectedRadio = getDistrictIndex(data.data!);
                        DistrictResponseData dis = data.data![index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: -1,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            dis.districtName ?? '',
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref.read(selectedDistrict.notifier).state =
                                dis.districtName ?? '';
                            ref.read(selectedDistrictPosi.notifier).state =
                                index;
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }

  Future<void> binimoyRegistationSetup() async {
    String accountNumber = '';
    if (binimoyIdController.text.trim().contains("@binimoy")) {
      accountNumber = binimoyIdController.text.trim();
    } else {
      accountNumber = "${binimoyIdController.text.trim()}@binimoy";
    }

    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      if (sourceAccCardNo.isEmpty) {
        showCustomSnackBar(context, S.of(context).select_account, //DPS FDR
            isWarning: true);
        return;
      }
      determinePosition().then((value) {
        String latitude = value.latitude.toStringAsFixed(6);
        String longitude = value.longitude.toStringAsFixed(6);

        getBinimoyWebSDKResource(context, loader, ref, accountNumber,
            mobileController.text, latitude, longitude, "", "", "1", this,
            needPop: false);
      }).catchError((error) {
        showDialog(
            context: context,
            builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Text(
                                error,
                                style: textSemiMediumBold.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Row(
                              children: [
                                const Spacer(),
                                Expanded(
                                  flex: 3,
                                  child: MiniButton(
                                    text: S.of(context).close,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                                const Spacer(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
      });
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  Future<void> _executeCalender() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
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

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    sourceAccCardNo = selectedAccdNumber;
  }

  Future<void> submitForm({bool isResent = false}) async {
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose:
                await OTPPurposeTypeIdConstants.idtpSaveOtpPurpose.encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.idtpSaveOtpId
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: isResent,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty
                ? userOtpRefCode
                : await ''.encrypted(),
            preTxn: null))
        .future);
    AppHelper.hideLoader(loader);

    if (!isResent && response!.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode);
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response!.globalResponse);
    }
  }

  @override
  void setRegistrationValue(String value, String senderVid, bool isValid) {
    // IdtpPin("MTBLBDDH")
    idptRegValue = value;
    if (isValid) {
      submitForm();
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    submitOtp(value, refCode);
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(isResent: true);
  }

  Future<void> submitOtp(String value, String refCode) async {
    AppHelper.showLoader(context, loader);

    String accountNumber = '';
    if (binimoyIdController.text.trim().contains("@binimoy")) {
      accountNumber = binimoyIdController.text.trim();
    } else {
      accountNumber = "${binimoyIdController.text.trim()}@binimoy";
    }

    CreateBinimoyReq model = CreateBinimoyReq(
        data: CreateBinimoyReqData(
            accountNo: await sourceAccCardNo.encrypted(),
            mobileNo: await mobileController.text.encrypted(),
            virtualId: await accountNumber.encrypted(),
            deviceSignature: idptRegValue,
            alias: await aliasController.text.encrypted(),
            district: await '${ref.read(selectedDistrictPosi)}'.encrypted(),
            oTPServiceVerification: OTPServiceVerification(
                oTPGenerationReferenceCode: await refCode.encrypted(),
                purpose: await OTPPurposeTypeIdConstants.idtpSaveOtpPurpose
                    .encrypted(),
                userOTPValue: await value.encrypted())));

    CommonGlobalResponse response =
        await ref.read(createBinimoyProvider(model).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid!) {
      Navigator.of(context).popAndPushNamed("/BinimoyMenu",
          arguments: Tuple3(accountNumber, mobileController.text, "1"));
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  Future<void> checkValidMFSUser() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      if (binimoyIdController.text.trim().isEmpty) {
        showCustomSnackBar(context, S.of(context).invalid_idtp_pin, //DPS FDR
            isWarning: true);
        return;
      }

      AppHelper.showLoader(context, loader);
      String accountNumber = '';
      if (binimoyIdController.text.trim().contains("@binimoy")) {
        accountNumber = binimoyIdController.text.trim();
      } else {
        accountNumber = "${binimoyIdController.text.trim()}@binimoy";
      }

      GlobalResponse response =
          await ref.read(binimoyValidMFSProvider(CheckValidMFSReq(
        data: CheckValidMFSReqData(
            beneficiaryRequestModel: BinimoyBeneficiaryRequestModel(
          beneficiaryAccountNo: await accountNumber.encrypted(),
          beneficiaryFor: await "IDTP".encrypted(),
        )),
      )).future);
      AppHelper.hideLoader(loader);

      setState(() {
        isValidMFS = !(response.isValid ?? false);
      });
      showCustomSnackBar(
          context,
          isValidMFS
              ? S.of(context).username_available
              : response.executionMessage ?? S.of(context).failed_load_info);
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }
}
