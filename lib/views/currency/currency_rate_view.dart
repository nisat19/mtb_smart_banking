import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/currency/model/currency_model.dart';
import 'package:mtb_smart_banking/views/currency/view_model/currency_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CurrencyRateView extends ConsumerStatefulWidget {
  const CurrencyRateView({super.key});

  @override
  ConsumerState<CurrencyRateView> createState() => _CurrencyRateViewState();
}

class _CurrencyRateViewState extends ConsumerState<CurrencyRateView> {
  @override
  Widget build(BuildContext context) {
    final currencyRateState = ref.watch(currencyRateProvider);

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
            extendedAppbar(context, S.of(context).currency_rate, false),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: currencyRateState.when(
                      loading: () => builderLoader(80, double.infinity),
                      error: (error, stackTrace) {
                        return Container();
                      },
                      data: (data) {
                        if (data.data != null && data.data!.isNotEmpty) {
                          List<CurrencyRateResData> dataList = [];
                          dataList.add(CurrencyRateResData(
                              currency: "Currency",
                              cashBuyRate: "Buying",
                              cashSellRate: "Selling"));
                          dataList.addAll(data.data!);

                          final df = DateFormat('MMM dd, yyyy');

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Text(
                                  "Exchange rates date as of ${df.format(DateTime.now())}",
                                  style: textBodyBold,
                                ),
                              ),
                              Expanded(
                                child: ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    itemCount: dataList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return itemData(dataList[index], index);
                                    }),
                              ),
                            ],
                          );
                        } else {
                          return AppHelper.of(context).emptyView();
                        }
                      })),
            ),
          ],
        ),
      ),
    );
  }

  Widget itemData(CurrencyRateResData e, int index) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Row(
          children: [
            Expanded(
                child: Text(
              e.currency!,
              style: textBody.copyWith(
                  fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal),
            )),
            Expanded(
                child: Text(
              textAlign: TextAlign.right,
              e.cashBuyRate!,
              style: textBody.copyWith(
                  fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal),
            )),
            Expanded(
                child: Text(
              textAlign: TextAlign.right,
              e.cashSellRate!,
              style: textBody.copyWith(
                  fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal),
            )),
          ],
        ),
      ),
    );
  }
}
