import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? leadingIcon;
  final VoidCallback? onLeadingPressed;
  final List<Widget>? trailingIcons;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final bool centerTitle;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.onLeadingPressed,
    this.trailingIcons,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.height = kToolbarHeight,
    this.centerTitle = true,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: MediaQuery.sizeOf(context).height*0.2,
      backgroundColor: backgroundColor,
      elevation: 4,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle,
      leading: leadingIcon != null
          ? IconButton(
        icon: Icon(leadingIcon, color: textColor),
        onPressed: onLeadingPressed ?? () => Navigator.pop(context),
      )
          : null,
      title: Text(
        title,
        style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
      ),
      actions: trailingIcons,
    );
  }
}
