= Introduzione

La messaggistica istantanea è diventata il principale canale di comunicazione per miliardi di persone: nel 2024 WhatsApp conta oltre 2 miliardi di utenti attivi mensili e Signal supera i 100 milioni. Con questa diffusione, la protezione della riservatezza delle conversazioni è diventata un requisito imprescindibile, non più riservato a contesti militari o diplomatici, ma atteso da cittadini, imprese e istituzioni.

Fino a pochi anni fa, la cifratura "in transito" (TLS tra client e server) era lo standard: il provider di messaggistica poteva leggere i messaggi, consegnarli alle autorità su richiesta, o subirne la fuga in caso di compromissione dei propri server. Il paradigma della cifratura end-to-end (E2EE) sposta la fiducia dal provider agli utenti finali: solo i partecipanti alla conversazione possiedono le chiavi per decifrare i contenuti; il server diventa un "tramite cieco" che inoltra pacchetti opachi.

Questa relazione analizza come i due protocolli dominanti - il Signal Protocol (usato da Signal, WhatsApp, e altri) e la sua implementazione - realizzino le proprietà di sicurezza che l'E2EE promette: confidenzialità, integrità, autenticazione, forward secrecy e post-compromise security. Identificheremo gli asset (contenuti dei messaggi, metadati, chiavi), le minacce (intercettazione passiva, attacchi man-in-the-middle, compromissione del dispositivo) e i meccanismi di protezione.

L'obiettivo è fornire al lettore gli strumenti per valutare quali garanzie l'E2EE offre, come queste ultime vengono ottenute e in quali condizioni possono venir meno.
