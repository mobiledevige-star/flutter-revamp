import 'package:flutter/material.dart';
import 'package:gitbizcreditsapp/core/themes/app_theme.dart';

/// Position of the icon in relation to the text
enum IconPosition {
  left,
  right,
  none,
}

/// Custom button widget that follows app styling
class AppButton extends StatelessWidget {
  /// Text to display on the button
  final String text;
  
  /// Function to execute when button is pressed
  final VoidCallback? onPressed;
  
  /// Optional icon to display on the button
  final Widget? icon;
  
  /// Button's background color
  final Color? color;
  
  /// Button's text color
  final Color? textColor;
  
  /// Button's width
  final double? width;
  
  /// Button's height
  final double? height;
  
  /// Button's corner radius
  final double? borderRadius;
  
  /// Button's border color
  final Color? borderColor;
  
  /// Icon position (left or right of text)
  final IconPosition iconPosition;
  
  /// Whether the button is in a loading state
  final bool isLoading;
  
  /// Creates a custom button
  const AppButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.color,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.borderColor,
    this.iconPosition = IconPosition.none,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.buttonPrimary,
          foregroundColor: textColor ?? Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
            side: borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
          disabledBackgroundColor: color != null
              ? color!.withOpacity(0.7)
              : AppColors.buttonPrimary.withOpacity(0.7),
        ),
        child: isLoading
            ? SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                      textColor ?? Colors.white),
                  strokeWidth: 2.0,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null && iconPosition == IconPosition.left) ...[
                    icon!,
                    const SizedBox(width: 10),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  if (icon != null && iconPosition == IconPosition.right) ...[
                    const SizedBox(width: 10),
                    icon!,
                  ],
                ],
              ),
      ),
    );
  }
}
