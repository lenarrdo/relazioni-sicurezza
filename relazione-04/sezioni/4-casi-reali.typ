= Casi reali ed esempi noti <sez:c-casi-reali>

== Caso centrale: Arup (Hong Kong, gennaio 2024)

All'inizio di febbraio 2024 la polizia di Hong Kong ha descritto la frode senza nominare l'azienda. Un dipendente del reparto finanziario aveva inizialmente sospettato che l'e-mail ricevuta fosse un tentativo di phishing. I dubbi sono caduti durante la videoconferenza, in cui i partecipanti erano deepfake di colleghi che la vittima conosceva. La frode è emersa quando il dipendente ha contattato la sede centrale, ma solo dopo aver trasferito circa 200 milioni di dollari di Hong Kong @cnn-hk-2024. A maggio Arup ha confermato di essere la vittima, dichiarando che erano state usate voci e immagini false e che nessun sistema interno era stato compromesso @cnn-arup-2024.

== Un precedente solo vocale (Emirati Arabi Uniti, 2020)

Nel gennaio 2020 il direttore di filiale di un'azienda degli Emirati Arabi Uniti ha ricevuto una telefonata da una voce che sembrava quella di un dirigente che conosceva. La voce, generata con una rete neurale specializzata, annunciava un'acquisizione. Alcune e-mail, apparentemente inviate dallo stesso dirigente e da un avvocato statunitense incaricato di coordinare l'operazione, confermavano la richiesta. Il dipendente ha così autorizzato trasferimenti per circa 35 milioni di dollari statunitensi verso conti in diversi Paesi. Secondo la richiesta di assistenza presentata dagli inquirenti a un tribunale federale statunitense, lo schema coinvolgeva almeno 17 persone @darkreading-uae-2021.

Come nel caso Arup, la voce sintetica non ha agito da sola: ha reso credibile una richiesta già preparata via e-mail. In quattro anni lo scenario è passato da una sola voce al telefono a una riunione video con più partecipanti falsi. Secondo il direttore informatico di Arup, oggi un deepfake di sé stesso in tempo reale si ottiene in circa 45 minuti con software open source @wef-arup-2025.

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
      [Nessuno prima dei trasferimenti],

      [Arup, 2024],
      [#box[E-mail], video, chat],
      [Volti e voci sintetici di più colleghi],
      [200 mln HK\$ persi],
      [Verifica solo a posteriori],

      [WPP, 2024],
      [WhatsApp, Teams],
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

Nei casi recenti l'IA non introduce un nuovo tipo di attacco: abbassa il costo di rendere credibile un'identità e moltiplica i canali su cui il falso appare coerente. Nel caso Arup questo è bastato a superare il sospetto iniziale del dipendente. Nei casi sventati, invece, la difesa non è dipesa dal riconoscimento del falso a vista o a orecchio. Ha funzionato una verifica che l'IA non poteva aggirare: un segreto condiviso o un'anomalia nel processo.
