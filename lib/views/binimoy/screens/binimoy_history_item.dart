import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class BinimoyHistoryItem extends ConsumerStatefulWidget {
  String type;
  BinimoyHistoryItem({super.key, required this.type});

  @override
  ConsumerState<BinimoyHistoryItem> createState() => _BinimoyHistoryItemState();
}

class _BinimoyHistoryItemState extends ConsumerState<BinimoyHistoryItem> {
  @override
  Widget build(BuildContext context) {
    final historyProvider = ref.watch(binimoyTranHistoryProvider(widget.type));

    return historyProvider.when(data: (data) {
      if ((data.globalResponse!.isValid ?? false) &&
          data.transctionHistory != null &&
          data.transctionHistory!.isNotEmpty) {
        return ListView.builder(
            padding: EdgeInsets.zero,
            scrollDirection: Axis.vertical,
            itemCount: data.transctionHistory!.length,
            itemBuilder: (BuildContext context, int index) {
              return binimoyTransItem(data.transctionHistory![index]);
            });
      } else {
        return Center(
            child: noDataFoundWidget(context, data.globalResponse != null &&
                    data.globalResponse!.executionMessage != null
                ? data.globalResponse!.executionMessage!
                : S.of(context).transfer_history_not_available));
      }
    }, error: (Object error, StackTrace stackTrace) {
      return Center(child: noDataFoundWidget(context, S.of(context).failed_load_info));
    }, loading: () {
      return Center(
          child: Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0));
    });
  }

  Widget binimoyTransItem(TransctionHistory item) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            transItemView("Amount", item.transactionAmount ?? ""),
            transItemView("Sender VID", item.senderID ?? ""),
            transItemView("Receiver VID", item.receiverID ?? ""),
            transItemView("Trans Date", item.transactionDate ?? ""),
            transItemView("Purpose", item.remark ?? ""),
            transItemView("Fees", item.transactionFee ?? ""),
            transItemView("Trans ID", item.transactionId ?? ""),
          ],
        ),
      ),
    );
  }

  Widget transItemView(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
            ),
          ),
          Expanded(
            child: Text(value, style: textBodyBold),
          )
        ],
      ),
    );
  }
}
