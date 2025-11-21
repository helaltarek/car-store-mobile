import 'package:flutter/material.dart';
import '../utils/constants.dart';

enum ButtonType { primary, secondary, outline, ghost }

enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine button style based on type
    ButtonStyle buttonStyle;
    Color textColor;
    Color backgroundColor;

    switch (type) {
      case ButtonType.primary:
        buttonStyle = ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: AppColors.textLight,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
        );
        textColor = AppColors.textLight;
        backgroundColor = AppColors.primaryDark;
        break;
      case ButtonType.secondary:
        buttonStyle = ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondarySilver,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
        );
        textColor = AppColors.textPrimary;
        backgroundColor = AppColors.secondarySilver;
        break;
      case ButtonType.outline:
        buttonStyle = OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.primaryDark, width: 1.5),
          foregroundColor: AppColors.primaryDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
        );
        textColor = AppColors.primaryDark;
        backgroundColor = Colors.transparent;
        break;
      case ButtonType.ghost:
        buttonStyle = TextButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
          ),
        );
        textColor = AppColors.primaryDark;
        backgroundColor = Colors.transparent;
        break;
    }

    // Determine size
    double buttonHeight;
    double fontSize;
    FontWeight fontWeight;
    double iconSize;

    switch (size) {
      case ButtonSize.small:
        buttonHeight = 36;
        fontSize = 14;
        fontWeight = FontWeight.w500;
        iconSize = 16;
        break;
      case ButtonSize.medium:
        buttonHeight = 48;
        fontSize = 16;
        fontWeight = FontWeight.w600;
        iconSize = 20;
        break;
      case ButtonSize.large:
        buttonHeight = 56;
        fontSize = 18;
        fontWeight = FontWeight.w600;
        iconSize = 24;
        break;
    }

    final effectiveHeight = height ?? buttonHeight;
    final effectiveWidth = width;

    return SizedBox(
      width: effectiveWidth,
      height: effectiveHeight,
      child: icon != null
          ? ElevatedButton.icon(
              onPressed: (isLoading || isDisabled) ? null : onPressed,
              icon: isLoading
                  ? SizedBox(
                      width: iconSize,
                      height: iconSize,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(textColor),
                      ),
                    )
                  : Icon(icon, size: iconSize),
              label: Text(
                text,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: textColor,
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                ),
              ),
              style: buttonStyle.copyWith(
                minimumSize: MaterialStateProperty.all(
                    Size(double.infinity, effectiveHeight)),
              ),
            )
          : ElevatedButton(
              onPressed: (isLoading || isDisabled) ? null : onPressed,
              style: buttonStyle.copyWith(
                minimumSize: MaterialStateProperty.all(
                    Size(double.infinity, effectiveHeight)),
              ),
              child: isLoading
                  ? SizedBox(
                      width: iconSize,
                      height: iconSize,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(textColor),
                      ),
                    )
                  : Text(
                      text,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: textColor,
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                      ),
                    ),
            ),
    );
  }
}
