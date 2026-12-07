// -----------------------------------------
// Взято у github.com/artemious3/bsuir_typst
// -----------------------------------------

#import "footer-tables.typ": *


#let doc(code, name-lines, note) = {
  let cells = ()
  for (i, line) in name-lines.enumerate() {
    let code-cell = if i == 0 { left-cell[#code] } else { [] }
    let note-cell = if i == 0 { note } else { [] }

    cells += ([],
    code-cell,
    left-cell[#line],
    note-cell)
  }
  cells
}

#let count-rows(..cells) = {
  let total-cells = cells.pos().len()
  int(total-cells / 4)
}

#let section(title) = {
  ([], [], cell(align: center + horizon, underline(offset: 1.5pt)[#title]), [])
}


#let leftTable(config) = table(
  columns: (5mm, 5mm),
  rows: (55mm, 55mm, 38.1mm, 31mm, 22.9mm, 23.3mm, 30.3mm, 1fr),
  align: center + horizon,
  stroke: 2pt,
  text(size: 10pt, rotate(-90deg, reflow: true)[Перв. примен.]),
  text(size: 11pt, rotate(-90deg, reflow: true)[#config.left-doc-number]),

  text(size: 10pt, rotate(-90deg, reflow: true)[Справочный №]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),

  cell(stroke: none, []),
  cell(stroke: none, []),

  text(size: 10pt, rotate(-90deg, reflow: true)[Подпись и дата]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),

  text(size: 10pt, rotate(-90deg, reflow: true)[Инв. № дубл.]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),

  text(size: 10pt, rotate(-90deg, reflow: true)[Взам. Инв. №]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),

  text(size: 10pt, rotate(-90deg, reflow: true)[Подпись и дата]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),

  text(size: 10pt, rotate(-90deg, reflow: true)[Инв. № подл.]),
  text(size: 10pt, rotate(-90deg, reflow: true)[]),
)

#let mainTable(config) = {
  let total-rows = 30

  let content = (
    cell(rowspan: 2, stroke: 2pt, text(size: 12pt, rotate(-90deg)[])),
    cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[Обозначение]),
    cell(rowspan: 2, stroke: 2pt, text(size: 15pt)[Наименование]),
    cell(rowspan: 2, stroke: 2pt, text(size: 14pt)[Дополнительные сведения]),

    ..empty(),
  )

  for item in config.documents {
    if "section-title" in item {
      content += section[#item.section-title]
      content += empty()
    } else {
      content += doc(item.code, item.name-lines, item.note)
      content += empty()
    }
  }

  let used-rows = count-rows(..content)
  let remaining-rows = total-rows - used-rows

  table(
    columns: (0pt, 1fr, 1.1fr, 0.6fr),
    rows: (1fr,) * total-rows,
    align: center + horizon,
    stroke: (x, y) => {
      if x in (0, 1, 2) {
        (left: 2pt, right: 1pt, top: 1pt, bottom: 1pt)
      } else if x == 3{
        (left: 2pt, right: 2pt, top: 1pt, bottom: 1pt)
      } else {
        1pt
      }
    },

    ..content,
    ..empty() * remaining-rows
  )
}


#let listOfDocuments(
  main-table-config: (:),
  left-table-config: (:),
  footer-table-config: (:),
) = {
  page(
    width: 210mm,
    height: 297mm,
    margin: (left: 10mm, right: 5mm, top: 5mm, bottom: 0mm),
    numbering: none,
  )[

  

    #set text(
      13pt,
      top-edge: "ascender",
      bottom-edge: "descender",
      font: (
        "GOST2304 Type B",
        "GOST type B",
      ),
      fallback: true,
      style: "italic",
      hyphenate: false,
    )

    #grid(
      columns: (auto, auto),
      rows: (1fr, 5mm),

      grid.cell(rowspan: 1, leftTable(left-table-config)),
      grid(
        columns: (1fr,),
        rows: (1fr, footer-table-height),
        mainTable(main-table-config),
        footerTable(footer-table-config)
      ),
      grid.cell(colspan: 2, align: right)[Формат А4]
    )
  ]
}

// Обертка над ведомостью для более удобного интерфейса
#let lod(
  source,
  main-table-conf: none,
  left-table-conf: none,
  footer-table-conf: none,
) = {
  let docs = yaml(source)

  let documents = ()

  if docs.text != none { 
    documents.push((section-title: "Текстовые документы")) 
  }

  for (doc, data) in docs.text {

    let document = (
      code: data.code,
      name-lines: data.name-lines, 
      note: {str(data.pages) + " с."}
    )

    documents.push(document)

  }

  if docs.text != none { 
    documents.push((section-title: "Графические документы")) 
  }
  for (doc, data) in docs.graphics {

    let document = (
      code: data.code,
      name-lines: data.name-lines,
      note: {"Формат " + data.format}
    )

    documents.push(document)
  }


  let left-table-conf = (
    left-doc-number: docs.data.left.code
  )

  let footer-table-conf = (
    doc-number: "ГУИР КП 6-05-0612-02 023 ПЗ",
    title: (
      "Тема работы хз что написать",
      "Секретный DeepSeek API",
    ),
    doc-type: "Ведомость курсового проекта",
    developer:    docs.data.footer.developer,
    reviewer:     docs.data.footer.reviewer,
    norm-control: docs.data.footer.norm-control,
    approver:     docs.data.footer.approver,
    lit: "Т",
    current-page: docs.data.footer.current-page,
    total-pages:  docs.data.footer.total-pages,
    department:   docs.data.footer.department,
    group:        docs.data.footer.group,
  )


  listOfDocuments(
    main-table-config: (documents: documents),
    left-table-config: left-table-conf,
    footer-table-config: footer-table-conf,
  )

}



