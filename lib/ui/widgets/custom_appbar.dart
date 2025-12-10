import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sih/ui/ui_constants.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({
    this.title,
    super.key,
    this.leadingIcon,
    this.backgroundColor,
  });
  final String? title;
  final Widget? leadingIcon;
  final Color? backgroundColor;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size(0, 58);
}

class _CustomAppBarState extends State<CustomAppBar> {
  bool showDivider = false;
  @override
  Widget build(BuildContext context) {
    return AppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: bgColor,
        ),
        backgroundColor: widget.backgroundColor ?? Colors.transparent,
        titleSpacing: 4,
        elevation: 0,
        scrolledUnderElevation: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: widget.leadingIcon,
        ),
        title: Text(widget.title ?? " "),
        notificationPredicate: (notification) {
          if (notification is ScrollUpdateNotification) {
            if (notification.metrics.axis == Axis.vertical) {
              if (notification.metrics.pixels > 0) {
                setState(() {
                  showDivider = true;
                });
              } else {
                setState(() {
                  showDivider = false;
                });
              }
            }
          }
          return true;
        },
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: showDivider
              ? Container(
                  height: 0.7,
                  color: dividerColor,
                )
              : const SizedBox(
                  height: 0.7,
                ),
        ));
  }
}
