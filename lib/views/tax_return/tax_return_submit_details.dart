import 'dart:convert';
import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_add_req_response.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_info_response.dart';
import 'package:mtb_smart_banking/views/tax_return/view_model/tax_return_submit_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

/*
 * Updated On 20 JAN 2025 by Arifur Rahaman for ios Capability File and Image Selection
 * Update Image view File to base64 and logic update
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

class TaxReturnSubmitDetails extends ConsumerStatefulWidget {
  final TaxSubmitInfo taxSubmitInfo;

  const TaxReturnSubmitDetails({super.key, required this.taxSubmitInfo});
  @override
  ConsumerState<TaxReturnSubmitDetails> createState() =>
      _TaxReturnSubmitDetails();
}

//enum documentTypeEnum { receiptFront, receiptBack, certificate }
class _TaxReturnSubmitDetails extends ConsumerState<TaxReturnSubmitDetails>
    implements OTPInputWidgetCallback {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _receiptController = TextEditingController();
  DateTime? _submissionDate;
  bool _enableSubmit = false;
  String? _fileType;
  late OverlayEntry loader;
  String appSignature = "";
  final ImagePicker _imagePicker = ImagePicker();
  String userOtpRefCode = '';
  String userOtpValue = '';
  final dateController = TextEditingController();

  late String assesmentYear;
  late String documentType;
  late String tin;
  late String circle;
  late String zone;
  String documentTypeForReturn = '';
  bool isChecked = false;
  String frontContentTypeStr = '';
  String backContentTypeStr = '';
  final base64FrontDataProvider = StateProvider<String>((ref) {
    return '';
  });
  final base64BackDataProvider = StateProvider<String>((ref) {
    return '';
  });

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

  void _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() {
        _submissionDate = pickedDate;
      });
    }
  }

  void _showOptions(String contentPosition) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt,
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary),
              title: const Text('Capture Image'),
              onTap: () async {
                // Implement logic to capture image
                // Navigator.pop(context);
                // if (Platform.isIOS) {
                //   if (contentPosition == 'Front') {
                //     frontContentTypeStr = 'png';
                //   } else {
                //     backContentTypeStr = 'png';
                //   }
                // } else {
                //   if (contentPosition == 'Front') {
                //     frontContentTypeStr = 'jpeg';
                //   } else {
                //     backContentTypeStr = 'jpeg';
                //   }
                // }
                Navigator.of(context).pop();

                File? file = await pickImage(ImageSource.camera);
                await setImageFile(file, context);
              },
            ),
            ListTile(
              leading: Icon(Icons.image,
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary),
              title: const Text('Select from Gallery'),
              onTap: () async {
                // Implement logic to select from gallery
                Navigator.pop(context);

                File? file = await pickImage(ImageSource.gallery);
                await setImageFile(file, context);
              },
            )
          ],
        );
      },
    );
  }

  Future<void> setImageFile(File? file, BuildContext context) async {
    if (file != null && file.path.isNotEmpty) {
      String path = await AppHelper.of(context).getResizedImage(file.path);
      File phisicalFile = File(path);
      // Extract file extension
      String extension = phisicalFile.path.split('.').last.toLowerCase();

      if (phisicalFile.existsSync()) {
        Uint8List? listData =
            await AppHelper.compressFile(phisicalFile.readAsBytesSync());
        if (listData != null) {
          if (documentTypeForReturn == 'receiptFront') {
            frontContentTypeStr = extension;
            ref.read(base64FrontDataProvider.notifier).state =
                base64Encode(listData);
          } else {
            backContentTypeStr = extension;
            ref.read(base64BackDataProvider.notifier).state =
                base64Encode(listData);
          }
          _fileType = "Image";
        } else {
          showCustomSnackBar(context, S.of(context).failed_load_info,
              isError: true);
        }
      } else {
        showCustomSnackBar(context, S.of(context).failed_load_info,
            isError: true);
      }
    } else {
      showCustomSnackBar(context, S.of(context).failed_process);
    }
  }

  Future<File?> pickImage(ImageSource source) async {
    try {
      XFile? image = await ImagePicker().pickImage(source: source);
      if (image == null) return null;

      return File(image.path);
    } on PlatformException catch (e) {
      log('Failed to pick image: $e' as num);
    }
    return null;
  }

  Future<Uint8List?> compressFile(Uint8List fileBytes) {
    // Implement compression logic here, keeping memory usage in check
    return AppHelper.compressFile(fileBytes);
  }

  @override
  Widget build(BuildContext context) {
    assesmentYear = widget.taxSubmitInfo.assesmentYear;
    documentType = widget.taxSubmitInfo.documentType;
    tin = widget.taxSubmitInfo.tin;
    circle = widget.taxSubmitInfo.circle;
    zone = widget.taxSubmitInfo.zone;

    //RiverPOD Variable Watching
    final base64FrontData = ref.watch(base64FrontDataProvider);
    final base64BackData = ref.watch(base64BackDataProvider);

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
            extendedAppbar(context, 'Tax Return Submit Details', false),
            Expanded(
              child: Form(
                onChanged: () => setState(
                    () => _enableSubmit = dateController.text.isNotEmpty),
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              //padding: const EdgeInsets.all(8.0),
                              padding: const EdgeInsets.only(top: 8, bottom: 8),
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: FormFieldStyle(
                                  controller: _receiptController,
                                  hasBottomBorder: false,
                                  contentPadding: 0,
                                  label:
                                      'Certificate/Receipt No (If there is any)',
                                  textInputType: TextInputType.name,
                                  hint: "",
                                  readOnly: false,
                                  // onTap: () {
                                  // },
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  onChanged: (value) =>
                                      _receiptController.text = value,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              //padding: const EdgeInsets.all(8.0),
                              padding: const EdgeInsets.only(top: 0, bottom: 8),
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: FormFieldStyle(
                                  controller: dateController,
                                  contentPadding: 0,
                                  label: 'Return Submission Date',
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
                                      dateController.text = value,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Receipt (Front)',
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                documentTypeForReturn = 'receiptFront';
                                _showOptions(
                                    'Front'); // Explicitly call _showOptions
                              },
                              child: Container(
                                height: 150,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.primaryAltarColor ??
                                          Colors.white),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: base64FrontData.isEmpty
                                    ? Center(
                                        child: Icon(Icons.camera_alt,
                                            size: 40,
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      )
                                    : _fileType == 'Image'
                                        ? Image.memory(
                                            base64Decode(base64FrontData),
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
                                                    Icon(
                                                      Icons.camera_alt,
                                                      size: 40,
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.primaryAltarColor ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                    ))
                                        : Center(
                                            child: Icon(
                                              Icons.file_copy,
                                              size: 40,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                            ),
                                          ),
                              ),
                            ),
                            Visibility(
                              visible: widget.taxSubmitInfo.documentType ==
                                  'Acknowledgment Receipt',
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      'Receipt (Back)',
                                      textAlign: TextAlign.left,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      documentTypeForReturn = 'receiptBack';
                                      _showOptions(
                                          'Back'); // Explicitly call _showOptions
                                    },
                                    child: Container(
                                      height: 150,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Colors.white),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: base64BackData.isEmpty
                                          ? Center(
                                              child: Icon(
                                                Icons.camera_alt,
                                                size: 40,
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.primaryAltarColor ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                              ),
                                            )
                                          : _fileType == 'Image'
                                              ? Image.memory(
                                                  base64Decode(base64BackData),
                                                  width: double.infinity,
                                                  height: minHeight * 4,
                                                  fit: BoxFit.fitHeight,
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      Icon(
                                                        Icons.camera_alt,
                                                        size: 40,
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.primaryAltarColor ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                      ))
                                              : Center(
                                                  child: Column(
                                                    children: [
                                                      Icon(
                                                        Icons.file_copy,
                                                        size: 60,
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.primaryAltarColor ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                      ),
                                                      Text(
                                                        'PDF File Selected',
                                                        style: textBody.copyWith(
                                                            color: Theme.of(
                                                                        context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(
                                                                        context)
                                                                    .colorScheme
                                                                    .primary),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Checkbox(
                                  value: isChecked,
                                  onChanged: (value) {
                                    setState(() {
                                      isChecked = value!;
                                    });
                                  },
                                ),

                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text:
                                          'I do hereby solemnly declare that all information provided here by me is true and correct, I agree with ',
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                      children: [
                                        TextSpan(
                                          text: 'Terms & Conditions',
                                          style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = _showTermsAndConditions,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   child: Text(
                                //     'I do hereby solemnly declare that all information provided here by me is true and correct. I agree with Terms & Conditions',
                                //   ),
                                // ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      text: S.of(context).submit,
                      onPressed: _enableSubmit && isChecked
                          ? () async {
                              if (_formKey.currentState!.validate()) {
                                submitForm();
                              }
                            }
                          : null,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

//   Future<void> _executeCalender() async {
//   DateTime? pickedDate = await showDatePicker(
//     context: context,
//     initialDate: DateTime.now(),
//     firstDate: DateTime(1920),
//     lastDate: DateTime.now(),
//     builder: (BuildContext context, Widget? child) {
//       return Theme(
//         data: ThemeData.dark().copyWith(
//           primaryColor: Colors.black, // Header color
//           scaffoldBackgroundColor: Colors.black, // Background color
//           dialogBackgroundColor: Colors.black, // Dialog background color
//           colorScheme: ColorScheme.dark(
//             primary: Colors.white, // Selected date color
//             onPrimary: Colors.black, // Text on selected date
//             surface: Colors.black, // Calendar background
//             onSurface: Colors.white, // Default text color
//           ),
//           textButtonTheme: TextButtonThemeData(
//             style: TextButton.styleFrom(
//               foregroundColor: Colors.white, // Buttons text color (e.g. OK, Cancel)
//             ),
//           ),
//         ),
//         child: child ?? const SizedBox(),
//       );
//     },
//   );

//   if (pickedDate != null) {
//     String formattedDate =
//         DateFormat('dd-MMM-yyyy', "en_US").format(pickedDate);
//     setState(() {
//       dateController.text = formattedDate;
//     });
//   } else {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(S.of(context).noDatePicked)),
//     );
//   }
// }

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
        dateController.text = formattedDate;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(S.of(context).noDatePicked,
                style: textBody.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary))),
      );
    }
  }

  // Future<void> _executeCalender() async {
  //   DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now(),
  //     firstDate: DateTime(1920),
  //     lastDate: DateTime.now(),
  //     // builder: (BuildContext context, Widget? child) {
  //     //   return Theme(
  //     //     //new color

  //     //     //new color
  //     //     data: ThemeData.light(),
  //     //     child: child ?? const Text(""),
  //     //   );
  //     // },
  //   );
  //   if (pickedDate != null) {
  //     String formattedDate =
  //         DateFormat('dd-MMM-yyyy', "en_US").format(pickedDate);
  //     setState(() {
  //       dateController.text = formattedDate;
  //     });
  //   } else {
  //     Text(S.of(context).noDatePicked);
  //   }
  // }

  Future<void> submitForm() async {
    if (dateController.text == '') {
      if (context.mounted) {
        showCustomSnackBar(context, 'Please enter return submission date',
            isWarning: true);
      }
      return;
    }
    if (ref.read(base64FrontDataProvider).isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Please upload front image',
            isWarning: true);
      }
      return;
    }
    if (widget.taxSubmitInfo.documentType == 'Acknowledgment Receipt' &&
        ref.read(base64BackDataProvider).isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Please upload back image',
            isWarning: true);
      }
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
        purpose: await "Tax_Return".encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "100".encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await ''.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await "".encrypted(),
            amount: await ''.encrypted(),
            txnType: await "".encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;

        AppHelper.of(context).showOTPInputDialog(
            this,
            [
              NameValuePairModel(
                  name: 'Document Type',
                  value: widget.taxSubmitInfo.documentType),
              NameValuePairModel(
                  name: 'Assessment Year',
                  value: widget.taxSubmitInfo.assesmentYear),
              NameValuePairModel(
                  name: 'TIN Number', value: widget.taxSubmitInfo.tin),
            ],
            userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, response?.globalResponse);
      }
    }
  }

  void _showTermsAndConditions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (_, controller) => Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'TERMS & CONDITION',
                      style: textBody.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(),
              Expanded(
                child: SingleChildScrollView(
                  controller: controller,
                  child: Text(
                    '''
1. Customer's 12-digit e-Tin number must be registered with the bank to submit the tax return acknowledgment receipt or certificate online. If the e-Tin number is not registered, registration must first be done by submitting the e-Tin copy to any branch of MTB.

2. Customers must upload the original tax return acknowledgment receipt or certificate. False information may lead to legal action as per the current law of Bangladesh.

3. For multiple accounts, submitting one acknowledgment receipt is sufficient.

4. Uploaded tax return information will apply only to the displayed account(s).

5. File size can be up to 2 MB.

6. Accepted formats: PNG, JPEG, JPG, PDF.
                    ''',
                    style: textBody.copyWith(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    taxReturnSubmitRequest(otpValue, refCode);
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

  Future<void> taxReturnSubmitRequest(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    final response = await ref.read(taxReturnSubmitProvider(
            TaxReturnAddRequestData(
                taxYear: widget.taxSubmitInfo.assesmentYear,
                documentType: widget.taxSubmitInfo.documentType,
                tin: widget.taxSubmitInfo.tin,
                taxCircle: widget.taxSubmitInfo.circle,
                taxZone: widget.taxSubmitInfo.zone,
                receiptNo: _receiptController.text,
                submissionDate: dateController.text,
                frontPage: ref.read(base64FrontDataProvider),
                frontContentType: frontContentTypeStr,
                backPage: ref.read(base64BackDataProvider),
                backContentType: backContentTypeStr,
                oTPServiceVerification: OTPServiceVerification(
                    oTPGenerationReferenceCode: refCode,
                    purpose: await 'Tax_Return'.encrypted(),
                    userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);

    if (response.taxReturnSummaryData != null) {
      showCustomSnackBar(
          context, await response.globalResponse.executionMessage!.decrypted());
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }
}
