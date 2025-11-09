import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class BinimoyRegisterDeviceScreen extends ConsumerStatefulWidget {
  // Vid, Mobile, Type
  Tuple3<String, String, String> services;
  BinimoyRegisterDeviceScreen({super.key, required this.services});

  @override
  ConsumerState<BinimoyRegisterDeviceScreen> createState() =>
      _BinimoyRegisterDeviceScreenState();
}

class _BinimoyRegisterDeviceScreenState
    extends ConsumerState<BinimoyRegisterDeviceScreen>
    with BinimoyRegistrationCallBack {
  late OverlayEntry loader;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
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
        body: Column(
          children: [
            extendedAppbar(context, "Binimoy Register Device", false),
            Expanded(
              child: Column(
                children: [
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        "assets/binimoy/binimoy_header.jpeg",
                        width: MediaQuery.of(context).size.width / 2,
                      ),
                    ),
                  ),
                  Text(
                    "Register this device for your Binimoy Account",
                    style: textSmall.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Row(
                    children: [
                      const Spacer(),
                      Expanded(
                        flex: 5,
                        child: MiniButton(
                          text: "Register",
                          onPressed: () async {
                            determinePosition().then((value) {
                              String latitude =
                                  value.latitude.toStringAsFixed(6);
                              String longitude =
                                  value.longitude.toStringAsFixed(6);
                              getBinimoyWebSDKResource(
                                  context,
                                  loader,
                                  ref,
                                  widget.services.item1,
                                  widget.services.item2,
                                  latitude,
                                  longitude,
                                  "",
                                  "",
                                  widget.services.item3,
                                  this);
                            }).catchError((error) {
                              showDialog(
                                  context: context,
                                  builder: (context) => Padding(
                                        padding:
                                            MediaQuery.of(context).viewInsets,
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              decoration:
                                                  CustomStyle.of(context)
                                                      .getCBoxdecortion(),
                                              padding:
                                                  const EdgeInsets.all(8.0),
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
                                                          text: S
                                                              .of(context)
                                                              .close,
                                                          onPressed: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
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
                          },
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void setRegistrationValue(String value, String senderVid, bool isSuccess) {
    if (isSuccess) {
      doRegistration(value, senderVid);
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }

  Future<void> doRegistration(String value, String senderVid) async {
    DeviceRegistrationResp response = await ref.read(
        binimoyDeviceRegistrationProvider(Tuple2(value.toString(), senderVid))
            .future);
    if (response.isValid!) {
      String msg = await (response.executionMessage ?? "").decrypted();
      showCustomSnackBar(context, msg);
      Navigator.of(context).pop();
    } else {
      showCustomSnackBar(context, response.executionMessage!);
    }
  }
}
