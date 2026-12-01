#import "/templates/llm.typ": *

#llm(
  "Andrea Zanzarella",
  ("Descrizione del tema e contesto di rischio",),
  "Claude Sonnet 5.5 Medium",
)[
  *Attività svolte con il supporto del modello*
  - Lettura delle fonti e comprensione dei concetti chiave.
  - Realizzazione in Typst del diagramma del diagramma della cifratura end-to-end.
  - Revisione: coerenza e ripetizioni con le altre sezioni, correzioni grammaticali, stima del tempo di lettura.

  *Prompt più significativi*
  #prompt("scrivimi una bozza della sezione 2. Usa le fonti che ti ho fornito")
  #prompt(
    "genera un diagramma della cifratura end-to-end, con i dispositivi degli utenti e il server, evidenziando quali dati sono in chiaro e quali cifrati",
  )
  #prompt(
    "nel diagramma aggiungi le minacce e le vulnerabilità, con una legenda",
  )
  #prompt(
    "controlla che il contenuto della descrizione sia coerente con le altre sezioni e che non ci siano ripetizioni, generami un riepilogo e non modificare niente",
  )

  *Verifica delle fonti*
  Le fonti sono state verificate per assicurarsi che i dati riportati siano accurati e aggiornati.

  *Modifiche introdotte dopo l'output*
  Le risposte sono state usate per correggere tutti gli errori grammaticali, la riformulazione di alcune frasi e l'introduzione del diagramma della cifratura end-to-end.
]
