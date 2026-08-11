import 'package:battle_pass/src/core/di/di_container.dart';
import 'package:battle_pass/src/core/di/di_provider.dart';
import 'package:battle_pass/src/core/navigation/create_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BattlePassApp extends StatefulWidget {
  const BattlePassApp({required this.dependencies, super.key});

  final DIContainer dependencies;

  @override
  State<BattlePassApp> createState() => _BattlePassAppState();
}

class _BattlePassAppState extends State<BattlePassApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DIProvider(
      container: widget.dependencies,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Battle Pass',
        routerConfig: _router,
      ),
    );
  }
}
