#import "/templates/llm.typ": *

#llm(
  "Andrei Daniel Stefan",
  "Claude Sonnet 5.5 (Anthropic)",
)[
  Il modello è stato usato per cercare fonti sul web, preparare una prima bozza delle due sezioni e produrre i file Typst e la bibliografia (`refs.yaml`). Ho poi riletto la proposta e riscritto il testo, eliminando alcune parti.

  I prompt più significativi sono riportati di seguito.

  Richiesta iniziale, con allegato il PDF della consegna (estratto):

  #prompt(
    "dobbiamo scrivere una relazione di sicurezza dei sistemi informativi. [...] Analizza come l'introduzione degli LLM e dell'AI stia modificando le capacità degli attaccanti e dei difensori, la fattibilità e la scalabilità degli attacchi e, conseguentemente, il profilo di rischio delle organizzazioni. [...] Trova delle fonti che possa analizzare e integrare nelle parit interessat",
  )

  Revisione dopo la mia riscrittura (seguita dal testo riscritto):

  #prompt(
    "Riscrivi le rispettive sezioni considerando che ho letto cio che hai proposto e l'ho riscritto cosi:",
  )
]

