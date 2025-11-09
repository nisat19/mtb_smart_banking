/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter_riverpod/flutter_riverpod.dart';

/*This class contains all shared providers for other bank transfer .*/

//All Transfer Type Selection relared Provide Variables
final selectedBeneficiaryID = StateProvider((ref) => "");
final selectedBankCode = StateProvider((ref) => "");
final globalSelectedTransferTypeProvider = StateProvider((ref) => 'BEFTN');
final globalSelectedSourceType = StateProvider((ref) => 'ACCOUNT');
