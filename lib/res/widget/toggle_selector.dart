import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/widget/toggle_status.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ToggleSelector extends StatefulWidget {
  double screenWidth;
  ToggleStatus toggleStatus;
  ToggleType toggleType;
  List<bool> isSelected;
  List<String> textList;
  ToggleSelector(
      {super.key,
      required this.screenWidth,
      required this.toggleStatus,
      required this.toggleType,
      required this.isSelected,
      required this.textList});

  @override
  State<ToggleSelector> createState() => _ToggleSelectorState();
}

class _ToggleSelectorState extends State<ToggleSelector> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount: widget.isSelected.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              widget.toggleStatus.updateStatus(index, widget.toggleType);
            },
            child: SizedBox(
              width: widget.screenWidth /
                  (widget.textList.length == 2 ? 2.4 : 3.0),
              child: Card(
                elevation: 0,
                color: widget.isSelected[index]
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade300,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      widget.textList[index],
                      style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.2,
                          color: widget.isSelected[index]
                              ? Colors.white
                              : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
