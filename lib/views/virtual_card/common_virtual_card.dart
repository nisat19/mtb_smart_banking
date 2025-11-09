import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';

Widget singleVirtualCardItem(
    BuildContext context, VirtualCardListRespData data) {
  String logo = getCardProductLogo(data.cardVendor?.toUpperCase() ?? 'VISA');
  return Container(
    width: MediaQuery.of(context).size.width / 1.1,
    height: 250,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: SizedBox.expand(
            child: data.cardVendor != null &&
                    data.cardVendor!.toUpperCase() == "MASTERCARD"
                ? Image.asset('assets/png/cards/master_card_bg.png',
                    fit: BoxFit.cover)
                : data.cardVendor != null &&
                        data.cardVendor!.toUpperCase() == "UNIONPAY"
                    ? Image.asset('assets/png/cards/unipay_card_bg.png',
                        fit: BoxFit.cover)
                    : SvgPicture.asset('assets/svg/virtual_card_bg.svg',
                        alignment: Alignment.center, fit: BoxFit.cover),
          ),
        ),
        SizedBox(
            width: MediaQuery.of(context).size.width / 1.1,
            height: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/png/ic_mtb_logo_red.png',
                            color: Colors.white,
                            width: minHeight * 2.5,
                          ),
                          SizedBox(
                            width: minHeight / 2,
                          ),
                          SvgPicture.asset(
                            'assets/svg/mtb_plc_logo.svg',
                            color: Colors.white,
                            height: minHeight * 3,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          SvgPicture.asset(
                            "assets/svg/ic_cloud.svg",
                            color: Colors.white,
                            height: minHeight * 2,
                          ),
                          Text(
                            data.cardTypeId ?? "",
                            style: textSmall.copyWith(color: Colors.white),
                          )
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // 489702******7530
                      subCardItem(data.cardNum!.substring(0, 4)),
                      subCardItem(data.cardNum!.substring(4, 8)),
                      subCardItem(data.cardNum!.substring(8, 12)),
                      subCardItem(data.cardNum!.substring(12, 16)),
                    ],
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'CVV ${data.cvv ?? '****'}',
                          style: textBodyBold.copyWith(color: Colors.white),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Expiry ${data.expDate ?? '****'}',
                            style: textBodyBold.copyWith(color: Colors.white)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          data.nameOnCard!,
                          style:
                              textSemiMediumBold.copyWith(color: Colors.white),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: logo.contains('.svg')
                            ? SvgPicture.asset(
                                logo,
                                width: 60,
                              )
                            : Image.asset(
                                logo,
                                width: 60,
                              ),
                      )
                    ],
                  ),
                ],
              ),
            )),
      ],
    ),
  );
}

String getCardProductLogo(String type) {
  switch (type) {
    case "MASTERCARD":
      return 'assets/svg/ic_mastercard.svg';
    case "UNIONPAY":
      return 'assets/svg/ic_union_pay.svg';
    case "TAKAPAY":
      return 'assets/png/cards/ic_taka_pay.png';
    default:
      return 'assets/svg/ic_visa_logo_virtual.svg';
  }
}

Container subCardItem(String data) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
    decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(5)),
    child: Text(
      data,
      style: textSemiMediumBold.copyWith(color: Colors.white),
    ),
  );
}
