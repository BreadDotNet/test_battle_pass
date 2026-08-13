# Workflow

Current stage: 8
Status: waiting-for-user

## Stages

- [x] 0. Assignment analysis
- [x] 1. Project bootstrap
- [x] 2. Architecture and data contract
- [x] 3. Figma design extraction
- [x] 4. Static primary UI
- [x] 5. State and scenarios
- [x] 6. Interactions and animations
- [x] 7. Secondary / optional scope
- [x] 7A. Adaptive layout and interactive reward rail
- [ ] 8. QA and tests
- [ ] 9. Delivery documentation

## Current Stage

Goal: выполнить итоговую QA-проверку реализованного required scope без расширения optional Tasks UI.

Acceptance:

- повторить static checks и data/domain tests на финальном дереве;
- проверить три required demo states и primary interactions на целевых landscape viewport;
- проверить overflow, clipping, safe insets и reward rail на wide/regular/compact профилях;
- зафиксировать оставшиеся platform/device limitations без добавления optional scope;
- подготовить Stage 9 только после отдельного checkpoint.

Notes:

- Stage 7 navigation и Stage 7A adaptive layout уже завершены; не повторять их реализацию без найденного дефекта.
- Полноценный Figma Tasks screen не реализовывать без отдельного решения: компактный landscape placeholder уже покрывает required scope.
- Текущий long-press demo control, Stage 6 motion и presentation-owned rail scroll должны сохраниться.
- По текущей project policy application/Cubit/widget tests не добавляются; automated tests остаются только в data/domain.
- Не начинать Stage 8 без явного разрешения пользователя.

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

### Stage 3 — Figma design extraction (2026-08-12)

- Перед extraction повторно прочитаны project knowledge и current code; конфликтующих ручных изменений не обнаружено.
- Подтверждена актуальная Figma-копия `RsKKL7902AZ38WzSgtzkis`; использовано 4 из ограниченных 6 REST/MCP requests.
- Изучены required frames `1:1250`, `1:1314`, `1:1403`; подтверждено, что «премиум куплен / награда» — одно комбинированное состояние.
- В `design/README.md` сохранены snapshot/version, fixed `2320 × 1080` coordinate system, точные layout/component values, typography, colors, gradients, radii, effects, state differences, clipping и prototype timings.
- В `design/reference/` сохранены три полноразмерных PNG frames, в `design/assets/` — 36 original raster fills и 7 composite exports.
- Не блокирующие implementation prerequisites и user-editable clarification queue записаны в design specification; дополнительных Figma requests для статического primary UI не требуется.
- Flutter application code, dependencies и tests не изменялись. Workflow остановлен перед Stage 4.

### Stage 4 — Static primary UI (2026-08-12)

- Перед работой повторно проверены current code, project knowledge и design specification; конфликтующих ручных изменений не обнаружено.
- Placeholder заменён статическим initial `premium not purchased` screen на fixed `2320 × 1080` canvas с uniform `BoxFit.contain` scaling.
- Screen разложен на reusable background, header, task, locked hero и data-driven rewards widgets; сложные Figma components используют сохранённые composites.
- Подключён официальный Geologica variable TTF и его OFL license; приложение зафиксировано в landscape immersive mode.
- Static screen не читает Cubit и не содержит demo switch, state branches, task cycling или animations.
- `flutter pub get`, `dart format --set-exit-if-changed lib test`, `flutter analyze` и 4 data/domain tests через `flutter test` прошли успешно.
- Debug APK запущен на Android `2400 × 1080`; normalized full-frame comparison с Figma reference дал RMSE `0.0517417`, после чего исправлены text decoration, vest crop и избыточный glow.
- После ручного уточнения пользователя удалён нарисованный Figma `StatusBar`/чёрный овал: sidebar backdrop теперь продолжается под display cutout, верхней и нижней прозрачными system bars; Android contrast scrim отключён.
- RMSE выше получен до уточнения системных областей. После поправки приложение по просьбе пользователя не запускалось; device-проверка оставлена пользователю, выполнены только статические проверки.
- Workflow остановлен перед Stage 5.

### Stage 5 — State and scenarios (2026-08-12)

- Current presentation подключён к `BattlePassCubit` через selector `BattlePassSeason`; production-facing canvas не импортирует и не проверяет demo scenario enum.
- Добавлен derived `BattlePassViewState`, вычисляемый только из premium, progress и reward statuses; он явно различает locked, purchased/reward, purchased и maximum-level views.
- Реализованы state-driven hero, premium/level panel, task card и reward rail для всех трёх обязательных Figma states.
- Maximum-level mock сохранён как coherent max-progress response с двумя доступными уровнями наград, соответствующими required reference; data test закрепляет это состояние.
- Demo-selector отделён в wrapper и открывается долгим нажатием в любой точке; в закрытом виде он не добавляет overlay и не меняет fixed `2320 × 1080` canvas.
- Пользователь вручную переключил и визуально подтвердил все три runtime states как корректные; по его просьбе приложение повторно не запускалось из основной сессии.
- Успешно выполнены `dart format --set-exit-if-changed lib test`, `flutter analyze` и 4 data/domain tests через `flutter test`.
- Animations, task auto-cycling, reward glow transitions и Tasks navigation не реализовывались. Workflow остановлен перед Stage 6.

### Stage 6 — Interactions and animations (2026-08-12)

- Hero, premium panel и task card получили перекрывающийся `500 ms` dissolve при смене derived view state; fixed canvas и координаты не меняются.
- Reward rail отделяет structural locked/purchased dissolve от внутреннего purchased/maximum transition: progress расширяется за `800 ms`, а изменившиеся карточки и final reward заменяются без изменения slot geometry.
- Locked hero glow, enabled premium CTA и claimable reward cards используют небольшие presentation-only loops на сохранённых Figma timings.
- `MediaQuery.disableAnimations` и `TickerMode` останавливают continuous motion и возвращают точное статическое reference-состояние.
- Claim/carousel/close operations, task auto-rotation, Tasks route и новые dependencies не добавлялись.
- `dart format --set-exit-if-changed lib test`, `flutter analyze` и 4 data/domain tests через `flutter test` прошли успешно; runtime-проверка анимаций оставлена пользователю по его выбору.
- Workflow остановлен перед Stage 7.

#### Amendment — Primary button mechanics and interaction state (2026-08-12)

- После обратной связи пользователя Stage 6 расширен от visual polish до реальных primary-screen mechanics.
- На момент amendment Cubit получил intents покупки premium, повышения уровня, выбора/получения наград и двухпозиционного rail; Stage 7A позже перенёс rail offset в presentation `ScrollController`.
- Pure `BattlePassSeason` operations immutable-образом меняют premium, progress и nested reward statuses; invalid/repeated UI actions безопасно игнорируются.
- Покупка открывает premium rewards уже достигнутых уровней; level-up открывает доступные rewards ровно нового уровня и вычисляет XP до следующего как разницу cumulative thresholds.
- Нажимаемые области соответствуют существующим Figma buttons/cards и используют press feedback; сценарий можно повторно выбрать в hidden dialog, чтобы сбросить все локальные изменения.
- Task action/navigation и root Close не получили выдуманных операций: Tasks остаётся Stage 7, а у корневого экрана нет подтверждённого parent destination.
- `dart format --set-exit-if-changed lib test`, `flutter analyze` и 7 data/domain tests через `flutter test` прошли успешно; runtime-проверка оставлена пользователю.
- Workflow остаётся остановленным перед Stage 7.

### Stage 7 — Secondary / optional scope (2026-08-13)

- Required action «Задания» открывает отдельный minimal Tasks route; экранная и системная кнопки Back проверены на физическом Android.
- Landscape placeholder переразложен в компактную horizontal card, поэтому на высоте `1080` отсутствует `RenderFlex overflow`; полный Figma Tasks UI остаётся optional.
- Close и sidebar fallback routes сохранены, а ownership Battle Pass Cubit остаётся только у корневого Battle Pass route.

### Stage 7A — Adaptive layout and interactive reward rail (2026-08-13)

- По отдельному запросу пользователя fixed letterboxed canvas заменён responsive landscape profiles `wide`, `regular`, `compact`; Figma `2320 × 1080` остаётся точной design-coordinate reference для wide profile.
- Root composition использует `Row`, `Column`, `Expanded`, `Padding`, `Align` и region-local scaling; `Stack`/`Positioned` оставлены только для реальных overlay и layered-art задач.
- Full-bleed background и sidebar учитывают physical cutout/system insets без искусственной отрисовки Figma status overlay; Android/iOS зафиксированы в landscape-only orientations.
- Награды строятся из domain data через horizontal `CustomScrollView` + lazy `SliverList.builder`; scroll offset принадлежит presentation, поддерживаются drag, nearest-item snap, одношаговые стрелки и pinned final reward.
- Compact profile сохраняет sidebar/header/task/hero/premium/reward zones без root scroll; точная Geologica typography принудительно не масштабируется системным text scaler.
- На физическом Android `2400 × 1080` проверены initial rail, markers/progress overlay, drag/snap, обе стрелки и Tasks navigation/back; обнаруженные pre-layout scroll extent и landscape Tasks overflow исправлены.
- `dart format lib test`, `flutter analyze` и 8 data/domain tests проходят; Stage 8 оставлен следующей отдельной стадией.
