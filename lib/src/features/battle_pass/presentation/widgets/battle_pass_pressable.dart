import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassPressable extends StatefulWidget {
  const BattlePassPressable({
    required this.child,
    required this.onPressed,
    this.semanticLabel,
    this.borderRadius = const BorderRadius.all(Radius.circular(30)),
    super.key,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final String? semanticLabel;
  final BorderRadius borderRadius;

  @override
  State<BattlePassPressable> createState() => _BattlePassPressableState();
}

class _BattlePassPressableState extends State<BattlePassPressable> {
  bool _isPressed = false;

  bool get _isEnabled => widget.onPressed != null;

  void _setPressed(bool value) {
    if (!_isEnabled || _isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 100);

    return Semantics(
      button: true,
      enabled: _isEnabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onPressed,
        onTapDown: _isEnabled ? (_) => _setPressed(true) : null,
        onTapUp: _isEnabled ? (_) => _setPressed(false) : null,
        onTapCancel: _isEnabled ? () => _setPressed(false) : null,
        child: AnimatedScale(
          scale: _isPressed ? 0.97 : 1,
          duration: duration,
          curve: Curves.easeOut,
          child: ClipRRect(
            borderRadius: widget.borderRadius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                widget.child,
                IgnorePointer(
                  child: AnimatedContainer(
                    duration: duration,
                    color: _isPressed
                        ? BattlePassDesign.primaryText.withValues(alpha: 0.1)
                        : Colors.transparent,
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
