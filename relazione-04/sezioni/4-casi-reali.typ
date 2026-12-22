= Casi reali ed esempi noti <sez:c-casi-reali>

Il caso Arup, analizzato nelle sezioni precedenti, viene qui confrontato con episodi simili, riusciti e sventati, per capire quale contributo abbiano dato deepfake sempre più avanzati e quali controlli abbiano fermato l'attacco.

== Un precedente solo vocale (Emirati Arabi Uniti, 2020)

Nel gennaio 2020 il direttore di filiale di un'azienda degli Emirati Arabi Uniti ha ricevuto una telefonata da una voce che sembrava quella di un dirigente che conosceva. La voce, generata con una rete neurale specializzata, annunciava un'acquisizione. Alcune e-mail, apparentemente inviate dallo stesso dirigente e da un avvocato statunitense incaricato di coordinare l'operazione, confermavano la richiesta. Il dipendente ha così autorizzato trasferimenti per circa 35 milioni di dollari statunitensi verso conti in diversi Paesi. Secondo la richiesta di assistenza presentata dagli inquirenti a un tribunale federale statunitense, lo schema coinvolgeva almeno 17 persone @darkreading-uae-2021. Come nel caso Arup, la voce sintetica non ha agito da sola: ha reso credibile una richiesta già preparata via e-mail.

== Tentativi falliti: WPP e Ferrari (2024)

Contro WPP, la più grande società pubblicitaria del mondo, i truffatori hanno creato un account WhatsApp con una foto pubblica dell'amministratore delegato Mark Read. Lo hanno usato per organizzare una riunione online con una voce clonata e filmati presi da YouTube. Il bersaglio, un dirigente di un'agenzia del gruppo, non ha però assecondato la richiesta di avviare una nuova attività, con cui i truffatori puntavano a ottenere denaro e dati personali @guardian-wpp-2024. L'IA generativa è servita solo per la voce: il resto si basava su materiale pubblico facilmente reperibile online.

Successivamente, nel luglio 2024, un dirigente Ferrari ha ricevuto su WhatsApp, da un numero sconosciuto, messaggi di un truffatore che si spacciava per l'amministratore delegato Benedetto Vigna e parlava di un'acquisizione riservata e urgente. Nella telefonata che è seguita, un deepfake vocale imitava l'accento di Vigna, ma il dirigente ha notato lievi incoerenze nel tono. Ha quindi chiesto il titolo di un libro che Vigna gli aveva consigliato pochi giorni prima, riuscendo a sventare l'attacco @mit-smr-ferrari-2025.

#figure(
  {
    set par(justify: false)
    set text(size: 0.9em, hyphenate: false)
    table(
      columns: (auto, 1fr, 1.4fr, 1fr, 1.3fr),
      align: left + top,
      table.header(
        [*Caso*],
        [*Canale*],
        [*Contributo dell'IA*],
        [*Esito*],
        [*Controllo decisivo*],
      ),
      [UAE, 2020],
      [Telefono, #box[e-mail]],
      [Voce sintetica di un solo dirigente],
      [35 mln US\$ persi],
      [Verifica solo a posteriori],

      [Arup, 2024],
      [#box[E-mail], video, chat],
      [Volti e voci sintetici di più colleghi],
      [200 mln HK\$ persi],
      [Verifica solo a posteriori],

      [WPP, 2024],
      [WhatsApp, video],
      [Voce clonata, affiancata da video pubblici],
      [Sventato],
      [Vigilanza del destinatario],

      [Ferrari, 2024],
      [WhatsApp, telefono],
      [Voce clonata con l'accento del dirigente],
      [Sventato],
      [Domanda su un "segreto" condiviso],
    )
  },
  caption: [Confronto tra i casi discussi (importi approssimativi) @darkreading-uae-2021 @cnn-hk-2024 @cnn-arup-2024 @guardian-wpp-2024 @mit-smr-ferrari-2025.],
)

In questi moderni attacchi di social engineering basati su deepfake, l'IA non introduce un nuovo tipo di attacco: abbassa il costo di rendere credibile un'identità e moltiplica i canali su cui il falso appare coerente. Nei casi sventati, la difesa non è dipesa dal riconoscimento del falso a vista o a orecchio, ma si basava su un segreto condiviso o un'anomalia nel processo.
