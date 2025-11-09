import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ChequebookConfirmationdialog extends ConsumerStatefulWidget {
  ChequebookConfirmationCallback callback;
  final String accountNumber;
  final String branchName;
  final int leaves;
  final String date;

  ChequebookConfirmationdialog({
    super.key,
    required this.callback,
    required this.accountNumber,
    required this.branchName,
    required this.leaves,
    required this.date,
  });

  @override
  ConsumerState<ChequebookConfirmationdialog> createState() =>
      _Chequebookconfirmationdialog();
}

mixin ChequebookConfirmationCallback {
  void chequeRequestCancelPressed();
  void chequeRequestConfirmPressed();
}

class _Chequebookconfirmationdialog
    extends ConsumerState<ChequebookConfirmationdialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Theme.of(context).colorScheme.primary,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Cheque Book Request Confirmation',
              style: textBodyBold.copyWith(
                fontSize: 18.0,
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16.0),
            _buildInfoRow('Account No', widget.accountNumber),
            _buildInfoRow('Branch', widget.branchName),
            _buildInfoRow('Leaves', widget.leaves.toString()),
            _buildInfoRow('Date', widget.date),
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: MiniButton(
                    isDefault: false,
                    onPressed: () {
                      widget.callback.chequeRequestCancelPressed();
                      Navigator.of(context).pop();
                    },
                    text: S.of(context).cancel,
                  ),
                ),
                SizedBox(width: minHeight),
                Expanded(
                  child: MiniButton(
                    isDefault: true,
                    onPressed: () {
                      // Return true to the parent
                      // Navigator.of(context)
                      //     .pop(true);
                      widget.callback.chequeRequestConfirmPressed();
                    },
                    text: S.of(context).confirm,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              title,
              style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: textBody.copyWith(
                fontWeight: FontWeight.bold,
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
