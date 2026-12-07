// -----------------------------------------
// Взято у github.com/artemious3/bsuir_typst
// -----------------------------------------

#import "footer-tables.typ" : *

#let element(code, name, quantity, note) = {
  let cells = (
      code,
      left-cell(name),
      str(quantity),
      note
    )
  cells
}

#let count-rows(..cells) = {
  let total-cells = cells.pos().len()
  int(total-cells / 4)
}


#let section(title) = {
  ([], cell(align: center + horizon, underline(offset: 1.5pt)[#title]), [], [])
}


#let mainTable(config) = {
  let counted-rows = (297mm - 10mm - footer-table-height) / 8mm
  let total-rows = int(counted-rows)


  let content = (
  )

  if config.elements != none {
    for item in config.elements {
      if "section-title" in item {
        content += empty()
        content += section[#item.section-title]
        content += empty()
      } else {
        content += element(item.code, item.name, item.quantity, item.note)
      }
    }
  }



  let used-rows = count-rows(..content)
  let remaining-rows = total-rows - used-rows

  table(
    columns: (20mm, 1fr, 10mm, auto),
    rows: (1fr,) * total-rows,
    align: center + horizon,
    stroke: (x, y) => {
      if x in (0, 1, 2) {
        (left: 2pt, right: 1pt, top: 1pt, bottom: 1pt)
      } else if x == 3 {
        (left: 2pt, right: 2pt, top: 1pt, bottom: 1pt)
      } else {
        1pt
      }
    },

    table.header(
      cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[Поз. \ обознач.]),
      cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[Обозначение]),
      cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[#rotate(- 90deg)[Кол.]]),
      cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[Примечание]),
    ),

    ..content,

    ..empty() * remaining-rows
  )
}


#let loe-page-counter = counter("loe-pages")

#let pages = ()



#let listOfElements(
  main-table-config: (:),
  footer-table-config: (:),
) = {
  page(
    width: 210mm,
    height: 297mm,
    margin: (left: 20mm, right: 5mm, top: 5mm, bottom: 5mm),
    numbering: none,
  )[

  

    #set text(
      13pt,
      font: (
        "GOST2304 Type B",
        "GOST type B",
      ),
      fallback: true,
      style: "italic",
      hyphenate: false,
    )

    #grid(
      columns: (1fr,),
      rows: (1fr, auto),

      mainTable(main-table-config),
      footerTable(footer-table-config)
      // footerTableSmall(footer-table-config)
    )
  ]
}

// Обертка над ведомостью для более удобного интерфейса
#let loe(
  source,
  main-table-conf: none,
  footer-table-conf: none,
) = {
  let file = yaml(source)

  let footer-table-conf = (
    doc-number: "ГУИР КП 6-05-0612-02 023 ПЗ",
    title: (
      "Тема работы хз что написать",
      "Секретный DeepSeek API",
    ),
    doc-type:     "Перечень элементов",
    developer:    file.data.footer.developer,
    reviewer:     file.data.footer.reviewer,
    norm-control: file.data.footer.norm-control,
    approver:     file.data.footer.approver,
    lit: "Т",
    current-page: 1,
    total-pages:  1,
    department:   file.data.footer.department,
    group:        file.data.footer.group,
  )


  listOfElements(
    main-table-config:    main-table-conf,
    footer-table-config:  footer-table-conf,
  )

}

