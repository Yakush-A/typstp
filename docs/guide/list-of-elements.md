---
title: Перечень элементов
description: Построение перечня элементов через loe и listOfElements.
---

# Перечень элементов

Перечень элементов оформляется через `loe`:

```typst
#appendix("обязательное", "Перечень элементов") <loe>

#loe(
  path("elements.yml"),
  main-table-conf: (
    elements: (
      (section-title: "Конденсаторы"),
      (code: "C1", name: "Чип танталовый", quantity: 1, note: "Epcos"),
      (code: "C2, C3", name: "Чип керамический", quantity: 2, note: "Epcos"),
      (section-title: "Микросхемы"),
      (code: "DA1", name: "AD7705BR", quantity: 1, note: "Analog Devices"),
    ),
  ),
)
```

## YAML

Из YAML берётся только `data.footer`:

```yaml
data:
  footer:
    developer: "Иванов"
    reviewer: "Петров"
    norm-control: "Котов"
    approver: "Собак"
    department: "ЭВМ"
    group: "450501"
```

Ключ `elements` в YAML автоматически не раскладывается в таблицу. Его нужно
передать вручную в `main-table-conf`, как в примере выше.

В примере `example/something/elements.yml` элементы сгруппированы по разделам,
но `loe` эту структуру не читает. Для группировки используйте элементы
`(section-title: "...")` в массиве `elements`.

## Элемент

| Поле | Что это |
| --- | --- |
| `section-title` | Заголовок группы; вместо элемента |
| `code` | Позиционное обозначение |
| `name` | Наименование |
| `quantity` | Количество |
| `note` | Примечание |

## Низкоуровневый вариант

```typst
#listOfElements(
  main-table-config: (
    elements: (
      (section-title: "Конденсаторы"),
      (code: "C1", name: "Чип танталовый", quantity: 1, note: "Epcos"),
    ),
  ),
  footer-table-config: (
    doc-number: "ГУИР КП 6-05-0612-02 023 ПЗ",
    title: ("Тема работы", "Секретный DeepSeek API"),
    doc-type: "Перечень элементов",
    developer: "Иванов",
    reviewer: "Петров",
    norm-control: "Котов",
    approver: "Собак",
    lit: "Т",
    current-page: 1,
    total-pages: 1,
    department: "ЭВМ",
    group: "450501",
  ),
)
```

## Ограничения

- `loe` зашивает номер документа, тему, текущую и общую страницы в штампе.
- Перечень рассчитан на одну страницу; автоматического продолжения нет.
- `main-table-conf` обязателен: без него `loe` обращается к `config.elements`
  у `none`.
- Параметр `footer-table-conf` у `loe` объявлен, но перекрывается внутренним
  конфигом.
- Для штампа нужен шрифт `GOST Type B`.

Подробнее — в разделе [Ограничения](/reference/limitations) и
[API](/reference/api).
