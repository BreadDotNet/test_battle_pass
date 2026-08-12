# Battle Pass — Flutter Test Task

Тестовое задание на реализацию экрана боевого пропуска по Figma-макету. Завершены анализ, bootstrap, data/state architecture, расширяемая domain model, routing/DI infrastructure, точная Figma extraction и три runtime-состояния primary Battle Pass UI.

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
- initial `premium not purchased` frame реализован как reusable Flutter composition на fixed `2320 × 1080` canvas;
- все три required states подключены к Cubit через production-facing season data;
- скрытый long-press demo-selector переключает сценарии, не добавляя постоянный элемент в evaluated canvas;
- подключены официальный Geologica variable font, landscape immersive mode и uniform viewport scaling;
- добавлены минимальные тесты только для data и domain слоёв.

## Required Scope

- главный экран «БП / Главная»;
- состояния «премиум не куплен», «премиум куплен / награда» и «максимальный уровень» с возможностью переключения;
- mock-данные без бэкенда;
- переход на экран «Задания»; минимум — пустой экран с кнопкой «Назад»;
- точная реализация макета, Cubit на `flutter_bloc` и уместное оживление интерфейса;
- proto-подобная схема данных боевого пропуска прямо в этом README до начала вёрстки.

## Optional Scope

- полноценный экран «Задания» вместо обязательного минимального экрана-заглушки.

## Architecture

`main.dart` фиксирует landscape immersive presentation, создаёт app dependencies через единый composition root и запускает `BattlePassApp` с `MaterialApp.router`. Минимальный typed DI предоставляет `BattlePassDataSource`, а route-level `BattlePassProvider` создаёт feature Cubit через `BlocWrapper`. Concrete mock source возвращает server-shaped `BattlePassSeason`; derived-состояния и чистые преобразования вычисляются domain model, а Cubit хранит выбранный demo-сценарий отдельно от данных сезона. Открытые domain-классы используют `final`-поля, value equality, неизменяемые коллекции и `copyWith`. Fixed-canvas UI выбирает из Cubit только `BattlePassSeason` и выводит visual state из premium, progress и reward statuses; demo enum изолирован в невидимом long-press wrapper.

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
  }

  outgoing Show {
    Season season "Актуальное состояние боевого пропуска";
  }
}
```

Локальный переключатель демонстрационных сценариев не является частью server contract. Каждый сценарий возвращает согласованный `Season`, а UI выводит состояние премиума, прогресс и награды из полученных данных.

## Design Source

Актуальный источник — Figma file `RsKKL7902AZ38WzSgtzkis`, extraction snapshot version `2386464008905149882`. Точные размеры fixed canvas `2320 × 1080`, layout, typography, colors, эффекты, различия трёх required states, clipping, references и asset inventory записаны в `design/README.md`. На extraction использовано 4 из ограниченных 6 Figma requests.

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

Все проверки прошли; `flutter test` выполняет 4 минимальных теста только для data/domain. Static initial UI был собран в debug APK и проверен на Android `2400 × 1080`; normalized full-frame comparison с Figma `premium not purchased` reference дал RMSE `0.0517417`. После Stage 5 пользователь вручную переключил и подтвердил все три runtime states; по его просьбе приложение повторно из основной сессии не запускалось. iOS пока не проверялся.

## Delivery

Финальная сдача должна быть публичным git-репозиторием или архивом с коротким README, содержащим инструкцию запуска, реализованный и осознанно исключённый scope, а также решения по спорным местам макета.

## AI Usage

ИИ использован для анализа исходного PDF, подготовки project knowledge layer, создания Flutter scaffold, проектирования data contract, mock-сценариев, Cubit state architecture, routing/DI infrastructure, исследования типичных расширений Battle Pass, уточнения domain model, извлечения точной Figma specification/asset inventory в условиях ограниченного request budget, реализации/визуального сравнения static primary UI и подключения трёх runtime states через production-facing season data. Перед сдачей раздел нужно обновить фактическим описанием использования ИИ на оставшихся стадиях; это же описание требуется указать в ответе при отправке задания.
