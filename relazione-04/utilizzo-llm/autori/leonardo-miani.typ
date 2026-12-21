#import "/templates/llm.typ": *

#let gemini-notebook = [#link("https://notebook.google.com/")[Gemini Notebook]]

#llm(
  "Leonardo Miani",
  "Gemini 4 Helium",
)[
  Il workflow adottato è stato il seguente:
  #list(
    [Ho utilizzato #gemini-notebook per una prima esplorazione dei temi di riferimento.],
    [A partire dai riferimenti alle fonti integrati nelle risposte di #gemini-notebook, ho consultato il materiale originale per approfondire i contenuti e redigere la prima bozza della sezione.],
    [Ho successivamente sottoposto la bozza a Gemini per migliorarne la fluidità e rimuovere eventuali ridondanze, eseguendo infine una revisione del testo finale.],
  )
]
