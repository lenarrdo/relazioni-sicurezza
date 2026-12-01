= Descrizione del tema e contesto di rischio

Le app di messaggistica come WhatsApp e Signal custodiscono conversazioni, documenti, contatti e abitudini di comunicazione. Per questo diversi attori hanno interesse ad accedervi: criminali, aziende che profilano gli utenti, attori statali e lo stesso fornitore, che potrebbe essere compromesso o ricevere richieste di accesso.

La cifratura _end-to-end_ (E2EE) risponde a questo scenario. Con una cifratura "in transito" (ad esempio TLS) ogni tratta tra dispositivo e server è protetta @ietf-tls13, ma il server decifra il messaggio per inoltrarlo e può leggerlo. Con l'E2EE il messaggio resta cifrato anche sul server: solo i dispositivi dei due interlocutori hanno le chiavi, quindi né i terzi in rete né il fornitore leggono il contenuto. WhatsApp dichiara di basare la propria E2EE sul Signal Protocol @whatsapp-whitepaper-2023 @whatsapp-faq-e2ee, progettato da Signal e documentato pubblicamente @signal-docs. Una sua analisi formale non ha individuato difetti gravi nel disegno, ma considera solo le chat private tra due utenti, senza gruppi né più dispositivi @cohn-gordon-2020.

La _forward secrecy_, ottenuta dal _Double Ratchet_ (@sez:analisi-tecnica), evita che la compromissione delle chiavi di un dispositivo esponga i messaggi già scambiati @whatsapp-whitepaper-2023 @signal-doubleratchet, ma non protegge quelli rimasti in chiaro sul dispositivo o nei backup.

L'E2EE protegge però il _contenuto_ in transito e sui server, non tutto il resto. Distinguiamo cinque asset e, per ciascuno, la minaccia principale:

- *Contenuto delle conversazioni*: minacciato da intercettazione in rete o da un server compromesso; è il bersaglio che l'E2EE protegge meglio.
- *Metadati* (chi comunica con chi, quando, da quale rete): non sono coperti dalla cifratura del contenuto, e il fornitore può comunque avere visibilità su di essi. Servizi diversi ne trattano quantità diverse.
- *Dispositivo dell'utente* (_endpoint_): un telefono compromesso da malware o da un accesso fisico espone messaggi già decifrati, indipendentemente dalla qualità del protocollo.
- *Account e chiavi di identità*: chi registra il numero dell'utente su un altro dispositivo, o sostituisce le chiavi di un interlocutore senza che nessuno se ne accorga, può impersonarlo senza violare la cifratura. Senza verifica delle chiavi, anche un server non affidabile potrebbe farlo @cohn-gordon-2020.
- *Backup e dispositivi collegati*: copie dei messaggi fuori dal canale cifrato, protette solo se l'utente attiva una cifratura apposita @whatsapp-backups-2021.

Ne segue il modello di minaccia (@fig:percorso-e2ee), con quattro attaccanti in base alla posizione: chi osserva o manipola la rete, chi controlla il server, chi compromette un dispositivo e chi tenta di impersonare un utente. L'E2EE protegge bene dai primi due; molto meno dal terzo e dal quarto, salvo verifica delle chiavi dell'interlocutore. Non è anonimato: protegge il contenuto, non l'identità di chi comunica né i metadati.

#figure(
  {
    let ok = rgb("#2e7d32")
    let risk = rgb("#b3261e")
    let ink = luma(60)
    let pub = rgb("#1a5fb4")
    let keyicon(col) = box(width: 9pt, height: 5pt, baseline: 0.5pt, {
      place(left + horizon, circle(
        radius: 1.7pt,
        stroke: 0.7pt + col,
        fill: none,
      ))
      place(left + horizon, dx: 3.4pt, line(length: 5.4pt, stroke: 0.7pt + col))
      place(left + horizon, dx: 6.2pt, dy: 1.2pt, line(
        angle: 90deg,
        length: 1.6pt,
        stroke: 0.7pt + col,
      ))
      place(left + horizon, dx: 8pt, dy: 1.2pt, line(
        angle: 90deg,
        length: 1.6pt,
        stroke: 0.7pt + col,
      ))
    })
    let chip(t, col) = box(
      inset: (x: 3pt, y: 1.5pt),
      radius: 2pt,
      fill: col.lighten(85%),
      stroke: 0.5pt + col,
      {
        keyicon(col)
        h(2pt)
        text(size: 6.5pt, fill: col, weight: "bold", t)
      },
    )
    let mark(n) = box(
      baseline: 20%,
      circle(radius: 5pt, fill: risk, stroke: none, align(
        center + horizon,
        text(size: 7pt, weight: "bold", fill: white, str(n)),
      )),
    )
    let node(title, sub, marks: (), keys: ()) = block(
      width: 100%,
      inset: (x: 4pt, y: 6pt),
      radius: 4pt,
      stroke: 0.8pt + ink,
      fill: white,
      align(center, {
        text(size: 8.5pt, weight: "bold", title)
        linebreak()
        text(size: 7.5pt, fill: luma(90), sub)
        if keys.len() > 0 {
          linebreak()
          keys.join(h(2pt))
        }
        if marks.len() > 0 {
          linebreak()
          marks.map(mark).join(h(2pt))
        }
      }),
    )
    let link(label, col, marks: ()) = align(center + horizon, stack(
      spacing: 2pt,
      text(size: 6.5pt, fill: col, weight: "bold", label),
      box(width: 100%, height: 6pt, {
        place(left + horizon, line(length: 100%, stroke: (
          paint: col,
          thickness: 1.4pt,
          dash: if col == ok { "solid" } else { "dotted" },
        )))
        place(right + horizon, polygon(
          fill: col,
          stroke: none,
          (0pt, 0pt),
          (5pt, 2.5pt),
          (0pt, 5pt),
        ))
      }),
      if marks.len() > 0 { marks.map(mark).join(h(2pt)) } else { v(7pt) },
    ))
    set par(justify: false)
    set text(hyphenate: false)
    grid(
      columns: (0.9fr, 0.55fr, 4.2fr, 0.55fr, 0.9fr),
      align: horizon,
      node("Utente", "scrive", marks: (4,)),
      link("CHIARO", luma(110)),
      block(
        width: 100%,
        inset: (x: 5pt, top: 5pt, bottom: 6pt),
        radius: 5pt,
        fill: rgb("#e9f4ea"),
        stroke: (paint: ok, thickness: 0.8pt, dash: "dashed"),
        {
          align(center, text(
            size: 7.5pt,
            weight: "bold",
            fill: ok,
          )[Canale cifrato end-to-end: le chiavi private restano sui dispositivi])
          v(3pt)
          grid(
            columns: (1fr, 0.5fr, 1fr, 0.5fr, 1fr),
            align: horizon,
            node(
              "Dispositivo",
              "cifra",
              marks: (3,),
              keys: (chip("privata", risk), chip("pubblica", pub)),
            ),
            link("CIFRATO", ok, marks: (1,)),
            node(
              "Server",
              "inoltra",
              marks: (2, 4),
              keys: (chip("pubbliche", pub),),
            ),
            link("CIFRATO", ok, marks: (1,)),
            node(
              "Dispositivo",
              "decifra",
              marks: (3,),
              keys: (chip("privata", risk), chip("pubblica", pub)),
            ),
          )
        },
      ),
      link("CHIARO", luma(110)),
      node("Destinatario", "legge", marks: (4,)),
    )
    v(6pt)
    set text(size: 8pt)
    grid(
      columns: (auto, 1fr),
      column-gutter: 5pt,
      row-gutter: 4pt,
      align: (center + horizon, left + horizon),
      mark(1),
      [*Attaccante in rete*: non legge il contenuto, vede solo il traffico. L'E2EE protegge bene.],

      mark(2),
      [*Server compromesso o con richieste di accesso*: vede testo cifrato e metadati, non il contenuto. Protegge bene il contenuto, non i metadati.],

      mark(3),
      [*Dispositivo compromesso*: il messaggio è già in chiaro. L'E2EE non protegge.],

      mark(4),
      [*Impersonificazione*: account registrato da altri o chiavi sostituite dal server. L'attaccante può inviare come l'utente o ricevere al posto del destinatario. L'E2EE protegge solo se le chiavi vengono verificate.],

      chip("pubblica", pub),
      [*Chiave pubblica*: il dispositivo la pubblica sul server, che la distribuisce a chi vuole scrivere (chiave di identità e prechiavi, @sez:x3dh). Non permette di decifrare.],

      chip("privata", risk),
      [*Chiave privata*: resta solo sul dispositivo e non viene mai inviata al server.],
    )
  },
  caption: [Percorso di un messaggio con cifratura end-to-end e posizione delle minacce],
) <fig:percorso-e2ee>

Signal e WhatsApp condividono il protocollo ma differiscono per implementazione e metadati: le garanzie di uno non vanno quindi estese automaticamente all'altro.
