import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_marker.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_level_marker_entry.dart';
import 'package:flutter/material.dart';

class BattlePassLevelMarkers extends StatelessWidget {
  const BattlePassLevelMarkers({required this.entries, super.key});

  final List<BattlePassLevelMarkerEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final entry in entries)
          Positioned(
            left: entry.left,
            top: 300,
            width: 60,
            height: 60,
            child: BattlePassLevelMarker(
              level: '${entry.level}',
              active: entry.active,
            ),
          ),
      ],
    );
  }
}
