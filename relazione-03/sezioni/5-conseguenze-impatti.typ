= Conseguenze e impatti <sez:conseguenze-impatti>

== Impatto sulle proprietà di sicurezza

Dal punto di vista del Cyber Risk Management, gli asset
da proteggere non comprendono soltanto il contenuto dei
messaggi, ma anche l'identità degli interlocutori, la
cronologia delle conversazioni e le informazioni associate
alle comunicazioni.

Come evidenziato dal caso Pegasus, la compromissione
di un dispositivo può consentire l'accesso a informazioni
personali e aziendali, con possibili conseguenze economiche,
reputazionali e sulla privacy degli utenti.

Il caso Twilio mostra invece come la compromissione del
processo di registrazione di un account possa favorire
l'impersonificazione dell'utente, facilitando frodi e
ulteriori attacchi di ingegneria sociale.

Anche proprietà avanzate come la _forward secrecy_ e
la _post-compromise security_ devono essere interpretate
in relazione al modello di minaccia. La prima non
impedisce l'accesso ai messaggi già decifrati e conservati
sul dispositivo; la seconda consente di recuperare la
sicurezza delle comunicazioni future soltanto quando
l'attaccante non ha più accesso allo stato crittografico
e vengono introdotti nuovi segreti non compromessi
@signal-double-ratchet.

== Esposizione dei metadati e dei backup

La cifratura end-to-end protegge il contenuto delle
comunicazioni, ma non garantisce automaticamente la
riservatezza dei metadati. Informazioni quali indirizzi
IP, orari di connessione e identificativi degli account,
quando disponibili, possono contribuire a ricostruire
le abitudini e le relazioni sociali degli utenti.

Il caso della richiesta giudiziaria ricevuta da Signal
nel 2016 evidenzia come la minimizzazione dei dati
conservati dal fornitore possa limitare questa forma
di esposizione @signal-subpoena-2016.

Un ulteriore elemento di rischio è rappresentato dai
backup delle conversazioni. Una copia archiviata nel
cloud senza garanzie di protezione equivalenti a quelle
del canale di comunicazione può introdurre un percorso
alternativo di accesso ai messaggi.

Nel 2021 WhatsApp ha introdotto la possibilità di
proteggere i backup mediante cifratura end-to-end.
La riservatezza della cronologia dipende quindi anche
dalla configurazione del sistema di archiviazione
@whatsapp-backups-2021.

== Valutazione del rischio residuo

Nonostante l'impiego di protocolli crittografici avanzati,
permangono rischi legati a componenti e processi esterni
al protocollo stesso.

La seguente tabella sintetizza i principali scenari
individuati, associandoli alle condizioni di rischio
e agli asset o alle proprietà di sicurezza coinvolti.

#figure(
  table(
    columns: (1fr, 1.3fr, 1.2fr),
    inset: 8pt,
    align: left + horizon,
    table.header(
      [*Scenario*], [*Condizione di rischio*], [*Asset o proprietà esposta*]
    ),
    [Compromissione dell'endpoint],
    [Accesso non autorizzato al dispositivo],
    [Riservatezza e integrità dei messaggi],

    [Compromissione dell'account],
    [Registrazione non autorizzata],
    [Identità e autenticità dell'interlocutore],

    [Esposizione dei metadati],
    [Raccolta o osservazione delle informazioni
      associate alle comunicazioni],
    [Privacy degli utenti],

    [Accesso ai backup],
    [Protezione insufficiente delle copie archiviate],
    [Riservatezza della cronologia],
  ),
  caption: [
    Principali scenari di rischio residuo nelle
    applicazioni di messaggistica end-to-end.
  ],
)

La tabella rappresenta un'analisi qualitativa delle
condizioni di esposizione e non una stima statistica
della probabilità degli attacchi.

I casi analizzati mostrano quindi che la cifratura
end-to-end riduce specifiche categorie di minacce,
senza eliminare completamente il rischio informatico.
Una valutazione complessiva deve considerare l'intero
ciclo di vita delle informazioni, dalla generazione
del messaggio alla sua eventuale archiviazione,
includendo dispositivi, account e servizi esterni.
