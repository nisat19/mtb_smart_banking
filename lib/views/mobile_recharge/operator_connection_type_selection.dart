import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

Map<String, String> operatorTypes = {};

class OperatorConnectionTypeSelection extends ConsumerStatefulWidget {
  OperatorTypeSelectionCallbacks operatorTypeSelectionCallbacks;
  String operatorType;

  OperatorConnectionTypeSelection(
      {super.key,
      required this.operatorTypeSelectionCallbacks,
      required this.operatorType});

  @override
  ConsumerState<OperatorConnectionTypeSelection> createState() =>
      _OperatorConnectionTypeSelection();
}

mixin OperatorTypeSelectionCallbacks {
  void onOperatorTypeSelection(String operatorType, String operatorTypeCode) {}
}

class _OperatorConnectionTypeSelection
    extends ConsumerState<OperatorConnectionTypeSelection> {
  String selectedOperatorType = "";
  String selectedOperatorTypeCode = "";
  String mobileOperatorType = "";

  // final Map<String, String> operatorTypes = {
  //   "Prepaid": "1",
  //   "Postpaid": "2",
  //   "Skitto": "3",
  // };

  @override
  Widget build(BuildContext context) {
    mobileOperatorType = widget.operatorType;
    if (mobileOperatorType == 'Grameenphone') {
      operatorTypes = {
        "Prepaid": "1",
        "Postpaid": "2",
        "Skitto": "3",
      };
    } else {
      operatorTypes = {
        "Prepaid": "1",
        "Postpaid": "2",
      };
    }

    return Scaffold(
       backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Add consistent padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const SizedBox(
                height: 10), // Reduced space at the top for compact look
            Text(
              'Select Connection Type',
              style: textBody.copyWith(
                fontWeight: FontWeight.bold,
                 color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
              ),
            ),

            // SizedBox(height: minHeight), // Compact vertical spacing
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                      maxWidth: 350), // Set a max width for the buttons
                  child: ListView(
                    shrinkWrap: true,
                    children: operatorTypes.keys.map((operator) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6.0), // Reduced padding for compactness
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedOperatorType == operator
                                ? Theme.of(context)
                                    .colorScheme
                                    .primary // Highlight selected button
                                : Colors.white,
                            side: BorderSide(
                              color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  8), // Smooth border radius
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12), // Slightly reduced button height
                          ),
                          onPressed: () {
                            setState(() {
                              selectedOperatorType = operator;
                              selectedOperatorTypeCode =
                                  operatorTypes[operator]!;
                              widget.operatorTypeSelectionCallbacks
                                  .onOperatorTypeSelection(selectedOperatorType,
                                      selectedOperatorTypeCode);
                            });
                          },
                          child: Text(
                            operator,
                            style: textBody.copyWith(// Reduced font size for buttons
                              color: selectedOperatorType == operator
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10), // Space between list and the bottom
          ],
        ),
      ),
    );

  }
}
