import 'package:flutter/material.dart';

enum CalculatorButtonType { number, operator, action, equals }

class CalculatorButton extends StatefulWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = CalculatorButtonType.number,
    this.accentColor,
    this.icon,
    this.expanded = false,
  });

  final String label;
  final VoidCallback onPressed;
  final CalculatorButtonType type;
  final Color? accentColor;
  final IconData? icon;
  final bool expanded;

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = widget.accentColor ?? colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = switch (widget.type) {
      CalculatorButtonType.number => colorScheme.surfaceContainerHigh,
      CalculatorButtonType.operator => accent.withValues(alpha: isDark ? 0.28 : 0.14),
      CalculatorButtonType.action => colorScheme.surfaceContainerHighest,
      CalculatorButtonType.equals => accent,
    };

    final foregroundColor = switch (widget.type) {
      CalculatorButtonType.equals => Colors.white,
      CalculatorButtonType.operator => accent,
      _ => colorScheme.onSurface,
    };

    final child = AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      transform: Matrix4.identity()
        ..translateByDouble(0, (_isPressed || _isHovered) ? -2 : 0, 0, 1.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: widget.type == CalculatorButtonType.equals
              ? accent.withValues(alpha: 0.5)
              : colorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
        boxShadow: [
          if (widget.type == CalculatorButtonType.equals || _isHovered)
            BoxShadow(
              color: accent.withValues(alpha: _isHovered ? 0.28 : 0.18),
              blurRadius: _isHovered ? 18 : 10,
              offset: const Offset(0, 6),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: widget.onPressed,
          onHighlightChanged: (pressed) => setState(() => _isPressed = pressed),
          child: Center(
            child: widget.icon != null
                ? Icon(widget.icon, color: foregroundColor, size: 22)
                : Text(
                    widget.label,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: foregroundColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: widget.expanded
          ? Row(
              children: [
                Expanded(flex: 2, child: child),
                const Spacer(),
              ],
            )
          : child,
    );
  }
}
