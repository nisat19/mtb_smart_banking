// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/fdr_opening/common_widget/fdr_opening_commons.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/toll_payment/common/ekPass_beneficiary_form_data_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

bool _enableSubmit = false;
bool isGrantedForiOS = false;
bool isGrantedForAndroid = false;
String benMobNoContactSelection = '';
late OverlayEntry loader;
String appSignature = "";
String mobNumber = '';
String userOtpRefCode = '';
String userOtpValue = '';
List<Contact> contactListForiOS = [];
final mfsNameStrValue = StateProvider<String>((ref) => "");
final mfsTypeIdIntValue = StateProvider<int>((ref) => -1);
final mfsServiceTypeStrValue = StateProvider<String>((ref) => "");
final mfsPurposeIdValue = StateProvider((ref) => 0);

TextEditingController mfsInputMobileController = TextEditingController();
TextEditingController mfsInputNameController = TextEditingController();
TextEditingController chasisController = TextEditingController();
TextEditingController ekPassWalletIdController = TextEditingController();
TextEditingController carLabelController = TextEditingController();
TextEditingController lastSixDigitController = TextEditingController();

final nidController = TextEditingController();

class AddVehicleWidget extends ConsumerStatefulWidget {
  late bool withAccount;
  AddVehicleWidget({required this.withAccount, super.key});

  @override
  ConsumerState<AddVehicleWidget> createState() => _AddVehicleWidget();
}

class _AddVehicleWidget extends ConsumerState<AddVehicleWidget>
    implements
        MFSSelectionCallbacks,
        ContactSelectionCallbacks,
        StringValueSelectionBottomSheetCallback,
        SourceDestinationCallbacks,
        OTPInputWidgetCallback,
        EkPassBenFormDataSelectionCallbacks {
  String beneficiaryName = ''; //Customer Name
  String beneficiaryMobNumber = ''; //Mobile number
  String benIdentificationChassisNo = ''; //Chassis Number
  String beneficiaryType = ''; //Vehicle Type
  String beneficiaryAccountNo =
      ''; //License Number (city + type + 6 digits plate number)
  String beneficiaryAccountNickName = ''; //Label
  String bankAccountOrCardNumber = ''; //Binding Account/Card Number

  String ekPassUserId = '';
  String beneficiaryStatus = ''; //"Auto/Manual",
  String nidNumber = '';
  String vehicleOwnership = '';

  String selectedCity = '';
  String selectedCategory = '';
  // String selectedType = '';

  final _formKey = GlobalKey<FormState>();
  bool isEkPassChecked = false;
  bool isAutoDebitChecked = false;
  bool withAccountPay = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();

    lastSixDigitController.addListener(_formatInput);
  }

  checkFormValidation() {
    return _formKey.currentState != null && !_formKey.currentState!.validate();
  }

  void _formatInput() {
    //rfirst 2 digits cann't be deleted
    final text = lastSixDigitController.text;
    if (text.length == 2 && !lastSixDigitController.text.contains('-')) {
      lastSixDigitController.text = '${text.substring(0, 2)}-';
      lastSixDigitController.selection =
          TextSelection.collapsed(offset: lastSixDigitController.text.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mfsName = ref.watch(mfsNameStrValue);
    withAccountPay = widget.withAccount;
    if (withAccountPay) {
      //"Auto/Manual",
      beneficiaryStatus = 'Auto';
    } else {
      beneficiaryStatus = 'Manual';
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Car Registration'),
      ),
      body: Container(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  onChanged: () => setState(() => _enableSubmit =
                      _formKey.currentState != null &&
                          _formKey.currentState!.validate()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Text(
                                    'Are you ekPass registered?',
                                    style: textBody.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10.0),
                                Checkbox(
                                  value: isEkPassChecked,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      isEkPassChecked = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        if (withAccountPay)
                          SourceDestinationAccountCardSelectionWidget(
                            sourceOrDestination: SourceOrDestination.source,
                            sourceDestinationCallbacks: this,
                            transactionType: 'MFS',
                          ),
                        const SizedBox(height: 8.0),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isEkPassChecked)
                                  FormFieldStyle(
                                    controller: ekPassWalletIdController,
                                    label: 'ekPass wallet ID',
                                    hint: "___ ___ ____",
                                    validator: (input) {
                                      if (input == null || input.isEmpty) {
                                        return S
                                            .of(context)
                                            .fieldShouldNotBeEmpty;
                                      } else if (input.length < 2) {
                                        return 'Invalid wallet no';
                                      }
                                      return null;
                                    },
                                    textInputType: TextInputType.name,
                                  ),
                                FormFieldStyle(
                                  controller: mfsInputMobileController,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(12),
                                  ],
                                  label: S.of(context).mobileNumber,
                                  hint: "01 ___ ___ __ __",
                                  textInputType: TextInputType.number,
                                  suffixIcon: IconButton(
                                      icon: Icon(Icons.phone,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                      onPressed: () async {
                                        if (Platform.isIOS) {
                                          List<Contact> data =
                                              await fetchContactsiOS();
                                          if (isGrantedForiOS) {
                                            AppHelper.of(context)
                                                .showContactBottomModal(
                                                    this, data, []);
                                          } else {
                                            showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return const AlertDialog(
                                                    content: Text(
                                                        'Not getting contact permission'),
                                                  );
                                                });
                                          }
                                        } else {
                                          List<Contact> data =
                                              await fetchContactsAndroid();
                                          print(
                                              'nadia akbar tumpa android contact data is: $data');

                                          if (isGrantedForAndroid) {
                                            AppHelper.of(context)
                                                .showContactBottomModal(
                                                    this, [], data);
                                          } else {
                                            showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return const AlertDialog(
                                                    content: Text(
                                                        'Not getting contact permission'),
                                                  );
                                                });
                                          }

                                          /* AppHelper.of(context)
                                                        .showContactBottomModal(
                                                            this, []);*/
                                        }
                                      }),
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : input.length < 11
                                          ? S.of(context).invalidNumber
                                          : null,
                                ),
                                FormFieldStyle(
                                  controller: mfsInputNameController,
                                  label: 'Nick Name',
                                  hint: "___ ___ ____",
                                  validator: (input) {
                                    if (input == null || input.isEmpty) {
                                      return S
                                          .of(context)
                                          .fieldShouldNotBeEmpty;
                                    } else if (input.length < 2) {
                                      return 'Invalid Name';
                                    } else if (!_isValidEnglishName(input)) {
                                      return 'Name should not contain special characters \n & only English letters are allowed';
                                    }
                                    return null;
                                  },
                                  textInputType: TextInputType.name,
                                ),
                                if (!isEkPassChecked)
                                  const SizedBox(height: 16),
                                if (!isEkPassChecked)
                                  FormFieldStyle(
                                    controller: nidController,
                                    label: S.of(context).nid_card,
                                    textInputType: TextInputType.number,
                                    hint: "",
                                    validator: (input) => input!.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,

                                    /*readOnly: ref
                                              .read(productConfigState)
                                              .oFFICEADDRESSISUPDATE ==
                                          'N', */
                                  ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                        ),
                        if (!isEkPassChecked)
                          Wrap(
                            children: [
                              StringValueSelectionBottomSheet(
                                  title: 'Vehicle Ownership',
                                  valueList: const [
                                    'Self',
                                    'Other',
                                  ],
                                  callback: this),
                              SizedBox(
                                height: minHeight * 2,
                              ),
                            ],
                          ),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  S.of(context).license_plate_number,
                                  style: textBody.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: EkPassBeneficiaryFormDataWidget(
                                        ekPassBenFormDataSelectionCallbacks:
                                            this,
                                        title: 'City',
                                      ),
                                      /*child: DropdownButtonFormField<String>(
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          labelText: 'শহরের নাম',
                                        ),
                                        value: selectedCity,
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            selectedCity = newValue;
                                          });
                                        },
                                        items: <String>[
                                          'City 1',
                                          'City 2',
                                          'City 3'
                                        ].map<DropdownMenuItem<String>>(
                                            (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          );
                                        }).toList(),
                                      ), */
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: EkPassBeneficiaryFormDataWidget(
                                        ekPassBenFormDataSelectionCallbacks:
                                            this,
                                        title: 'Category',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                EkPassBeneficiaryFormDataWidget(
                                    ekPassBenFormDataSelectionCallbacks: this,
                                    title: 'Type'),
                                const SizedBox(width: 10),
                                // TextField(
                                //   decoration: InputDecoration(
                                //     border: OutlineInputBorder(),
                                //     labelText: S.of(context).last_six_digit,
                                //   ),
                                // ),
                                FormFieldStyle(
                                  controller:
                                      carLabelController, //changed it according to text type
                                  label: S.of(context).label,
                                  hint: "Ex: My Car",
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  textInputType: TextInputType.text,
                                ),
                                const SizedBox(height: 16),

                                FormFieldStyle(
                                  controller: lastSixDigitController,
                                  label: S.of(context).last_six_digit,
                                  hint: "66-7267",
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(7),
                                  ],
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  textInputType: TextInputType.number,
                                ),
                                const SizedBox(height: 16),
                                FormFieldStyle(
                                  controller:
                                      chasisController, //changed it according to text type
                                  label: S.of(context).chassis_number,
                                  hint: "66726788",
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  textInputType: TextInputType.number,
                                ),
                                const SizedBox(height: 20),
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
            CustomButton(
              color: Theme.of(context)
                  .colorScheme
                  .primary, // Replace with your color
              onPressed: _enableSubmit
                  ? () async {
                      AppHelper.unfocus();
                      submitForm();
                    }
                  : null,
              text: "Confirm & Save",
              isDefault: true,
            )
          ],
        ),
      ),
    );
  }

  // bool _isValidName(String input) {
  //   final RegExp nameRegExp = RegExp(r'^[a-zA-Z\s]+$');
  //   return nameRegExp.hasMatch(input);
  // }

  bool _isValidEnglishName(String input) {
    final RegExp englishNameRegExp = RegExp(r'^[a-zA-Z\s]+$');
    return englishNameRegExp.hasMatch(input);
  }

  @override
  void onMFSTypeSelection(
      TransferTypeResponseData mfsData, String mfsName, int mfsId) {
    // TODO: implement onMFSTypeSelection

    setState(() {
      ref.read(mfsNameStrValue.notifier).state = mfsData.name ?? '';
      ref.read(mfsTypeIdIntValue.notifier).state =
          mfsId; //mfsServiceTypeStrValue
      ref.read(mfsServiceTypeStrValue.notifier).state =
          mfsData.serviceType ?? '';
      ref.read(mfsPurposeIdValue.notifier).state = mfsData.oTPId ?? 0;
    });
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection

    setState(() {
      benMobNoContactSelection = contactNumber;
      mfsInputMobileController.text = contactNumber;
      mfsInputNameController.text = contactname;
    });
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> submitForm() async {
    beneficiaryName = mfsInputNameController.text;
    beneficiaryMobNumber = mfsInputMobileController.text;
    benIdentificationChassisNo = chasisController.text;
    nidNumber = nidController.text; //must be passed using api
    beneficiaryAccountNickName = carLabelController.text;
    ekPassUserId = ekPassWalletIdController.text;
    beneficiaryAccountNo =
        '$selectedCity-$selectedCategory-${lastSixDigitController.text}';

    /* selectedCity = city;
     selectedCategory = category;
     selectedType = type;*/

    /* String beneficiaryType = ''; //Vehicle Type
  String beneficiaryAccountNo = '';//License Number (city + type + 6 digits plate number)
  String beneficiaryAccountNickName = ''; //Label
  String bankAccountOrCardNumber = '';  */ //Binding Account/Card Number

    /* if (ref.read(mfsNameStrValue) == "") {
      showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
      return;
    } */

    if (benMobNoContactSelection.isEmpty &&
        mfsInputMobileController.text.isEmpty) {
      showCustomSnackBar(context, "Please enter or select mobile no",
          isWarning: true);
      return;
    }

    if (beneficiaryName == "") {
      showCustomSnackBar(context, "Please select beneficiary name",
          isWarning: true);
      return;
    }

    // if (beneficiaryName.isEmpty) {
    //   showCustomSnackBar(context, S.of(context).enter_nick_name,
    //       isWarning: true);
    //   return;
    // }
    // if (benIdentificationChassisNo.isEmpty) {
    //   showCustomSnackBar(context, S.of(context).enter_email, isWarning: true);
    //   return;
    // }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    if (benMobNoContactSelection.isEmpty) {
      mobNumber = beneficiaryMobNumber;
    } else {
      mobNumber = benMobNoContactSelection;
    }
    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await "EKPASS_VEHICLE_REG".encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "105".encrypted(), //should this field encrypted
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await ''.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await mobNumber.encrypted(),
            amount: await ''.encrypted(),
            txnType: await 'EKPASS'.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name:
                  '${ref.read(mfsServiceTypeStrValue)} Car Label', //License Number
              value: beneficiaryAccountNickName),
          NameValuePairModel(name: 'Beneficiary name', value: beneficiaryName),
          NameValuePairModel(
              name: 'License Number', value: beneficiaryAccountNo),
          NameValuePairModel(
              name: 'Chassis No', value: benIdentificationChassisNo),
          NameValuePairModel(name: 'Mobile No', value: mobNumber)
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
    ekPassVehicleRequest();
  }

  @override
  void dispose() {
    mfsInputMobileController.text = '';
    mfsInputNameController.text = '';
    chasisController.text = '';
    lastSixDigitController.removeListener(_formatInput);
    //lastSixDigitController.dispose();

    super.dispose();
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

  Future<void> ekPassVehicleRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    // if (ref.read(mfsNameStrValue) == "") {
    //   if (context.mounted) {
    //     showCustomSnackBar(context, "Please select MFS Type", isWarning: true);
    //   }
    //   return;
    // }
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await "EKPASS_VEHICLE_REG".encrypted());

    if (benMobNoContactSelection.isEmpty) {
      mobNumber = beneficiaryMobNumber;
    } else {
      mobNumber = benMobNoContactSelection;
    }

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: "EKPASS",
        beneficiaryType: beneficiaryType,
        beneficiaryAccountNo: beneficiaryAccountNo,
        beneficiaryAccountNickName: beneficiaryAccountNickName,
        beneficiaryAccountName: beneficiaryName,
        beneficiaryMobileNo: mobNumber,
        beneficiaryEmailAddress: '',
        beneficiaryId: ekPassUserId, //existing ekpass userid
        beneficiaryBankId: '',
        beneficiaryBankCode: '',
        beneficiaryDistrictId: '',
        beneficiaryBranchId: '',
        beneficiaryRoutingNo: '',
        beneficiaryIdentificationNo: benIdentificationChassisNo,
        beneficiaryServiceTypeId: '',
        beneficiaryStatus:
            beneficiaryStatus, // "Auto/Manual", //auto debit instruction
        bankAccountOrCardNumber: bankAccountOrCardNumber,
        beneficiaryNID: nidNumber);

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                ref.read(mfsServiceTypeStrValue), 'Save'))
            .future);
    AppHelper.hideLoader(loader);

    String msg = S.of(context).failed_process;
    if (response != null && response.globalResponse != null) {
      msg = await response.globalResponse!.executionMessage!.decrypted();
    }

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
              backgroundColor: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white,
              title: const Text("Beneficiary Added"),
              content: Text(msg),
              actions: [
                CupertinoDialogAction(
                  isDefaultAction: true,
                  child: const Text("OK"),
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                )
              ],
            ));

    // showDialog(
    //     context: context,
    //     builder: (context) => Padding(
    //           padding: MediaQuery.of(context).viewInsets,
    //           child: MFSResultDialog(msg: msg),
    //         ));
  }

  @override
  void onStringValueSelected(String value, int intPosition) {
    // TODO: implement onStringValueSelected
    vehicleOwnership = value;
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
  }

  @override
  void onEkPassBenFormSelection(String city, String category, String type) {
    // TODO: implement onEkPassBenFormSelection
    selectedCity = city;
    selectedCategory = category;
    beneficiaryType = type;
  }
}

Future<List<Contact>> fetchContactsAndroid() async {
  List<Contact> contacts = [];
  if (Platform.isAndroid) {
    isGrantedForAndroid = await Permission.contacts.status.isGranted;
    if (!isGrantedForAndroid) {
      isGrantedForAndroid = await Permission.contacts.request().isGranted;
    }
    if (isGrantedForAndroid) {
      contacts = await FastContacts.getAllContacts();
      // Filter out contacts without phone numbers
      contacts = contacts
          .where((contact) =>
              contact.phones.isNotEmpty && contact.displayName.isNotEmpty)
          .toList();
      // Sort contacts alphabetically by display name
      contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
    }
  }
  return contacts;
}

Future<List<Contact>> fetchContactsiOS() async {
  List<Contact> contacts = [];
  var result = await AppHelper.platform
      .invokeMethod('checkContactPermission', {'data': ''});
  final data = jsonDecode(result);
  if (data.length < 1) {
    print('data length');
    debugPrint('data length');
    // ignore: use_build_context_synchronously
    isGrantedForiOS = false;
  } else {
    isGrantedForiOS = true;
  }
  for (var i = 0; i < data.length; i++) {
    var dataObj = data[i];
    var phoneNumbers = dataObj['phones'];

    if (phoneNumbers.length > 0 && dataObj['displayName'].isNotEmpty) {
      List<Phone> phones = [];
      for (var j = 0; j < phoneNumbers.length; j++) {
        var phoneObj = Phone(number: phoneNumbers[j], label: '');
        phones.add(phoneObj);
      }
      var contact = Contact(
          id: '',
          phones: phones,
          emails: const [],
          structuredName: StructuredName(
              // displayName: '${dataObj['displayName']} >>> ${phones.length}',
              displayName: dataObj['displayName'],
              namePrefix: dataObj['displayName'],
              givenName: dataObj['displayName'],
              middleName: dataObj['displayName'],
              familyName: dataObj['displayName'],
              nameSuffix: dataObj['displayName']),
          organization: null);
      contacts.add(contact);
    }
  }
  contactListForiOS = contacts;
  // Sort contacts alphabetically by display name
  contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
  return contacts;
}

class MFSResultDialog extends StatelessWidget {
  String msg;

  MFSResultDialog({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
          child: Wrap(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white, // Container background color
              borderRadius: BorderRadius.circular(8.0), // Set the corner radius
            ),
            child: Column(
              children: [
                Text(
                  msg, // "Successfully Switched to\nTransation Mode",
                  style: textTitle.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: minHeight,
                ),
                MiniButton(
                  text: S.of(context).back,
                  onPressed: () async {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          )
        ],
      )),
    );
  }
}
