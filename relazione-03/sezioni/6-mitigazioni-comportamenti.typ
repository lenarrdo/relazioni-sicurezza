= Mitigazioni e comportamenti corretti

L'analisi dei casi reali e degli impatti evidenzia che le garanzie crittografiche del Signal Protocol proteggono i messaggi esclusivamente durante il transito tra gli endpoint, lasciando esposte superfici d'attacco legate alla gestione delle identità, all'archiviazione dei dati e alla sicurezza dei dispositivi. Per ridurre efficacemente il rischio residuo è necessario affiancare alle difese del protocollo misure architetturali e comportamenti operativi mirati lungo l'intero ciclo di vita dell'informazione.

== Autenticazione delle chiavi e protezione dell'account

Come evidenziato in @sez:analisi-tecnica, lo scambio X3DH instaura un canale cifrato, ma il protocollo non si appoggia a Certification Authority esterne per certificare le chiavi pubbliche degli utenti. Di conseguenza, al primo contatto il client si affida al modello _Trust On First Use_ (TOFU), accettando senza verifica la chiave di identità distribuita dal server: se quest'ultimo è compromesso o malevolo, può sostituire la chiave del destinatario con quella di un attaccante e intercettare la comunicazione tramite un attacco man-in-the-middle.

La principale mitigazione lato utente consiste nel confrontare periodicamente i codici di sicurezza (*safety number* su Signal o codice QR / numero a 60 cifre su WhatsApp) tramite un canale secondario autenticato, come un incontro di persona o una chiamata vocale @whatsapp-key-transparency-2023. Tale controllo deve essere ripetuto ogni volta che l'applicazione segnala una variazione della chiave dell'interlocutore, evento che può indicare un legittimo cambio di dispositivo oppure un tentativo di intercettazione. Per superare i limiti di scalabilità della verifica manuale, specialmente nelle chat di gruppo, piattaforme come WhatsApp hanno introdotto meccanismi di _key transparency_ (come l'_auditable key directory_), che consentono ai client di verificare automaticamente la coerenza delle chiavi pubbliche su registri verificabili senza richiedere l'intervento costante dell'utente @whatsapp-key-transparency-2023.

Parallelamente, per mitigare il rischio di compromissione dell'account emerso nel caso Twilio (@sez:signal-twilio) #sym.dash.em dove l'intercettazione dei codici SMS consente la registrazione non autorizzata di un nuovo dispositivo #sym.dash.em è indispensabile abilitare il blocco della registrazione, come il _registration lock_ su Signal @signal-registration-lock o la verifica in due passaggi (PIN a sei cifre su WhatsApp) @whatsapp-two-step-verification. L'aggiunta di un secondo fattore basato sulla conoscenza impedisce l'impersonificazione dell'utente anche qualora l'attaccante riesca a prendere il controllo del numero telefonico o del canale SMS.

== Protezione dei dati a riposo e dell'endpoint

La cifratura end-to-end protegge i dati in transito ma non si estende automaticamente ai dati memorizzati (at rest) sui servizi cloud di terze parti. I backup tradizionali su Google Drive, per esempio, sono cifrati con chiavi gestite dai rispettivi fornitori, risultando quindi accessibili al provider o a terzi autorizzati @proton-drive-google-2023. Per estendere le garanzie end-to-end alla cronologia delle conversazioni è necessario abilitare esplicitamente i backup cifrati, scegliendo tra due modelli di gestione delle chiavi @whatsapp-backups-2021:

#enum(
  [l'uso di una chiave casuale a 64 cifre conservata localmente dall'utente, che garantisce la massima indipendenza dai server ma comporta la perdita irreversibile dei dati in caso di smarrimento;],
  [la protezione tramite password personale custodita in un _backup key vault_ basato su moduli HSM (_hardware security module_), che applica limiti rigorosi ai tentativi di accesso per prevenire attacchi a forza bruta.],
)

#figure(
  grid(
    columns: 2,
    [#image("/figures/whatsapp-e2ee-backups-64-digit-encryption.webp")],
    [#image("/figures/whatsapp-e2ee-backups-user-password.webp")],
  ),
  caption: [Modalità di gestione delle chiavi per backup cifrati @whatsapp-backups-2021.],
) <fig:e2ee-backup>

Poiché la decifratura avviene sugli endpoint @whatsapp-faq-e2ee, la compromissione del dispositivo annulla le difese crittografiche del protocollo, come dimostrato dallo sfruttamento della vulnerabilità CVE-2019-3568 tramite lo spyware Pegasus (@sez:whatsapp-pegasus).

La protezione del dispositivo richiede innanzitutto di mantenere costantemente aggiornati sia il sistema operativo sia il client di messaggistica per chiudere tempestivamente le falle nei componenti di parsing multimediale e VoIP. Sul piano operativo, l'uso dei messaggi effimeri riduce la finestra temporale in cui i contenuti restano leggibili in chiaro sulla memoria locale, mentre l'attivazione del blocco dell'app tramite autenticazione biometrica e il controllo regolare dei dispositivi collegati limitano i rischi derivanti dall'accesso fisico non autorizzato.

== Mitigazione delle minacce emergenti

Infine, occorre considerare la minaccia passiva nota come _harvest now, decrypt later_: un avversario può raccogliere e conservare oggi le comunicazioni cifrate per poi decifrarle in futuro grazie ai computer quantistici, capaci di compromettere le primitive asimmetriche su cui si basa lo scambio delle chiavi.

Trattandosi di un limite strutturale delle primitive asimmetriche classiche, la mitigazione principale risiede nell'evoluzione dei protocolli verso schemi ibridi post-quantistici (come l'estensione PQXDH introdotta da Signal @signal-pqxdh-2023), che affiancano allo scambio Diffie-Hellman tradizionale un meccanismo di incapsulamento delle chiavi resistente al calcolo quantistico.

Lato utente, mantenere i client aggiornati per adottare tempestivamente queste primitive e limitare la conservazione a lungo termine di informazioni critiche tramite messaggi a scomparsa rappresentano le misure più efficaci per ridurre l'impatto di future capacità di decifratura.
