= Limiti, trade-off e rischi rilevanti <sez:limiti-rischi>

== Impatti del caso

La perdita diretta è di circa 200 milioni di dollari di Hong Kong, pari a 25 milioni di dollari statunitensi @cnn-arup-2024. Arup ha dichiarato che la stabilità finanziaria e le attività dell'azienda non sono state intaccate e che nessun sistema interno è stato compromesso @cnn-arup-2024. Gli altri impatti sono più difficili da misurare: l'esposizione pubblica del caso, i rapporti con i clienti e la fiducia tra colleghi, che dopo un episodio simile possono dubitare di ogni richiesta ricevuta in videochiamata.

C'è poi un rischio organizzativo. Chi ha eseguito i bonifici è il bersaglio più visibile, ma il processo gli consentiva di autorizzare molti pagamenti sulla base di una sola conversazione (@sez:analisi-tecnica). Attribuire l'episodio al singolo dipendente nasconderebbe il difetto del processo e scoraggerebbe le segnalazioni di futuri tentativi sospetti.

== Limiti del rilevamento dei deepfake

La difesa più intuitiva è riconoscere il falso, ma nessun approccio basta da solo. Per le persone, uno studio dell'University College London (Mai et al.) ha fatto ascoltare a 529 partecipanti audio autentico e sintetico, in inglese e in mandarino, chiedendo di individuare i falsi @mai-2023. La tabella riassume i risultati di questo studio e i limiti degli altri due approcci.

#figure(
  { set par(justify: false); set text(size: 8.5pt, hyphenate: false); table(
    columns: (20%, 45%, 35%),
    align: left,
    inset: 4pt,
    stroke: (x, y) => (bottom: 0.5pt + luma(195)),
    table.header([*Approccio*], [*Limite principale*], [*Utilità nel caso Arup*]),
    [Riconoscimento umano], [Falsi parlati individuati solo nel 73% dei casi; mostrare esempi migliora poco @mai-2023.], [Bassa: il dipendente non aveva motivo di sospettare.],
    [Rilevatori automatici], [Gioco del gatto e del topo; spesso efficaci solo su specifici generatori @nist-ai-100-4; classificano male dati fuori dal loro dominio @mai-2023.], [Parziale, come supporto; i falsi positivi bloccano comunicazioni legittime.],
    [Provenienza (C2PA, filigrane)], [Metadati rimovibili, robustezza audio e video poco studiata, efficacia legata a un'adozione ampia @nist-ai-100-4.], [Scarsa: una videochiamata in tempo reale non offre un contenuto da verificare a posteriori.],
  ) },
  caption: [Limiti degli approcci al rilevamento. L'ultima colonna è una nostra valutazione, non un dato delle fonti.],
)

Nell'esperimento i partecipanti sapevano che avrebbero ascoltato dei falsi, mentre un dipendente sotto pressione parte da una condizione peggiore @mai-2023.

== Trade-off organizzativi

Le contromisure hanno un prezzo. Una verifica fuori banda su ogni pagamento rallenta le operazioni e può risultare eccessiva per gli importi modesti, ma una soglia fissa sarebbe nota agli attaccanti, che potrebbero frazionare le richieste. Il lavoro da remoto rende le riunioni virtuali indispensabili, ma elimina la possibilità di riconoscere di persona un collega. Ridurre la presenza pubblica dei dirigenti (video, interviste, interventi pubblici) priverebbe gli attaccanti del materiale di partenza @hk-legco-2024, ma contrasta con le esigenze di comunicazione e di reputazione dell'azienda. Infine, una cultura che tratta come sospetta ogni richiesta del vertice va bilanciata con la necessità di decidere in fretta.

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

Le statistiche sono incomplete. Nel 2025 l'IC3 ha registrato per il BEC circa 3,05 miliardi di dollari di perdite, ma solo 135 denunce BEC citano l'AI, per oltre 30 milioni di dollari @ic3-2025. Il dato non significa che l'AI pesi poco: molte vittime potrebbero non sapere di essere state ingannate da un contenuto sintetico. Anche sul caso Arup le fonti non coincidono. La risposta del governo di Hong Kong descrive una videoconferenza preregistrata e senza interazione @hk-legco-2024, mentre il resoconto giornalistico iniziale parlava di una videochiamata con un falso direttore finanziario @cnn-hk-2024. Il numero di partecipanti falsi e le tecniche usate non sono confermati da fonti ufficiali.
