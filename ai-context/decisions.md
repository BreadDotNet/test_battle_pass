# Decisions

## D001 — Defer exact design interpretation to the design stage

Status: accepted

Context:

Задание требует снимать точные значения из Figma, а пользователь попросил не начинать работу с Figma на Stage 0 и предоставить источник позже.

Decision:

На Stage 0 фиксируются только подтверждённые PDF требования к дизайну. Размеры, ориентация, визуальные различия состояний, ассеты и точное толкование спорного состояния не угадываются и должны быть извлечены на Stage 3 после подтверждения источника пользователем.

Reason:

Это сохраняет границу текущей стадии и исключает неподтверждённые design assumptions.

## D002 — Minimal project identity and platform scope

Status: accepted

Context:

Задание не задаёт имя Dart package, organization id, bundle id или целевые платформы. Для bootstrap нужны конкретные значения, а отдельные production-идентификаторы для тестового задания не требуются.

Decision:

Создать package `battle_pass` только с Android/iOS scaffold. Оставить сгенерированные идентификаторы `com.example.battle_pass` для Android и `com.example.battlePass` для iOS до появления явного требования изменить их.

Reason:

Имя соответствует предметной области, Android/iOS следуют defaults workflow, а временные идентификаторы не добавляют неподтверждённую production-конфигурацию.

## D003 — Keep the bootstrap dependency set minimal

Status: accepted

Context:

Задание прямо требует `flutter_bloc` (Cubit), но Stage 1 ещё не проектирует state architecture или навигацию.

Decision:

Добавить `flutter_bloc`, не создавая Cubit до Stage 2. Не добавлять router, `equatable`, DI, networking, persistence, code generation или UI-пакеты.

Reason:

Так обязательная зависимость уже закреплена в проекте, а остальные решения остаются привязаны к фактической архитектурной необходимости.

## D004 — Use one server-shaped domain graph for the mock-only task

Status: accepted

Context:

Задание требует server-facing schema и mock-данные, но не требует реальный transport, parsing или backend integration. Параллельные DTO, mapper, repository interface и use cases не имели бы отдельной ответственности.

Decision:

Concrete `BattlePassMockDataSource` возвращает единый typed `BattlePassSeason` с вложенными premium, progress, levels и rewards. Derived facts (`isPurchased`, `hasReachedMaxLevel`, progress fraction) принадлежат domain model. Transport DTO и repository interface не создаются.

Reason:

Это сохраняет явную data boundary и тестируемую модель без дублирования типов и шаблонных абстракций для единственного синхронного mock source.

## D005 — Keep demo scenarios separate from server data

Status: accepted — visual meaning verified at Stage 3

Context:

Задание требует переключать три состояния, но способ переключения и точная семантика «премиум куплен / награда» не заданы.

Decision:

`BattlePassMockScenario` является локальным demo control state и не входит в server contract. Каждый вариант создаёт согласованный `BattlePassSeason`: premium not purchased, premium purchased с доступной наградой текущего уровня или maximum level с полностью заполненным progress и двумя уровнями доступных наград, как в required reference. Production-facing UI должен рендериться по `season`, а не проверять scenario enum.

Reason:

Так взаимоисключающие демонстрационные состояния остаются явными, а модель экрана ведёт себя как результат реального server response. Figma frame `1:1314` подтвердил, что premium/reward — единое комбинированное состояние.

## D006 — Keep mock state transitions synchronous

Status: accepted

Context:

Текущий source локальный и синхронный; assignment не требует loading/error states.

Decision:

`BattlePassCubit` сразу создаёт initial state и синхронно заменяет его при `selectScenario`. Loading/error variants не добавляются до появления реальной fallible или asynchronous operation.

Reason:

Это делает переходы детерминированными и тестируемыми, не имитируя несуществующую сеть.

## D007 — Extend the linear model through reward tracks, not speculative mechanics

Status: accepted

Context:

Официальные описания Battle Pass показывают повторяющиеся операции: прогресс сезона, free/premium rewards, premium upgrade, claim/auto-claim и дополнительные награды после основной прогрессии. Некоторые реализации используют несколько активных passes или нелинейную sector map. Исходное тестовое задание подтверждает только линейные уровни и free/premium состояния.

Decision:

Обобщить free/premium списки в `BattlePassRewardTrack`, добавить lifecycle сезона и чистое получение вложенной награды. Не вводить без продуктовых правил auto-claim policy, dependencies, post-max model, multiple premium tiers, challenges/XP accrual или sector graph.

Reason:

Reward track снимает жёсткую привязку уровня ровно к двум спискам и покрывает реалистичное ближайшее расширение без превращения модели в универсальный движок. Более сложные механики имеют собственные invariants и должны появляться отдельными сущностями по фактическому требованию.

Research sources:

- [Epic Games: Battle Pass progress and automatic reward claiming](https://www.epicgames.com/help/c-202300000001636/c-202300000001721/how-does-the-progress-for-fortnite-battle-passes-work-a202300000012763?lang=en-US)
- [Epic Games: rewards after level 100](https://www.epicgames.com/help/c-202300000001636/c-202300000001721/can-i-purchase-additional-rewards-for-the-fortnite-battle-pass-after-reaching-level-100-a202300000020402?lang=en-US)
- [Supercell: Pass Royale reward tracks](https://support.supercell.com/clash-royale/en/articles/pass-royale-11.html)
- [EA: Premium Pass](https://help.ea.com/en/articles/ea-sports-fc/premium-pass/)
- [Call of Duty: sector-based Battle Pass map](https://www.callofduty.com/blog/2022/11/call-of-duty-modern-warfare-II-warzone-2-0-season-01-overview-battle-pass-dmz.html)

## D008 — Keep domain entities open but immutable

Status: accepted

Context:

Пользователь требует сохранить расширяемость и тестируемость сущностей и явно не делать их `final class`. Одновременно мутабельный вложенный graph осложнил бы Cubit transitions, equality и изолированные тесты.

Decision:

Использовать обычные открытые классы с `final`-полями, defensive unmodifiable copies, явной value equality и `copyWith`. Domain operations не мутируют источник и возвращают новые экземпляры. Equality включает `runtimeType`, чтобы наследники могли безопасно расширять value contract.

Reason:

Подход оставляет возможность наследования и тестовых специализаций, но сохраняет предсказуемую value semantics и не требует `equatable`/code generation.

## D009 — Keep automated tests minimal and limited to data/domain

Status: accepted

Context:

Пользователь уточнил общую политику тестирования проекта: писать тесты минимально и только для data/domain слоёв.

Decision:

Поддерживать небольшой набор domain tests для invariants, value semantics и чистых операций, а также data tests для согласованности mock scenarios. Не добавлять и не поддерживать application/Cubit, widget или presentation tests, пока пользователь явно не изменит это решение.

Reason:

Так тестовый scope соответствует прямому указанию пользователя и фокусируется на стабильной логике данных, не расширяя объём задания UI-тестами.

## D010 — Use a minimal custom typed DI registry

Status: accepted

Context:

Дальнейшие routes и providers должны получать зависимости единообразно, но текущему тестовому заданию не нужны scopes, runtime replacement или lifecycle management полноценного DI framework.

Decision:

Использовать собственный `DIContainer` с typed register/get, marker contracts, `DIProvider` и non-listening context lookup. Все app dependencies регистрировать в едином composition root. `BattlePassDataSource` регистрировать по контракту, а screen Cubits создавать отдельно и не хранить в DI.

Reason:

Это делает composition и dependency direction явными, сохраняет тестируемый data source seam и не добавляет неиспользуемую scope infrastructure или внешний DI package.

## D011 — Use direct go_router configuration

Status: accepted

Context:

Задание требует навигацию, а текущий Stage 7 код содержит обязательный Tasks fallback и небольшие secondary destinations для интерактивных controls.

Decision:

Использовать `go_router` 17.5.0 напрямую через один `createRouter()` и `MaterialApp.router`. Корневой `/` route владеет `BattlePassProvider`; `/tasks`, `/battle-pass-closed` и `/host-feature/:featureId` остаются простыми самостоятельными routes без custom hierarchy и typed route code generation.

Reason:

Router lifecycle и Cubit ownership остаются явными, а secondary destinations покрывают фактические interactions без лишней route infrastructure.

## D012 — Standardize Cubit ownership and presentation API

Status: accepted

Context:

Плоское размещение Cubit/state и inline `BlocProvider` в app shell плохо масштабируются при добавлении routes и presentation bindings.

Decision:

Хранить каждый Cubit в `application/cubit/<name>_cubit/`, а Cubit, state и provider — в отдельных файлах. Provider принадлежит route boundary и создаёт Cubit через `BlocWrapper`. Каждый Cubit объявляет feature-named Builder, Listener, Selector typedefs и static `i(BuildContext)` accessor.

Reason:

Так lifecycle Cubit привязан к экрану, wiring отделён от UI, а presentation получает единый короткий typed API без дополнительных state/effect abstractions.

## Pending Decisions

- реализация optional полноценного экрана «Задания».

## D013 — Use a fixed Figma canvas and preserved composite artwork

Status: accepted

Context:

Все обязательные Figma frames имеют размер `2320 × 1080`, root free-positioning и clipping. Сложные navigation/premium components зависят от вложенных raster fills и icon components, а точность визуального результата важнее responsive reflow. Пользователь отдельно уточнил, что Figma `StatusBar` с чёрным овалом показывает физический system cutout и не является частью приложения.

Decision:

Использовать в presentation единый design canvas `2320 × 1080`, равномерно масштабировать его целиком и центрировать остаток viewport без независимого reflow. Не рендерить Figma `StatusBar`/чёрный овал и не добавлять для него Flutter safe padding: sidebar backdrop должен продолжаться под прозрачными status/navigation bars и display cutout. Для navigation, premium panels и round controls использовать сохранённые composite exports; отдельные original fills применять для decomposed hero/reward layers.

Reason:

Это сохраняет точные пропорции, crop windows, clipping и сложную графику при разных размерах Flutter viewport, не превращая фиксированный игровой HUD в неподтверждённый responsive layout.

## D014 — Bundle the official variable Geologica font

Status: accepted

Context:

Figma использует только `Geologica Roman` weights 400/500/600, но binary font не входит в REST export и локально отсутствовал. Системный substitute заметно менял бы text metrics и нарушал требование точной вёрстки.

Decision:

Сохранить официальный Google Fonts `Geologica[CRSV,SHRP,slnt,wght].ttf` как project asset, зарегистрировать одну family `Geologica` и выбирать необходимые Roman weights через `FontWeight`. Рядом сохранить исходную SIL OFL 1.1 license. Не добавлять runtime font package или network loading.

Reason:

Variable font содержит нужные Roman/weight axes, воспроизводит Figma typography offline и не добавляет dependency или недетерминированную загрузку при запуске.

## D015 — Derive the evaluated UI from season data and hide demo switching

Status: accepted

Context:

Задание требует переключение трёх демонстрационных состояний, но локальный scenario enum не является частью server contract, а постоянный selector исказил бы evaluated fixed canvas.

Decision:

Screen выбирает из Cubit только `BattlePassSeason`; локальный `BattlePassViewState` выводится из premium ownership, maximum progress и available reward statuses. `BattlePassMockScenario` остаётся только в отдельном demo wrapper: долгое нажатие в любой точке открывает dialog, а закрытый control не рисует overlay и не занимает место.

Reason:

Так production-facing widgets рендерят coherent server-shaped data, Cubit остаётся владельцем deterministic transition, а required UI можно переключать без постоянного debug элемента в screenshot comparison.

## D016 — Keep motion regional and presentation-only

Status: accepted

Context:

Задание требует живой интерфейс, но не задаёт правила claim, carousel, premium purchase или task cycling. Fixed Figma canvas содержит независимые hero, panel, task и rewards regions; замена всего screen одновременно скрыла бы meaningful progress transition и могла бы создать layout jumps.

Decision:

Использовать `500 ms` overlapping dissolve для state-driven hero/panel/task и structural locked/purchased reward layouts. Внутри стабильного purchased reward layout анимировать progress за `800 ms` и заменять изменившиеся reward slots без изменения их bounds. Использовать зафиксированные Figma timings только для ненавязчивых glow loops. Motion принадлежит presentation, отключается через `MediaQuery.disableAnimations`/`TickerMode` и само по себе не определяет business events или dependencies.

Reason:

Regional transitions сохраняют точные координаты и clipping, показывают реальное изменение progress и делают demo-переключение плавным. Конкретные demo operations были добавлены позже отдельным D017 после явной обратной связи пользователя, не смешиваясь с animation lifecycle.

## D017 — Model demo interactions as season operations and explicit UI state

Status: accepted

Context:

После первого Stage 6 пользователь ожидает не только visual motion, но и работающие primary-screen buttons со state transitions. Backend и продуктовые правила не предоставлены, однако domain model уже содержит premium, cumulative level thresholds и reward statuses.

Decision:

Покупка premium переводит entitlement в purchased и открывает premium rewards достигнутых уровней. Level-up добавляет ровно один уровень, сбрасывает внутриуровневый XP, вычисляет XP до следующего как разницу cumulative thresholds и открывает rewards нового уровня согласно premium access. Single/all claim меняют только `available → claimed`. Reward selection хранится отдельно в Cubit state. Reward scroll offset принадлежит presentation и не входит в server/application state. Все invalid taps — no-op; повторный выбор scenario сбрасывает demo state.

Reason:

Так кнопки демонстрируют Cubit responsibility и реальные coherent data transitions без набора несвязанных UI booleans. Pure season operations остаются тестируемыми, а selection/viewport не загрязняют server contract.

## D018 — Separate pages and named widgets by file

Status: accepted

Context:

После реализации primary и secondary UI несколько presentation-файлов содержали крупные композиции и множество приватных Widget-классов; один reward rail вырос более чем до тысячи строк.

Decision:

Route-level классы хранить в `presentation/pages/` и именовать `*Page`. Каждый именованный `StatelessWidget`/`StatefulWidget` хранить в отдельном файле как публичный feature-prefixed класс. Небольшие общие widgets оставлять в `widgets/`, а hero, premium panel, rewards и task card группировать в одноимённых подкаталогах. Приватные `State`, `CustomPainter` и локальные helpers могут оставаться рядом с единственным владельцем.

Reason:

Так presentation tree легче просматривать и изменять по компонентам, при этом структура не вводит barrel exports, новые dependencies или дополнительные runtime abstractions.

## D019 — Preserve exact Figma geometry through responsive landscape profiles

Status: accepted

Context:

После fixed-canvas реализации пользователь уточнил требования: на `2320 × 1080` нужны исходные цвета, отступы и позиции, но на других Android/iOS landscape экранах все функциональные зоны должны оставаться видимыми без root scroll, letterboxing и глобального absolute positioning. Текст должен сохранять Figma metrics независимо от system text scaling.

Decision:

Считать `2320 × 1080` design-coordinate reference, а не единственным layout viewport. Нормализовать композицию по высоте `1080`, вычислять `wide`/`regular`/`compact` metrics из available width и physical view padding, строить основные регионы через constraint-based `Row`/`Column`/`Expanded`, а overlays и layered raster art оставлять в локальных `Stack`. На compact profile локально уменьшать регионы и rail, сохраняя sidebar/header/task/hero/premium/rewards одновременно. Отключить system text scaling на route UI и закрепить Android/iOS в landscape-only orientations.

Reason:

Так wide reference остаётся пиксельно предсказуемым, а разные aspect ratios и cutouts не создают недоступных областей или отдельного root scroll. Ограниченное local positioning соответствует природе Figma artwork, не превращая весь экран в один абсолютный canvas.

## D020 — Keep reward scrolling lazy and presentation-owned

Status: accepted

Context:

Reward rail представляет repeated server-shaped data и должен поддерживать произвольное число элементов, drag, snap и Figma arrows. Предыдущее двухпозиционное Cubit поле описывало viewport, а не бизнес-состояние, и требовало заранее собранного hardcoded rail.

Decision:

Строить горизонтальную наградную дорожку через `CustomScrollView` и lazy `SliverList.builder` с ограниченным cache extent. Хранить offset в локальном `ScrollController`; после drag снапить к ближайшему prefix offset, arrows перемещают на один data item, disabled arrows скрываются, final reward остаётся pinned. Смена scenario/level/selection presentation-реалайнит scroll после появления dimensions; reduced motion использует jump вместо animation.

Reason:

Lazy construction масштабируется с серверным массивом, drag остаётся нативным, а scroll position не загрязняет Cubit/domain. Prefix offsets поддерживают неодинаковую ширину первых locked items и точные Figma anchors.
