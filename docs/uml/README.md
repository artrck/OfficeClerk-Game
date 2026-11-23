# UML-диаграммы OfficeClerk

Диаграммы построены по исходному коду проекта и описывают все типы, объявленные в нём.

## Инструменты

- [PlantUML](https://plantuml.com/) `1.2026.10` — язык описания и рендеринг диаграмм.
- [Graphviz](https://graphviz.org/) `16.1.2` — автоматическая раскладка графа.
- OpenJDK `27` — среда выполнения PlantUML.

Установка на macOS:

```bash
brew install plantuml
```

## Состав диаграмм

| Файл | Содержание |
|---|---|
| `00-class-overview.puml` | Обзорная диаграмма всех типов и основных связей. |
| `01-full-class-model.puml` | Полная модель: все классы, перечисления, структура, поля и методы. |
| `02-core-state.puml` | `Game1`, `Program`, перечисление `Stat` и переходы между экранами. |
| `03-levels.puml` | `FirstLevel`, `SecondLevel`, `Paper`, `Boss`, `PixelColor`. |
| `04-ui-audio.puml` | Экраны, `AuxiliaryMethods`, `GameAudio`, `VideoScreensaver`. |

Для каждого исходника сгенерированы файлы `.svg` (масштабируемые, для документов) и `.png` (растровые, для быстрого просмотра).

## Покрытие классов

В диаграммах представлены все 16 типов проекта:

1. `Program` — точка входа (top-level statements).
2. `Game1` — главный класс игры.
3. `Stat` — перечисление состояний.
4. `Paper` — летящая бумага.
5. `Boss` — босс второго уровня.
6. `FirstLevel` — первый уровень.
7. `SecondLevel` — второй уровень.
8. `SecondLevel.PixelColor` — вложенная структура цвета.
9. `AuxiliaryMethods` — помощники UI и управления.
10. `Menu` — главное меню.
11. `Settings` — настройки звука.
12. `LevelSelection` — выбор уровня.
13. `InfoBoard` — экран справки.
14. `GameOver` — экран поражения.
15. `VideoScreensaver` — интро-видео.
16. `GameAudio` — фоновая музыка.

## Обозначения

- `+` — `public`, `#` — `protected`, `-` — `private`.
- `{static}` — статический член класса.
- `<<static>>` — статический класс.
- `<<struct>>` — структура.
- `<<entry point>>` — точка входа приложения.
- Сплошная линия с ромбом — композиция/агрегация.
- Пунктирная стрелка — зависимость или использование.
- `--|>` — наследование.

Внешние типы MonoGame (`Game`, `SpriteBatch`, `Texture2D`, `SoundEffect`, `Video`, `VideoPlayer` и др.) показаны как типы полей и параметров, но не раскрываются как отдельные классы библиотеки.

## Перегенерация

```bash
./docs/uml/render.sh
```

Или вручную:

```bash
cd docs/uml
PLANTUML_LIMIT_SIZE=16384 plantuml -charset UTF-8 -tsvg ./*.puml
PLANTUML_LIMIT_SIZE=16384 plantuml -charset UTF-8 -tpng ./*.puml
```
