/*
 * Created on Mon Dec 23 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class BottomSheetWithSearch extends ConsumerWidget {
  String title;
  bool isSearchEnable;
  BottomSheetWithSearch(
      {super.key, required this.title, required this.isSearchEnable});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredList = ref.watch(filteredListProvider);

    return Padding(
      padding: Platform.isAndroid
          ? const EdgeInsets.only(bottom: 8)
          : const EdgeInsets.only(bottom: 44),
      child: Column(
        children: [
          BottomSheetTitle(titleString: 'Select $title'),
          isSearchEnable
              ? TextField(
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(8.0),
                    hintText: 'Search',
                    hintStyle: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary),
                    suffixIcon: Icon(Icons.search,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  onChanged: (value) {
                    //ref.read(searchQueryProvider.notifier).state = value;
                    ref.read(filteredListProvider.notifier).filter(value);
                  },
                )
              : const SizedBox(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                separatorBuilder: (BuildContext context, int index) {
                  return CustomDivider(
                      dividerColor: Colors.grey.shade300,
                      horizontalPadding: 8.0);
                },
                itemCount: filteredList.length,
                itemBuilder: (context, index) {
                  final item = filteredList[index];
                  return InkWell(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(item.name ?? 'N/A'),
                    ),
                    onTap: () {
                      Navigator.pop(context, item);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// StateNotifier for managing filtered list
class DataNotifier extends StateNotifier<List<DataObject>> {
  DataNotifier(this._originalList) : super(_originalList);

  final List<DataObject> _originalList;

  void filter(String query) {
    if (query.isEmpty) {
      state = _originalList; // Reset to full list
    } else {
      state = _originalList
          .where((item) =>
              item.name?.toLowerCase().contains(query.toLowerCase()) ?? false)
          .toList();
    }
  }
}

// Riverpod Providers
final dataProvider = Provider<List<DataObject>>((ref) => []);
final filteredListProvider =
    StateNotifierProvider<DataNotifier, List<DataObject>>(
  (ref) => DataNotifier(ref.read(dataProvider)),
);

//ignore
final searchQueryProvider = StateProvider<String>((ref) => '');
