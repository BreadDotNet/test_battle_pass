# Design Specification

Status: not extracted. Stage 3 has not started.

## Source

- Assignment: `flutter_test_task.pdf`.
- Figma: PDF содержит встроенную ссылку, но по указанию пользователя макет на Stage 0 не открывался. Перед Stage 3 пользователь предоставит или подтвердит актуальный источник.
- Target device / frame: not specified in the PDF.
- Orientation: must be obtained from Figma; not specified in the PDF.

## Known Required Frames / States

Подтверждено только текстом задания:

- основной экран «БП / Главная»;
- «премиум не куплен»;
- «премиум куплен / награда»;
- «максимальный уровень».

Полноценный экран «Задания» optional, но навигация на минимальный пустой экран с кнопкой «Назад» обязательна. Наличие и состав соответствующих Figma-фреймов пока не проверялись.

## Required Extraction at Stage 3

- frame size, orientation и safe-area assumptions;
- layout, размеры, отступы, gaps и alignment;
- typography, colors и opacity;
- radii, strokes, shadows и gradients;
- размеры и поведение компонентов;
- assets, icons, image sizing и cropping;
- различия всех обязательных состояний;
- scroll/overflow behavior;
- неоднозначности и недостающие значения.

## Assets and References

Пока отсутствуют. `design/reference/` и `design/assets/` зарезервированы для Stage 3; никаких файлов из Figma не экспортировалось.

## Ambiguities

- Неизвестно, означает ли «премиум куплен / награда» один frame/state или несколько вариантов.
- Точные размеры, ориентация, overflow/scroll behavior и визуальные состояния можно определить только после Figma extraction.
