import 'package:flutter/material.dart';

class StatusMessage extends StatelessWidget {
  final String message;
  final IconData? iconData;
  final double? iconSize;
  final Color? iconColor;
  final Widget? icon;

  const StatusMessage({super.key, required this.message, this.iconData, this.iconSize = 72, this.iconColor = Colors.grey, this.icon});

  Widget? _getIcon() {
    if (iconData == null) {
      return null;
    }
    return Icon(iconData!, size: iconSize, color: Colors.grey);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    Widget? iconWidget = icon ?? _getIcon();
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.1),
        if (iconWidget != null) ...[
          iconWidget,
          SizedBox(height: 12),
        ],
        Text(
          message,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
