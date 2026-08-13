# Architecture

Status: data/state, domain, routing and dependency wiring implemented; all three required primary-screen states are runtime-switchable; Stage 7 navigation and Stage 7A responsive landscape composition are implemented and device-verified; Stage 8 QA awaits approval.

VS Code запуск настроен через `.vscode/launch.json`: конфигурации `Battle Pass (Debug)`, `Battle Pass (Profile)` и `Battle Pass (Release)` используют единый entrypoint `lib/main.dart` и соответствующие Flutter modes.

## Application Entry Point

`lib/main.dart` фиксирует landscape orientations, включает immersive system UI, создаёт app dependencies через `createAppDependencies()` и передаёт контейнер в `BattlePassApp`. App создаёт `GoRouter` один раз, размещает `DIProvider` над `MaterialApp.router` и освобождает router в `dispose`.

## Navigation

Используется прямой `go_router` config без собственной route hierarchy и code generation. Корневой `/` route оборачивает `BattlePassPage` в route-owned `BattlePassProvider`; `/tasks`, `/battle-pass-closed` и `/host-feature/:featureId` открывают самостоятельные fallback pages без дублирования Battle Pass Cubit. Tasks и host pages используют `pop`, когда открыты из Battle Pass, и возвращаются на `/` через `go`, если были открыты напрямую.

## Feature Boundaries

- `src/app/` — app shell и единый composition root;
- `src/core/di/` — typed dependency registry, marker contracts и widget access;
- `src/core/bloc/` — общий provider composition helper;
- `src/core/navigation/` — прямой `GoRouter` config;
- `src/features/battle_pass/data/` — data source contract, mock implementation и demo scenarios;
- `src/features/battle_pass/domain/` — server-shaped domain graph и чистые операции;
- `src/features/battle_pass/application/` — Cubit, state и route-level provider;
- `src/features/battle_pass/presentation/` — route-level pages, responsive design-coordinate composition, layout profiles и сгруппированные UI widgets;
- `src/features/tasks/presentation/` — минимальная route-level Tasks page, покрывающая required navigation fallback.

## State Management

`BattlePassCubit` владеет выбранным `BattlePassMockScenario`, mutable-through-immutable-operations `BattlePassSeason` и выбранной reward card. Initial scenario — `premiumNotPurchased`; выбор любого scenario, включая текущий, сбрасывает локальные взаимодействия к исходному mock response. Reward rail offset не является application state и принадлежит presentation `ScrollController`.

Каждый Cubit должен находиться в `application/cubit/<name>_cubit/`, а Cubit, state и provider — в отдельных файлах. Возле Cubit обязательны feature-named typedefs для `BlocBuilder`, `BlocListener`, generic `BlocSelector<T>` и static context accessor `i(BuildContext)`.

`BattlePassProvider` получает `BattlePassDataSource` из DI и создаёт screen-scoped Cubit через `BlocWrapper.single`. Cubits не регистрируются как DI singletons. `BlocWrapper.multi` подготовлен для нескольких route-owned providers без ручной вложенности.

`BattlePassState` разделяет локальный demo scenario, production-facing `BattlePassSeason` и UI-only `selectedRewardId`. Screen выбирает season и selection одним record selector; scenario enum доступен только demo control и не участвует в production-facing visual branching. Cubit exposes safe no-op intents для purchase, level-up, selection и single/all claim; прокрутка rail не загрязняет Cubit.

## Data Flow

1. Composition root регистрирует `BattlePassDataSource` через `BattlePassMockDataSource`.
2. Router открывает root route и создаёт `BattlePassProvider`.
3. Provider разрешает data source через `context.readDependency<T>()` и создаёт Cubit.
4. Cubit передаёт выбранный scenario в data source.
5. Data source создаёт согласованный `BattlePassSeason`; domain model вычисляет derived facts и чистые преобразования.
6. Cubit публикует `BattlePassState`; screen выбирает `season` и reward selection, вычисляет visual state из domain facts и рендерит соответствующую композицию.
7. Button/card taps отправляют intents в Cubit. Cubit вызывает pure `BattlePassSeason` operations, которые покупают premium, повышают уровень или меняют nested reward statuses, и игнорирует недопустимые повторы.
8. Долгое нажатие открывает demo dialog; выбор отправляет `selectScenario` в Cubit и загружает новый coherent mock response, сбрасывая interaction state.

## Presentation Composition

`BattlePassPage` нормализует viewport к design-height `1080`, отключает system text scaling и вычисляет `BattlePassLayoutMetrics` для `wide`, `regular` или `compact` landscape profile. Reference `2320 × 1080` сохраняет точные Figma coordinates на wide viewport; regular/compact profiles перераспределяют ширины и локально уменьшают регионы, сохраняя все зоны без root scroll. Корневая композиция построена через `Row`/`Column`/`Expanded`; `Stack` применяется только для background, overlays, clipped layered art и pinned reward elements.

Route-level UI каждой feature находится в `presentation/pages/`. Каждый именованный Widget-класс хранится в отдельном файле и имеет публичное feature-prefixed имя; приватными рядом с владельцем остаются только `State`, `CustomPainter`, callbacks/getters и file-local constants. Общие небольшие Battle Pass components лежат непосредственно в `widgets/`, а составные области сгруппированы в `widgets/hero/`, `widgets/premium_panel/`, `widgets/rewards/` и `widgets/task_card/`.

Концептуальные widgets отвечают за background, header, state-driven hero, premium panel, task card и reward rail. `BattlePassViewState` вычисляется из `BattlePassSeason.premium`, progress и statuses текущих rewards; presentation не знает demo enum. Reward cards создаются из state-specific visual-data lists, а повторяющиеся crown badge, level markers, claim states и rail arrows переиспользуются. Сложные navigation/premium/round-button components используют сохранённые composite PNG; hero, task и rewards собираются из original raster fills и Flutter primitives. Figma status/cutout overlay не рендерится: Android system chrome прозрачен, а внешний Flutter/window backdrop продолжает цвет sidebar под системными областями.

Официальный Google Fonts variable asset `Geologica` зарегистрирован локально вместе с OFL license; weights 400/500/600 и Roman axes используются через shared feature typography constants. Presentation зависит от Cubit только через `BattlePassSeason` selector. Невидимый wrapper открывает demo-selector долгим нажатием и не изменяет размеры canvas.

Motion остаётся presentation-only: hero, premium panel и task card используют общий keyed dissolve внутри стабильных region bounds; reward progress tween-ится внутри lazy rail overlay. Explicit controllers управляют только glow intensity locked hero, enabled CTA и claimable large rewards. `MediaQuery.disableAnimations` и `TickerMode` останавливают loops, snap использует `jumpTo`, а static reference-state сохраняется; Cubit, domain и mock contract не знают об animation lifecycle.

`BattlePassPressable` даёт существующим Figma hit areas общие semantics, scale/overlay press feedback и disabled behavior. Locked premium CTA вызывает purchase; purchased CTA — level-up; reward cards — selection; доступные large cards/final reward — single claim; max panel — claim-all. Reward rail — horizontal `CustomScrollView` с lazy `SliverList.builder`: drag снапится к ближайшему reward offset, стрелки сдвигают на один data item и скрываются на границах, final reward закреплён справа. Reward progress интерполируется от Figma width `821` к `2072` по достигнутому уровню. Task action открывает `/tasks`, Close — `/battle-pass-closed`, а sidebar/info controls ведут на минимальные host fallback destinations.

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
lib/
  main.dart
  src/
    app/
    core/
      bloc/
      di/
      navigation/
    features/
      battle_pass/
        application/cubit/battle_pass_cubit/
        data/
        domain/
        presentation/
          design/
          model/
          pages/
            battle_pass_page.dart
            battle_pass_closed_page.dart
            host_feature_placeholder_page.dart
          widgets/
            battle_pass_background.dart
            battle_pass_responsive_layout.dart
            battle_pass_primary_column.dart
            battle_pass_crown.dart
            battle_pass_demo_scenario_control.dart
            battle_pass_header.dart
            battle_pass_pressable.dart
            battle_pass_sidebar.dart
            battle_pass_state_transition.dart
            hero/
            premium_panel/
            rewards/
              model/
            task_card/
      tasks/
        presentation/pages/tasks_page.dart
test/
  src/features/battle_pass/
    data/
    domain/
```

## Platform and Package Configuration

- Dart package: `battle_pass`.
- Targets: Android and iOS.
- Runtime dependencies: Flutter SDK, `flutter_bloc` 9.1.1 and `go_router` 17.5.0.
- Dev dependencies: `flutter_test` and `flutter_lints` 6.0.0.
- Bundled font: official Google Fonts `Geologica` variable TTF under SIL OFL 1.1.
- Runtime orientation: landscape left/right with immersive system UI.
- Android activity использует `sensorLandscape`; iOS phone/iPad declarations содержат только landscape orientations.
- VS Code launch targets: Debug, Profile и Release → `lib/main.dart` в соответствующем Flutter mode.
