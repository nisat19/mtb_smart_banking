/*
 * Created on Tue Dec 24 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_final.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/airport_service/viewmodels/AirportServiceViewModel.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class AirportServiceUploadTicketScreen extends ConsumerStatefulWidget {
  AirportServiceType airportServiceType;
  AirportServiceRequestFinalData airportServiceRequestFinalData;

  AirportServiceUploadTicketScreen(
      {super.key,
      required this.airportServiceType,
      required this.airportServiceRequestFinalData});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AirportServiceUploadTicketScreenState();
}

class _AirportServiceUploadTicketScreenState
    extends ConsumerState<AirportServiceUploadTicketScreen>
    with WidgetsBindingObserver
    implements OTPInputWidgetCallback {
  final base64ProfileImageProvider = StateProvider<String>((ref) {
    return '';
  });
  final _formKey = GlobalKey<FormState>();

  String appSignature = '';
  String messageFromNative = '';
  var userOtpRefCode = '';
  late OverlayEntry loader;

  @override
  void initState() {
    super.initState();
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addObserver(this);
    loader = AppHelper.overlayLoader(context);
    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive) {
    } else if (state == AppLifecycleState.resumed) {}
  }

  @override
  Widget build(BuildContext context) {
    final base64ProfileImage = ref.watch(base64ProfileImageProvider);
    final double screenHeight = MediaQuery.of(context).size.width - 50;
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
                context,
                'Airport ${widget.airportServiceType == AirportServiceType.airportPicknDrop ? 'Pick & Drop' : 'Meet & Greet'} Details',
                true),
            Expanded(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    detailsRow(
                                        'Selected Card',
                                        widget.airportServiceRequestFinalData
                                                .cardNo
                                                ?.maskingCard() ??
                                            ''),
                                    detailsRow(
                                        widget.airportServiceRequestFinalData
                                                    .serviceType ==
                                                'A'
                                            ? 'Date of Arrival'
                                            : 'Date of Departure',
                                        widget.airportServiceRequestFinalData
                                                .arrivalOrDeparatureDate ??
                                            ''),
                                    detailsRow(
                                        'Reporting Time',
                                        widget.airportServiceRequestFinalData
                                                .reportingTime ??
                                            ''),
                                    detailsRow(
                                        'Flight Number',
                                        widget.airportServiceRequestFinalData
                                                .flightNo ??
                                            ''),
                                    detailsRow(
                                        'Airlines',
                                        widget.airportServiceRequestFinalData
                                                .airline ??
                                            '',
                                        isLast: true),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 0.0, vertical: 16.0),
                                child:
                                    widgetTitleBold(context, 'Upload Ticket'),
                              ),
                              Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: InkWell(
                                  onTap: () async {
                                    showAlertDialog(context, true, true);
                                  },
                                  child: base64ProfileImage.isNotEmpty
                                      ? Image.memory(
                                          base64Decode(base64ProfileImage),
                                          // width: SizeConfig.screenWidth - 100,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error,
                                                  stackTrace) =>
                                              AppHelper.getDefaultPlaceHolder(
                                                  context,
                                                  S
                                                      .of(context)
                                                      .profile_photo_desc),
                                        )
                                      : SizedBox(
                                          height: screenHeight / 2,
                                          child: Center(
                                            child: FaIcon(
                                              FontAwesomeIcons.ticket,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              size: 50,
                                            ),
                                          ),
                                        ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    CustomButton(
                      onPressed: () {
                        if (base64ProfileImage.isEmpty) {
                          showCustomSnackBar(
                              context, 'Please upload ticket image',
                              isError: true);
                          return;
                        } else {
                          generateOtp();
                        }
                      },
                      text: S.of(context).submit,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.primaryAltarColor ??
                          Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column detailsRow(String rowTitle, String rowValue, {bool isLast = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(rowTitle, style: textSmall),
        Text(rowValue,
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary)),
        Visibility(
            visible: !isLast,
            child: CustomDivider(
              dividerColor: Colors.grey.shade300,
              horizontalPadding: 0,
              verticalPadding: 8,
            )),
      ],
    );
  }

  showAlertDialog(BuildContext context, bool isFront, bool updateNid) =>
      showDialog(
          context: context,
          builder: (BuildContext context) =>
              AlertDialog(title: Text(S.of(context).select_option), actions: [
                TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white),
                    onPressed: () async {
                      Navigator.of(context).pop();

                      File? file = await pickImage(ImageSource.gallery);
                      await setImageFile(file, context);
                    },
                    child: Text(
                      S.of(context).use_gallery,
                      style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                      ),
                    )),
                TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white),
                    onPressed: () async {
                      Navigator.of(context).pop();

                      File? file = await pickImage(ImageSource.camera);
                      await setImageFile(file, context);
                    },
                    child: Text(
                      S.of(context).use_camera,
                      style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                      ),
                    ))
              ]));

  Future<void> setImageFile(File? file, BuildContext context) async {
    if (file != null && file.path.isNotEmpty) {
      String path = await AppHelper.of(context).getResizedImage(file.path);
      File phisicalFile = File(path);

      if (phisicalFile.existsSync()) {
        Uint8List? listData =
            await AppHelper.compressFile(phisicalFile.readAsBytesSync());
        if (listData != null) {
          ref.read(base64ProfileImageProvider.notifier).state =
              base64Encode(listData);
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
      log('Failed to pick image: $e');
    }
    return null;
  }

  Future<Uint8List?> compressFile(Uint8List fileBytes) {
    // Implement compression logic here, keeping memory usage in check
    return AppHelper.compressFile(fileBytes);
  }

  // Generate Request
  Future<void> generateOtp() async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (ref.read(base64ProfileImageProvider).isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Please upload ticket image',
            isWarning: true);
      }
      return;
    } else {
      widget.airportServiceRequestFinalData.scannedTicket =
          ref.read(base64ProfileImageProvider);
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose: await (widget.airportServiceType ==
                    AirportServiceType.airportPicknDrop
                ? OTPPurposeTypeIdConstants.airportPicknDropPurpose
                : OTPPurposeTypeIdConstants.airportMeetnGreetPurpose)
            .encrypted(),
        oTPType: await AppHelper.getEncypted('1'),
        oTPId: await (widget.airportServiceType ==
                    AirportServiceType.airportPicknDrop
                ? OTPPurposeTypeIdConstants.airportPicknDropId
                : OTPPurposeTypeIdConstants.airportMeetnGreetId)
            .toString()
            .encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
        preTxn: null);
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Airport Service Type',
              value: widget.airportServiceType ==
                      AirportServiceType.airportPicknDrop
                  ? 'Pick & Drop'
                  : 'Meet & Greet'),
          NameValuePairModel(
              name: 'Card No',
              value:
                  widget.airportServiceRequestFinalData.cardNo?.maskingCard() ??
                      ''),
          NameValuePairModel(
              name: widget.airportServiceRequestFinalData.serviceType == 'A'
                  ? 'Date of Arrival'
                  : 'Date of Departure',
              value: widget
                      .airportServiceRequestFinalData.arrivalOrDeparatureDate ??
                  ''),
          NameValuePairModel(
              name: 'Reporting Time',
              value: widget.airportServiceRequestFinalData.reportingTime ?? ''),
          NameValuePairModel(
              name: 'Flight Number',
              value: widget.airportServiceRequestFinalData.flightNo ?? ''),
          NameValuePairModel(
              name: 'Airlines',
              value: widget.airportServiceRequestFinalData.airline ?? '')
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
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
    //Format Requested Data
    final finalRequestData = AirportServiceRequestFinalData(
        cardNo: await widget.airportServiceRequestFinalData.cardNo?.encrypted(),
        arrivalOrDeparatureDate:
            widget.airportServiceRequestFinalData.arrivalOrDeparatureDate,
        reportingTime: widget.airportServiceRequestFinalData.reportingTime,
        flightNo: widget.airportServiceRequestFinalData.flightNo,
        airline: widget.airportServiceRequestFinalData.airline,
        scannedTicket: ref.read(base64ProfileImageProvider),
        pickupAddress: widget.airportServiceRequestFinalData.pickupAddress,
        pickupTime: widget.airportServiceRequestFinalData.pickupTime,
        arrivalOrDeparatureTime:
            widget.airportServiceRequestFinalData.arrivalOrDeparatureTime,
        country: widget.airportServiceRequestFinalData.country,
        departureDate: widget.airportServiceRequestFinalData.departureDate,
        flightDate: widget.airportServiceRequestFinalData.flightDate,
        flightTime: widget.airportServiceRequestFinalData.flightTime,
        idStr: widget.airportServiceRequestFinalData.idStr,
        serviceType: widget.airportServiceRequestFinalData.serviceType,
        status: widget.airportServiceRequestFinalData.status,
        statusId: widget.airportServiceRequestFinalData.statusId,
        reportingDate: widget.airportServiceRequestFinalData.reportingDate,
        totalLuggage: widget.airportServiceRequestFinalData.totalLuggage,
        totalPerson: widget.airportServiceRequestFinalData.totalPerson,
        vehicleType: widget.airportServiceRequestFinalData.vehicleType,
        contentType: 'JPEG',
        otpServiceVerification: OTPServiceVerification(
            oTPGenerationReferenceCode: refCode,
            userOTPValue: await value.encrypted(),
            purpose: await (widget.airportServiceType ==
                        AirportServiceType.airportPicknDrop
                    ? OTPPurposeTypeIdConstants.airportPicknDropPurpose
                    : OTPPurposeTypeIdConstants.airportMeetnGreetPurpose)
                .encrypted()));

    //Final Request Begin
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    try {
      if (context.mounted) {
        loader = AppHelper.overlayLoader(context);
        AppHelper.showLoader(context, loader);
      }

      final finalRequestResponse = await ref.read(
          airportServiceFinalRequestProvider(
                  Tuple2(finalRequestData, widget.airportServiceType))
              .future);
      if (finalRequestResponse.globalResponse!.isValid!) {
        final data = SuccessFailedDom(
            isSuccess: true,
            title:
                widget.airportServiceType == AirportServiceType.airportPicknDrop
                    ? 'Pick & Drop'
                    : 'Meet & Greet',
            message:
                'Your ${widget.airportServiceType == AirportServiceType.airportPicknDrop ? 'Pick & Drop' : 'Meet & Greet'} Request Placed Successfully',
            buttonType: ButtonType.home);
        Navigator.of(context)
            .pushNamed('/CommonSuccessFailedScreen', arguments: data);
      } else {
        AppHelper.handleExecutionFailed(
            context, finalRequestResponse.globalResponse);
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }

    AppHelper.hideLoader(loader);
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
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }
}
