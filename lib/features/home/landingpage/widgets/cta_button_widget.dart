// lib/widgets/cta_button_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CtaButtonWidget extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final double? height;
  final double? fontSize;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;

  const CtaButtonWidget({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.height = 35.0,
    this.fontSize = 12.0,
    this.backgroundColor,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onPressed,
      child: Container(
        height: 35.0,
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor ?? const Color(0xFFCF1717),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Align(
          alignment: const AlignmentDirectional(0.0, 0.0),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) 
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8.0),
                    child: Icon(icon, color: textColor ?? Colors.white, size: fontSize),
                  ),
                Flexible(
                  child: Text(
                    buttonText,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.visible,
                    style: GoogleFonts.readexPro(
                      color: textColor ?? Colors.white,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}