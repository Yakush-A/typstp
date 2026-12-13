#import "constants.typ": *

// Плейсхолдер для стандартного значения, которое нужно 
// обязательно заменить
#let change-me(arg) = text(fill: red, arg)

// Нижнее подчеркивание под место для подписи
// с возможным наименованием
#let signature-place(
  // Надпись под местом, условно:
  //
  // ___________
  //   подпись
  //
  supplement: none,

  // Длина подчеркивания
  length,
) = {
  line(
    length: length,
    start: (0mm, 12pt),
    stroke: (thickness: 0.75pt),
  )
  align(center)[#text(size: 10pt)[#supplement]]
}

// Надпись Минобр, БГУИР
// думаю тут все очевидно 
#let minobr-bsuir = align(center)[
  Министерство образования Республики Беларусь \ \
  Учреждение образования \
  БЕЛОРУССКИЙ ГОСУДАРСТВЕННЫЙ УНИВЕРСИТЕТ \
  ИНФОРМАТИКИ И РАДИОЭЛЕКТРОНИКИ
]


// Титульник из приложения В акуального СТП
#let title-stp-diploma(
  // Факультет (без слова "факультет")
  faculty: change-me[полное название факультета],

  // То же самое с кафедрой
  department: change-me[полное название кафедры],
  
  // Аббревиатура кафедры (ЭВМ, ПОИТ и т.д.)
  department-abbr: change-me[ХХХХ],
  
  // Заведующий кафедрой
  department-head: change-me[Б.Г. Саахов],
  
  // Тема дипломного проекта
  topic: change-me[СИСТЕМА IP-ТЕЛЕФОНИИ НА БАЗЕ МУЛЬТИСЕРВИСНОЙ \ ПЛАТФОРМЫ АБОНЕНТСКОГО ДОСТУПА],
  
  // Код документа (или как это называется?)
  code: change-me[БГУИР ДП 1-08 01 01 07 001 ПЗ],

  // Инициалы, фамилия студента
  student: change-me[В.Д. Иванов],
  
  // Инициалы, фамилия руководителя КП
  supervisor: change-me[Е.Д. Петров],

  // Инициалы, фамилия консультанта кафедры
  consultant-department: change-me[А.В. Сидоров],

  // Инициалы, фамилия консультанта по экономическому разделу
  consultant-economics: change-me[К.Г. Маркс],

  // Инициалы, фамилия консультанта по разделу охраны труда
  consultant-safety: change-me[Я.Я. Заяц],

  // Инициалы, фамилия нормоконтролера 
  normocontroller: change-me[А.Я. Волк],

  // Инициалы, фамилия рецензента
  reviewer: change-me[И.И. Васечкин],

  // Год внизу в надписи "Минск 20XX"
  year: datetime.today().display("[year]"),
) = (
  {
    // Отключение красной строки
    set par(first-line-indent: 0mm)

    // Отключение нумерации на странице
    set page(numbering: none)


    // Лицевая часть страницы
    page[

      #minobr-bsuir \

      // Левый верхний блок с информацией о факультете, кафедре
      #grid(
        columns: (auto, 1fr),
        rows: (1em, 1em),
        row-gutter: line-height,
        column-gutter: 0.3em,

        [Факультет], faculty,
        [Кафедра], department,
      ) \

      // Правый блок пониже с допуском к защите
      #grid(
        columns: (9cm, auto, auto),
        rows: (2 * line-height, line-height),
        row-gutter: 4mm,
        column-gutter: 0.3em,

        none,
        grid.cell(colspan: 2)[
          _К защите допустить:_ \
          Заведующий кафедрой #department-abbr \
        ],

        none,
        [ #signature-place(3cm) ],
        [ #department-head ],
      )

      #v(1fr)


      // думаю, все очевидно
      #align(center)[
        ПОЯСНИТЕЛЬНАЯ ЗАПИСКА \ дипломного проекта \ на тему \ \
        *#topic* \ \
        #code
      ]

      #v(1fr)


      // Часть со всеми инициалами 
      #grid(
        columns: (12cm, 1fr),
        row-gutter: 1em,

        [Студент], [#student],
        [Руководитель], [#supervisor],
        [Консультанты:], none,
        [#h(8mm) _от кафедры #department-abbr _], [#consultant-department],
        [#h(8mm) _по экономическому разделу_], [#consultant-economics],
        [#h(8mm) _по разделу охраны труда \ (экологической безопасности, ресурсо- \ и энергосбережению)_],
        [#consultant-safety],

        [Нормоконтролёр], [#normocontroller],
        [Рецензент], [#reviewer],
      )

      #v(1fr)
      #align(center)[Минск #year]
    ]

    // Оборотная часть титульника
    page[
      #v(1fr)

      #stack(
        spacing: 0.7em,

        [
          Решением рабочей комиссии \
          допущен(а) к защите дипломного проекта \
        ],
        [],

        [Председатель рабочей комиссии],
        [],

        // Стек потому что эта подпись по дефолту переносит строку, 
        // я хз как это решить)
        stack(
          dir: ltr,
          spacing: 0.3em,
          signature-place(supplement: [Подпись], 35mm),
          [(],
          signature-place(supplement: [Инициалы и фамилия], 50mm),
          [)],
        ),
        [],

        stack(
          dir: ltr,
          [«],
          signature-place(8mm),
          [»],
          [~июня #year г.],
        ),
        [],
      )

      // Просто рандомное расстояние от низа страницы
      #v(3cm)

    ]
  }
  // Обязательно уменьшаем счетчик страниц т.к. это считается второй
    + counter(page).update(n => n - 1)
)


// Титульник для лабораторных работ
//
// !!! выведен только на личном опыте
#let title-lab(
  // Факультет (без слова "факультет")
  faculty: change-me[полное название факультета],
  
  // То же самое с кафедрой 
  department: change-me[полное название кафедры],
  
  // Название дисциплины
  discipline: change-me[дисциплина],

  // Тема лабы
  topic: change-me[Изучение секретного DeepSeek API],

  // Номер лабы
  num: change-me[1],

  // Вариант (если не указан, слова "вариант" не будет написано)
  variant: none,

  // Инициалы, фамилия студента
  student: change-me[В.Д. Иванов],

  // Инициалы, фамилия преподавателя
  teacher: change-me[Е.Д. Петров],

  // год
  year: datetime.today().display("[year]"),
) = page(numbering: none)[
  // Опять выключение красной строки
  #set par(first-line-indent: 0mm)

  #minobr-bsuir \

  // Верхний левый блок с информацией о факультете, кафедре и дисциплине
  #stack(
    spacing: line-height,

    [Факультет #faculty],
    [Кафедра #department],
    [Дисциплина: #discipline],
  )

  #v(1fr)

  // Название, номер лабы
  #align(center)[
    ОТЧЁТ \ ПО ЛАБОРАТОРНОЙ РАБОТЕ #num \ на тему \
    #topic \

    // Если указан вариант, под темой будет написано "Вариант X"
    #if (variant != none) [
      Вариант #variant
    ]
  ]

  #v(1fr)

  // Инфа о студенте, преподавателе
  // TODO: Добавить возможность делать титульники для нескольких студентов
  #grid(
    columns: (12cm, 1fr),
    row-gutter: line-height,

    [Студент], [#student],
    [Преподаватель], [#teacher],
  )

  #v(1fr)
  #align(center)[Минск #year]
]

