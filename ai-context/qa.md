# QA

## Stage 0 Verification

- `pdfinfo` подтвердил, что исходный PDF содержит 2 страницы.
- Текст обеих страниц извлечён с сохранением структуры.
- Обе страницы визуально просмотрены; таблица критериев, пример схемы и списки сдачи сверены с извлечённым текстом.
- Требования в `ai-context/assignment.md` сверены со всеми разделами PDF.
- Проверено, что Flutter-проект и application code на Stage 0 не создавались.

## Stage 1 Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format --set-exit-if-changed lib test` — passed, 4 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 1 widget test.
- Smoke-тест создаёт `BattlePassApp` и подтверждает отображение placeholder `Battle Pass`.
- Проверено, что scaffold содержит только Android/iOS platform targets.
- Проверено, что `cupertino_icons` удалён, а единственный добавленный runtime package — требуемый `flutter_bloc`.

## Stage 2 Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format --set-exit-if-changed lib test` — passed, 10 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 4 tests.
- Проверены initial premium-not-purchased, premium-purchased/reward-available и maximum-level сценарии.
- Проверено, что maximum-level выводится из progress data и все награды согласованно находятся в `claimed`.
- Проверено отображение bootstrap placeholder после подключения `BlocProvider`.

## Stage 2 Entity Amendment Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format lib test` — passed, 20 files checked.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 4 tests: 3 domain и 1 data.
- Domain tests минимально проверяют чистый claim, value equality, неизменяемое обновление вложенной награды, lifecycle bounds и derived progress.
- Data test проверяет согласованность premium-not-purchased, premium-purchased/reward-available и maximum-level responses.
- Application/Cubit и widget tests удалены из текущего набора согласно политике пользователя.

## Current Testing Strategy

- Автоматические тесты пишутся минимально.
- Допустимый scope — только data и domain слои.
- Приоритет — domain invariants/value operations и согласованность mock data.
- Application, Cubit, widget и presentation tests не добавляются, пока пользователь явно не изменит политику.

## Stage 2 Routing/DI Amendment Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `flutter pub get` — passed; установлен `go_router` 17.5.0.
- `dart format lib test` — passed, 28 files checked.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, прежние 4 data/domain tests.
- Data test использует `BattlePassDataSource` contract; application/routing/widget tests не добавлялись согласно текущей testing policy.

## VS Code Launch Amendment Verification

- `.vscode/launch.json` проверен как валидный JSON.
- Конфигурации запускают `lib/main.dart` во Flutter Debug, Profile и Release modes.

## Stage 3 Verification

- Подтверждён актуальный Figma file `RsKKL7902AZ38WzSgtzkis`, snapshot version `2386464008905149882`.
- Использовано 4 из разрешённых 6 Figma REST/MCP requests; оставшиеся 2 не понадобились.
- Проверены все три обязательных frames: premium not purchased `1:1250`, premium purchased/reward `1:1314`, maximum level `1:1403`.
- Reference renders имеют валидный PNG RGBA, точный размер `2320 × 1080` и визуально сверены между собой.
- Сохранены 36 original raster fills и 7 composite exports; все 43 файла распознаны как валидные PNG с ожидаемыми dimensions.
- В `design/README.md` зафиксированы source/version, layout, typography, colors, gradients, radii, effects, component dimensions, state differences, clipping, assets, prototype timings и clarification queue.
- Flutter application code и dependency configuration не изменялись; automated tests не запускались, поскольку Stage 3 меняет только документацию и binary design assets.

## Not Run

- Запуск на физическом устройстве или эмуляторе — не выполнялся.
- Android/iOS platform build — не выполнялся.
- Pixel-level visual comparison работающего Flutter UI с Figma — отложен до UI-реализации.

## Future QA Focus

- все обязательные состояния доступны и корректно разведены;
- точность размеров, отступов, типографики, цветов, радиусов и теней;
- соответствие целевой ориентации и пропорциям;
- плавность анимаций без дёрганья;
- рабочая навигация на «Задания» и назад;
- обработка релевантных неочевидных ситуаций;
- отсутствие копипасты и понятное именование.

## Known Limitations

- Точные design values извлечены, но ещё не реализованы и не сравнивались с работающим Flutter UI.
- Presentation остаётся bootstrap placeholder и пока не рендерит состояние Cubit.
- Корневой route работает через `go_router`; Tasks route, UI scenario switch и feature interactions пока отсутствуют.
- Widget/Cubit tests отсутствуют намеренно в соответствии с текущей testing policy.
