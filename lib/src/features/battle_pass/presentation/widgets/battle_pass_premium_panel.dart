import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumPanel extends StatelessWidget {
  const BattlePassPremiumPanel({required this.season, super.key});

  final BattlePassSeason season;

  bool get _isLocked => !season.premium.isPurchased;
  bool get _isMaxLevel => season.progress.hasReachedMaxLevel;

  @override
  Widget build(BuildContext context) {
    if (_isLocked) {
      return SizedBox(
        width: 605,
        height: 690,
        child: Image.asset(
          BattlePassAssets.premiumLockedPanel,
          fit: BoxFit.fill,
          filterQuality: FilterQuality.high,
        ),
      );
    }

    return SizedBox(
      width: 605,
      height: 717,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            bottom: 27,
            child: Image.asset(
              BattlePassAssets.levelUpPanel,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned(
            left: 125,
            top: 367,
            width: 400,
            child: _PanelTitle(
              title: 'Повышение уровня',
              subtitle:
                  'Повышай уровень боевого\nпропуска и забирай новые награды!',
            ),
          ),
          Positioned(
            left: 125,
            top: 520,
            width: 400,
            height: 100,
            child: _PrimaryActionButton(isEnabled: !_isMaxLevel),
          ),
          if (_isMaxLevel)
            const Positioned(
              left: 125,
              top: 643,
              width: 400,
              height: 74,
              child: _ClaimAllButton(),
            ),
        ],
      ),
    );
  }
}

class _PanelTitle extends StatelessWidget {
  const _PanelTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: BattlePassDesign.semibold36(BattlePassDesign.gold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: BattlePassDesign.medium26(
            BattlePassDesign.primaryText.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}

class _PrimaryActionButton extends StatelessWidget {
  const _PrimaryActionButton({required this.isEnabled});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: isEnabled
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFEFCB4C), Color(0xFFDE8029)],
              )
            : null,
        color: isEnabled
            ? null
            : BattlePassDesign.primaryText.withValues(alpha: 0.1),
        boxShadow: isEnabled
            ? const [
                BoxShadow(
                  color: Color(0xB3FF8A00),
                  blurRadius: 41.5,
                  offset: Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Center(
        child: isEnabled
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.north_rounded,
                    size: 40,
                    color: BattlePassDesign.darkText,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Повысить уровень',
                    style: BattlePassDesign.medium30(BattlePassDesign.darkText),
                  ),
                ],
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Достигнут максимальный\nуровень',
                  textAlign: TextAlign.center,
                  style: BattlePassDesign.medium22(
                    BattlePassDesign.primaryText.withValues(alpha: 0.3),
                  ),
                ),
              ),
      ),
    );
  }
}

class _ClaimAllButton extends StatelessWidget {
  const _ClaimAllButton();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF56B877), Color(0xFF449660)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0xB33BCF6C),
            blurRadius: 45.1,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BattlePassCrown(
              color: BattlePassDesign.primaryText,
              size: 30,
            ),
            const SizedBox(width: 12),
            Text('Забрать все награды', style: BattlePassDesign.medium30()),
          ],
        ),
      ),
    );
  }
}
