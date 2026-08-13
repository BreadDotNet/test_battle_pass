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

## Stage 4 Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2, Android 13 physical device `2400 × 1080` (`2293 × 1080` app surface because of the device display cutout).

- `flutter pub get` — passed after registering design assets and official Geologica variable font.
- `dart format --set-exit-if-changed lib test` — passed, 36 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, existing 4 data/domain tests; no application/widget tests added.
- Debug APK assembled, installed and rendered on the connected Android device in landscape immersive mode.
- Device canvas screenshot was cropped from the physical safe/cutout area, normalized to `2320 × 1080` and compared with `battle_pass_premium_locked.png`.
- Full-frame ImageMagick RMSE: `3390.89`, normalized `0.0517417`.
- Visual review confirmed shared layout, background crop, sidebar placement, hero transform, task card, reward clipping, progress rail and right premium panel placement.
- First render exposed inherited debug underline, an incorrect vest image-transform interpretation and excessive glow; all three were corrected before the recorded comparison.

Stage 4 clarification amendment:

- Пользователь уточнил, что Figma `StatusBar`/чёрный овал — это system cutout, поэтому отдельный overlay удалён, а canvas/window backdrop продолжен под ним.
- Верхняя и нижняя Android system bars сделаны прозрачными; contrast scrim отключён, запасной фон окна совпадает с sidebar backdrop `#151727`.
- Приведённый выше RMSE относится к сравнению до этого уточнения и не является актуальной метрикой для системных областей.
- По явной просьбе пользователя после этой поправки приложение не запускалось; итоговую device-проверку пользователь выполняет самостоятельно.

## Stage 5 Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format --set-exit-if-changed lib test` — passed, 40 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, existing 4 data/domain tests; no application/widget tests added.
- Data test закрепляет premium-not-purchased, premium-purchased/reward-available и maximum-level response с двумя уровнями доступных наград.
- Пользователь вручную открыл long-press demo-selector, переключил все три required runtime states и подтвердил результат сообщением «Да все четко».
- По просьбе пользователя приложение не запускалось повторно из основной сессии; отдельные screenshot/RMSE comparisons для purchased/reward и maximum-level frames не выполнялись.

## Stage 6 Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format --set-exit-if-changed lib test` — passed, 42 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, existing 4 data/domain tests; no application/widget tests added.
- Static review подтвердил, что scenario dissolves остаются внутри прежних fixed bounds, а reward rail сохраняет один purchased subtree для animated progress `821 → 2072`.
- Continuous controllers проверены на lifecycle policy: учитываются `MediaQuery.disableAnimations`, `TickerMode`, delayed CTA timer отменяется в `dispose`.
- Product operations, Tasks navigation, task auto-rotation и новые packages не добавлялись.
- По выбранному пользователем варианту приложение из основной сессии не запускалось; плавность всех трёх transitions проверяет пользователь вручную.

Stage 6 interaction amendment:

- `dart format --set-exit-if-changed lib test` — passed, 43 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 7 data/domain tests; no application/widget tests added.
- Domain tests дополнительно проверяют purchase premium, one-level progress transition и claim-all.
- На момент amendment static integration review подтвердил Cubit intents для purchase, level-up, selection, single/all claim и bounded rail navigation; Stage 7A позже перенёс navigation в presentation-owned scroll.
- Data contract reconciliation: `experienceToNextLevel` после level-up вычисляется как разница соседних cumulative `Level.requiredExperience` thresholds.
- По прежнему выбору пользователя приложение не запускалось; все hit areas и последовательности взаимодействий требуют ручной device-проверки.

## Presentation Structure Amendment Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2.

- `dart format --set-exit-if-changed lib test` — passed, 83 files checked, 0 changed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 8 existing data/domain tests; application/widget tests не добавлялись.
- Static search подтвердил отсутствие приватных классов, наследующих `StatelessWidget` или `StatefulWidget`.
- Каждый Dart-файл с Widget declaration содержит ровно один Widget-класс; приватные `State` и `CustomPainter` остаются рядом с владельцем.
- Все route-level classes находятся в `presentation/pages/`; старые `*Screen` symbols/files и прежние flat imports отсутствуют.
- При первой проверке data test обнаружил stale expectation: premium mock task имеет progress `8 / 10` и ещё не claimable. Assertion приведён к фактическому mock contract (`progress == 8`, `canClaimExperience == false`), application behavior не менялось.
- На момент presentation structure amendment runtime/device запуск не выполнялся; последующий Stage 7A device-check закрыл navigation verification и подтвердил adaptive wide layout.

## Not Run

- iOS build/device run — не выполнялся.
- Автоматическое screenshot/RMSE comparison purchased/reward и maximum-level states — не выполнялось; состояния подтверждены пользователем вручную.
- Runtime/device-проверка Stage 6 animations — не выполнялась; оставлена пользователю.
- Runtime/device-проверка Stage 6 button mechanics — не выполнялась; оставлена пользователю.
- Runtime/device-проверка Stage 7 routes после presentation structure amendment — выполнена в Stage 7A.

## Future QA Focus

- точность размеров, отступов, типографики, цветов, радиусов и теней;
- соответствие целевой ориентации и пропорциям;
- ручное подтверждение плавности Stage 6 animations без дёрганья;
- ручная проверка purchase → level-up → select/claim → claim-all и обеих стрелок rail;
- рабочая навигация на «Задания» и назад;
- обработка релевантных неочевидных ситуаций;
- отсутствие копипасты и понятное именование.

## Known Limitations

- Маленькие vector-only icons (crown, task, timer, gift, progress marker) восстановлены Flutter primitives и могут не совпадать с исходными Figma vectors на уровне отдельных пикселей.
- Flutter blur/shadow rasterization имеет небольшие отличия от Figma effects; сохранены размеры и визуальная интенсивность после device comparison.
- Task content/pager auto-rotation намеренно не добавлена: alternative content variants не зафиксированы, а выдумывание новых данных вышло бы за Stage 6.
- Полноценный Tasks UI не реализован; required route использует компактный landscape placeholder, проверенный на Android.
- Widget/Cubit tests отсутствуют намеренно в соответствии с текущей testing policy.

## Stage 7A Adaptive Layout Verification

Environment: Flutter 3.44.9 stable, Dart 3.12.2, Android 13 physical device `2400 × 1080`.

- `dart format lib test` — passed.
- `flutter analyze` — passed, no issues found.
- `flutter test` — passed, 8 existing data/domain tests; application/widget tests не добавлялись.
- Android debug app собран, установлен и запущен в landscape; initial `premium not purchased` wide profile визуально сверен с reference geometry.
- Reward rail использует lazy `SliverList.builder`; initial markers/progress видимы, left arrow скрыта на min extent, right arrow активна.
- Native horizontal swipe с последующим `ScrollEnd` snap проверен; rail остановился на ближайшем item offset, markers/progress сместились синхронно, обе стрелки получили корректное состояние.
- Tasks action открывает compact landscape placeholder без overflow; экранная и системная кнопки Back возвращают в Battle Pass.
- При runtime-проверке исправлены два дефекта: обращение к `maxScrollExtent` до появления scroll dimensions и loose-constraints у markers/progress overlay.
- iOS и отдельные physical regular/compact viewports не запускались; это остаётся Stage 8 QA scope.
