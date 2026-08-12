# Features

## Battle Pass

Status: all required primary states implemented and runtime-switchable; animation polish pending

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
- initial `premium not purchased` state собран на fixed `2320 × 1080` canvas из reusable Flutter widgets и real design assets;
- подключены exact Geologica typography, landscape/immersive presentation, clipped reward rail и uniform viewport scaling;
- Figma system-cutout oval исключён из artwork; sidebar/window backdrop продолжается под прозрачными верхней и нижней Android system bars;
- static screen запущен на Android `2400 × 1080` и визуально сравнен с полноразмерным reference.
- presentation подключён к Cubit через production-facing `BattlePassSeason`, а visual state выводится из premium/progress/reward data;
- реализованы состояния premium not purchased, premium purchased/reward available и maximum level;
- добавлен скрытый long-press demo-selector, не искажающий evaluated canvas;
- пользователь вручную переключил и подтвердил все три runtime states.

Pending:

- уместные взаимодействия и анимации.

## Tasks

Status: not started

Required minimum:

- переход с главного экрана;
- как минимум пустой экран;
- кнопка «Назад» и рабочий возврат.

Optional:

- полноценная реализация экрана «Задания».
