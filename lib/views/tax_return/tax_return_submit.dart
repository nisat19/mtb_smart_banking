/*
 * Created on Wed Dec 22 2024
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_info_response.dart';
import 'package:mtb_smart_banking/views/tax_return/tax_return_commons.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class TaxReturnSubmit extends ConsumerStatefulWidget {
  const TaxReturnSubmit({super.key});

  @override
  ConsumerState<TaxReturnSubmit> createState() => _TaxReturnSubmit();
}

class _TaxReturnSubmit extends ConsumerState<TaxReturnSubmit>
    implements AssesmentYearSelectionCallbacks {
  bool _enableSubmit = false;
  final showDocumentWidget = StateProvider((ref) => false);
  final documentType = StateProvider((ref) => '');
  TextEditingController tinController = TextEditingController();
  TextEditingController circleController = TextEditingController();
  TextEditingController zoneController = TextEditingController();
  late OverlayEntry loader;
  List<String> taxDocumentTypeList = [];
  late String tinStr;
  late String assesmentYear;
  final selectedDocumentTypePosition = StateProvider<int>((ref) {
    return -1;
  });

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  void dispose() {
    tinController.dispose();
    circleController.dispose();
    zoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final documentTypeLbl = ref.watch(documentType);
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
            extendedAppbar(context, 'Tax Return Submit', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(8.0),
                      child: Form(
                        onChanged: () => setState(() => _enableSubmit =
                            tinController.text.isNotEmpty &&
                                circleController.text.isNotEmpty &&
                                zoneController.text.isNotEmpty),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ChooseAssesmentYearWidget(
                              callbacks: this,
                            ),
                            // OwnAccountCardSelectionWidget(
                            //     serviceType: 'CHEQUEBOOK', callback: this),
                            // AccountChequeBookSelectionWidget(callback: this),
                            SizedBox(height: minHeight),
                            Visibility(
                              visible: ref.watch(showDocumentWidget),
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    widgetTitle(context,
                                        S.of(context).select_document_type),
                                    InkWell(
                                      onTap: () =>
                                          {showDocumentTypeBottomSheet()},
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8.0),
                                                child: Text(
                                                  documentTypeLbl.isEmpty
                                                      ? S
                                                          .of(context)
                                                          .select_document_type
                                                      : documentTypeLbl,
                                                  style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                ),
                                              ),
                                            ),
                                            const TrailingDownArrorWidget()
                                          ],
                                        ),
                                      ),
                                    ),

                                    Padding(
                                      //padding: const EdgeInsets.all(8.0),
                                      padding: const EdgeInsets.only(
                                          top: 16, bottom: 8),
                                      child: Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: FormFieldStyle(
                                          controller: tinController,
                                          label: S.of(context).tin_number,
                                          textInputType: TextInputType.number,
                                          hint: "",
                                          readOnly: true,
                                          onTap: () {
                                            //_executeCalender();
                                          },
                                          validator: (input) => input!.isEmpty
                                              ? S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty
                                              : null,
                                          onChanged: (value) =>
                                              tinController.text = value,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      //padding: const EdgeInsets.all(8.0),
                                      padding: const EdgeInsets.only(
                                          top: 8, bottom: 8),
                                      child: Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: FormFieldStyle(
                                          controller: circleController,
                                          label: S.of(context).circle,
                                          textInputType: TextInputType.text,
                                          hint: "",
                                          readOnly: false,
                                          onTap: () {
                                            //_executeCalender();
                                          },
                                          validator: (input) => input!.isEmpty
                                              ? S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty
                                              : null,
                                          onChanged: (value) =>
                                              circleController.text = value,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      //padding: const EdgeInsets.all(8.0),
                                      padding: const EdgeInsets.only(
                                          top: 8, bottom: 8),
                                      child: Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: FormFieldStyle(
                                          controller: zoneController,
                                          label: S.of(context).zone,
                                          textInputType: TextInputType.text,
                                          hint: "",
                                          readOnly: false,
                                          onTap: () {
                                            //_executeCalender();
                                          },
                                          validator: (input) => input!.isEmpty
                                              ? S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty
                                              : null,
                                          onChanged: (value) =>
                                              zoneController.text = value,
                                        ),
                                      ),
                                    ),

                                    //widgetTitle('Receiver Name'),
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
                            if (documentTypeLbl.isEmpty) {
                              showCustomSnackBar(
                                  context, S.of(context).select_document_type,
                                  isError: true);
                              return;
                            }

                            TaxSubmitInfo taxSubmitInfo = TaxSubmitInfo(
                                assesmentYear: assesmentYear,
                                documentType: ref.read(documentType),
                                tin: tinController.text,
                                circle: circleController.text,
                                zone: zoneController.text);

                            Navigator.of(context).pushNamed(
                              '/TaxReturnSubmitDetails',
                              arguments: taxSubmitInfo,
                            );
                           
                          }
                        : null,
                    text: S.of(context).next,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onAssessmentYearSelection(
      String year, List<String> documentTypeList, String tin) {
    ref.read(showDocumentWidget.notifier).state = true;
    assesmentYear = year;
    taxDocumentTypeList = documentTypeList;
    tinStr = tin;
    tinController.text = tinStr;
  }

  // Cheque Leaf Selection Bottom Sheet
  void showDocumentTypeBottomSheet() {
    final selectedRadio = ref.read(selectedDocumentTypePosition);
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
                const BottomSheetTitle(titleString: 'Select Document Type'),
                Flexible(
                  fit: FlexFit.loose,
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: taxDocumentTypeList.length,
                      itemBuilder: (BuildContext context, int index) {
                        String singleCheque = taxDocumentTypeList[index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          title: Text(
                            singleCheque,
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            ref
                                .read(selectedDocumentTypePosition.notifier)
                                .state = index;
                            ref.read(documentType.notifier).state =
                                singleCheque;
                          },
                        );
                      }),
                ),
              ],
            ),
          );
        });
  }

  /* Future<void> fetchAccountLeafListData() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    ChequeLeafResponse data =
        await ref.watch(accountChequeLeafDetailsProvider.future);
    AppHelper.hideLoader(loader);
    if (data.globalResponse!.isValid! && data.data != null) {
      setState(() {
        accountList = data.data!.accounts!;
        chequeLeafCountList = data.data!.chequeLeaf!;
      });
    } else {
      //showCustomSnackBar(context, S.of(context).failed_process, isError: true);
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  } */
}
