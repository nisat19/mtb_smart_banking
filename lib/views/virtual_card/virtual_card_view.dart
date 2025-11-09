import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/dropdown_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/view_model/virtual_card_view_model.dart';
import 'package:tuple/tuple.dart';

class VirtualCardView extends ConsumerStatefulWidget {
  const VirtualCardView({super.key});

  @override
  ConsumerState<VirtualCardView> createState() => _VirtualCardViewState();
}

class _VirtualCardViewState extends ConsumerState<VirtualCardView> {
  late OverlayEntry loader;

  CardType? cardType;
  CardProducts? prodType;
  AccountInfoData? accountInfoData;
  String? promotImage;
  List<DropdownMenuItem<CardProducts>> cardProducts = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final virtualCardTypeProvider = ref.watch(getVirtualCardTypeProvider);
    final sourceAccountsProvider =
        ref.watch(mtbSourceAccountsProvider("SOURCE"));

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
            extendedAppbar(context, S.of(context).new_virtual_card, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Select Card Type",
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            SizedBox(
                              height: minHeight / 2,
                            ),
                            Container(
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              child: virtualCardTypeProvider.when(data: (data) {
                                if (data.data != null &&
                                    data.data!.cardType!.isNotEmpty) {
                                  List<DropdownMenuItem<CardType>> items =
                                      data.data!.cardType!.map((e) {
                                    return DropdownMenuItem(
                                      value: e,
                                      child: Text(
                                        e.cardTypeName ?? "",
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    );
                                  }).toList();
                                  items = [
                                    DropdownMenuItem(
                                      value: null,
                                      child: Text(
                                        "Select",
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    ),
                                    ...items
                                  ];
                                  return DropdownSelector(
                                    labelText: S.of(context).card_type,
                                    initValue: S.of(context).select,
                                    selectedIndex: cardType,
                                    items: items,
                                    validator: (input) => input == null
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                    onChanged: (dynamic value) {
                                      CardType cardValue = value;
                                      cardProducts.clear();
                                      List<DropdownMenuItem<CardProducts>>
                                          items =
                                          cardValue.cardProducts!.map((e) {
                                        return DropdownMenuItem(
                                          value: e,
                                          child: Text(
                                            e.productName ?? "",
                                            style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        );
                                      }).toList();
                                      items = [
                                        DropdownMenuItem(
                                          value: null,
                                          child: Text(
                                            "Select",
                                            style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ),
                                        ...items
                                      ];
                                      return setState(() {
                                        cardType = value;
                                        prodType = null;
                                        accountInfoData = null;
                                        cardProducts = items;
                                      });
                                    },
                                  );
                                } else {
                                  return Text(data.globalResponse != null &&
                                          data.globalResponse!
                                                  .executionMessage !=
                                              null
                                      ? data.globalResponse!.executionMessage!
                                      : S.of(context).failed_load_info);
                                }
                              }, error: (Object error, StackTrace stackTrace) {
                                return Text(S.of(context).failed_load_info);
                              }, loading: () {
                                return Center(
                                    child: Lottie.asset(
                                        "assets/json/ic_mtb_loader.json",
                                        height: 150.0));
                              }),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            if (cardProducts.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Select Product Type",
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  Container(
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion(),
                                      child: DropdownSelector(
                                        labelText: S.of(context).product_type,
                                        initValue: S.of(context).select,
                                        selectedIndex: prodType,
                                        items: cardProducts,
                                        validator: (input) => input == null
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : null,
                                        onChanged: (dynamic value) {
                                          setState(() {
                                            prodType = value;
                                            accountInfoData = null;
                                          });
                                          if (cardType != null &&
                                              value != null) {
                                            loadCardPromotionInfo(
                                                cardType!, value);
                                          }
                                        },
                                      )),
                                ],
                              ),
                            SizedBox(
                              height: minHeight,
                            ),
                            if (cardType != null &&
                                prodType != null &&
                                prodType!.productName! == "DEBIT")
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Select Account",
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: sourceAccountsProvider.when(data:
                                        (data) {
                                      if (data.item1.isNotEmpty) {
                                        List<DropdownMenuItem<AccountInfoData>>
                                            dataList = data.item1.map((e) {
                                          return DropdownMenuItem(
                                            value: e,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 8.0),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                width: double.infinity,
                                                decoration:
                                                    CustomStyle.of(context)
                                                        .getCBoxdecortion(),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      e.accountNo ?? "",
                                                      style: textSmall.copyWith(
                                                          color: Theme.of(
                                                                      context)
                                                                  .extension<
                                                                      CustomThemes>()
                                                                  ?.textPrimary ??
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary),
                                                    ),
                                                    Text(
                                                      e.accountName ?? "",
                                                      style: textBody.copyWith(
                                                          color: Theme.of(
                                                                      context)
                                                                  .extension<
                                                                      CustomThemes>()
                                                                  ?.textPrimary ??
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList();
                                        dataList = [
                                          DropdownMenuItem(
                                            value: null,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              width: double.infinity,
                                              decoration:
                                                  CustomStyle.of(context)
                                                      .getCBoxdecortion(),
                                              child: Text(
                                                "Select",
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                            ),
                                          ),
                                          ...dataList
                                        ];
                                        return DropdownSelector(
                                            labelText: S.of(context).account,
                                            initValue: null,
                                            selectedIndex: accountInfoData,
                                            items: dataList,
                                            validator: (input) => input == null
                                                ? S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty
                                                : null,
                                            onChanged: (dynamic value) {
                                              setState(() {
                                                accountInfoData = value;
                                              });
                                            },
                                            selectedItemBuilder: (context) =>
                                                dataList.map<Widget>((e) {
                                                  return Text(e.value != null
                                                      ? e.value!.accountNo!
                                                      : "Select");
                                                }).toList());
                                      } else {
                                        return Text(
                                            S.of(context).failed_load_info);
                                      }
                                    }, error:
                                        (Object error, StackTrace stackTrace) {
                                      return Text(
                                          S.of(context).failed_load_info);
                                    }, loading: () {
                                      return Center(
                                          child: Lottie.asset(
                                              "assets/json/ic_mtb_loader.json",
                                              height: 150.0));
                                    }),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                ],
                              ),
                            if (promotImage != null)
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                child: AppHelper.of(context)
                                    .getNetworkImage(promotImage ?? ''),
                              )
                          ],
                        ),
                      ),
                    ),
                  ),
                  CustomButton(
                    text: S.of(context).next,
                    onPressed: (cardType != null &&
                                prodType != null &&
                                prodType!.productName == "DEBIT" &&
                                accountInfoData != null) ||
                            (cardType != null &&
                                prodType != null &&
                                prodType!.productName != "DEBIT")
                        ? () {
                            Navigator.of(context).pushNamed(
                                "/VirtualCardTermsView",
                                arguments: Tuple3(
                                    cardType!, prodType!, accountInfoData));
                          }
                        : null,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadCardPromotionInfo(
      CardType cardType, CardProducts prodType) async {
    AppHelper.showLoader(context, loader);
    CardPromotionResp response = await ref
        .watch(getCardPromotionProvider(Tuple2(cardType, prodType)).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null &&
        response.globalResponse!.isValid! &&
        response.data != null) {
      setState(() {
        promotImage = response.data!.promoImageUrl ?? "";
      });
    } else {
      if (response.globalResponse != null &&
          response.globalResponse!.executionMessage != null) {
        String msg =
            await response.globalResponse!.executionMessage!.decrypted();
        setState(() {
          setState(() {
            promotImage = msg;
          });
        });
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }
}
