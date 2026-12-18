= Introduzione

// STRUTTURA (≈ 250–300 parole).
// Il tema assegnato dal docente è l'impatto dell'AI su capacità di attacco e difesa e sul
// profilo di rischio, "focalizzandosi su pochi esempi significativi e documentati".
// Il caso Arup è il nostro esempio centrale: l'AI non viola sistemi, ma abbassa il costo
// dell'impersonificazione e rende più convincente un attacco di ingegneria sociale noto (BEC/CEO fraud).
//
// TODO riallineare il testo esistente (sotto) al caso Arup:
// - aprire con il fatto: gennaio 2024, dipendente dell'ufficio di Hong Kong, ~HK$200 mln
//   (≈ 25 mln US$) trasferiti dopo una videoconferenza con un falso CFO @hk-legco-2024 @cnn-arup-2024;
// - nessun sistema compromesso: "technology-enhanced social engineering" @wef-arup-2025;
// - domanda della relazione: cosa cambia l'AI generativa nel rischio di frode per un'organizzazione,
//   e quali controlli reggono quando non ci si può più fidare di volto e voce?
// - mantenere il collegamento con il quadro generale (NCSC: l'AI aumenta la capacità
//   dell'attaccante) già scritto, ma accorciarlo;
// - annunciare brevemente la struttura del documento.
// Il paragrafo su Glasswing/vulnerabilità va spostato o eliminato se non pertinente al caso.

 
Scoprire una vulnerabilità e trasformarla in un attacco funzionante ha sempre richiesto tempo e competenze specialistiche. I Large Language Model (LLM), soprattutto se usati come agenti (sistemi che pianificano ed eseguono in autonomia una sequenza di azioni tramite strumenti software), stanno riducendo entrambi questi vincoli. Secondo il National Cyber Security Centre britannico (NCSC), la scala degli attacchi è stata finora limitata da tempo, esperienza e capacità operativa degli attaccanti, limiti che l'AI sta allentando @ncsc-stepchange-2026.
 
Le capacità dei modelli che favoriscono gli attaccanti sono però utili anche a chi difende: Anthropic riferisce che, con un proprio modello ad accesso ristretto, essa e circa 50 partner hanno individuato oltre diecimila vulnerabilità di gravità alta o critica @anthropic-glasswing-2026.
 
Il problema analizzato in questa relazione è quindi il seguente: in che modo gli LLM modificano la fattibilità e la scalabilità degli attacchi, le capacità di difesa e, di conseguenza, il profilo di rischio di un'organizzazione?
 
Gli asset interessati sono i dati, i servizi e l'infrastruttura digitale dell'organizzazione, di cui vanno preservate riservatezza, integrità e disponibilità. L'NCSC descrive il rischio come funzione di quattro fattori: intenzione dell'avversario, sua capacità, vulnerabilità del bersaglio ed esposizione all'avversario @ncsc-stepchange-2026. L'AI incide soprattutto sulla capacità degli attaccanti e sulla possibilità di individuare le vulnerabilità @ncsc-stepchange-2026.
 