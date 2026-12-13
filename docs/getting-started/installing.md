---
title: Установка
description: Локальная установка typo-stp из репозитория.
---

# Установка

Если версия `0.3.0` ещё не опубликована на Typst Universe или вы хотите
использовать текущую ветку репозитория, установите пакет локально.

## Требования

- Typst. Примеры в репозитории проверены на Typst 0.15.1.
- Git — чтобы склонировать репозиторий.
- Шрифты `Times New Roman`, `Courier New`, `TeX Gyre Termes Math`.
  Для ведомостей и перечня элементов — `GOST Type B`.

## Клонирование

```bash
git clone https://github.com/Yakush-A/typstp.git
cd typstp
```

Структура пакета:

```text
typo-stp/
  0.1.0/
  0.1.1/
  0.2.0/
  0.2.1/
  0.3.0/
    lib.typ
    typst.toml
    src/
    template/
```

Каждый каталог версии — самостоятельный пакет Typst.

## Куда Typst устанавливает локальные пакеты

Обычно:

| ОС | Каталог |
| --- | --- |
| Linux | `~/.local/share/typst/packages/preview` |
| macOS | `~/Library/Application Support/typst/packages/preview` |
| Windows | `%APPDATA%\typst\packages\preview` |

Внутри должен появиться каталог `typo-stp/0.3.0/`.

## Вариант 1: символическая ссылка на весь пакет

```bash
mkdir -p ~/.local/share/typst/packages/preview

ln -s "$PWD/typo-stp" \
  ~/.local/share/typst/packages/preview/typo-stp
```

После этого доступны все версии из репозитория:

```typst
#import "@preview/typo-stp:0.3.0": *
```

## Вариант 2: ссылка на одну версию

```bash
mkdir -p ~/.local/share/typst/packages/preview/typo-stp

ln -s "$PWD/typo-stp/0.3.0" \
  ~/.local/share/typst/packages/preview/typo-stp/0.3.0
```

## Проверка

Создайте тестовый проект:

```bash
typst init @preview/typo-stp:0.3.0 /tmp/typstp-check
cd /tmp/typstp-check
typst compile main.typ
```

Если команда `typst init` не находит пакет, проверьте:

- существует ли ссылка `~/.local/share/typst/packages/preview/typo-stp/0.3.0`;
- есть ли в каталоге `typst.toml`;
- не опечатка ли в версии.

## Без установки: `--package-path`

Можно не трогать домашний каталог, а передать путь к пакетам при сборке:

```bash
mkdir -p /tmp/typst-packages/preview/typo-stp

ln -s "$PWD/typo-stp/0.3.0" \
  /tmp/typst-packages/preview/typo-stp/0.3.0

typst compile --package-path /tmp/typst-packages main.typ
```

В `--package-path` передаётся каталог, внутри которого лежит
`preview/typo-stp/0.3.0`, а не сам `typo-stp`.

## Обновление

Если вы использовали ссылку на весь `typo-stp`, достаточно обновить
репозиторий:

```bash
git pull
```

Если ссылка указывает на конкретную версию, после появления новой версии
нужно обновить и ссылку.

## Шрифты

Проверить, какие шрифты видит Typst:

```bash
typst fonts | grep -Ei "times new roman|courier new|termes"
```

Если нужного шрифта нет, укажите каталог с ним:

```bash
typst compile --font-path /path/to/fonts main.typ
```

Без Times New Roman Typst подставит другой шрифт, и вёрстка будет отличаться
от эталонной.
