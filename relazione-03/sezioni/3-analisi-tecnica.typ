= Analisi tecnica e superfici di attacco <sez:analisi-tecnica>

== Instaurazione della sessione: X3DH <sez:x3dh>

Signal e WhatsApp condividono lo stesso meccanismo crittografico, il "Signal Protocol" @whatsapp-whitepaper-2023. L'obiettivo è instaurare un canale sicuro tra due utenti, anche quando uno dei due è offline.

Una sessione sicura nasce con l'accordo di chiave X3DH (Extended Triple Diffie-Hellman) @signal-x3dh-2016: ogni utente pubblica sul server:

- una chiave pubblica di identità a lunga durata;
- una prechiave firmata, soggetta a rotazione periodica;
- un insieme di prechiavi monouso, ciascuna usata per aprire una sola sessione e poi cancellata dal server.

Chi avvia la conversazione scarica questo pacchetto di chiavi, ne verifica la firma ed effettua tre scambi Diffie-Hellman, ottenendo un segreto condiviso anche se il destinatario è offline. Il server fa solo da deposito di chiavi pubbliche e non conosce le chiavi private.

Il punto debole è l'autenticazione. La specifica X3DH afferma che, se gli utenti non confrontano le proprie chiavi di identità attraverso un canale autenticato, non ricevono alcuna garanzia crittografica sull'identità dell'interlocutore @signal-x3dh-2016. L'analisi formale di Cohn-Gordon et al. osserva che la maggior parte delle implementazioni non impone questo controllo e che, senza di esso, un server di distribuzione delle chiavi non affidabile può impersonare qualsiasi utente @cohn-gordon-2020. WhatsApp permette di confrontare le chiavi dei dispositivi coinvolti in una conversazione tramite un codice QR o un numero di 60 cifre. In questo modo gli utenti possono escludere un attacco man-in-the-middle @whatsapp-whitepaper-2023.

== Evoluzione delle chiavi: Double Ratchet

Durante lo scambio di messaggi viene applicato costantemente un meccanismo detto "Double Ratchet" @signal-doubleratchet: un algoritmo simmetrico deriva una chiave nuova per ogni messaggio, mentre un algoritmo asimmetrico (basato su Diffie-Hellman) introduce nuove chiavi effimere. Ne derivano due proprietà:

- *forward secrecy*: la compromissione delle chiavi attuali non espone i messaggi precedenti;
- *post-compromise security*: dopo una compromissione, la sicurezza si ristabilisce con il primo scambio Diffie-Hellman non osservato dall'attaccante.

Cohn-Gordon et al. dimostrano queste proprietà per le sole chat private tra due utenti, escludendo i gruppi e l'uso di più dispositivi per utente @cohn-gordon-2020.

== Gruppi e dispositivi multipli in WhatsApp

Nelle chat private, il client di WhatsApp cifra il messaggio separatamente per ciascun dispositivo del destinatario e per gli altri dispositivi del mittente. Ogni dispositivo ha chiavi proprie @whatsapp-whitepaper-2023. Nei gruppi si usano invece le "Sender Keys": il mittente distribuisce una propria chiave ai membri tramite le sessioni a due, poi cifra ogni messaggio una sola volta e il server ne inoltra le copie. Questo schema garantisce la forward secrecy; inoltre, la chiave viene rigenerata quando un membro lascia il gruppo @whatsapp-whitepaper-2023.

== Metadati

La cifratura end-to-end protegge il contenuto, ma non i metadati che lo accompagnano. Il protocollo li trasmette su un canale cifrato basato su crittografia asimmetrica @whatsapp-whitepaper-2023. Questo impedisce agli osservatori in rete di leggerli, ma non ai server di WhatsApp, che ne hanno comunque bisogno per inoltrare i messaggi. Con il meccanismo del "sealed sender", introdotto da Signal, il mittente viene rimosso dalla parte in chiaro del pacchetto: il server può leggere solo il destinatario. Per garantire l'identità del mittente si usa un certificato che contiene numero di cellulare, chiave d'identità pubblica e data di scadenza; in questo modo il destinatario può verificare chi lo sta contattando. Signal stesso, però, indica come ancora da sviluppare la resistenza alla correlazione basata su tempi e indirizzi IP @signal-sealed-sender-2018.

== Backup

I backup di WhatsApp su Google Drive o iCloud erano protetti solo dal fornitore cloud. Dal 2021 esiste un'opzione facoltativa (disattivata di default) di cifratura end-to-end: il backup è cifrato con una chiave casuale, che l'utente conserva come codice di 64 cifre oppure protegge con una password @whatsapp-backups-2021. Se l'opzione non è attiva, la cronologia delle chat esce dal perimetro della cifratura end-to-end, rendendo in parte vane le protezioni applicate allo scambio dei messaggi.
