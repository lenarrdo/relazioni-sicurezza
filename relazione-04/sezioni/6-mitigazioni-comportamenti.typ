= Strategie e misure di mitigazione <sez:mitigazioni>

// STRUTTURA (≈ 500–600 parole). Regola già usata nella Relazione 3: per ogni misura
// indicare A QUALE fase della catena (@sez:analisi-tecnica) o vulnerabilità risponde.
// Proposta: tabella finale fase dell'attacco → misura → chi la applica.

// == Controlli di processo (i più efficaci nel caso Arup)
// - Verifica fuori banda tramite un canale già noto (richiamare il numero in rubrica,
//   non quello fornito nel messaggio) @hk-legco-2024 @fbi-sf-ai-2024.
// - Doppia autorizzazione / separazione dei compiti per pagamenti sopra soglia.
// - Procedure per richieste "urgenti e riservate": segnale d'allarme, non eccezione.
// - Segreti condivisi o domande di verifica (caso Ferrari @mit-smr-ferrari-2025).

// == Controlli tecnici
// - Autenticazione forte di chi entra in canali sensibili, test di liveness,
//   MFA per l'approvazione delle transazioni @csi-deepfake-2023.
// - Filtri anti-phishing e segnalazione di partecipanti esterni nelle riunioni.
// - Strumenti di rilevamento come supporto, non come unica difesa (rimando a @sez:limiti-rischi).

// == Persone e preparazione
// - Formazione specifica sui deepfake e simulazioni; piani di risposta ed esercitazioni
//   tabletop @csi-deepfake-2023; visibilità e risposta già provate @wef-arup-2025.
// - Cultura che permetta di dire di no a un dirigente senza conseguenze.

// == Comportamenti per il singolo utente (pubblico non specialista)
// - Breve elenco pratico: chiedere movimenti, porre domande sul contesto, richiamare,
//   diffidare di urgenza + segretezza @hk-legco-2024.

Se l'intelligenza artificiale rende la creazione di contenuti sintetici sempre più rapida, economica ed efficace — già pochi secondi di audio bastano per clonare una voce @wang-valle, alimentando una corsa tra generazione e rilevamento che le agenzie statunitensi definiscono una "technological escalation" @csi-deepfake-2023 — sul piano difensivo non offre ancora una garanzia equivalente. Come mostrato nella sezione precedente (@sez:limiti-rischi), i rilevatori automatici soffrono di falsi positivi e non possono reggere da soli un'autorizzazione di pagamento. La difesa efficace si sposta quindi dagli strumenti tecnologici ai processi, progettati per funzionare anche quando il falso non viene riconosciuto.

== Controlli di processo

Per frodi finanziarie come il caso Arup rappresentano il presidio più solido. Ogni richiesta di pagamento o cambio di coordinate bancarie deve passare da una verifica fuori banda su un canale già noto, richiamando il numero in rubrica e mai quello indicato nel messaggio @ic3-bec-virtual-2022. La doppia autorizzazione con separazione dei compiti funziona solo se il secondo approvatore verifica in modo indipendente beneficiario, conto e importo, senza affidarsi alla stessa chiamata o chat; per contrastare il frazionamento, le soglie vanno affiancate a controlli su importi cumulati e nuovi beneficiari. La combinazione di urgenza e segretezza non giustifica deroghe: va trattata come segnale d'allarme. Infine, segreti condivisi o domande di verifica su dettagli non pubblici possono smascherare l'impostore: nel caso Ferrari il dirigente ha sventato la truffa chiedendo il titolo del libro consigliato giorni prima dall'amministratore delegato ("the title of a book Vigna had recommended days earlier") @mit-smr-ferrari-2025.

== Controlli tecnici

Vanno adottati in un approccio stratificato (multilayered), senza sovrastimarne la portata @mit-smr-ferrari-2025. L'autenticazione a più fattori (MFA) e i test di liveness proteggono l'accesso ai canali sensibili e l'approvazione delle transazioni @csi-deepfake-2023, ma l'MFA certifica l'identità di chi autorizza, non l'autenticità della richiesta ricevuta in video; inoltre i test di liveness subiscono la stessa corsa evolutiva dei rilevatori. Filtri anti-phishing @fbi-sf-ai-2024 e avvisi sui partecipanti esterni riducono il rischio di accessi indebiti in riunione, mentre watermarking e standard di provenienza (CAI/C2PA) aiutano a tutelare i media pubblici dei dirigenti @csi-deepfake-2023. Gli strumenti di rilevamento restano soltanto di supporto (@sez:limiti-rischi).

== Persone e preparazione

Per il MIT Sloan Management Review, "the first line of defense in preventing deepfake scams is employee awareness" @mit-smr-ferrari-2025. Servono formazione specifica sui deepfake e sui bias cognitivi (fiducia e conferma) insieme a simulazioni periodiche @mit-smr-ferrari-2025, piani di risposta già provati ed esercitazioni tabletop che coinvolgano anche i dirigenti più esposti @csi-deepfake-2023, affiancati da una maggiore visibilità sulle attività anomale per reagire rapidamente @wef-arup-2025. Altrettanto decisiva è una "culture of skepticism" che permetta a chiunque di fermare o mettere in discussione una richiesta anomala di un superiore senza conseguenze @mit-smr-ferrari-2025.

Per quanto riguarda il singolo utente, di fronte a una richiesta insolita, anche in videochiamata, bastano quattro regole essenziali:

#enum(
  [Diffidare di urgenza e segretezza combinate insieme @mit-smr-ferrari-2025, @fbi-sf-ai-2024.],
  [Porre domande sul contesto non reperibili pubblicamente @mit-smr-ferrari-2025.],
  [Chiedere movimenti improvvisi davanti alla videocamera @hk-legco-2024, ricordando che il test è utile contro video preregistrati ma non infallibile contro deepfake in tempo reale.],
  [Chiudere e richiamare un numero o canale aziendale già noto @hk-legco-2024, @ic3-bec-virtual-2022.],
)
