---
layout: home

hero:
  name: typo-stp
  text: Шаблон Typst для БГУИР СТП 01-2024
  actions:
    - theme: brand
      text: Быстрый старт
      link: /getting-started/quick-start
    - theme: alt
      text: GitHub
      link: https://github.com/Yakush-A/typstp

features:
  - title: Титульники
    details: Дипломный и лабораторный титульные листы с полями-заглушками.
  - title: Приложения и ведомости
    details: Приложения с буквенной нумерацией, автоматическая генерация перечня элементов и ведомости документов.
  - title: Скилл для агентов
    details: Готовые инструкции и линтер для проверки документа.
---

## Установка

Создайте проект из шаблона:

```sh
typst init @preview/typo-stp:0.3.0 my-report
cd my-report
typst watch main.typ
```

Или подключите пакет в существующем документе:

```typst
#import "@preview/typo-stp:0.3.0": *

#show: template
```

`#show: template` нужно применять один раз — в главном файле документа.

::: tip
Если версия `0.3.0` ещё не опубликована на Typst Universe, установите пакет
локально. Как это сделать — в разделе [Установка](/getting-started/installing).
:::

## Что дальше

- [Быстрый старт](/getting-started/quick-start) — первый документ за пару минут.
- [Настройки шаблона](/guide/template) — параметры `template` и титульники.
- [Текст и перечисления](/guide/text) — заголовки, списки, `abclist`.
- [Иллюстрации](/guide/images) — рисунки, подписи и продолжение на следующем листе.
- [Покрытие СТП](/reference/stp) — что уже реализовано, а что пока нет.

Документация относится к версии `0.3.0`. Если вы используете другую версию
пакета, проверьте доступный в ней API.
