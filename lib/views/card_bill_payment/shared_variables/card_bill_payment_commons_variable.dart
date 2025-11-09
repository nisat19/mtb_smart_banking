/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cardPaymentCurrencyProvider = StateProvider((ref) => CurrencyType.BDT);
final cardPaymentStandardProvider =
    StateProvider((ref) => 'No Payment Standard Selected');

final equivalentBdtAmountProvider = StateProvider((ref) => '');
final isEquivalentBdtAountShowProvider = StateProvider((ref) => false);
final usdCurrencyRateProvider = StateProvider((ref) => 0.0);

final amountToPayProvider = StateProvider((ref) => 0.0);

final amountControllerProvider = Provider<TextEditingController>((ref) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);  // Ensure the controller is disposed when no longer needed
  return controller;
});

enum CurrencyType { BDT, USD }
