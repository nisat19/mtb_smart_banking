/*
 * Created on Sun Nov 21 2024
 *
 * Author Name : Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/own_account_card_selection_widget.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class ChequebookHistoryView extends ConsumerStatefulWidget {
  const ChequebookHistoryView({super.key});

  @override
  ConsumerState<ChequebookHistoryView> createState() =>
      _ChequebookHistoryView();
}

class _ChequebookHistoryView extends ConsumerState<ChequebookHistoryView>
    implements
        AccountCardSelectionCallback /*,
        AccountCardChequeSelectionCallback*/
{
  late OverlayEntry loader;
  String appSignature = "";
  String selectedAccCardNo = '';
  String selectedAccCardChequebookNo = '';
  final selectedAccountCardForChequebook = StateProvider((ref) => '');
  final selectedAccountCardChequebook = StateProvider((ref) => '');
  final selectedAccountCardNumber = StateProvider((ref) => '');

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();
    appSignature = signature;
  }

  // Selected radio index
  int? selectedRadioIndex;

  @override
  Widget build(BuildContext context) {
    final accountCardNo =
        ref.watch(selectedAccountCardNumber); //change the provider
    final chequeListData = ref.watch(accountChequeListProvider(accountCardNo));

    //  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: Colors.white, // Transparent status bar
    //   statusBarIconBrightness:
    //       Theme.of(context).extension<CustomThemes>()?.themeMode ?? Brightness.light, // Light icons for dark background
    // ));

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
            extendedAppbar(context, S.of(context).cheque_book_history, false),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      OwnAccountCardSelectionWidget(
                        serviceType: 'CHEQUEBOOK',
                        callback: this,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(0.0),
                        child: chequeListData.when(
                          data: (data) {
                            if (data.globalResponse!.isValid! &&
                                data.data != null &&
                                data.data!.isNotEmpty) {
                              return Column(
                                children: [
                                  //widgetTitle('Cheque List'),
                                  ListView.builder(
                                    padding: EdgeInsets.zero,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: data.data!.length,
                                    itemBuilder: (context, index) {
                                      ChequeBookSummaryResponseData item =
                                          data.data![index];
                                      return InkWell(
                                        onTap: () {
                                          selectedAccCardChequebookNo =
                                              item.chequeBookNo!;
                                          Navigator.of(context).pushNamed(
                                              '/ChequebookLeafDetails',
                                              arguments: Tuple2(
                                                  selectedAccCardNo,
                                                  selectedAccCardChequebookNo));
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            decoration: CustomStyle.of(context)
                                                .getCBoxdecortion(),
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 12.0),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      'Leaf from: ${'${item.chequeLeaveStart!}-${item.chequeLeaveEnd!}'}',
                                                      style: textBody.copyWith(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: minHeight),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        children: [
                                                          buildInfoRow(
                                                              context,
                                                              'Issue Date',
                                                              item.issueDate!,
                                                              Theme.of(context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Colors.black),
                                                          buildInfoRow(
                                                              context,
                                                              'Leaves',
                                                              item.noOfLeaf!,
                                                              Theme.of(context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Colors.black),
                                                          buildInfoRow(
                                                            context,
                                                            'Status',
                                                            item.chequeStatus!,
                                                            item.chequeStatus!
                                                                        .toLowerCase() ==
                                                                    'active'
                                                                ? Theme.of(context)
                                                                        .extension<
                                                                            CustomThemes>()
                                                                        ?.primaryAltarColor ??
                                                                    Theme.of(
                                                                            context)
                                                                        .colorScheme
                                                                        .primary
                                                                : Colors.red,
                                                          ),
                                                          buildInfoRow(
                                                              context,
                                                              'Branch',
                                                              item.issueBranch!,
                                                              Theme.of(context)
                                                                      .extension<
                                                                          CustomThemes>()
                                                                      ?.textPrimary ??
                                                                  Colors.black),
                                                        ],
                                                      ),
                                                    ),
                                                    Icon(
                                                      Icons.arrow_forward_ios,
                                                      color:
                                                          Colors.grey.shade600,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              );
                            } else {
                              return noDataFoundWidget(
                                context,
                                'No data found',
                              );
                            }
                          },
                          error: (Object error, StackTrace stackTrace) {
                            return Center(
                                child: Text(S.of(context).failed_load_info));
                            // return noDataFoundWidget(context,

                            //   ref.read(selectedAccountCardNumber).isEmpty
                            //       ? ''
                            //       : 'Failed to load cheque list',
                            // );
                          },
                          loading: () {
                            return Center(
                                child: Lottie.asset(
                                    "assets/json/ic_mtb_loader.json",
                                    height: 150.0));
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Action when next arrow is clicked
  void _onNextPressed(Map<String, dynamic> account) {
    // Display details or navigate to another screen
    print('Next arrow clicked for account: ${account['accountNo']}');
    // Example: Navigate to another page (if required)
    // Navigator.push(context, MaterialPageRoute(builder: (context) => AnotherScreen(account: account)));
  }

//Get Chequebooks List
  Future<void> getAccountCardChebook(context, String accountCardNo) async {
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
    final chequeResponse =
        await ref.read(accountChequeListProvider(accountCardNo).future);
    AppHelper.hideLoader(loader);
    if (chequeResponse.globalResponse!.isValid! &&
        chequeResponse.data != null) {
    } else {
      showCustomSnackBar(context,
          await chequeResponse.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }

  // @override
  // void onAccountCardChequeSelection(String accountCardChequeNo) {
  //   print('nadia accountCardChequeNo is: $accountCardChequeNo');
  //   setState(() {
  //     selectedAccCardChequebookNo = accountCardChequeNo;
  //   });
  //   ref.read(selectedAccountCardChequebook.notifier).state =
  //       selectedAccCardChequebookNo;
  //   //getAccountCardChebookLeafList(context);
  // }

  @override
  void onAccountCardSelection(
      // accountCardNo eta use hobe
      String accountCardNo,
      String accountCard,
      String? cardAccountNum) {
    selectedAccCardNo = accountCardNo;
    if (accountCard.toLowerCase() == 'account') {
      ref.read(selectedAccountCardNumber.notifier).state = accountCardNo;
      ref.read(selectedAccountCardForChequebook.notifier).state = accountCardNo;
    } else {
      ref.read(selectedAccountCardNumber.notifier).state = cardAccountNum ?? '';
      ref.read(selectedAccountCardForChequebook.notifier).state =
          cardAccountNum ?? '';
    }
  }
}

Widget buildInfoRow(BuildContext context, String label, String value,
    [Color? valueColor]) {
  // BuildContext context;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      crossAxisAlignment:
          CrossAxisAlignment.start, // Aligns the text at the top
      children: [
        Expanded(
          flex: 1,
          child: Text(label,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary)),
        ),
        const SizedBox(width: 8), // Add spacing between label and value
        Expanded(
          flex: 2, // Adjust flex to control space distribution
          child: Text(
            value,
            style: textBodyBold.copyWith(
              color: valueColor ?? Colors.black,
            ),
            maxLines: 2, // Limit text to 2 lines
            overflow:
                TextOverflow.ellipsis, // Adds "..." if text exceeds 2 lines
          ),
        ),
      ],
    ),
  );
}

// }
