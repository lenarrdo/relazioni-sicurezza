= Strategie e misure di mitigazione <sez:e-mitigazioni>

Se l'intelligenza artificiale rende la creazione di contenuti sintetici sempre più rapida, economica ed efficace — già pochi secondi di audio bastano per clonare una voce @wang-valle — sul piano difensivo, nonostante i progressi nel rilevamento e nell'autenticazione, non offre ancora una garanzia equivalente @csi-deepfake-2023. Come mostrato nella @sez:d-limiti-rischi, i rilevatori automatici soffrono di falsi positivi e non possono reggere da soli un'autorizzazione di pagamento. La difesa efficace si sposta quindi dagli strumenti tecnologici ai processi, progettati per funzionare anche quando il falso non viene riconosciuto.

== Controlli di processo

Per frodi finanziarie come il caso Arup, i controlli di processo rappresentano il presidio più solido. Ogni richiesta di pagamento o di modifica delle coordinate bancarie dovrebbe passare da una verifica su un canale secondario o tramite autenticazione a due fattori @ic3-bec-virtual-2022, ricorrendo a linee di comunicazione dirette e indipendenti dal messaggio ricevuto @mit-smr-ferrari-2025. Anche la doppia firma, da sola, non basta se entrambi gli addetti si affidano alla stessa chiamata o chat: il secondo approvatore deve poter riscontrare l'operazione in modo autonomo prima del bonifico.

La combinazione di urgenza e segretezza non giustifica deroghe: va trattata come segnale d'allarme. Infine, segreti condivisi o domande di verifica su dettagli non pubblici possono smascherare l'impostore: nel caso Ferrari il dirigente ha sventato la truffa chiedendo il titolo del libro consigliato giorni prima dall'amministratore delegato @mit-smr-ferrari-2025.

== Controlli tecnici

Gli strumenti tecnici vanno adottati in un approccio stratificato, integrando le difese tecnologiche con la supervisione umana @mit-smr-ferrari-2025. L'autenticazione a più fattori (MFA) protegge l'accesso ai canali sensibili e l'esecuzione delle transazioni finanziarie, mentre i test di liveness aiutano a verificare che nelle comunicazioni in tempo reale l'interlocutore sia una persona fisica presente @csi-deepfake-2023. Tuttavia, l'MFA certifica l'identità di chi autorizza l'operazione, non l'autenticità della richiesta ricevuta in video. Sul fronte dei contenuti pubblici, watermarking e standard di provenienza (come C2PA) possono aiutare a certificare i media ufficiali dei dirigenti @csi-deepfake-2023, mentre gli strumenti di rilevamento automatico restano soltanto di supporto per le ragioni già viste (@sez:d-limiti-rischi).

== Persone e preparazione

Per il MIT Sloan Management Review, "the first line of defense in preventing deepfake scams is employee awareness" @mit-smr-ferrari-2025. Servono formazione specifica sui deepfake e sui bias cognitivi (fiducia e conferma) insieme a simulazioni periodiche @mit-smr-ferrari-2025, piani di risposta già provati ed esercitazioni tabletop che coinvolgano anche i dirigenti più esposti @csi-deepfake-2023, affiancati da una maggiore visibilità sulle attività anomale per reagire rapidamente @wef-arup-2025. Altrettanto decisiva è una "culture of skepticism" che permetta a chiunque di fermare o mettere in discussione una richiesta anomala di un superiore senza conseguenze @mit-smr-ferrari-2025.

Per quanto riguarda il singolo utente, di fronte a una richiesta insolita, anche in videochiamata, bastano quattro regole essenziali:

#enum(
  [Diffidare di urgenza e segretezza combinate insieme @mit-smr-ferrari-2025, @fbi-sf-ai-2024.],
  [Porre domande sul contesto non reperibili pubblicamente @mit-smr-ferrari-2025.],
  [Chiedere movimenti improvvisi davanti alla videocamera @hk-legco-2024, ricordando che il test è utile contro video preregistrati ma non infallibile contro deepfake in tempo reale.],
  [Chiudere e richiamare un numero o canale aziendale già noto @hk-legco-2024, @ic3-bec-virtual-2022.],
)
