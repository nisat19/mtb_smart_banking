import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class PinLoginView extends StatefulWidget {
  const PinLoginView({super.key});

  @override
  State<PinLoginView> createState() => _PinLoginViewState();
}

class _PinLoginViewState extends State<PinLoginView> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  String enteredPin = "";

  void _onKeyPressed(String value) {
    if (value == "<") {
      // Handle Backspace
      if (enteredPin.isNotEmpty) {
        setState(() {
          enteredPin = enteredPin.substring(0, enteredPin.length - 1);
        });
      }
    } else if (value == "ENTER") {
      // Validate PIN
      if (enteredPin.length == 6) {
        print("Entered PIN: $enteredPin");
        Navigator.pop(context, enteredPin);
      } else {
        showCustomSnackBar(context, 'Enter valid 6 digit pin');
      }
    } else {
      // Append number if length is less than 6
      if (enteredPin.length < 6) {
        setState(() {
          enteredPin += value;
        });
      }
    }

    // Update TextFields based on enteredPin
    for (int i = 0; i < 6; i++) {
      if (i < enteredPin.length) {
        _controllers[i].text = "●";
      } else {
        _controllers[i].text = "";
      }
    }

    // Manage focus shifting
    if (enteredPin.length < 6) {
      _focusNodes[enteredPin.length].requestFocus();
    } else {
      _focusNodes[5].unfocus();
    }
  }

  Widget _buildPinFields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return Container(
          width: 40,
          height: 50,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            textAlign: TextAlign.center,
            obscureText: true,
            readOnly: true,
            obscuringCharacter: '●',
            keyboardType: TextInputType.none, // Custom keypad used
            style: const TextStyle(fontSize: 24),
            maxLength: 1,
            decoration: const InputDecoration(
              counterText: "",
              hintText: "●",
              hintStyle: TextStyle(
                  fontSize: 24, letterSpacing: 10, color: Colors.grey),
              border: InputBorder.none, // Remove underline
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildKeypad() {
    List<String> keys = [
      "1",
      "2",
      "3",
      "4",
      "5",
      "6",
      "7",
      "8",
      "9",
      "<",
      "0",
      "ENTER"
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: keys.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => _onKeyPressed(keys[index]),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(keys[index],
                style: textBodyBold.copyWith(
                  fontSize: 20,
                  color: Colors.black,
                )),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(context, 'Login with PIN', false),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text("Password",
                          style: textSemiMediumBold.copyWith(
                              fontSize: 24,
                              color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary)),
                      SizedBox(height: minHeight),
                      const Text("Enter Your PIN"),
                      SizedBox(height: minHeight * 2),
                      _buildPinFields(),
                      SizedBox(height: minHeight * 2),
                    ],
                  ),
                  const Spacer(),
                  _buildKeypad(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
