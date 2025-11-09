import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class OperatorSelection extends ConsumerStatefulWidget {
  OperatorSelectionCallbacks operatorSelectionCallbacks;

  OperatorSelection({super.key, required this.operatorSelectionCallbacks});

  @override
  ConsumerState<OperatorSelection> createState() => _OperatorSelectionState();
}

mixin OperatorSelectionCallbacks {
  void onOperatorSelection(
      String operatorname, String operatorId, String imagePath) {}
}

class _OperatorSelectionState extends ConsumerState<OperatorSelection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose Operator',
            style: textBody.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4.0),
          Text(
            'Choose the current operator for this number',
            style: textBody.copyWith(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 8.0,
              children: [
                operatorCard('Airtel', 'assets/png/airtel.png', '6', context),
                operatorCard(
                    'Banglalink', 'assets/png/banglalink.png', '2', context),
                operatorCard('Grameenphone', 'assets/png/gp.png', '1', context),
                //operatorCard('Robi', 'assets/png/airtel.png', '', context),
                operatorCard('Robi', 'assets/png/robi.png', '3', context),
                operatorCard(
                    'Teletalk', 'assets/png/teletalk.png', '5', context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Function to generate operator card
  Widget operatorCard(String operatorName, String imagePath, String operatorId,
      BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.operatorSelectionCallbacks
            .onOperatorSelection(operatorName, operatorId, imagePath);
        // Navigator.pop(context,
        //     operatorName);
      },
      child: Column(
        children: [
          Expanded(
            /*Image.asset(
                              'assets/png/ic_mtb_logo_red.png',
                              width: 48,
                            ),*/
            child: Image.asset(imagePath, width: 60), // Image of the operator
          ),
        
        ],
      ),
    );
  }
}
