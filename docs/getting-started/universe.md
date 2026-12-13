---
title: Typst Universe
description: Установка typo-stp из каталога пакетов Typst.
---

# Typst Universe

Пакет опубликован в каталоге Typst Universe:

- [typo-stp на Typst Universe](https://typst.app/universe/package/typo-stp)

## Создание проекта

```bash
typst init @preview/typo-stp:0.3.0 my-report
cd my-report
typst watch main.typ
```

Если не указывать версию, Typst возьмёт последнюю доступную в Universe. Для
воспроизводимости лучше указывать версию явно.

## Подключение в существующем документе

```typst
#import "@preview/typo-stp:0.3.0": *

#show: template
```

`#show: template` применяется один раз — в главном файле. Включаемые файлы
не должны повторять этот show-rule.

## Если версии нет в Universe

Universe может отставать от репозитория. Если `0.3.0` там ещё нет:

1. Склонируйте репозиторий.
2. Установите пакет локально по инструкции
   [Установка](/getting-started/installing).
3. Используйте то же имя `@preview/typo-stp:0.3.0` — Typst найдёт локальную
   версию.

## Требования

- Typst. Примеры проверены на версии 0.15.1.
- Шрифты `Times New Roman`, `Courier New`, `TeX Gyre Termes Math`.
- Для ведомостей и перечня элементов — `GOST Type B`.

Без Times New Roman документ соберётся, но внешний вид и разбиение на
страницы будут отличаться.
