= Analisi tecnica e organizzativa dell'attacco <sez:b-analisi-tecnica>

== Dall'invito al pagamento

Nel caso Arup, la richiesta di trasferire denaro è passata attraverso tre canali. A prima vista, ricevere un'e-mail, vedere il direttore finanziario in riunione e leggere le sue istruzioni in chat può sembrare una sequenza di conferme. Quanto vale, però, la seconda conferma se a organizzare la riunione è proprio chi ha inviato il messaggio sospetto?

La risposta del governo di Hong Kong al Consiglio legislativo ricostruisce l'episodio segnalato a fine gennaio 2024 senza indicare il nome dell'azienda @hk-legco-2024. Il direttore informatico di Arup, Rob Greig, ha poi discusso pubblicamente la frode e ha precisato che i sistemi aziendali erano rimasti integri @wef-arup-2025.

Secondo la polizia, il dipendente aveva inizialmente preso l'e-mail per un tentativo di phishing, perché parlava di un'operazione segreta. I dubbi sono caduti durante la videoconferenza, in cui i partecipanti sembravano colleghi che conosceva. La frode è emersa solo quando ha contattato la sede centrale, dopo aver già eseguito i bonifici @cnn-hk-2024.

#figure(
  table(
    columns: (28%, 72%),
    align: left,
    table.header([*Fase*], [*Ricostruzione della polizia*]),
    [Preparazione],
    [Secondo gli investigatori, i truffatori avrebbero usato filmati e registrazioni vocali del dirigente disponibili online.],

    [E-mail],
    [Il falso direttore finanziario della sede britannica invita il dipendente a una riunione di gruppo per discutere operazioni riservate.],

    [Videoconferenza],
    [Il dipendente riceve le prime istruzioni. Il filmato è preregistrato e manca uno scambio effettivo con gli interlocutori.],

    [Chat e bonifici],
    [Il truffatore chiude la riunione con un pretesto e prosegue in chat. Il dipendente autorizza trasferimenti verso cinque conti locali per circa 200 milioni di dollari di Hong Kong.],
  ),
  caption: [Fasi della frode ricostruite sulla base della risposta del governo di Hong Kong del 26 giugno 2024 @hk-legco-2024.],
)

== Che cosa aggiunge l'intelligenza artificiale

Già nel 2022 l'FBI descriveva frodi di tipo _Business Email Compromise_ (BEC) in cui il dipendente vedeva in riunione una fotografia del dirigente. Un presunto guasto alla videocamera giustificava l'immagine fissa e le istruzioni arrivavano per iscritto @ic3-bec-virtual-2022. Con un filmato sintetico, il volto e la voce familiari possono invece convincere il dipendente che il dirigente abbia personalmente discusso l'operazione.

Per capire come si possa ottenere questo effetto, conviene distinguere due tecniche. Il _face swapping_ sostituisce il volto di una persona nel filmato con quello di un'altra. Il _reenactment_ permette di animare il volto scelto riproducendo espressioni e movimenti di un altro soggetto @pei-deepfake. Per la voce, un modello di sintesi può pronunciare un testo nuovo imitando le caratteristiche vocali di una persona. Negli esperimenti con VALL-E sono bastati tre secondi di registrazione del parlante come riferimento per un modello già addestrato su 60.000 ore di parlato inglese @wang-valle. Le fonti sul caso Arup non identificano i modelli impiegati.

La preregistrazione permette di rivedere il risultato e scartare le sequenze poco convincenti. Impone però un limite preciso. Se il dipendente chiede di ripetere una cifra scelta sul momento, il filmato preparato in anticipo non può adeguarsi alla richiesta. Passando alla chat, il truffatore può rispondere a domande impreviste senza dover sincronizzare voce e movimenti del volto in tempo reale.

== Che cosa ha autorizzato il dirigente?

Anche una risposta convincente in video lascerebbe aperta una questione. Il dirigente ha approvato proprio l'importo e il conto indicati in seguito nella chat? Persino una riunione autentica in cui si concorda il pagamento di una fattura lascerebbe spazio alla sostituzione delle coordinate bancarie in un messaggio successivo.

Le informazioni pubbliche non consentono di stabilire se Arup prevedesse una doppia firma o una richiamata di verifica. Si può però valutare il limite di una seconda firma apposta sulla base della stessa conversazione. Entrambi gli addetti finirebbero per fidarsi dello stesso falso. Una verifica indipendente richiede che il secondo addetto riscontri beneficiario, conto e importo con il responsabile tramite un recapito già presente nella rubrica aziendale @ic3-bec-virtual-2022. In questo modo, se le coordinate ricevute in chat differiscono da quelle approvate, la discrepanza emerge prima del bonifico.
