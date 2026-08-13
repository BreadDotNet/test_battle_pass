# Architecture

Status: data/state, domain, routing and dependency wiring implemented; Figma specification extracted; all three required primary-screen states are runtime-switchable and use Stage 6 presentation motion.

VS Code запуск настроен через `.vscode/launch.json`: конфигурации `Battle Pass (Debug)`, `Battle Pass (Profile)` и `Battle Pass (Release)` используют единый entrypoint `lib/main.dart` и соответствующие Flutter modes.

## Application Entry Point

`lib/main.dart` фиксирует landscape orientations, включает immersive system UI, создаёт app dependencies через `createAppDependencies()` и передаёт контейнер в `BattlePassApp`. App создаёт `GoRouter` один раз, размещает `DIProvider` над `MaterialApp.router` и освобождает router в `dispose`.

## Navigation

Используется прямой `go_router` config без собственной route hierarchy и code generation. Сейчас зарегистрирован только корневой `/` route. Его builder оборачивает `BattlePassScreen` в route-owned `BattlePassProvider`.

Обязательный переход на экран «Задания» ещё не реализован. Tasks route и back navigation должны быть добавлены вместе с соответствующей workflow-стадией, а не как пустая преждевременная декларация.

## Feature Boundaries

- `src/app/` — app shell и единый composition root;
- `src/core/di/` — typed dependency registry, marker contracts и widget access;
- `src/core/bloc/` — общий provider composition helper;
- `src/core/navigation/` — прямой `GoRouter` config;
- `src/features/battle_pass/data/` — data source contract, mock implementation и demo scenarios;
- `src/features/battle_pass/domain/` — server-shaped domain graph и чистые операции;
- `src/features/battle_pass/application/` — Cubit, state и route-level provider;
- `src/features/battle_pass/presentation/` — fixed-canvas screen, design constants и концептуальные static UI widgets.

## State Management

`BattlePassCubit` владеет выбранным `BattlePassMockScenario`, mutable-through-immutable-operations `BattlePassSeason`, выбранной reward card и двухпозиционным reward rail page. Initial scenario — `premiumNotPurchased`; выбор любого scenario, включая текущий, сбрасывает локальные взаимодействия к исходному mock response.

Каждый Cubit должен находиться в `application/cubit/<name>_cubit/`, а Cubit, state и provider — в отдельных файлах. Возле Cubit обязательны feature-named typedefs для `BlocBuilder`, `BlocListener`, generic `BlocSelector<T>` и static context accessor `i(BuildContext)`.

`BattlePassProvider` получает `BattlePassDataSource` из DI и создаёт screen-scoped Cubit через `BlocWrapper.single`. Cubits не регистрируются как DI singletons. `BlocWrapper.multi` подготовлен для нескольких route-owned providers без ручной вложенности.

`BattlePassState` разделяет локальный demo scenario, production-facing `BattlePassSeason` и UI-only `rewardRailPage`/`selectedRewardId`. Screen выбирает season и два interaction fields одним record selector; scenario enum доступен только demo control и не участвует в production-facing visual branching. Cubit exposes safe no-op intents для purchase, level-up, selection, single/all claim и rail navigation.

## Data Flow

1. Composition root регистрирует `BattlePassDataSource` через `BattlePassMockDataSource`.
2. Router открывает root route и создаёт `BattlePassProvider`.
3. Provider разрешает data source через `context.readDependency<T>()` и создаёт Cubit.
4. Cubit передаёт выбранный scenario в data source.
5. Data source создаёт согласованный `BattlePassSeason`; domain model вычисляет derived facts и чистые преобразования.
6. Cubit публикует `BattlePassState`; screen выбирает `season`, rail page и reward selection, вычисляет visual state из domain facts и рендерит соответствующую композицию.
7. Button/card taps отправляют intents в Cubit. Cubit вызывает pure `BattlePassSeason` operations, которые покупают premium, повышают уровень или меняют nested reward statuses, и игнорирует недопустимые повторы.
8. Долгое нажатие открывает demo dialog; выбор отправляет `selectScenario` в Cubit и загружает новый coherent mock response, сбрасывая interaction state.

## Presentation Composition

`BattlePassScreen` центрирует fixed `2320 × 1080` canvas через `FittedBox(BoxFit.contain)`. Letterboxing сохраняет aspect ratio; independent responsive reflow отсутствует. Canvas использует `Stack`, потому что исходный Figma-frame построен на свободных layered coordinates и clipping.

Концептуальные widgets отвечают за background, header, state-driven hero, premium panel, task card и reward rail. `BattlePassViewState` вычисляется из `BattlePassSeason.premium`, progress и statuses текущих rewards; presentation не знает demo enum. Reward cards создаются из state-specific visual-data lists, а повторяющиеся crown badge, level markers, claim states и rail arrows переиспользуются. Сложные navigation/premium/round-button components используют сохранённые composite PNG; hero, task и rewards собираются из original raster fills и Flutter primitives. Figma status/cutout overlay не рендерится: Android system chrome прозрачен, а внешний Flutter/window backdrop продолжает цвет sidebar под системными областями.

Официальный Google Fonts variable asset `Geologica` зарегистрирован локально вместе с OFL license; weights 400/500/600 и Roman axes используются через shared feature typography constants. Presentation зависит от Cubit только через `BattlePassSeason` selector. Невидимый wrapper открывает demo-selector долгим нажатием и не изменяет размеры canvas.

Motion остаётся presentation-only: hero, premium panel и task card используют общий keyed dissolve внутри неизменных `Positioned` bounds; reward rail отдельно cross-fade-ит structural locked/purchased layouts и сохраняет purchased layout между reward/max states, чтобы `TweenAnimationBuilder` плавно расширял progress. Explicit controllers управляют только glow intensity locked hero, enabled CTA и claimable large rewards. `MediaQuery.disableAnimations` и `TickerMode` останавливают loops и оставляют reference-state; Cubit, domain и mock contract не знают об animation lifecycle.

`BattlePassPressable` даёт существующим Figma hit areas общие semantics, scale/overlay press feedback и disabled behavior. Locked premium CTA вызывает purchase; purchased CTA — level-up; reward cards — selection; доступные large cards/final reward — single claim; max panel — claim-all; arrows сдвигают rail на один `234 px` slot. Reward progress интерполируется от Figma width `821` к `2072` по достигнутому уровню. Task action/navigation остаётся Stage 7; root Close не вызывает exit или фиктивный pop, пока у route нет подтверждённого parent destination.

## Dependency Injection

Custom DI намеренно минимален:

- `Dependency`, `Service`, `DataSource` и `Repository` — marker contracts;
- `DIContainer.register<T>()` регистрирует зависимость по явному contract type и отклоняет duplicate registration;
- `DIContainer.get<T>()` возвращает typed dependency или выбрасывает `StateError`;
- `DIProvider` размещает container в widget tree;
- `context.readDependency<T>()` выполняет non-listening lookup.

Контейнер имеет один app scope и не реализует parent lookup, disposal callbacks или runtime replacement. Регистрация выполняется только в `createAppDependencies()`. Внешний DI framework не используется.

## Mock / Repository Boundary

`BattlePassDataSource` — DI-ready data contract. `BattlePassMockDataSource` реализует его и генерирует три server-like response для обязательных сценариев. Repository, transport DTO и mapper не создавались: реального transport/parsing или второй data composition boundary нет.

## Model Choices

Server-facing контракт находится в корневом README. Dart model graph:

- `BattlePassSeason` — сезон и коллекция уровней;
- `BattlePassPremium` — premium access и offer labels;
- `BattlePassProgress` — текущий/max level и XP с derived max/fraction;
- `BattlePassLevel` — уровень и коллекция reward tracks;
- `BattlePassRewardTrack` — именованная дорожка наград с признаком premium access;
- `BattlePassReward` — kind, content, amount и explicit status.

Каждая сущность и enum находятся в отдельном файле, а `battle_pass.dart` служит barrel export. Domain entities — открытые immutable-классы: `final`-поля, defensive unmodifiable collections, value equality, `copyWith` и чистые claim/replace operations.

## Evolution Boundary

Текущая модель поддерживает линейные уровни, несколько reward tracks, lookup/claim награды и lifecycle сезона. Auto-claim, prerequisites, post-max rewards, multiple premium tiers, challenges/XP accrual и sector graph не добавлены без продуктовых правил.

## Error Handling

Loading/error state отсутствует, потому что mock source локальный и синхронный. DI конфигурационные ошибки fail fast через `StateError`; отсутствие `DIProvider` создаёт понятный `FlutterError`. GoRouter использует стандартную обработку неизвестного location до появления требований к error page.

## Testing Strategy

Автоматические тесты минимальны и ограничены data/domain слоями. Domain tests проверяют ключевые invariants, value semantics и чистые преобразования; data test проверяет контракт и согласованность трёх mock responses. DI, Cubit, routing, widget и presentation tests не добавляются, пока пользователь явно не изменит политику.

## Folder Structure

```text
.vscode/
  launch.json
lib/
  main.dart
  src/
    app/
      app.dart
      composition_root.dart
    core/
      bloc/
        bloc_wrapper.dart
      di/
        dependency.dart
        di_container.dart
        di_provider.dart
      navigation/
        create_router.dart
    features/
      battle_pass/
        application/
          cubit/
            battle_pass_cubit/
              battle_pass_cubit.dart
              battle_pass_provider.dart
              battle_pass_state.dart
        data/
          battle_pass_data_source.dart
          battle_pass_mock_data_source.dart
          battle_pass_mock_scenario.dart
        domain/
          battle_pass.dart
          battle_pass_level.dart
          battle_pass_premium.dart
          battle_pass_progress.dart
          battle_pass_reward.dart
          battle_pass_reward_track.dart
          battle_pass_season.dart
          premium_status.dart
          reward_kind.dart
          reward_status.dart
          internal/
            list_equality.dart
        presentation/
          battle_pass_screen.dart
          design/
            battle_pass_assets.dart
            battle_pass_design.dart
            battle_pass_motion.dart
          model/
            battle_pass_view_state.dart
          widgets/
            battle_pass_background.dart
            battle_pass_crown.dart
            battle_pass_demo_scenario_control.dart
            battle_pass_header.dart
            battle_pass_hero.dart
            battle_pass_locked_hero.dart
            battle_pass_premium_panel.dart
            battle_pass_pressable.dart
            battle_pass_rewards.dart
            battle_pass_state_transition.dart
            battle_pass_task_card.dart
test/
  src/features/battle_pass/
    data/
      battle_pass_mock_data_source_test.dart
    domain/
      battle_pass_entities_test.dart
```

## Platform and Package Configuration

- Dart package: `battle_pass`.
- Targets: Android and iOS.
- Runtime dependencies: Flutter SDK, `flutter_bloc` 9.1.1 and `go_router` 17.5.0.
- Dev dependencies: `flutter_test` and `flutter_lints` 6.0.0.
- Bundled font: official Google Fonts `Geologica` variable TTF under SIL OFL 1.1.
- Runtime orientation: landscape left/right with immersive system UI.
- VS Code launch targets: Debug, Profile и Release → `lib/main.dart` в соответствующем Flutter mode.
