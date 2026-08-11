# Workflow

Current stage: 3
Status: waiting-for-user

## Stages

- [x] 0. Assignment analysis
- [x] 1. Project bootstrap
- [x] 2. Architecture and data contract
- [ ] 3. Figma design extraction
- [ ] 4. Static primary UI
- [ ] 5. State and scenarios
- [ ] 6. Interactions and animations
- [ ] 7. Secondary / optional scope
- [ ] 8. QA and tests
- [ ] 9. Delivery documentation

## Current Stage

Goal: извлечь из Figma точную и долговечную design specification для всех обязательных состояний, не реализуя экран.

Acceptance:

- подтверждён актуальный Figma-источник и изучены все обязательные primary-screen states;
- в `design/README.md` записаны точные размеры, layout, typography, colors, radii, shadows и component values;
- различия состояний, scroll/overflow behavior и ambiguities явно описаны;
- доступные reference screenshots и assets сохранены в `design/`;
- никакая детальная Flutter-вёрстка не выполнялась.

Notes:

- Stage 3 не начинать без явного одобрения пользователя после ручной проверки Stage 2.
- Для Stage 3 пользователь должен предоставить или подтвердить актуальный Figma-источник.
- Stage 3 только документирует дизайн; реализация UI относится к Stage 4.

## Completed Stages

### Stage 0 — Assignment analysis (2026-08-11)

- Полностью изучены обе страницы `flutter_test_task.pdf`.
- Зафиксированы required и optional scope, ограничения, требования к дизайну и данным, критерии оценки, правила сдачи и политика использования ИИ.
- Неопределённости сохранены без скрытых предположений.
- Созданы root README skeleton, `AGENTS.md`, `ai-context/` и начальная design-документация.
- Flutter-проект, приложение, архитектура, mock-данные и UI не создавались; Figma не открывался.

### Stage 1 — Project bootstrap (2026-08-11)

- Повторно прочитаны текущие документы и проверено отсутствие ранее созданного Flutter-кода.
- Создан Flutter 3.44.9 stable проект `battle_pass` для Android и iOS.
- Counter app заменён минимальными `main.dart`, app shell и feature placeholder.
- Добавлен только обязательный runtime dependency `flutter_bloc`; `go_router`, `equatable`, DI, networking, persistence и code generation не добавлялись.
- Добавлен осмысленный widget smoke test placeholder-экрана.
- Успешно выполнены `dart format --set-exit-if-changed lib test`, `flutter analyze` и `flutter test`.
- Контракт данных, Cubit, mock-данные, навигация и Figma UI не реализовывались.

### Stage 2 — Architecture and data contract (2026-08-11)

- Повторно прочитаны текущие документы и Flutter-код; конфликтующих ручных изменений не обнаружено.
- Proto-подобный server-facing контракт со всеми полями, вложенностями и лимитами repeated-массивов помещён непосредственно в корневой README.
- Добавлены модели сезона, premium access, progress, levels и rewards с derived getters для premium/max-level/progress.
- Concrete mock source создаёт три согласованных сценария: premium not purchased, premium purchased with available reward и maximum level.
- `BattlePassCubit` хранит demo-сценарий отдельно от server-shaped season data и детерминированно меняет mock response.
- Cubit подключён через `BlocProvider`, но UI оставлен bootstrap placeholder.
- Не добавлялись repository interface, transport DTO, use cases, `equatable` или новые dependencies.
- Успешно выполнены `dart format --set-exit-if-changed lib test`, `flutter analyze` и 4 теста через `flutter test`.
- Figma, детальная вёрстка, UI scenario switch и навигация не реализовывались.

#### Amendment — Extensible domain entities (2026-08-11)

- Исследованы распространённые операции и направления развития Battle Pass: получение награды, free/premium access, сезонный lifecycle, несколько reward tracks, auto-claim, зависимости, post-max rewards и нелинейные пути.
- Текущая линейная модель сохранена в рамках задания; неподтверждённые auto-claim, dependency graph, post-max progression, multi-tier entitlement и sector map не реализованы.
- Каждая сущность и enum перенесены в отдельный файл; `battle_pass.dart` оставлен barrel export.
- Domain entities оставлены открытыми классами с `final`-полями, value equality, неизменяемыми коллекциями, `copyWith` и чистыми операциями claim/replace.
- Free/premium списки уровня заменены на обобщённый `BattlePassRewardTrack`; в сезон добавлены границы lifecycle и безопасный поиск/замена вложенной награды.
- Mock source и server-facing README contract приведены к новой модели.
- По решению пользователя автоматические тесты минимальны и ограничены data/domain слоями; application/widget тесты удалены из текущего набора.
- `dart format lib test`, `flutter analyze` и 4 data/domain теста через `flutter test` прошли успешно.
- Текущая стадия не изменена: Stage 3 по-прежнему ожидает отдельного разрешения и Figma-источника; UI/Figma не затрагивались.

#### Amendment — Routing, DI and Cubit conventions (2026-08-11)

- Добавлен `go_router` 17.5.0; app shell переведён на `MaterialApp.router` с единственным корневым Battle Pass route.
- Добавлен минимальный typed `DIContainer` без scopes/disposal, `DIProvider`, context extension и marker-контракты dependency/service/data source/repository.
- Единый composition root регистрирует `BattlePassDataSource` через mock implementation; Cubit зависит от контракта.
- Добавлен `BlocWrapper.single/multi`; screen Cubit создаётся отдельным `BattlePassProvider` на route boundary, а не хранится в DI.
- Cubit/state/provider перенесены в `application/cubit/battle_pass_cubit/`; закреплены Builder, Listener, Selector typedefs и static context accessor.
- `flutter pub get`, `dart format lib test`, `flutter analyze` и 4 data/domain теста через `flutter test` прошли успешно.
- Tasks route, Figma и UI не реализовывались; workflow остаётся на Stage 3 в статусе `waiting-for-user`.

#### Amendment — VS Code launch configuration (2026-08-12)

- Добавлен `.vscode/launch.json` с конфигурациями `Battle Pass (Debug)`, `Battle Pass (Profile)` и `Battle Pass (Release)` для запуска `lib/main.dart` в соответствующем Flutter mode.
- README и architecture documentation обновлены; workflow остаётся на Stage 3 в статусе `waiting-for-user`.
