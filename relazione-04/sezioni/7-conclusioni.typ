= Conclusioni e discussione

// STRUTTURA (≈ 200–250 parole).
// TODO riallineare il testo esistente (sotto) al caso Arup. Punti da toccare:
// - Tesi: l'AI non ha creato un nuovo tipo di attacco, ha reso credibile e scalabile una
//   frode antica; il punto debole è il processo, non il sistema informatico @wef-arup-2025.
// - Valutazione critica: le difese efficaci (verifica fuori banda, doppia autorizzazione)
//   sono "noiose" e non tecnologiche; il rilevamento dei deepfake da solo non basta
//   (@sez:limiti-rischi).
// - Incertezze: dati incompleti e fonti in parte giornalistiche; versione ufficiale
//   (pre-registrato) diversa da quella mediatica @hk-legco-2024.
// - Collegamento al tema generale (profilo di rischio da aggiornare, già presente sotto):
//   mantenere e accorciare i passaggi NCSC pertinenti; togliere quelli solo su vulnerabilità software.


Gli elementi esaminati indicano che il cambiamento principale, per ora, riguarda velocità, costo e scala più che la natura delle debolezze sfruttate. In un test dell'AI Security Institute e dell'NCSC, i modelli più capaci hanno compromesso una rete aziendale simulata e rafforzata in cui non era stato inserito di proposito alcun percorso di attacco @ncsc-stepchange-2026. È un risultato rilevante, ma va letto con cautela: i modelli testati non avevano le protezioni delle versioni pubbliche e il test non dimostra che l'AI possa violare in modo affidabile qualsiasi organizzazione, né eludere un team di sicurezza competente @ncsc-stepchange-2026.

Per il profilo di rischio, la conseguenza è che una valutazione fatta nel 2025 o prima è probabilmente superata @ncsc-stepchange-2026. Debolezze accettate perché difficili o costose da sfruttare andrebbero rivalutate. Le priorità indicate dall'NCSC non sono nuove: ridurre i servizi esposti su Internet, correggere rapidamente le vulnerabilità, dismettere o isolare i sistemi obsoleti, adottare autenticazione forte, mantenere backup verificati ed esercitare la risposta agli incidenti @ncsc-stepchange-2026. Nuova è l'urgenza.

Sul fronte difensivo, l'AI può aiutare a trovare le falle prima degli attaccanti, ma trovarle non equivale a eliminarle. La stessa Anthropic osserva che il collo di bottiglia si è spostato dalla scoperta alla verifica, segnalazione e correzione delle vulnerabilità @anthropic-glasswing-2026. Il vantaggio per la difesa dipende quindi dalla capacità di un'organizzazione di assorbire questo volume di lavoro. Riteniamo che i soggetti con poche risorse o con molti sistemi obsoleti rischino di beneficiare di questi strumenti più tardi di quanto ne subiscano gli effetti.

Restano incertezze importanti. Le valutazioni delle capacità dell'AI possono sia sovrastimare sia sottostimare il rischio reale, e gli incidenti osservati raramente permettono di attribuire con sicurezza un andamento all'uso dell'AI @ai-safety-report-2026. Inoltre parte dei dati proviene da aziende che sviluppano questi modelli e va considerata anche alla luce dei loro interessi commerciali.

In conclusione, la domanda utile per un'organizzazione non è se l'AI favorisca in assoluto l'attacco o la difesa, ma se sia in grado di ridurre la propria esposizione e reagire più rapidamente di quanto un attaccante assistito dall'AI riesca ad agire. La valutazione del rischio va perciò aggiornata periodicamente e non considerata un'attività svolta una volta per tutte.