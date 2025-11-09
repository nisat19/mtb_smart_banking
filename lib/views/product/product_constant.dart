import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';

List<Widget> applyListItems(List<ApplyItem> items, bool showDesc) {
  List<Widget> listItems = [];
  for (int i = 0; i < items.length; i++) {
    listItems.add(Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: FaIcon(
            FontAwesomeIcons.check,
            size: 9,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  items.elementAt(i).title,
                  style: textBody.copyWith(fontSize: 12),
                ),
                if (showDesc)
                  Text(
                    items.elementAt(i).description,
                    style: textFaded.copyWith(fontSize: 9),
                  ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
  return listItems;
}

class ApplyItem {
  String title;
  String description;
  ApplyItem({
    required this.title,
    required this.description,
  });
}

enum ProductType { ACCOUNT, CARD, LOAN }

mixin ProductCardCallback {
  void onPressedItem(ProductType type, Product product);
}
