import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final IconData? icon;
  final double? width;
  final double height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.icon,
    this.width,
    this.height = 48,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _isHovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: widget.width,
            height: widget.height,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              gradient: widget.isOutlined
                  ? null
                  : LinearGradient(
                      colors: _isHovered
                          ? [const Color(0xFF818CF8), const Color(0xFF22D3EE)]
                          : [AppColors.primary, AppColors.accent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
              color: widget.isOutlined
                  ? (_isHovered ? AppColors.primary.withValues(alpha: 0.15) : AppColors.surface)
                  : null,
              borderRadius: BorderRadius.circular(14),
              border: widget.isOutlined
                  ? Border.all(
                      color: _isHovered ? AppColors.accent : AppColors.primary.withValues(alpha: 0.4),
                      width: 1.5,
                    )
                  : null,
              boxShadow: [
                BoxShadow(
                  color: widget.isOutlined
                      ? (_isHovered ? AppColors.primaryGlow : Colors.transparent)
                      : (_isHovered ? AppColors.cyanGlow : AppColors.primaryGlow),
                  blurRadius: _isHovered ? 18 : 8,
                  offset: Offset(0, _isHovered ? 6 : 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(
                    widget.icon,
                    size: 18,
                    color: widget.isOutlined
                        ? (_isHovered ? AppColors.accent : AppColors.textPrimary)
                        : Colors.white,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  widget.text,
                  style: AppTextStyles.button.copyWith(
                    color: widget.isOutlined
                        ? (_isHovered ? AppColors.accent : AppColors.textPrimary)
                        : Colors.white,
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
