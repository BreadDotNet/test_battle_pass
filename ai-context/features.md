# Features

## Battle Pass

Status: architecture and design specification ready, UI pending

Implemented:

- требования и обязательные состояния задокументированы;
- создан app shell с минимальным placeholder `Battle Pass`;
- server-facing data contract записан в корневой README;
- реализованы расширяемая immutable domain model и concrete mock source;
- reward tracks, lifecycle сезона и чистые claim/replace operations поддержаны domain model;
- реализован Cubit с тремя согласованными сценариями;
- добавлены минимальный typed DI и data source contract;
- app shell переведён на `go_router` с корневым Battle Pass route;
- Cubit создаётся отдельным route-owned provider через `BlocWrapper`;
- добавлен минимальный набор тестов только для data/domain.
- из Figma извлечены точные значения трёх обязательных состояний, сохранены reference screenshots и 43 UI assets.

Pending:

- главный экран «БП / Главная»;
- состояния «премиум не куплен», «премиум куплен / награда» и «максимальный уровень»;
- привязка presentation к данным Cubit и demo-контрол переключения;
- статическая точная вёрстка по готовой спецификации `design/README.md`;
- уместные взаимодействия и анимации.

## Tasks

Status: not started

Required minimum:

- переход с главного экрана;
- как минимум пустой экран;
- кнопка «Назад» и рабочий возврат.

Optional:

- полноценная реализация экрана «Задания».
