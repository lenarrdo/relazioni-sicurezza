= Conseguenze e impatti <sez:conseguenze-impatti>

== Effetti sugli utenti e sulle organizzazioni

La cifratura end-to-end riduce l'esposizione del contenuto durante la trasmissione, ma il livello di protezione effettivo dipende anche da ciò che accade ai dispositivi, agli account e alle copie archiviate. I casi esaminati nella sezione precedente mostrano come un problema in uno di questi elementi possa produrre conseguenze anche senza una violazione dell'algoritmo crittografico.

La compromissione di un dispositivo può esporre messaggi e informazioni personali quando sono accessibili all'utente. Per un'organizzazione, lo stesso evento può coinvolgere comunicazioni di lavoro, dati riservati e rapporti con clienti o collaboratori. Ne derivano rischi per la riservatezza, la reputazione e, nei casi più gravi, la continuità delle attività.

La registrazione non autorizzata di un account incide invece sull'identità percepita dagli interlocutori: messaggi inviati dal profilo compromesso possono essere attribuiti alla persona legittima e favorire frodi o ulteriori tentativi di ingegneria sociale. L'episodio Signal-Twilio descritto nella sezione 4 mostra inoltre che la compromissione dell'account non comporta necessariamente l'accesso alla cronologia preesistente @signal-twilio-2022.

Anche senza leggere il contenuto, le informazioni associate alle comunicazioni possono rivelare contatti, frequenza dei rapporti e abitudini. L'entità dell'esposizione dipende dai dati effettivamente raccolti e conservati dal servizio: la risposta di Signal alla richiesta giudiziaria del 2016 è un esempio di come la minimizzazione dei dati possa limitarla @signal-subpoena-2016.

Infine, una copia di backup accessibile senza protezioni equivalenti a quelle della conversazione può esporre la cronologia archiviata. In questo caso la riservatezza dipende anche dalle impostazioni scelte dall'utente e dalla protezione dell'account cloud @whatsapp-backups-2021.

== Valutazione del rischio residuo

La tabella riassume gli impatti che possono permanere quando il rischio si sposta dal canale cifrato ai dispositivi, agli account, ai metadati o agli archivi.

#figure(
  table(
    columns: (1fr, 1.4fr, 1.2fr),
    inset: 8pt,
    align: left + horizon,
    table.header(
      [*Scenario*],
      [*Possibile impatto*],
      [*Aspetto coinvolto*],
    ),
    [Compromissione del dispositivo],
    [Esposizione di messaggi e dati disponibili sul dispositivo],
    [Riservatezza e integrità],

    [Registrazione non autorizzata dell'account],
    [Impersonificazione e invio o ricezione di nuovi messaggi],
    [Identità e autenticità],

    [Esposizione dei metadati],
    [Ricostruzione di relazioni e abitudini di comunicazione],
    [Privacy],

    [Accesso ai backup],
    [Esposizione della cronologia archiviata],
    [Riservatezza],
  ),
  caption: [Principali impatti dei rischi residui nelle applicazioni di messaggistica end-to-end.],
)

La tabella offre una sintesi qualitativa e non stima la probabilità dei singoli eventi. Nel complesso, la cifratura end-to-end protegge una parte essenziale della comunicazione, ma non annulla gli effetti di una compromissione che raggiunga il dispositivo, l'account o una copia archiviata. La valutazione del rischio deve quindi considerare l'intero percorso delle informazioni, dalla comunicazione alla conservazione.
