# Battle Pass — Flutter Test Task

Тестовое задание на реализацию экрана боевого пропуска по Figma-макету. Реализованы все обязательные пользовательские сценарии: три состояния Battle Pass, mock-driven Cubit interactions, анимации, переход на минимальный экран «Задания» и рабочий возврат.

## Run

Требуется Flutter stable. Базовый запуск:

```bash
flutter pub get
flutter run
```

В VS Code в разделе Run and Debug доступны конфигурации `Battle Pass (Debug)`, `Battle Pass (Profile)` и `Battle Pass (Release)`.

## Implemented

- проанализирован `flutter_test_task.pdf`;
- разделены обязательный и optional scope;
- зафиксированы технические ограничения, критерии оценки и требования к сдаче;
- создана локальная документация для продолжения работы по стадиям;
- создан Flutter-проект для Android и iOS;
- стандартный counter app заменён app shell, затем placeholder заменён static Battle Pass screen;
- добавлен обязательный `flutter_bloc`;
- описан server-facing контракт Battle Pass;
- реализованы domain model, concrete mock source и Cubit для трёх согласованных сценариев;
- domain-сущности разделены по файлам и реализованы как открытые immutable value-типы с чистыми операциями;
- free/premium линии обобщены в расширяемую сущность reward track;
- добавлены `go_router`, минимальный typed DI и общий `BlocWrapper`;
- Cubit создаётся отдельным route-level provider и использует обязательные feature typedefs;
- добавлены VS Code launch-конфигурации Debug, Profile и Release через `lib/main.dart`;
- извлечена точная Figma specification трёх обязательных состояний, сохранены reference frames и 43 UI assets;
- initial `premium not purchased` frame сохраняет точную Figma geometry на `2320 × 1080`, а wide/regular/compact profiles адаптируют composition к другим landscape viewport;
- все три required states подключены к Cubit через production-facing season data;
- скрытый long-press demo-selector переключает сценарии, не добавляя постоянный элемент в evaluated canvas;
- добавлены regional state dissolves, animated reward progress и ненавязчивые glow loops с reduced-motion fallback;
- primary Battle Pass controls подключены к Cubit: purchase premium, level-up, reward selection, single/all claim и reward rail navigation;
- task card получает mock/domain-данные, а max-state action получает опыт и переводит задачу в claimed;
- action «Задания» открывает отдельный route с empty state, экранным и системным возвратом;
- Close, hero info controls и пункты sidebar получили press feedback и осмысленные secondary fallback destinations;
- подключены официальный Geologica variable font без system text scaling, landscape-only immersive mode и responsive constraint-based scaling;
- reward rail строится лениво из domain data через horizontal sliver list, поддерживает drag, nearest-item snap, одношаговые стрелки и pinned final reward;
- добавлены минимальные тесты только для data и domain слоёв.

## Required Scope

- главный экран «БП / Главная»;
- состояния «премиум не куплен», «премиум куплен / награда» и «максимальный уровень» с возможностью переключения;
- mock-данные без бэкенда;
- переход на экран «Задания»; минимум — пустой экран с кнопкой «Назад»;
- точная реализация макета, Cubit на `flutter_bloc` и уместное оживление интерфейса;
- proto-подобная схема данных боевого пропуска прямо в этом README до начала вёрстки.

Все перечисленные обязательные пункты реализованы. Финальная QA и delivery-проверка выполняются на следующих этапах workflow.

## Optional Scope

- полноценный экран «Задания» вместо обязательного минимального экрана-заглушки.

## Architecture

`main.dart` фиксирует landscape immersive presentation, создаёт app dependencies через единый composition root и запускает `BattlePassApp` с `MaterialApp.router`. Минимальный typed DI предоставляет `BattlePassDataSource`, а только корневой Battle Pass route создаёт feature Cubit через `BattlePassProvider`; secondary routes не дублируют его ownership. Route-level UI хранится в `presentation/pages/`, а каждый именованный Widget-класс — в отдельном публичном feature-файле; составные Battle Pass области сгруппированы по hero, premium panel, rewards и task card. Concrete mock source возвращает server-shaped `BattlePassSeason`; derived-состояния и чистые преобразования вычисляются domain model, а Cubit хранит выбранный demo-сценарий отдельно от данных сезона. Открытые domain-классы используют `final`-поля, value equality, неизменяемые коллекции и `copyWith`. UI выводит visual state из premium, progress, task и reward data; `BattlePassLayoutMetrics` распределяет основные зоны через constraint-based wide/regular/compact profiles, сохраняя `2320 × 1080` как точный wide reference. Reward selection остаётся в Cubit, а presentation-only scroll offset — в локальном `ScrollController`; demo enum изолирован в невидимом long-press wrapper. Purchase, level-up, task/reward claim выполняются pure season operations; invalid actions игнорируются. Анимации принадлежат presentation layer: стабильные regions cross-fade-ятся внутри прежних bounds, reward progress tween-ится в lazy rail overlay, а continuous glows отключаются через reduced-motion/TickerMode policy.

## Data Contract

Контракт описывает данные, которые экран мог бы получать от сервера. Он намеренно не содержит выбранный demo-сценарий или другие локальные UI-переключатели.

```text
rpc BattlePass {
  message Reward {
    string id = 64             "Стабильный идентификатор награды";
    string kind = 32           "Тип награды: currency, item или booster";
    string title = 64          "Отображаемое название награды";
    string iconAssetKey = 128  "Ключ иконки или изображения награды";
    int32  amount              "Количество; для уникального предмета равно 1";
    string status = 16         "Состояние: locked, available или claimed";
  }

  message RewardTrack {
    string id = 32                    "Стабильный идентификатор дорожки";
    string title = 64                 "Отображаемое название дорожки";
    bool requiresPremium              "Требуется ли premium access";
    repeated Reward rewards max 3     "Награды дорожки на одном уровне";
  }

  message Level {
    int32 levelNumber                         "Порядковый номер уровня";
    int32 requiredExperience                  "Суммарный опыт для достижения уровня";
    repeated RewardTrack rewardTracks max 4   "Дорожки наград уровня";
  }

  message Progress {
    int32 currentLevel          "Текущий достигнутый уровень";
    int32 currentExperience     "Опыт внутри текущего уровня";
    int32 experienceToNextLevel "Опыт, необходимый для следующего уровня; 0 на максимальном";
    int32 maxLevel              "Максимальный уровень сезона";
  }

  message Task {
    string id = 64              "Стабильный идентификатор задания";
    string description = 256    "Условие задания";
    int32 rewardExperience      "Опыт за выполнение";
    int32 progress              "Текущий прогресс выполнения";
    int32 target                "Целевое значение прогресса";
    bool experienceClaimed      "Получен ли опыт за завершённое задание";
  }

  message Premium {
    string status = 16              "Состояние доступа: notPurchased или purchased";
    string priceLabel = 32          "Отформатированная цена предложения";
    string purchaseActionLabel = 32 "Подпись действия покупки или статус владения";
  }

  message Season {
    string id = 64                    "Стабильный идентификатор сезона";
    string title = 64                 "Название боевого пропуска";
    string subtitle = 128             "Дополнительное описание сезона";
    string startsAtIso8601 = 32       "Дата начала сезона в ISO 8601";
    string endsAtIso8601 = 32         "Дата окончания сезона в ISO 8601";
    Premium premium                   "Данные премиального доступа";
    Progress progress                 "Текущий прогресс игрока";
    repeated Level levels max 50      "Уровни и награды сезона";
    repeated Task tasks max 20         "Задания сезона и их прогресс";
  }

  outgoing Show {
    Season season "Актуальное состояние боевого пропуска";
  }
}
```

Локальный переключатель демонстрационных сценариев не является частью server contract. Каждый сценарий возвращает согласованный `Season`, а UI выводит состояние премиума, прогресс и награды из полученных данных.

## Design Source

Актуальный источник — Figma file `RsKKL7902AZ38WzSgtzkis`, extraction snapshot version `2386464008905149882`. Точный wide reference `2320 × 1080`, responsive profile contract, layout, typography, colors, эффекты, различия трёх required states, clipping, references и asset inventory записаны в `design/README.md`. На extraction использовано 4 из ограниченных 6 Figma requests.

## Decisions / Ambiguities

Требования, открытые вопросы и принятые решения ведутся в:

- `ai-context/assignment.md`;
- `ai-context/decisions.md`;
- `design/README.md`.

## Verification

Использована Flutter 3.44.9 stable / Dart 3.12.2. После архитектурной поправки Stage 2 выполнены:

- `dart format lib test`;
- `flutter analyze`;
- `flutter test`.

Все проверки прошли: `dart format --set-exit-if-changed lib test`, `flutter analyze` и 8 минимальных data/domain тестов. Static initial UI ранее сравнен с Figma reference на Android `2400 × 1080` с RMSE `0.0517417`; после Stage 5 пользователь подтвердил три runtime states. Stage 7A на том же физическом устройстве проверил responsive wide layout, reward markers/progress, drag/snap, стрелки, Tasks route и оба способа возврата без runtime exception/overflow. Regular/compact профили и iOS остаются фокусом отдельного Stage 8 QA.

## Delivery

Финальная сдача должна быть публичным git-репозиторием или архивом с коротким README, содержащим инструкцию запуска, реализованный и осознанно исключённый scope, а также решения по спорным местам макета.

## AI Usage

ИИ использован для анализа исходного PDF, подготовки project knowledge layer, создания Flutter scaffold, проектирования data contract, mock-сценариев, Cubit state architecture, routing/DI infrastructure, исследования типичных расширений Battle Pass, уточнения domain model, извлечения точной Figma specification/asset inventory в условиях ограниченного request budget, реализации/визуального сравнения static primary UI, подключения трёх runtime states, разработки presentation motion, state-driven mechanics и review навигации/интерактивных affordance. Перед сдачей раздел нужно обновить фактическим описанием использования ИИ на оставшихся стадиях; это же описание требуется указать в ответе при отправке задания.
