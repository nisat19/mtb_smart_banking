/*
 * Created on Wed Oct 02 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore_for_file: must_be_immutable

import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

class InwardOutwardChequeDetailsScreen extends ConsumerStatefulWidget {
  late Tuple2<InwardOutwardChequeResponseData, String> chequeData;
  InwardOutwardChequeDetailsScreen({super.key, required this.chequeData});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _InwardOutwardChequeDetailsScreenState();
}

class _InwardOutwardChequeDetailsScreenState
    extends ConsumerState<InwardOutwardChequeDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final chequeData = widget.chequeData.item1;
    final accountCardNumber = widget.chequeData.item2;
    final chequeListData =
        ref.watch(getInwardOutwardChequeDetailsProvider(widget.chequeData));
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
        // backgroundColor: Colors.white,
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(
                context,
                '${chequeData.chequeType == 'IN' ? 'Inward' : 'Outward'} Cheque Details',
                false),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    chequeListData.when(data: (data) {
                      if (data.globalResponse!.isValid! &&
                          data.data != null &&
                          data.data!.chequeFronImage!.isNotEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                                width: 1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.memory(
                                    base64Decode(data.data!.chequeFronImage!),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error,
                                            stackTrace) =>
                                        const Center(
                                          child:
                                              Text('Not a valid cheque image'),
                                        )),
                              ),
                              Positioned(
                                bottom: 8, // Position the button at the bottom
                                right: 8, // Position the button at the right
                                child: FloatingActionButton(
                                  backgroundColor:
                                      Theme.of(context).colorScheme.secondary,
                                  mini: true, // Small button
                                  onPressed: () {
                                    _showFullScreenImage(
                                        context, data.data!.chequeFronImage!);
                                  },
                                  child: const Icon(Icons.zoom_in),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return noDataFoundWidget(
                          context,
                          'No cheque image found for this cheque',
                        );
                      }
                    }, error: (Object error, StackTrace stackTrace) {
                      return noDataFoundWidget(
                        context,
                        'No cheque image found for this cheque',
                      );
                    }, loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    }),
                    SizedBox(
                      height: minHeight,
                    ),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            chequeDetailsRowWidget(context, 'Cheque No',
                                chequeData.chequeNum ?? ''),
                            chequeDetailsRowWidget(context, 'Cheque Amount',
                                chequeData.amount ?? ''),
                            chequeDetailsRowWidget(
                                context, 'Account Number', accountCardNumber),
                            chequeDetailsRowWidget(
                                context, 'Status', chequeData.status ?? ''),
                            chequeDetailsRowWidget(
                                context,
                                chequeData.chequeType == 'IN'
                                    ? 'Presenting Bank'
                                    : 'Issuing Bank',
                                chequeData.chequeType == 'IN'
                                    ? chequeData.presentingBank ?? ''
                                    : chequeData.issuerBank ?? ''),
                            chequeDetailsRowWidget(
                                context,
                                chequeData.chequeType == 'IN'
                                    ? 'Issuing Branch'
                                    : 'Presenting Branch',
                                chequeData.chequeType == 'IN'
                                    ? chequeData.issuingBranch ?? ''
                                    : chequeData.presentingBranch ?? ''),
                            chequeDetailsRowWidget(
                              context,
                              'Transaction Date',
                              chequeData.tranDate ?? '',
                              isDivider: false,
                            )
                          ],
                        ),
                      ),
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
}

Widget chequeDetailsRowWidget(BuildContext context, String title, String value,
    {bool isDivider = true}) {
  return Column(
    children: [
      Row(
        children: [
          Expanded(
              flex: 1,
              child: Text(
                title,
                style: textSmall.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              )),
          Expanded(
              flex: 1,
              child: Text(
                value,
                style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary,
                ),
              )),
        ],
      ),
      if (isDivider)
        Padding(
          padding: EdgeInsets.only(top: minHeight, bottom: minHeight),
          child: CustomDivider(
              dividerColor: Colors.grey.shade300, horizontalPadding: 0.0),
        )
    ],
  );
}

void _showFullScreenImage(BuildContext context, String base64DummyImage) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true, // Allow dialog to be dismissed by tapping outside
    barrierLabel: 'Cheque Image',
    pageBuilder: (context, anim1, anim2) {
      return Align(
        alignment: Alignment.center,
        child: Material(
          color: Colors.transparent, // Make dialog background transparent
          child: Stack(
            children: [
              Transform.rotate(
                angle: pi / 2,
                child: Image.memory(
                  base64Decode(base64DummyImage),
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Text('Not a valid cheque image'),
                  ),
                ),
              ),
              Positioned(
                bottom: 8, // Position the button at the bottom
                right: 8,
                child: IconButton(
                  icon: Icon(Icons.close_rounded,
                      size: 32, color: Theme.of(context).colorScheme.secondary),
                  onPressed: () =>
                      Navigator.of(context).pop(), // Close the dialog
                ),
              ),
            ],
          ),
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(
        opacity: anim1,
        child: child,
      );
    },
  );
}
