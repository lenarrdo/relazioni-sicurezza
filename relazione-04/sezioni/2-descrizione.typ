= Descrizione del tema e contesto di rischio <sez:descrizione>

// STRUTTURA (≈ 400–500 parole). Impostazione Cyber Risk Management, come nelle relazioni precedenti.

// == Il problema: frode con impersonificazione di un dirigente
// - Definire in modo accessibile: deepfake (media sintetici generati con deep learning) vs
//   "cheap fake" (manipolazioni senza ML) @csi-deepfake-2023.
// - Collocare il caso nella famiglia della Business Email Compromise / CEO fraud: l'attacco
//   non è nuovo, cambia il canale e la credibilità @fbi-sf-ai-2024 @ic3-2025.
//   Dato di contesto: BEC 2025 ≈ 3,05 mld US$ di perdite denunciate all'IC3 @ic3-2025.

// == Contesto e asset
// - Asset primari: fondi aziendali e processo di autorizzazione dei pagamenti.
// - Asset abilitanti: fiducia nell'identità dei colleghi; materiale pubblico dei dirigenti
//   (video, interviste, voce) usato come "dati di addestramento" @hk-legco-2024.
// - Asset secondari: reputazione, rapporti con clienti, fiducia interna.

// == Requisiti di sicurezza in gioco
// - Autenticazione dell'interlocutore e autenticità/integrità della richiesta,
//   non riservatezza dei sistemi (Arup: nessun dato né sistema compromesso @cnn-arup-2024).
// - Non ripudio / tracciabilità delle autorizzazioni di pagamento.

// == Minacce e attori
// - Gruppi criminali a scopo economico (prevalenti secondo @csi-deepfake-2023).
// - Vettori: email di phishing → videoconferenza → messaggistica istantanea.

// == Vulnerabilità
// - Fattore umano: autorità, urgenza, segretezza della richiesta.
// - Processo: un singolo dipendente può autorizzare 15 bonifici verso 5 conti
//   (verificare il numero di bonifici su @cnn-hk-2024 / @scmp-hk-2024).
// - Tecnologia: le piattaforme di videoconferenza non autenticano in modo forte i partecipanti.

// == Valutazione del rischio
// - Probabilità in crescita (costo e competenze in calo @csi-deepfake-2023 @wef-arup-2025),
//   impatto potenzialmente molto alto per singolo evento.
// - Figura proposta: tabella asset → minaccia → vulnerabilità → impatto (come Rel. 3).

