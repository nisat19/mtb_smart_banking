import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/tax_return/view_model/tax_return_submit_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class ChooseAssesmentYearWidget extends ConsumerStatefulWidget {
  AssesmentYearSelectionCallbacks callbacks;

  ChooseAssesmentYearWidget({
    super.key,
    required this.callbacks,
  });

  @override
  ConsumerState<ChooseAssesmentYearWidget> createState() =>
      _ChooseAssesmentYearWidget();
}

mixin AssesmentYearSelectionCallbacks {
  void onAssessmentYearSelection(
      String year, List<String> documentTypeList, String tin) {}
}

class _ChooseAssesmentYearWidget
    extends ConsumerState<ChooseAssesmentYearWidget> {
  final selectedDocumentTypePosition = StateProvider((ref) => -1);
  final selectedCardText = StateProvider<String>((ref) => '');
  String selectedYear = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String cardSelectionText = ref.watch(selectedCardText);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          children: [
            InkWell(
              onTap: () => {getTaxReturnInfoDetails(context)},
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: cardSelectionText.isEmpty
                        ? Text(
                            S.of(context).assessment_year,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        S.of(context).assessment_year,
                                        style: textBodyBold,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    cardSelectionText,
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ),
                                ],
                              ),
                              // if (selectedYear.isNotEmpty)
                              //   const Divider(
                              //     color: Colors.grey,
                              //   ),
                            ],
                          ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> getTaxReturnInfoDetails(context) async {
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
    final taxInfoResponse = await ref.read(taxInfoDetailsProvider.future);
    AppHelper.hideLoader(loader);

    if (taxInfoResponse.globalResponse.isValid! &&
        taxInfoResponse.taxInfoData != null) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize));
            return ClipRRect(
              child: Column(
                children: [
                  const BottomSheetTitle(titleString: 'Assessment Year'),
                  Expanded(
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: taxInfoResponse
                            .taxInfoData!.assessmentYearsList!.length,
                        itemBuilder: (BuildContext context, int index) {
                          String singleData = taxInfoResponse
                              .taxInfoData!.assessmentYearsList![index];
                          return ListTile(
                            trailing: Radio(
                                value: index,
                                groupValue:
                                    ref.watch(selectedDocumentTypePosition),
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData,
                              style: textTitleGray14Bold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            ),
                            onTap: () async {
                              ref
                                  .read(selectedDocumentTypePosition.notifier)
                                  .state = index;
                              ref.read(selectedCardText.notifier).state =
                                  singleData;
                              selectedYear = singleData;
                              widget.callbacks.onAssessmentYearSelection(
                                  singleData,
                                  taxInfoResponse
                                      .taxInfoData!.documentTypeList!,
                                  taxInfoResponse.taxInfoData!.tin!);
                              Navigator.pop(context);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, taxInfoResponse.globalResponse);
    }
  }
}
