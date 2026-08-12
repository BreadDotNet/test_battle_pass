# Architecture

Status: data/state, domain, routing and dependency-wiring foundations implemented; Figma specification extracted; presentation pending.

VS Code запуск настроен через `.vscode/launch.json`: конфигурации `Battle Pass (Debug)`, `Battle Pass (Profile)` и `Battle Pass (Release)` используют единый entrypoint `lib/main.dart` и соответствующие Flutter modes.

## Application Entry Point

`lib/main.dart` создаёт app dependencies через `createAppDependencies()` и передаёт контейнер в `BattlePassApp`. App создаёт `GoRouter` один раз, размещает `DIProvider` над `MaterialApp.router` и освобождает router в `dispose`.

## Navigation

Используется прямой `go_router` config без собственной route hierarchy и code generation. Сейчас зарегистрирован только корневой `/` route. Его builder оборачивает `BattlePassPlaceholderScreen` в route-owned `BattlePassProvider`.

Обязательный переход на экран «Задания» ещё не реализован. Tasks route и back navigation должны быть добавлены вместе с соответствующей workflow-стадией, а не как пустая преждевременная декларация.

## Feature Boundaries

- `src/app/` — app shell и единый composition root;
- `src/core/di/` — typed dependency registry, marker contracts и widget access;
- `src/core/bloc/` — общий provider composition helper;
- `src/core/navigation/` — прямой `GoRouter` config;
- `src/features/battle_pass/data/` — data source contract, mock implementation и demo scenarios;
- `src/features/battle_pass/domain/` — server-shaped domain graph и чистые операции;
- `src/features/battle_pass/application/` — Cubit, state и route-level provider;
- `src/features/battle_pass/presentation/` — временный bootstrap placeholder.

## State Management

`BattlePassCubit` владеет выбранным `BattlePassMockScenario` и соответствующим `BattlePassSeason`. Initial scenario — `premiumNotPurchased`; повторный выбор игнорируется, остальные переходы синхронно заменяют season data.

Каждый Cubit должен находиться в `application/cubit/<name>_cubit/`, а Cubit, state и provider — в отдельных файлах. Возле Cubit обязательны feature-named typedefs для `BlocBuilder`, `BlocListener`, generic `BlocSelector<T>` и static context accessor `i(BuildContext)`.

`BattlePassProvider` получает `BattlePassDataSource` из DI и создаёт screen-scoped Cubit через `BlocWrapper.single`. Cubits не регистрируются как DI singletons. `BlocWrapper.multi` подготовлен для нескольких route-owned providers без ручной вложенности.

`BattlePassState` разделяет локальный demo scenario и production-facing `BattlePassSeason`. Widgets ещё не читают state; presentation binding относится к Stage 5.

## Data Flow

1. Composition root регистрирует `BattlePassDataSource` через `BattlePassMockDataSource`.
2. Router открывает root route и создаёт `BattlePassProvider`.
3. Provider разрешает data source через `context.readDependency<T>()` и создаёт Cubit.
4. Cubit передаёт выбранный scenario в data source.
5. Data source создаёт согласованный `BattlePassSeason`; domain model вычисляет derived facts и чистые преобразования.
6. Cubit публикует `BattlePassState`; будущий UI рендерит `season` и отправляет intents обратно в Cubit.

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
          battle_pass_placeholder_screen.dart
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
- VS Code launch targets: Debug, Profile и Release → `lib/main.dart` в соответствующем Flutter mode.
