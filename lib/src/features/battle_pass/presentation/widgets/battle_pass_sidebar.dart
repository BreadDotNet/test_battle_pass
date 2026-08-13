import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassSidebar extends StatelessWidget {
  const BattlePassSidebar({
    required this.onBattlePassPressed,
    required this.onOpenHostFeature,
    super.key,
  });

  final VoidCallback onBattlePassPressed;
  final ValueChanged<String> onOpenHostFeature;

  static const _destinations = [
    (top: 50.0, id: 'event', label: 'Открыть Ивент'),
    (top: 228.0, id: '', label: 'Battle Pass открыт'),
    (top: 406.0, id: 'newcomer-calendar', label: 'Открыть Календарь новичка'),
    (top: 584.0, id: 'after-lessons', label: 'Открыть После уроков'),
    (top: 762.0, id: 'invite-friend', label: 'Открыть Пригласи друга'),
    (top: 940.0, id: 'promo-code', label: 'Открыть Промокод'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ExcludeSemantics(
            child: Image(
              image: AssetImage(BattlePassAssets.sidebarTexture),
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              filterQuality: FilterQuality.high,
            ),
          ),
          OverflowBox(
            alignment: Alignment.centerRight,
            minWidth: 295,
            maxWidth: 295,
            child: SizedBox(
              width: 295,
              height: 1080,
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: ExcludeSemantics(
                      child: Image(
                        image: AssetImage(BattlePassAssets.sidebar),
                        fit: BoxFit.fill,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                  for (final destination in _destinations)
                    Positioned(
                      left: 155,
                      top: destination.top,
                      width: 120,
                      height: 120,
                      child: BattlePassPressable(
                        semanticLabel: destination.label,
                        borderRadius: BorderRadius.circular(20),
                        onPressed: destination.id.isEmpty
                            ? onBattlePassPressed
                            : () => onOpenHostFeature(destination.id),
                        child: const SizedBox.expand(),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
