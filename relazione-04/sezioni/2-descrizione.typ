= Descrizione del tema e contesto di rischio <sez:descrizione>

== La frode con impersonificazione di un dirigente

Un _deepfake_ è un contenuto audio, video o fotografico generato o alterato con tecniche di _deep learning_, per esempio per far dire a una persona parole mai pronunciate. Si distingue dai _cheap fake_, manipolazioni ottenute con strumenti semplici, senza apprendimento automatico @csi-deepfake-2023.

Il caso Arup appartiene a una famiglia di frodi già nota: la _Business Email Compromise_ (BEC), di cui la cosiddetta _CEO fraud_ è una variante. Il truffatore si spaccia per un dirigente o un partner di fiducia e induce un dipendente a trasferire denaro. Lo schema non è nuovo, ma l'IA ne aumenta velocità e scala e permette di imitare voce e volto per autorizzare transazioni fraudolente @fbi-sf-ai-2024. Nel 2025 le sole perdite da BEC denunciate all'IC3 dell'FBI sono state di circa 3,05 miliardi di dollari, con o senza uso di IA @ic3-2025.

== Asset e requisiti di sicurezza

Gli asset primari sono i fondi aziendali e il processo che ne autorizza il trasferimento. Il processo si appoggia a un asset meno evidente, la fiducia nell'identità dei colleghi: riconoscere un volto o una voce viene trattato come una prova. Anche i filmati e le registrazioni pubbliche dei dirigenti diventano rilevanti, perché possono fornire ai truffatori il materiale da cui partire @hk-legco-2024. Reputazione, rapporti con i clienti e clima interno sono asset secondari.

La proprietà compromessa non è la riservatezza dei sistemi: Arup ha dichiarato che nessun sistema interno è stato violato @cnn-arup-2024. Sono in gioco l'autenticazione dell'interlocutore, l'autenticità e l'integrità della richiesta di pagamento e la tracciabilità di chi l'ha approvata, necessaria perché l'autorizzazione non possa essere disconosciuta.

== Minacce e vulnerabilità

L'attaccante considerato è un soggetto esterno che agisce per profitto. Non ha bisogno di entrare nella rete aziendale: gli bastano un canale per contattare la vittima e materiale sufficiente a imitare persone che questa conosce. Nel caso Arup ha combinato e-mail, videoconferenza e chat (@sez:analisi-tecnica).

Le vulnerabilità sfruttate sono di tre tipi:
- *umane*: l'autorità di chi chiede, l'urgenza e la segretezza scoraggiano il controllo;
- *di processo*: un solo dipendente ha eseguito 15 bonifici @hkfp-arup-2024 verso cinque conti locali @hk-legco-2024 prima di un riscontro con la sede centrale;
- *tecnologiche*: vedere una persona in una riunione virtuale non ne dimostra l'identità.

== Valutazione del rischio

Riteniamo che la probabilità di attacchi di questo tipo sia in crescita, perché gli strumenti sono diventati più accessibili: secondo il direttore informatico di Arup, un deepfake di sé stesso in tempo reale si ottiene in circa 45 minuti con software open source @wef-arup-2025. L'impatto di un singolo episodio riuscito può essere molto alto, come mostrano i circa 200 milioni di dollari di Hong Kong sottratti ad Arup @cnn-arup-2024. La combinazione rende il rischio prioritario per le organizzazioni che autorizzano pagamenti a distanza. La tabella collega gli elementi descritti.

#figure(
  {
    set par(justify: false)
    set text(size: 8.5pt, hyphenate: false)
    table(
      columns: (22%, 24%, 30%, 24%),
      align: left,
      table.header([*Asset*], [*Minaccia*], [*Vulnerabilità*], [*Impatto*]),
      [Fondi aziendali],
      [Bonifici indotti con l'inganno],
      [Bonifici eseguiti prima di un riscontro indipendente],
      [Perdita economica diretta],

      [Processo di autorizzazione],
      [Richiesta falsa presentata come legittima],
      [E-mail, video e chat presi come conferme reciproche],
      [Pagamenti non voluti dall'azienda],

      [Fiducia nell'identità dei colleghi],
      [Impersonificazione con voce e volto sintetici],
      [Volto e voce trattati come prova di identità],
      [Sfiducia nelle comunicazioni a distanza],

      [Reputazione e rapporti con i clienti],
      [Divulgazione pubblica della frode],
      [Dipendenza dalla fiducia di clienti e partner],
      [Danno di immagine],
    )
  },
  caption: [Sintesi del rischio: asset, minaccia, vulnerabilità e impatto. Valutazione nostra basata sul caso Arup.],
)
