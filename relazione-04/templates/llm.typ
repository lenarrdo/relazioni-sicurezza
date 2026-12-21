#let llm(author, model-type, body) = {
  [
    #heading(level: 2, outlined: false)[#author]

    #heading(level: 3, outlined: false)[Modalità di utilizzo - #model-type]

    #body
  ]
}

#let prompt(body) = {
  block(
    width: 100%,
    inset: 1em,
    fill: luma(245),
    radius: 4pt,
    [#raw(body)],
  )
}
