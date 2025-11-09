/*
 * Created on Wed Oct 09 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/own_account_card_selection_widget.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class InwardOutwardChequeListScreen extends ConsumerStatefulWidget {
  late ChequeType chequeType;
  InwardOutwardChequeListScreen({super.key, required this.chequeType});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _InwardOutwardChequeListScreenState();
}

enum ChequeType { InWard, OutWard }

class _InwardOutwardChequeListScreenState
    extends ConsumerState<InwardOutwardChequeListScreen>
    implements AccountCardSelectionCallback {
  final selectedAccountCardNumber = StateProvider((ref) => '');
  String selectedAccCardType = '';

  @override
  Widget build(BuildContext context) {
    final selectedAccount = ref.watch(selectedAccountCardNumber);

    final chequeListData = ref.watch(getInwardOutwardChequeListProvider(Tuple2(
        selectedAccount,
        widget.chequeType == ChequeType.InWard ? 'IN' : 'OUT')));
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
        //backgroundColor: Colors.white,
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(
                context,
                widget.chequeType == ChequeType.InWard
                    ? 'Inward Cheques'
                    : "Outward Cheques",
                false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    OwnAccountCardSelectionWidget(
                        serviceType: 'CHEQUEBOOK', callback: this),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: chequeListData.when(data: (data) {
                          if (data.globalResponse!.isValid! &&
                              data.data != null &&
                              data.data!.isNotEmpty) {
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                InwardOutwardChequeResponseData singleCheque =
                                    data.data![index];
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.of(context).pushNamed(
                                            '/InwardOutwardChequeDetailsScreen',
                                            arguments: Tuple2(
                                                singleCheque,
                                                ref.read(
                                                    selectedAccountCardNumber)));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            if (singleCheque.bankImage !=
                                                    null &&
                                                singleCheque
                                                    .bankImage!.isNotEmpty)
                                              AppHelper.of(context)
                                                  .getNetworkImageWithSize(
                                                singleCheque.bankImage ?? '',
                                                height: 48,
                                                width: 48,
                                              ),
                                            SizedBox(
                                              width: minHeight,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Cheque No : ${singleCheque.chequeNum}',
                                                    style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                                  SizedBox(
                                                    height: minHeight / 2,
                                                  ),
                                                  Text(
                                                    'Amount : ${singleCheque.amount}',
                                                    style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                                  SizedBox(
                                                    height: minHeight / 2,
                                                  ),
                                                  Text(
                                                    widget.chequeType ==
                                                            ChequeType.InWard
                                                        ? singleCheque
                                                                .presentingBank ??
                                                            ''
                                                        : singleCheque
                                                                .issuerBank ??
                                                            '',
                                                    style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Icon(FontAwesomeIcons.angleRight,
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.primaryAltarColor ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                              itemCount: data.data!.length,
                            );
                          } else {
                            return noDataFoundWidget(
                              context,
                              ref.read(selectedAccountCardNumber).isEmpty
                                  ? ''
                                  : 'No data found',
                            );
                          }
                        }, error: (Object error, StackTrace stackTrace) {
                          return noDataFoundWidget(
                            context,
                            ref.read(selectedAccountCardNumber).isEmpty
                                ? ''
                                : 'Failed to load cheque list',
                          );
                        }, loading: () {
                          return Center(
                              child: Lottie.asset(
                                  "assets/json/ic_mtb_loader.json",
                                  height: 150.0));
                        }),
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

  @override
  void onAccountCardSelection(
      String accountCardNo, String accountCard, String? cardAccountNum) {
    ref.read(selectedAccountCardNumber.notifier).state = accountCardNo;
    log("->>> ${ref.read(selectedAccountCardNumber)}");
    selectedAccCardType = accountCard;
  }
}
