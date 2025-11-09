import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class MobileRechargeConfirmation extends ConsumerStatefulWidget {
  MobileRechargeWidgetCallback callback;
  String mobileNo;
  String contactName;
  String rechargeAmount;
  String connectionType;
  String operatorName;
  String availableBalance;

  MobileRechargeConfirmation(this.callback,
      {super.key,
      required this.mobileNo,
      required this.contactName,
      required this.rechargeAmount,
      required this.connectionType,
      required this.operatorName,
      required this.availableBalance});

  @override
  ConsumerState<MobileRechargeConfirmation> createState() =>
      _MobileRechargeConfirmation();
}

mixin MobileRechargeWidgetCallback {
  void rechargeCancelPressed();
  void rechargeConfirmPressed();
}

class _MobileRechargeConfirmation
    extends ConsumerState<MobileRechargeConfirmation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary,
                  blurRadius: 10,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top icons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.account_balance,
                        size: 40,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                    const Icon(Icons.arrow_forward,
                        size: 24, color: Colors.grey),
                    const Icon(Icons.shopping_bag, size: 40, color: Colors.red),
                  ],
                ),
                const SizedBox(height: 20),

                // Phone number and operator
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.purple,
                      child: Text(
                        widget.contactName[0],
                        style: textBody.copyWith(
                            color: Colors.white, fontSize: 20),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.contactName,
                          style: textBody.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.mobileNo,
                          style: textBody.copyWith(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Recharge Amount and Balance details
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recharge Amount',
                          style: textBody.copyWith(color: Colors.grey),
                        ),
                        Text(
                          '৳ ${widget.rechargeAmount}',
                          style: textBody.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Available Balance',
                          style: textBody.copyWith(color: Colors.grey),
                        ),
                        Text(
                          '৳ ${widget.availableBalance}',
                          style: textBody.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Connection Type and Operator Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Connection Type',
                          style: textBody.copyWith(color: Colors.grey),
                        ),
                        Text(
                          widget.connectionType,
                          style: textBody.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Operator Name',
                          style: textBody.copyWith(color: Colors.grey),
                        ),
                        Text(
                          widget.operatorName,
                          style: textBody.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Cancel and Confirm buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: MiniButton(
                        isDefault: false,
                        onPressed: () {
                          widget.callback.rechargeCancelPressed();
                          Navigator.pop(context);
                        },
                        text: 'Cancel',
                      ),
                    ),
                    Expanded(
                      child: MiniButton(
                        isDefault: true,
                        onPressed: () {
                          // Handle confirm action
                          widget.callback.rechargeConfirmPressed();
                        },
                        text: 'Confirm',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
