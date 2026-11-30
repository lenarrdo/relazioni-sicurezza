= Casi reali ed esempi noti

== WhatsApp e lo spyware Pegasus <sez:whatsapp-pegasus>

Nel maggio 2019 è stata individuata una vulnerabilità di tipo
_buffer overflow_ nel componente di WhatsApp responsabile
delle chiamate VoIP (CVE-2019-3568), che consentiva
l'esecuzione di codice da remoto sul dispositivo della vittima.
La vulnerabilità è stata sfruttata nell'ambito di operazioni
di sorveglianza mediante Pegasus, uno spyware sviluppato
dalla società NSO Group. L'attacco non richiedeva
un'interazione diretta da parte dell'utente
@nvd-whatsapp-2019 @citizenlab-2019.

L'aspetto particolarmente significativo è che l'attaccante
non aveva necessità di decifrare i messaggi intercettati
durante la trasmissione: compromettendo il dispositivo,
poteva accedere alle informazioni direttamente quando
queste erano disponibili in chiaro.

Il caso non rappresenta quindi una violazione del
Double Ratchet, ma evidenzia la distinzione tra sicurezza
del protocollo crittografico e sicurezza dell'_endpoint_,
ossia del dispositivo utilizzato per comunicare.

== Signal e la compromissione di Twilio <sez:signal-twilio>

Nell'agosto 2022 Signal comunicò che un attacco di
_phishing_ ai danni di Twilio, fornitore del servizio
di verifica dei numeri telefonici tramite SMS, aveva
potenzialmente coinvolto circa 1.900 utenti.

La compromissione esponeva alcuni account al rischio
di registrazione non autorizzata su un altro dispositivo.
Tra i tre numeri specificamente ricercati dagli attaccanti,
un utente segnalò una nuova registrazione non autorizzata.
In tale scenario, l'attaccante avrebbe potuto inviare
e ricevere nuovi messaggi utilizzando il numero della
vittima, senza tuttavia ottenere accesso alla cronologia
delle conversazioni o alle liste dei contatti
@signal-twilio-2022.

L'episodio evidenzia come una comunicazione possa essere
crittograficamente protetta senza che sia necessariamente
garantita la corrispondenza tra l'identità digitale
dell'interlocutore e la persona attesa. La sicurezza
dipende quindi anche dai processi di registrazione
degli account e dalla verifica delle chiavi.

== Signal e la minimizzazione dei dati

Un esempio complementare riguarda una richiesta
giudiziaria ricevuta da Signal negli Stati Uniti nel
2016. Le informazioni che il fornitore era in grado
di mettere a disposizione si limitavano alla data
e all'ora di registrazione dell'account e alla data
dell'ultima connessione al servizio
@signal-subpoena-2016.

A differenza dei precedenti episodi, questo caso
mostra l'efficacia di una scelta architetturale
orientata alla protezione della privacy. La
minimizzazione delle informazioni conservate
riduce infatti l'esposizione degli utenti e
costituisce una misura complementare alla cifratura
end-to-end.

Ciò non implica tuttavia che l'utilizzo di Signal
garantisca anonimato assoluto o impedisca ogni
forma di osservazione dei metadati.
