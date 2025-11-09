// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final productConfigurationState = StateProvider<String>((ref) => "");

class ProductCards extends ConsumerStatefulWidget {
  late List<SubProduct> subProducts;
  ProductCards({super.key, required this.subProducts});

  @override
  ConsumerState<ProductCards> createState() => _ProductCardsState();
}

class _ProductCardsState extends ConsumerState<ProductCards> {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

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
            extendedAppbar(context, S.of(context).mtb_products, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.of(context).prepaid_card,
                                style: textSemiLarge),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Divider(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    thickness: 2,
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Divider(
                                    color: Colors.redAccent.shade400,
                                    thickness: 2,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: widget.subProducts
                                    .asMap()
                                    .map((i, element) {
                                      return MapEntry(
                                          i,
                                          Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4.0),
                                              child: gradientCardSample(
                                                  i, element)));
                                    })
                                    .values
                                    .toList(),

                                // widget.subProducts.map((e) {
                                //   return ;
                                // }).toList(),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: () async {
                            Navigator.of(context).pop();
                          },
                          text: S.of(context).cancel,
                          isDefault: false,
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget productCardInfo(String msg) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Text(msg),
        ),
      ),
    );
  }

  Widget gradientCardSample(int index, SubProduct data) {
    return InkWell(
      onTap: () {
        ref.read(subProductIdState.notifier).state = int.parse(data.id!);
        ref.read(productConfigState.notifier).state =
            data.configuration != null && data.configuration!.isNotEmpty
                ? ProductConfiguration.fromJson(
                    jsonDecode(utf8.decode(base64.decode(data.configuration!))))
                : ProductConfiguration(
                    fINANCEINFOISUPDATE: 'Y',
                    nOMINEEISREQUIRED: 'Y',
                    oFFICEADDRESSISUPDATE: 'Y',
                    tINISREQUIRED: 'N');

        ref.read(subProductState.notifier).state = data;

        Navigator.of(context).pushNamed('/SignIn');
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          //set border radius more than 50% of height and width to make circle
        ),
        child: SizedBox(
          height: 200,
          width: double.infinity,
          child: Image.memory(
            base64.decode(data.productImage!),
            fit: BoxFit.fill,
            errorBuilder: (context, error, stackTrace) =>
                AppHelper.getDefaultPlaceHolder(
                    context, S.of(context).capture_photo),
          ),
        ),
      ),
    );
  }

  Widget sampleItems() {
    return Column(
      children: [
        Text(
          S.of(context).want_mtb_prepaid_card,
          style: textBody.copyWith(fontSize: 14),
        ),
        SizedBox(
          height: minHeight,
        ),
        // gradientCardSample('Sample Card', "1"),
        SizedBox(
          height: minHeight * 2,
        ),
        Text(
          S.of(context).want_mtb_co_branded_card,
          style: textBody.copyWith(fontSize: 14),
        ),
        SizedBox(
          height: minHeight,
        ),
        // gradientCardSample('MTB-Lotto Privilege Club', "2"),
        // gradientCardSample('MTB Club NotreDamians', "3"),
        // gradientCardSample(
        //     'MTB Grameenphone Credit Card', "4"),
        // gradientCardSample('MTB IEB Co-Branded Visa', "5"),
      ],
    );
  }
}
