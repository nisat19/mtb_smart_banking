/*
 * Created on Sun Nov 03 2024
 *
 * Author Name : Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cheque_services/commons/cheque_book_commons.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/ChequeBookConfirmationDialog.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';

String userOtpRefCode = '';

class ChequebookRequestView extends ConsumerStatefulWidget {
  const ChequebookRequestView({super.key});

  @override
  ConsumerState<ChequebookRequestView> createState() =>
      _ChequebookRequestView();
}

class _ChequebookRequestView extends ConsumerState<ChequebookRequestView>
    implements
        ChequebookAccountSelectionCallbacks,
        IntValueSelectionBottomSheetCallback,
        MtbBrancheSelectionCallbacks,
        ChequebookConfirmationCallback {
  String appSignature = "";
  late OverlayEntry loader;
  List<Accounts> accountList = [];
  List<int> chequeLeafCountList = [];
  String selectedAccount = '';
  int selectedLeaves = 0;
  String selectedBranch = '';
  String selectedBranchCode = '';

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initializeData();
    });

    if (Platform.isAndroid) {
      getSignature();
    }

    fetchAccountLeafListData();
  }

  Future<void> fetchAccountLeafListData() async {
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
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;
    return GestureDetector(
      onTap: () {
        AppHelper.hideKeyboard(context);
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
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween, // Adjust as needed
            crossAxisAlignment: CrossAxisAlignment.start, // Adjust as needed
            mainAxisSize: MainAxisSize.min, // Adjust as needed
            children: [
              extendedAppbar(context, S.of(context).cheque_book_request, false),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ChequebookAccountSelectionWidget(
                          chequebookAccountSelectionCallbacks: this,
                          accountList: accountList,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Wrap(
                            children: [
                              IntValueSelectionBottomSheet(
                                  title: 'Cheque Book Leaf',
                                  valueList: chequeLeafCountList,
                                  callback: this),
                              SizedBox(
                                height: minHeight * 2,
                              ),
                            ],
                          ),
                        ),
                        MtbBranchSelectionWidget(
                            mtbBrancheSelectionCallbacks: this),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onPressed: selectedBranch.isNotEmpty &&
                              selectedAccount.isNotEmpty
                          ? () async {
                              AppHelper.unfocus();
                              AppHelper.of(context)
                                  .showChequeConfirmationDialog(
                                      this,
                                      selectedAccount,
                                      selectedBranch,
                                      selectedLeaves,
                                      DateFormat('dd MMM, yyyy kk:mm', "en_US")
                                          .format(DateTime.now()));
                            }
                          : null,
                      text: S.of(context).place_request,
                      isDefault: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onChequebookAccountSelection(Accounts data, String accountNo) {
    setState(() {
      selectedAccount = accountNo;
    });
  }

  @override
  void onValueSelected(String value, int intValue) {
    selectedLeaves = intValue;
  }

  @override
  void onMtbBranchSelected(BranchResponseData data, int intPosition) {
    setState(() {
      selectedBranch = data.branchName!;
      selectedBranchCode = data.branchCode!;
    });
  }

  Future<void> doChequebookRequest() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    try {
      if (connectionStatus) {
        Navigator.of(context).pop();
        AppHelper.showLoader(context, loader);

        Data reqData = Data(
          accountNo: await selectedAccount.encrypted(),
          branchCode: await selectedBranchCode.encrypted(),
          noOfLeaf: selectedLeaves,
          privilege: '',
        );
        final response =
            await ref.read(chequeBookRequestProvider(reqData).future);
        AppHelper.hideLoader(loader);

        if (response!.globalResponse!.isValid!) {
          final data = SuccessFailedDom(
              isSuccess: true,
              title: 'Cheque Book Request is Placed',
              message: 'Your cheque book request has been placed successfully',
              buttonType: ButtonType.home);
          Navigator.of(context)
              .pushNamed('/CommonSuccessFailedScreen', arguments: data);
        } else {
          if (context.mounted) {
            AppHelper.showSnackbar(context,
                await response.globalResponse!.executionMessage!.decrypted());
          }
        }
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  @override
  void chequeRequestCancelPressed() {
    // TODO: implement chequeRequestCancelPressed
  }

  @override
  void chequeRequestConfirmPressed() {
    // TODO: implement chequeRequestConfirmPressed
    doChequebookRequest();
  }

  void initializeData() {
    ref.read(selectedValueStr.notifier).state = "";
    ref.read(selectedIntValuePosition.notifier).state = -1;
    ref.read(selectedAccountNumberText.notifier).state = "";
    ref.read(selectedAccountNumPositionInt.notifier).state = -1;
  }
}
