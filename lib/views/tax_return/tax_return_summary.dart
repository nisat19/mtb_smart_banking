/*
 * Created on Wed Dec 30 2024
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/tax_return/view_model/tax_return_submit_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class TaxReturnSummary extends ConsumerStatefulWidget {
  const TaxReturnSummary({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TaxReturnSummaryState();
}

class _TaxReturnSummaryState extends ConsumerState<TaxReturnSummary> {
  @override
  Widget build(BuildContext context) {
    final taxSummaryListProvider = ref.watch(taxReturnSummaryProvider);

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
              extendedAppbar(context, 'Tax Return Submit', true),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed('/TaxReturnSubmit');
                      },
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.symmetric(
                            vertical: 24.0, horizontal: 16),
                        decoration: CustomStyle.of(context)
                            .getCBoxdecortion()
                            .copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.5),
                                border: Border.all(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                            Text('New Return Submit',
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: widgetTitleBold(context, 'Submitted List'),
                    ),
                    taxSummaryListProvider.when(data: (data) {
                      return Expanded(
                          child: data.data != null && data.data!.isNotEmpty
                              ? ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: data.data!.length,
                                  itemBuilder: (context, index) {
                                    final itemData = data.data![index];
                                    return Container(
                                      margin: const EdgeInsets.only(
                                          left: 16.0, right: 16.0, bottom: 8.0),
                                      padding: const EdgeInsets.all(16),
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion()
                                          .copyWith(
                                              border: Border.all(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                                  width: 1)),
                                      child: Row(
                                        children: [
                                          const SizedBox(
                                            width: 8.0,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Fiscal Year',
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                              Text(
                                                itemData.taxYear!,
                                                style: textBody.copyWith(),
                                              ),
                                            ],
                                          ),
                                          const Spacer(),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                'Return Submission Date',
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                              Text(
                                                itemData.submissionDate!,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 8.0,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                )
                              : noDataFoundWidget(context,
                                  data.globalResponse.executionMessage!));
                    }, error: (error, stacktrace) {
                      return noDataFoundWidget(context, error.toString());
                    }, loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    })
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
