#import "../../templates/llm.typ": *

#llm(
  "Amedeo Marino",
  ("3 Analisi tecnica e superfici di attacco",),
  "Claude Opus 5.5",
)[
  Il modello è stato usato in diverse fasi: stesura di una prima bozza, verifica delle affermazioni sulle fonti, spiegazione di specifici passaggi tecnici e una revisione linguistica finale. La versione finale della sezione è stata rivista e completata dall'autore.

  #prompt(
    "scrivi una prima bozza per la sezione 3-analisi-tecnica utilizzando le fonti menzionate nel readme",
  )
  Il modello ha scritto una bozza di circa 720 parole. Ha dichiarato di averla scritta basandosi su conoscenze pregresse, senza consultare le fonti; per questo la bozza non è stata usata così com'era.

  #prompt(
    "verifica le affermazioni sulle fonti e accorcia la sezione a circa 600 parole. Ho inoltre inserito nella cartella un articolo di ricerca e il white paper di whatsapp",
  )
  Il modello ha estratto il testo dei PDF di @cohn-gordon-2020 e @whatsapp-whitepaper-2023 e ha consultato online @signal-x3dh-2016, @signal-doubleratchet, @signal-sealed-sender-2018 e @whatsapp-backups-2021. Il confronto ha fatto emergere affermazioni senza fonte, poi rimosse o riformulate dall'autore.

  #prompt(
    "ricontrolla la sezione 3-analisi-tecnica, correggendo eventuali errori di grammatica/sintassi/vocabolario e riscrivendo frasi troppo lunghe o poco chiare. Se trovi inconsistenze gravi o dati non adeguatamente documentati, avvertimi prima di correggere",
  )
  Prima di modificare il testo, il modello ha confrontato di nuovo la sezione con i PDF di @whatsapp-whitepaper-2023 e @cohn-gordon-2020 e con @signal-sealed-sender-2018. Ha segnalato tre affermazioni non supportate dalle fonti. Il modello ha applicato solo correzioni di forma, mentre l'autore ha corretto le inconsistenze logiche.
]
