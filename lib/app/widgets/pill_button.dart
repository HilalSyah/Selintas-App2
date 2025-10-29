import 'package:flutter/material.dart';
import 'package:selintas/app/value/appcolors.dart';

class PillButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;

  const PillButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.backgroundColor = AppColors.B8B8B8,
    this.textColor = AppColors.F00000,
    this.borderColor = AppColors.F00000,
  }) : super(key: key);

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool _isPressed = false;

  void _handleTap() async {
    setState(() => _isPressed = true);

    // 🔹 delay lebih singkat, biar animasi klik lebih cepat
    await Future.delayed(const Duration(milliseconds: 200));

    setState(() => _isPressed = false);
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150), // transisi halus
        transform: Matrix4.translationValues(
          0,
          _isPressed ? 5 : 0, // geser ke bawah pas ditekan
          0,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: widget.borderColor,
            width: 3,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
          boxShadow: _isPressed
              ? [] // pas ditekan, shadow hilang
              : const [
            BoxShadow(
              color: AppColors.F00000,
              offset: Offset(1, 5),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.text,
              style: TextStyle(
                color: widget.textColor,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            if (widget.icon != null) ...[
              const SizedBox(width: 8),
              Icon(widget.icon, color: widget.textColor, size: 22),
            ],
          ],
        ),
      ),
    );
  }
}
