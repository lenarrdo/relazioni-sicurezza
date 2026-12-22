= Limiti, trade-off e rischi rilevanti <sez:d-limiti-rischi>

== Impatti del caso

La perdita diretta è di circa 25 milioni di dollari statunitensi, ma Arup ha dichiarato che la stabilità finanziaria e le attività dell'azienda non sono state intaccate @cnn-arup-2024. Gli altri impatti sono più difficili da misurare: l'esposizione pubblica del caso, i rapporti con i clienti e la fiducia tra colleghi, che dopo un episodio simile possono dubitare di ogni richiesta ricevuta in videochiamata.

C'è poi un rischio organizzativo: chi ha eseguito i bonifici è il bersaglio più visibile, ma i pagamenti sono partiti prima di un riscontro con la sede centrale. Attribuire l'episodio al singolo dipendente nasconderebbe l'eventuale difetto del processo e scoraggerebbe le segnalazioni di futuri tentativi sospetti.

== Limiti del rilevamento dei deepfake

La difesa più intuitiva è riconoscere il falso, ma nessun approccio basta da solo. La tabella riassume uno studio su 529 ascoltatori di audio autentico e sintetico (Mai et al.) @mai-2023 e i limiti di rilevatori automatici e strumenti di provenienza.

#figure(
  {
    set par(justify: false)
    set text(size: 8.5pt, hyphenate: false)
    table(
      columns: (20%, 45%, 35%),
      align: left,
      table.header(
        [*Approccio*], [*Limite principale*], [*Utilità nel caso Arup*]
      ),
      [Riconoscimento umano],
      [Falsi parlati individuati solo nel 73% dei casi, pur sapendo di ascoltarne; mostrare esempi migliora poco @mai-2023.],
      [Bassa: la videoconferenza ha fatto cadere i sospetti iniziali (@sez:b-analisi-tecnica) e un dipendente sotto pressione parte da condizioni peggiori.],

      [Rilevatori automatici],
      [Gioco del gatto e del topo; spesso efficaci solo su specifici generatori @nist-ai-100-4; classificano male dati fuori dal loro dominio @mai-2023.],
      [Parziale, come supporto; i falsi positivi bloccano comunicazioni legittime.],

      [Provenienza (C2PA, filigrane)],
      [Metadati rimovibili, robustezza audio e video poco studiata, efficacia legata a un'adozione ampia @nist-ai-100-4.],
      [Scarsa: una videochiamata in tempo reale non offre un contenuto da verificare a posteriori.],
    )
  },
  caption: [Limiti degli approcci al rilevamento. L'ultima colonna è una nostra valutazione, non un dato delle fonti.],
)

== Trade-off organizzativi

Le contromisure hanno un prezzo. Una verifica fuori banda su ogni pagamento rallenta le operazioni, ma una soglia fissa sarebbe nota agli attaccanti, che potrebbero frazionare le richieste. Ridurre la presenza pubblica dei dirigenti priverebbe gli attaccanti del materiale di partenza @hk-legco-2024, ma contrasta con le esigenze di comunicazione dell'azienda. Infine, trattare come sospetta ogni richiesta del vertice va bilanciato con la necessità di decidere in fretta.

// Costi delle misure (sezione 6).
/*#figure(
  { set par(justify: false); set text(size: 8.5pt, hyphenate: false); table(
    columns: (36%, 31%, 33%),
    align: left,
    inset: 4pt,
    stroke: (x, y) => (bottom: 0.5pt + luma(195)),
    table.header([*Misura*], [*Costo*], [*Rischio residuo*]),
    [Verifica fuori banda su ogni pagamento], [Rallenta le operazioni, pesante per importi modesti.], [Con una soglia fissa, l'attaccante può frazionare le richieste.],
    [Riunioni virtuali per il lavoro da remoto], [Nessuno: sono indispensabili.], [Manca il riconoscimento di persona del collega.],
    [Ridurre l'esposizione pubblica dei dirigenti], [Limita comunicazione e reputazione dell'azienda.], [Il materiale già online resta disponibile @hk-legco-2024.],
    [Trattare come sospetta ogni richiesta del vertice], [Rallenta le decisioni urgenti legittime.], [Rischio di abitudine e di ignorare gli avvisi.],
  ) },
  caption: [Trade-off delle contromisure. Sintesi nostra, non un dato delle fonti.],
)
*/
== Incertezze sui dati

Le statistiche sono incomplete. Sul totale delle perdite da BEC denunciate all'IC3 nel 2025 (@sez:a-descrizione), solo 135 denunce citano l'IA, per oltre 30 milioni di dollari @ic3-2025. Il dato non significa che l'IA pesi poco: molte vittime potrebbero non sapere di essere state ingannate da un contenuto sintetico. Anche sul caso Arup il quadro è parziale. La videoconferenza è descritta come preregistrata (@sez:b-analisi-tecnica) e, secondo la polizia citata da AFP, tutti i partecipanti tranne la vittima erano falsi @hkfp-arup-2024, ma non è noto quali strumenti o modelli siano stati impiegati.
