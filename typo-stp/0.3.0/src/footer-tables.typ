// Функции создания [основной надписи?] короче таблички внизу чертежа,
// где указываются название, код, кто разработал, проверил и т.д.

#import table: cell

#let left-cell(body) = cell(align: left)[#pad(left: 5pt)[#body]]

#let left-footer-cell(body) = cell(align: left)[#pad(left: 1pt)[#body]]

#let right-label(content) = align(
  right,
  pad(right: 10pt, top: 3pt, text(size: 12pt, content)),
)

#let empty() = {
  ([], [], [], [])
}


// Пример конфига надписи
//
// let footer-table-conf = (
//   doc-number: "ГУИР КП 6-05-0612-02 023 ПЗ",
//   title: (
//     "Тема работы хз что написать",
//     "Секретный DeepSeek API",
//   ),
//   doc-type: "Ведомость курсового проекта",
//   developer:    docs.data.footer.developer,
//   reviewer:     docs.data.footer.reviewer,
//   norm-control: docs.data.footer.norm-control,
//   approver:     docs.data.footer.approver,
//   lit: "Т",
//   current-page: docs.data.footer.current-page,
//   total-pages:  docs.data.footer.total-pages,
//   department:   docs.data.footer.department,
//   group:        docs.data.footer.group,
// )

#let footer-table-height = 40mm

#let footerTable(config) = {
  text(
    size: 10pt,

    table(
      columns: (7mm, 10mm, 23mm, 15mm, 10mm, 70mm, 5mm, 5mm, 5mm, 15mm, 20mm),
      rows: (5mm,) * 8,
      align: center + horizon,
      stroke: (x, y) => {
        if x in range(5) {
          let top-width = if y in (1, 4, 5, 6, 7) { 1pt } else { 2pt }
          (left: 2pt, right: 2pt, top: top-width, bottom: 2pt)
        } else {
          2pt
        }
      },

      [], [], [], [], [],
      cell(colspan: 6, rowspan: 3, text(size: 20pt, [#config.doc-number])),
      //row

      [], [], [], [], [],
      //row

      [Изм.], [Лист], [№ докум.], [Подп.], [Дата],
      //row

      cell(colspan: 2, left-footer-cell[Разраб.]),
      left-footer-cell[#config.developer],
      [],
      [],
      cell(rowspan: 5, text(size: 10pt, [#upper(config.title.join(
          linebreak(),
        )) \ #text(size: 12pt)[#config.doc-type]])),
      cell(colspan: 3)[Лит.],
      [Лист],
      [Листов],
      //row

      cell(colspan: 2, left-footer-cell[Пров.]),
      left-footer-cell[#config.reviewer],
      [],
      [],
      [],
      [#config.lit],
      [],
      [#config.current-page],
      [#config.total-pages],
      //row

      cell(colspan: 2, left-footer-cell[Т.контр.]),
      [],
      [],
      [],
      cell(colspan: 5, rowspan: 3, text(
        size: 12pt,
        [#config.department, \ гр. #config.group],
      )),
      //row

      cell(colspan: 2, left-footer-cell[Н.контр.]),
      left-footer-cell[#config.norm-control],
      [],
      [],
      //row

      cell(colspan: 2, left-footer-cell[Утв.]),
      left-footer-cell[#config.approver],
      [],
      [],
    ),
  )
}

#let footer-table-short-height = 15mm

#let footerTableShort(config) = {
  text(
    size: 10pt,

    table(
      columns: (7mm, 10mm, 23mm, 15mm, 10mm, 110mm, 10mm),
      rows: (5mm,) * 3,
      align: center + horizon,
      stroke: (x, y) => {
        if x in range(5) {
          let top-width = if y in (1, 4, 5, 6, 7) { 1pt } else { 2pt }
          (left: 2pt, right: 2pt, top: top-width, bottom: 2pt)
        } else {
          2pt
        }
      },

      [], [], [], [], [],
      cell(
        colspan: 1,
        rowspan: 3,
        text(
          size: 20pt,
          [#config.doc-number],
        ),
      ),

      cell(
        inset: 0pt,
        colspan: 1,
        rowspan: 3,
        grid(
          rows: (7mm, 8mm),
          columns: 10mm,
          stroke: (y: 2pt),

          [Лист],
          [#config.current-page]
        ),
      ),
      //row

      [], [], [], [], [],
      //row

      [Изм.], [Лист], [№ докум.], [Подп.], [Дата],
      //row
    ),
  )
}

