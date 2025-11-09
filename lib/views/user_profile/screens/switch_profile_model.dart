import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/source_card_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';
import 'package:mtb_smart_banking/views/user_profile/screens/success_swith_pofile_dialog.dart';
import 'package:mtb_smart_banking/views/user_profile/viewmodels/user_profile_viewmodel.dart';
import 'package:tuple/tuple.dart';

final selectedCard = StateProvider<SourceCardData>((ref) => SourceCardData());
final selectedCardPosition = StateProvider<int>((ref) => -1);
final verificationCode = StateProvider<String>((ref) => '');

final ownTransferBtnEnableState = StateProvider((ref) => false);

class SwitchProfileMode extends ConsumerStatefulWidget {
  bool userEnable;
  SwitchProfileMode({super.key, required this.userEnable});

  @override
  ConsumerState<SwitchProfileMode> createState() => _SwitchProfileModeState();
}

class _SwitchProfileModeState extends ConsumerState<SwitchProfileMode>
    with WidgetsBindingObserver {
  late OverlayEntry loader;

  @override
  void initState() {
    super.initState();
    // Add the observer to the widget's lifecycle
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loader = AppHelper.overlayLoader(context);
    });
  }

  void initializeData() {
    ref.read(selectedCardPosition.notifier).state = -1;
    ref.read(selectedCard.notifier).state = SourceCardData();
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
    final selectedCardInfo = ref.watch(selectedCard);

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
              extendedAppbar(context, S.of(context).switch_profile, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.backgroundColor ??
                              Colors.white,
                          padding: const EdgeInsets.all(8.0),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Card(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.backgroundColor ??
                                    Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Switch Profile to ${!widget.userEnable ? 'Read-Only' : 'Transaction'} Mode",
                                        style: textSemiLarge.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      Divider(
                                        color: Colors.grey.shade600,
                                      ),
                                      SizedBox(
                                        height: minHeight,
                                      ),
                                      Text(
                                        S.of(context).select_card,
                                        style: textBody.copyWith(
                                            fontSize: 14.0,
                                            color: AppColor.gray),
                                      ),
                                      InkWell(
                                        onTap: () => {
                                          _sourceAccountCardBottomSheet(context)
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8.0),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: selectedCardInfo
                                                                .accountNumber !=
                                                            null &&
                                                        selectedCardInfo
                                                            .accountName!
                                                            .isNotEmpty
                                                    ? Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(selectedCardInfo
                                                              .accountName!),
                                                          Text(selectedCardInfo
                                                              .maskedCard!)
                                                        ],
                                                      )
                                                    : const Text(
                                                        'Choose Card',
                                                      ),
                                              ),
                                              const TrailingDownArrorWidget()
                                            ],
                                          ),
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          const CustomDivider(
                                              dividerColor: Colors.grey,
                                              horizontalPadding: 0),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          Text(
                                            "Note",
                                            style: textSemiMediumBold.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Text(
                                            widget.userEnable
                                                ? "- Please use your biometric or user-id & password during log-in"
                                                : "- Use your User ID & Password to login during Read-Only Mode",
                                            style: textBody.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: minHeight / 2,
                              ),
                              if (selectedCardInfo.accountNumber != null &&
                                  selectedCardInfo.accountNumber!.isNotEmpty)
                                Card(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.backgroundColor ??
                                      Colors.white,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).enter_pin,
                                          style: textBody.copyWith(
                                              fontSize: 14.0,
                                              color: AppColor.gray),
                                        ),
                                        SizedBox(
                                          height: minHeight / 2,
                                        ),
                                        // OtpTextField(
                                        //   numberOfFields: 4,
                                        //   fieldWidth: 50,
                                        //   margin: const EdgeInsets.all(4),
                                        //   borderColor: Theme.of(context).colorScheme.primary,
                                        //   autoFocus: true,
                                        //   focusedBorderColor: Theme.of(context).colorScheme.primary,
                                        //   cursorColor: Theme.of(context).colorScheme.primary,
                                        //   //set to true to show as box or false to show as dash
                                        //   showFieldAsBox: true,
                                        //   obscureText: true,
                                        //   //runs when a code is typed in
                                        //   onCodeChanged: (String code) {
                                        //     if (code.isEmpty) {
                                        //       ref
                                        //           .read(verificationCode.notifier)
                                        //           .state = '';
                                        //     }
                                        //   },
                                        //   handleControllers:
                                        //       (List<TextEditingController?>
                                        //           controllers) {
                                        //     if (ref.watch(verificationCode).isEmpty)
                                        //       // ignore: curly_braces_in_flow_control_structures
                                        //       for (int i = 0;
                                        //           i < controllers.length;
                                        //           i++) {
                                        //         if (controllers[i] != null) {
                                        //           controllers[i]!.text = "";
                                        //         }
                                        //       }
                                        //   },
                                        //   //runs when every textfield is filled
                                        //   onSubmit: (String value) {
                                        //     ref
                                        //         .read(verificationCode.notifier)
                                        //         .state = value;
                                        //   },
                                        // ),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 32),
                                          child: TextField(
                                            // style: TextStyle(color: Colors.white),
                                            showCursor: true,
                                            textInputAction:
                                                TextInputAction.done,
                                            textAlign: TextAlign.center,
                                            maxLength: 4,
                                            autofocus: true,
                                            keyboardType: TextInputType
                                                .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                                            // cursorColor: Theme.of(context)
                                            //     .colorScheme
                                            //     .primary,
                                            // style: textBody.copyWith(
                                            //     letterSpacing: 8,
                                            //     color: Theme.of(context)
                                            //             .extension<
                                            //                 CustomThemes>()
                                            //             ?.primaryAltarColor ??
                                            //         Theme.of(context)
                                            //             .colorScheme
                                            //             .primary,
                                            //     fontWeight: FontWeight.bold),

                                            autofillHints: const [
                                              AutofillHints.oneTimeCode
                                            ],
                                            obscureText: true,
                                            decoration: InputDecoration(
                                              hintText: 'Enter 4 digit PIN',
                                              counterStyle: textSmall.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.primaryAltarColor ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                              hintStyle: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.primaryAltarColor ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                              labelStyle: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.primaryAltarColor ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                            onChanged: (String value) {
                                              ref
                                                  .read(
                                                      verificationCode.notifier)
                                                  .state = value;
                                            },
                                          ),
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
                    CustomButton(
                      onPressed: selectedCardInfo.accountNumber != null &&
                              selectedCardInfo.accountNumber!.isNotEmpty &&
                              ref.watch(verificationCode).isNotEmpty
                          ? () async {
                              submitForm();
                            }
                          : null,
                      text: S.of(context).submit,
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

  Future<void> _sourceAccountCardBottomSheet(context) async {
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
    final selectedRadio = ref.read(selectedCardPosition);
    Tuple2<dynamic, String> data;
    data = await ref
        .read(destinationTransferrableCardsProvider("CARD_SUMMARY").future);

    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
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
                const BottomSheetTitle(titleString: 'Select Card'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.item1.length,
                      itemBuilder: (BuildContext context, int index) {
                        SourceCardData singleData = data.item1[index];
                        return ListTile(
                          leading: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppHelper.getOrgIcon(
                                  context, singleData.cardVendor ?? ""),
                              Text(
                                singleData.cardType ?? '',
                                style: textBody.copyWith(
                                    fontSize: 10, color: AppColor.prepardCard),
                              )
                            ],
                          ),
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleData.maskedCard ?? '',
                            style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          subtitle: Text(singleData.accountType ?? '',
                              style: text12Gray),
                          onTap: () async {
                            ref.read(selectedCardPosition.notifier).state =
                                index;
                            ref.read(selectedCard.notifier).state = singleData;
                            ref.read(verificationCode.notifier).state = '';

                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  Future<void> submitForm() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    // Execute command
    AppHelper.showLoader(context, loader);
    SwitchProfileModeRes response = await ref.read(switchProgileProvider(Tuple3(
            ref.read(selectedCard).accountNumber!,
            await ref.read(verificationCode).encrypted(),
            widget.userEnable))
        .future);
    AppHelper.hideLoader(loader);
    GlobalResponse globalResponse;
    if (response.globalResponse!.isValid!) {
      globalResponse = GlobalResponse(
          isValid: response.globalResponse!.isValid!,
          executionMessage:
              await response.globalResponse!.executionMessage!.decrypted());
    } else {
      globalResponse = GlobalResponse(
          isValid: false,
          executionMessage: "Failed to switch profile. Please try again");
    }

    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: SuccessSwithPofileDialog(globalResponse: globalResponse),
            ));
  }
}
