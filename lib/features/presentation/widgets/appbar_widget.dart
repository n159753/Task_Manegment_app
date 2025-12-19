import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final PreferredSizeWidget? bottom;
  final double? fontsize;
  const AppBarWidget({
    super.key,
    required this.title,
    this.bottom,
    this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).textTheme.bodyLarge?.color,
          fontFamily: 'Spline Sans',
          fontSize: fontsize ?? 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      bottom: bottom,
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  @override
  Size get preferredSize {
    if (bottom != null) {
      return Size.fromHeight(kToolbarHeight + bottom!.preferredSize.height);
    }
    return const Size.fromHeight(kToolbarHeight);
  }
}
