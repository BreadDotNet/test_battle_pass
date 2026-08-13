# Features

## Battle Pass

Status: required primary experience, responsive landscape layout and navigation implemented

Implemented:

- требования и обязательные состояния задокументированы;
- создан app shell и статический primary Battle Pass screen;
- server-facing data contract записан в корневой README;
- реализованы расширяемая immutable domain model и concrete mock source;
- reward tracks, lifecycle сезона и чистые claim/replace operations поддержаны domain model;
- реализован Cubit с тремя согласованными сценариями;
- добавлены минимальный typed DI и data source contract;
- app shell переведён на `go_router` с корневым Battle Pass route;
- Cubit создаётся отдельным route-owned provider через `BlocWrapper`;
- добавлен минимальный набор тестов только для data/domain;
- из Figma извлечены точные значения трёх обязательных состояний, сохранены reference screenshots и 43 UI assets;
- initial `premium not purchased` state сохраняет точную геометрию Figma `2320 × 1080`, а wide/regular/compact profiles адаптируют reusable composition к другим landscape viewport;
- подключены exact Geologica typography без system text scaling, landscape/immersive presentation и clipped lazy reward rail;
- Figma system-cutout oval исключён из artwork; sidebar/window backdrop продолжается под прозрачными верхней и нижней Android system bars;
- static screen запущен на Android `2400 × 1080` и визуально сравнен с полноразмерным reference.
- presentation подключён к Cubit через production-facing `BattlePassSeason`, а visual state выводится из premium/progress/reward data;
- реализованы состояния premium not purchased, premium purchased/reward available и maximum level;
- добавлен скрытый long-press demo-selector, не искажающий evaluated canvas;
- пользователь вручную переключил и подтвердил все три runtime states;
- state-driven hero, premium panel и task card используют overlapping dissolve без изменения fixed bounds;
- reward rail плавно меняет structural state, progress width, reward cards и maximum-level markers;
- locked hero, enabled premium CTA и claimable rewards используют небольшие Figma-timed glow loops;
- reduced-motion policy отключает loops и сохраняет точное статическое reference-состояние;
- premium CTA покупает доступ и открывает premium rewards достигнутых уровней;
- level-up CTA повышает уровень, обновляет progress/markers и открывает rewards нового уровня;
- карточки наград выбираются, single claim и claim-all меняют их статус с визуальным feedback;
- horizontal reward rail строится лениво из domain data, поддерживает native drag, nearest-item snap и одношаговые стрелки; повторный выбор demo scenario сбрасывает локальные изменения.
- route-level UI перенесён в `presentation/pages/`, а каждый именованный Widget-класс находится в отдельном публичном feature-файле;
- обязательный Tasks route, screen/system back, Close fallback и sidebar fallback destinations присутствуют в текущем коде.

Verified on Android `2400 × 1080`:

- initial wide layout, reward markers/progress, drag/snap и arrow extents;
- Tasks route без overflow, экранный и системный Back;
- `flutter analyze` и 8 data/domain tests.

## Tasks

Status: required minimum implemented and Android-verified

Implemented minimum:

- переход с главного экрана;
- как минимум пустой экран;
- кнопка «Назад» и рабочий возврат.

Optional:

- полноценная реализация экрана «Задания».
