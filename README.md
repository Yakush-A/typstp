# Неофициальный шаблон [Typst](https://typst.app/) для оформления документов [БГУИР СТП 01-2024](https://www.bsuir.by/m/12_100229_1_185586.pdf).

---

[Документация](https://yakush-a.github.io/typstp/) ·
[Примеры](./example) ·
[Typst Universe](https://typst.app/universe/package/typo-stp)

> Текущая версия **0.3.0** находится в разработке.
> Часть возможностей пока экспериментальная.

---

## Возможности

- общие требования СТП: поля, шрифт, интерлиньяж, абзацный отступ;
- разделы, подразделы, пункты и подпункты с автоматической нумерацией;
- содержание с отточием и номерами страниц;
- рисунки и таблицы: подписи, нумерация, повтор шапки, продолжение таблиц;
- формулы: нумерация по разделам и приложениям, расшифровки «где»;
- простые, сложные и буквенные перечисления;
- приложения с буквенной нумерацией;
- сноски;
- титульники диплома и лабораторной работы;
- ведомость документов с импортом из YAML и перечень элементов;
- экспериментальная библиография по ГОСТ 7.1-2003;
- скилл и линтер для AI-агентов.

---

## Документация

- [Быстрый старт](https://yakush-a.github.io/typstp/getting-started/quick-start)
- [Руководство](https://yakush-a.github.io/typstp/guide)
- [API](https://yakush-a.github.io/typstp/reference/api)
- [Покрытие СТП](https://yakush-a.github.io/typstp/reference/stp)
- [Ограничения](https://yakush-a.github.io/typstp/reference/limitations)
- [Скилл](https://yakush-a.github.io/typstp/getting-started/skill)

Исходники документации лежат в [`docs/`](./docs).

---

## Параметры шаблона

```typst
#show: template.with(
  word-like: false,
  hyphenate: true,
  outline-title-16pt: false,
  TNR-math: false,
  section-pagebreak: true,
  source-text-font-size: 12pt,
)
```

| Параметр | По умолчанию | Назначение |
| --- | --- | --- |
| `word-like` | `false` | Приближает интерлиньяж к MS Word |
| `hyphenate` | `true` | Переносы в обычном тексте; в заголовках и подписях всегда отключены |
| `outline-title-16pt` | `false` | Слово «СОДЕРЖАНИЕ» размером 16 pt вместо 14 pt |
| `TNR-math` | `false` | **В 0.3.0 не используется**: шрифт формул задан всегда |
| `section-pagebreak` | `true` | Разрыв страницы перед каждым разделом |
| `source-text-font-size` | `12pt` | Размер шрифта листингов и `raw` |

---

## Примеры

| Пример | Что показывает |
| --- | --- |
| [`example/stp-example`](./example/stp-example) | Дипломный титульник, содержание, разделы, приложения |
| [`example/lab-report`](./example/lab-report) | Отчёт по лабораторной работе |
| [`example/something`](./example/something) | Почти все возможности: списки, формулы, таблицы, ведомости |
| [`example/bibliography`](./example/bibliography) | Библиография и edge-кейсы ГОСТ 7.1-2003 |
| [`example/root`](./example/root) | Листинг файла за пределами каталога документа |
| [`example/thumbnail`](./example/thumbnail) | Документ для превью пакета |

---

## Локальная установка

Если нужной версии нет на Typst Universe:

```bash
git clone https://github.com/Yakush-A/typstp.git
cd typstp

mkdir -p ~/.local/share/typst/packages/preview
ln -s "$PWD/typo-stp" ~/.local/share/typst/packages/preview/typo-stp
```

Проверка:

```bash
typst init @preview/typo-stp:0.3.0 /tmp/typstp-check
```

Пути для macOS и Windows, установка одной версии и `--package-path` описаны
в [документации](https://yakush-a.github.io/typstp/getting-started/installing).

---

## Скилл для AI-агентов

В [`typstp-skill`](./typstp-skill) лежат инструкции и линтер для AI-агентов:

- `SKILL.md` — сценарий работы с документом;
- `references/` — требования СТП, стиль, рецепты, API, библиография;
- `assets/check.py` — линтер документа;
- `assets/main.typ` — скелет документа;
- `assets/sources.yml` — примеры записей Hayagriva.

Запуск линтера:

```bash
bash typstp-skill/assets/check.sh --type lab main.typ
```

Скилл помогает определить тип документа, собрать структуру, проверить поля,
подписи, ссылки, библиографию и орфографию. Он не должен придумывать
титульники, подписи, коды, даты и требования кафедры.

Важно: инструкции скилла сейчас ориентированы на `0.2.1` и ещё не знают про
титульники, `lod`, `loe` и новые параметры 0.3.0. Для 0.3.0 сверяйтесь с
[API](https://yakush-a.github.io/typstp/reference/api).

Для работы агента нужны шрифты `Times New Roman`, `TeX Gyre Termes Math` и
`Courier New`. В репозитории они не лежат из-за лицензий.

---

## Ограничения и TODO

Подробный список — в разделе
[Ограничения](https://yakush-a.github.io/typstp/reference/limitations).
Кратко:

- нет листа задания и полноценной страницы реферата по ГОСТ 7.9;
- `title-lab` — неформальная форма;
- таблица не делится на две части рядом (п. 2.6.8 СТП);
- нет автоматических примечаний (п. 2.9.3 СТП);
- нет сквозной нумерации рисунков, таблиц и формул;
- `abclist` не поддерживает ссылки на элементы;
- `loe` не читает элементы из YAML автоматически;
- `lod` и `loe` рассчитаны на одну страницу;
- стиль библиографии экспериментальный.

TODO:

- ссылки на элементы перечислений;
- проверить стили библиографии;
- сквозная нумерация;
- лист задания, реферат и другие формы титульников;
- формулы: интервалы;
- обновить скилл до 0.3.0;
- многостраничные ведомости и перечень элементов.

## Лицензия

MIT. Автор — Alexey Yakush.

Отдельная благодарность
[bsuir_typst](https://github.com/artemious3/bsuir_typst): из него взяты идеи
и основа для ведомости документов и оформления содержания.

