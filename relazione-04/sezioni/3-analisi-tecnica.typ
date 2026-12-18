= Analisi tecnica e organizzativa dell'attacco <sez:analisi-tecnica>

// STRUTTURA (≈ 550–650 parole). Linea guida del docente: "analisi tecnica, organizzativa,
// normativa o metodologica"; qui conviene unire la parte tecnica (deepfake) e quella
// organizzativa (processo di pagamento), che è dove l'attacco ha davvero funzionato.

// == Ricostruzione della catena di attacco
// Proposta: diagramma a fasi (Typst o mermaid convertito), una riga per fase con fonte.
// 1. Ricognizione: raccolta di video e audio pubblici del CFO e dei colleghi @hk-legco-2024.
// 2. Primo contatto: email di phishing a nome del CFO, richiesta di transazione "riservata";
//    il dipendente inizialmente sospetta @cnn-arup-2024.
// 3. Rafforzamento: videoconferenza di gruppo con più partecipanti sintetici;
//    la presenza di "colleghi" riconoscibili supera il dubbio @cnn-arup-2024.
// 4. Esecuzione: istruzioni di pagamento, chiusura della call con un pretesto,
//    prosecuzione via messaggistica istantanea @hk-legco-2024.
// 5. Scoperta: solo successivamente, tramite verifica con la sede centrale (DA VERIFICARE su @cnn-hk-2024).

// == Come funziona tecnicamente un deepfake audio/video
// - Face swapping / reenactment e voice cloning; dati necessari ridotti a pochi secondi
//   di audio per la voce @csi-deepfake-2023.
// - Generazione offline (pre-registrata) vs in tempo reale: differenze di costo e di interattività.
// - Accessibilità: Greig ricrea un proprio deepfake in tempo reale in ~45 minuti con software
//   open source @wef-arup-2025.

// == Punto critico da discutere: pre-registrato o interattivo?
// - Il governo di Hong Kong afferma che la videoconferenza era pre-registrata e che non c'è
//   stata interazione reale @hk-legco-2024; molti resoconti giornalistici parlano invece di
//   "partecipanti" e di una riunione in corso. Spiegare perché la differenza conta:
//   un video non interattivo è vulnerabile a semplici verifiche (domande, movimenti richiesti).

// == Superfici di attacco
// - Canali di comunicazione senza autenticazione forte (email, videoconferenza, IM).
// - Processo di autorizzazione dei pagamenti (assenza di doppia firma o callback).
// - Esposizione pubblica dei dirigenti (materiale per l'addestramento).

// == Il ruolo specifico dell'AI (collegamento con il tema assegnato)
// - Cosa l'AI ha reso possibile o più economico (scala, personalizzazione, multimodalità)
//   e cosa sarebbe stato possibile anche senza (BEC classico) @fbi-sf-ai-2024 @ic3-2025.

