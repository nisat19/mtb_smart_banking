import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ProductList extends ConsumerStatefulWidget {
  List<Product> data;
  ProductType type;

  ProductList({super.key, required this.data, required this.type});

  @override
  ConsumerState<ProductList> createState() => _ProductListState();
}

class _ProductListState extends ConsumerState<ProductList>
    implements ProductCardCallback {
  final selectedProductProvider = StateProvider<String>((ref) => "");

  @override
  Widget build(BuildContext context) {
    String selectedProduct = ref.watch(selectedProductProvider);

    if (widget.data.isEmpty) {
      return AppHelper.of(context).emptyView();
    } else {
      return SingleChildScrollView(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.data.map((e) {
                return productCardItem(context, e, Colors.blueGrey, widget.type,
                    this, selectedProduct);
              }).toList(),
            ),
          ),
        ],
      ));
    }
  }

  Widget productCardItem(BuildContext context, Product data, Color color,
      ProductType type, ProductCardCallback callback, String selectedProduct) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        color: Colors.white,
        elevation: 3,
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: color,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        bottomLeft: Radius.circular(15))),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    RotatedBox(
                      quarterTurns: 3,
                      child: Text(
                        data.title!,
                        style: textBodyBold.copyWith(
                            color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          data.subTitle!,
                          style:
                              textMedium.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Divider(
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(
                          height: minHeight / 2,
                        ),
                        Text(
                          data.description!,
                          textAlign: TextAlign.justify,
                          style: textBody.copyWith(fontSize: 14),
                        ),
                        SizedBox(
                          height: minHeight / 2,
                        ),
                        CheckboxListTile(
                          title: Text(
                            S.of(context).vertual_card_terms_checkbox,
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          value: selectedProduct == data.id!,
                          onChanged: (bool? value) {
                            ref.read(selectedProductProvider.notifier).state =
                                selectedProduct == data.id! ? "" : data.id!;
                          },
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          visualDensity: VisualDensity.compact,
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        MiniButton(
                          text: S.of(context).apply_now,
                          isDefault: true,
                          color: color,
                          onPressed: selectedProduct == data.id!
                              ? () async {
                                  callback.onPressedItem(type, data);
                                }
                              : null,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onPressedItem(ProductType type, Product product) {
    ref.read(productConfigState.notifier).state =
        product.configuration != null && product.configuration!.isNotEmpty
            ? ProductConfiguration.fromJson(
                jsonDecode(utf8.decode(base64.decode(product.configuration!))))
            : ProductConfiguration(
                fINANCEINFOISUPDATE: 'Y',
                nOMINEEISREQUIRED: 'Y',
                oFFICEADDRESSISUPDATE: 'Y',
                tINISREQUIRED: 'N');
    ref.read(productState.notifier).state = product;
    ref.read(subProductIdState.notifier).state = 0;

    ref.read(productTypeState.notifier).state = type;
    if (product.subProducts != null && product.subProducts!.isNotEmpty) {
      Navigator.of(context)
          .pushNamed('/ProductCards', arguments: product.subProducts);
    } else {
      Navigator.of(context).pushNamed('/SignIn');
    }

    // switch (type) {
    //   case ProductType.ACCOUNT:
    //     ref.read(productTypeState.notifier).state = ProductType.ACCOUNT;
    //     if (product.subProducts != null && product.subProducts!.isNotEmpty) {
    //       Navigator.of(context)
    //           .pushNamed('/ProductCards', arguments: product.subProducts);
    //     } else {
    //       AppHelper.showAlertMessage(context);
    //     }
    //     break;
    //   case ProductType.LOAN:
    //     ref.read(productTypeState.notifier).state = ProductType.LOAN;
    //     if (product.subProducts != null && product.subProducts!.isNotEmpty) {
    //       Navigator.of(context)
    //           .pushNamed('/ProductCards', arguments: product.subProducts);
    //     } else {
    //       AppHelper.showAlertMessage(context);
    //     }
    //     break;
    //   case ProductType.CARD:
    //     if (product.subProducts != null && product.subProducts!.isNotEmpty) {
    //       ref.read(productTypeState.notifier).state = ProductType.CARD;
    //       Navigator.of(context)
    //           .pushNamed('/ProductCards', arguments: product.subProducts);
    //     } else {
    //       AppHelper.showAlertMessage(context);
    //       // showCustomSnackBar(context, S.of(context).failed_load_info);
    //     }
    //     break;
    // }
  }
}
