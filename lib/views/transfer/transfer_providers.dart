/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:flutter_riverpod/flutter_riverpod.dart';

final isCardChargeDisplay = StateProvider<bool>((ref) => false);
final cardTransferCharge = StateProvider<double>((ref) => 0.0);
final cardTransferVat = StateProvider<double>((ref) => 0.0);
final cardTransferMinimumCharge = StateProvider<double>((ref) => 0.0);
