import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

class AccentButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const AccentButton(this.label, this.onTap, {super.key});

  @override
  State<AccentButton> createState() => _AccentButtonState();
}

class _AccentButtonState extends State<AccentButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: FilledButton(
          onPressed: widget.onTap,
          style: FilledButton.styleFrom(
            backgroundColor: _isHovered ? AppColors.accent.withOpacity(0.9) : AppColors.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            elevation: _isHovered ? 8 : 0,
            shadowColor: AppColors.accent.withOpacity(0.4),
          ),
          child: Text(widget.label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
