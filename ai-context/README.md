# Battle Pass Test Task — AI Context

Этот каталог — постоянный project knowledge layer для поэтапного выполнения Flutter-тестового задания. Он позволяет продолжить работу в новой сессии без повторного анализа исходных материалов.

## Required Read Order

1. `ai-context/workflow.md`
2. `ai-context/assignment.md`
3. `ai-context/architecture.md`
4. `ai-context/decisions.md`
5. `design/README.md`, если работа связана с UI
6. релевантные исходные файлы проекта

## Sources of Truth

- исходное задание определяет требования;
- текущий код определяет фактически реализованное поведение;
- `ai-context/workflow.md` определяет текущую стадию;
- после Stage 3 `design/README.md` определяет извлечённые значения макета.

Текущий указатель: Stage 8 является следующей стадией и ожидает явного разрешения. Stage 7 navigation и Stage 7A adaptive/interactivity amendment завершены и проверены на физическом Android `2400 × 1080`: приложение использует responsive landscape profiles, constraint-based composition без root scroll и lazy horizontal reward rail с drag, snap и стрелками. Route-level UI хранится в `presentation/pages/`; составные Battle Pass widgets разложены по feature-группам, по одному публичному Widget-классу на файл. Полноценный Tasks UI остаётся optional. Автоматические тесты должны оставаться минимальными и ограничиваться data/domain слоями, пока пользователь явно не изменит эту политику. Пользователь может вручную менять файлы между стадиями; при возобновлении нужно сначала сверить документацию с текущим состоянием репозитория.
