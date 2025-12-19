import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class LevelButton extends StatelessWidget {
  final String leveltxt;
  final bool isSelected;
  final VoidCallback onTap;

  const LevelButton({
    super.key,
    required this.leveltxt,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected
            ? Theme.of(context).secondaryHeaderColor
            : Theme.of(context).scaffoldBackgroundColor,
        side:  BorderSide(color: Theme.of(context).scaffoldBackgroundColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: TextWidget(text: leveltxt),
    );
  }
}
