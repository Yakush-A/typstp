---
title: Ведомость документов
description: Построение ведомости документов через lod и listOfDocuments.
---

# Ведомость документов

Ведомость документов строится из YAML:

```typst
#appendix("обязательное", "Ведомость документов") <lod>

#lod(path("documents.yml"))
```

Страница ведомости создаётся без номера. Шрифт — `GOST Type B`.

## YAML

```yaml
text:
  записка:
    code: "ГУИР КП 6-05-0612-02 023 ПЗ"
    name-lines:
      - "Пояснительная записка"
    pages: 50

graphics:
  functional:
    code: "ГУИР.05061202.023.01"
    name-lines:
      - "Функциональная схема"
      - "алгоритма"
    format: "А3"

data:
  footer:
    code: "ГУИР КП 6-05-0612-02 023 ПЗ"
    title-lines:
      - "Тема работы"
    developer: "Иванов"
    reviewer: "Петров"
    norm-control: "Котов"
    approver: "Собак"
    current-page: 50
    total-pages: 50
    department: "ЭВМ"
    group: "450501"
  left:
    code: "ГУИР.ГУИР.353503.023 ПЗ"
```

## Секции

| Секция | Поля |
| --- | --- |
| `text` | `code`, `name-lines`, `pages` |
| `graphics` | `code`, `name-lines`, `format` |
| `data.footer` | `code`, `title-lines`, `developer`, `reviewer`, `norm-control`, `approver`, `current-page`, `total-pages`, `department`, `group` |
| `data.left` | `code` |

`name-lines` — массив строк: каждая строка названия выводится отдельно.
`pages` превращается в `50 с.`, `format` — в `Формат А3`.

Ключи `text` и `graphics` должны присутствовать. Если раздел пуст, оставьте:

```yaml
text: {}
graphics: {}
```

## Низкоуровневый вариант

```typst
#listOfDocuments(
  main-table-config: (
    documents: (
      (section-title: "Текстовые документы"),
      (
        code: "ГУИР КП 6-05-0612-02 023 ПЗ",
        name-lines: ("Пояснительная записка",),
        note: "50 с.",
      ),
    ),
  ),
  left-table-config: (
    left-doc-number: "ГУИР.ГУИР.353503.023 ПЗ",
  ),
  footer-table-config: (
    doc-number: "ГУИР КП 6-05-0612-02 023 ПЗ",
    title: ("Тема работы",),
    doc-type: "Ведомость курсового проекта",
    developer: "Иванов",
    reviewer: "Петров",
    norm-control: "Котов",
    approver: "Собак",
    lit: "Т",
    current-page: 50,
    total-pages: 50,
    department: "ЭВМ",
    group: "450501",
  ),
)
```

## Ограничения

- `lod` зашивает тип ведомости: в штампе всегда «Ведомость курсового
  проекта».
- Ведомость рассчитана на одну страницу и 30 строк.
- Параметры `main-table-conf`, `left-table-conf` и `footer-table-conf` у
  `lod` объявлены, но не используются: функция собирает их сама.
- Порядок и состав документов проверяет автор.

Подробнее — в разделе [Ограничения](/reference/limitations) и
[API](/reference/api).
