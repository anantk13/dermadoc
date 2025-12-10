import 'package:flutter/material.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:sih/ui/widgets/secondary_button.dart';
import 'package:smooth_corner/smooth_corner.dart';

class MultiChoiceOptions extends StatefulWidget {
  const MultiChoiceOptions(
    this.locations,
    this.selectedLocations,
    this.onSelectionChanged, {
    Key? key,
  }) : super(key: key);

  final List<String> locations;
  final List<String> selectedLocations;
  final Function(int) onSelectionChanged;

  @override
  State<MultiChoiceOptions> createState() => _MultiChoiceOptions();
}

class _MultiChoiceOptions extends State<MultiChoiceOptions> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
          child: SecondaryButton(
              onPressed: () => widget.onSelectionChanged(index),
              child: Row(
                children: [
                  Checkbox(
                    value: widget.selectedLocations
                        .contains(widget.locations[index]),
                    onChanged: (value) {
                      widget.onSelectionChanged(index);
                    },
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                      smoothness: radiusSmoothness,
                    ),
                    checkColor: bgColor,
                    fillColor: MaterialStateColor.resolveWith((states) {
                      return states.contains(MaterialState.selected)
                          ? secondaryColor
                          : bgColor;
                    }),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.locations[index],
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontSize: 16),
                    ),
                  ),
                ],
              )),
        );
      },
      itemCount: widget.locations.length,
    );
  }
}
