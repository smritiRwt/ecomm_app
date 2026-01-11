import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum ButtonType { primary, secondary, success, danger, outline }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;
  final IconData? icon; // optional icon
  final double? width;
  final double? height;
  final bool fullWidth;
  final double borderRadius;
  final Color? textColor;
  final Color? backgroundColor;
  final Color? iconColor;
  final EdgeInsetsGeometry? padding;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.icon,
    this.width,
    this.height,
    this.backgroundColor,
    this.fullWidth = false,
    this.borderRadius = 12,
    this.textColor,
    this.iconColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        child: icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: iconColor, size: 25),
                  SizedBox(width: 12),
                  Text(text,style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),),
                ],
              )
            : Text(text),
      ),
    );
  }
}
