#set page(
  paper: "a4",
  flipped: true,
  margin: 0.5cm,
  columns: 3,
)
#set columns(gutter: 4pt)

#set text(size: 8pt)
#set par(leading: 4pt, spacing: 6pt)

#show heading.where(level: 1): it => [
  #set text(size: 10pt, weight: "bold")
  #it.body
]
#show heading.where(level: 2): it => [
  #set text(size: 9pt, weight: "bold")
  #it.body
]
#show heading.where(level: 3): it => [
  #set text(size: 8pt, weight: "bold")
  #it.body
]

#show heading: set block(above: 6pt, below: 3pt)
#show math.equation.where(block: true): set block(above: 4pt, below: 4pt)
#show list: set block(above: 3pt, below: 3pt)
#set list(indent: 6pt, body-indent: 4pt)

#place(
  top + center,
  scope: "parent",
  float: true,
  block(width: 100%, align(center)[
    #text(size: 14pt, weight: "bold")[Kommunikationstechnik]
  ])
)

= OSI-Referenzmodell

== Schichtenmodell (7 Schichten)

#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Nr.*], [*Name*], [*Funktion*], [*Protokolle / Beispiele*],
  [7], [Application], [Anwendungsdienste für den Nutzer], [HTTP(S), FTP, SMTP, DNS, DHCP, SSH, SNMP, NTP, Telnet],
  [6], [Presentation], [Datendarstellung, Kodierung, Verschlüsselung], [TLS/SSL, MIME, Base64, ASCII, JPEG, MPEG],
  [5], [Session], [Sitzungsauf- und -abbau, Synchronisation], [NetBIOS, RPC, PPTP, L2TP, SIP (teilw.)],
  [4], [Transport], [Ende-zu-Ende-Übertragung, Fehler-/Flusskontrolle], [TCP, UDP, SCTP],
  [3], [Network], [Routing, logische Adressierung, Fragmentierung], [IPv4, IPv6, ICMP, OSPF, BGP, MPLS],
  [2], [Data Link], [Framing, Fehlererkennung, MAC-Adressierung, Medienzugriff], [Ethernet (802.3), WLAN (802.11), PPP, STP, ARP],
  [1], [Physical], [Bitübertragung, elektr./opt. Eigenschaften, Leitungscodes], [RS-232, USB, DSL, 10BASE-T, 100BASE-TX, OM/OS Fiber],
)

- *Kapselung:* Jede Schicht fügt Header (und ggf. Trailer) hinzu #sym.arrow.r Babuschka-Prinzip
- *SAP (Service Access Point) / Interface:* Schnittstelle zwischen Schichten
- *Protokoll:* Regeln für Kommunikation zwischen gleichartigen Schichten (logisch horizontal)
- *Service / Dienst:* Funktionalität, die eine Schicht der darüberliegenden Schicht anbietet
- *Peer-to-Peer-Protokoll:* Kommunikation gleichartiger Instanzen (logisch horizontal)

== Internet vs. OSI
- TCP/IP fasst Layer 5–7 zu Application zusammen
- Layer 1+2 im TCP/IP: "Network Access" / "Network Interface"
- IP = verbindungsloser Network-Layer-Dienst

= Übertragungsmedien

== Signaldämpfung und Formeln
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Formel*], [*Bemerkung*],
  [Ausbreitungsgeschwindig-keit], [$c_"Med" approx 2/3 c_0$], [200 000 km/s],
  [Dämpfung (Leistung)], [$a ["dB"] = 10 log(P_1/P_2)$], [–],
  [Dämpfung (Spannung)], [$a ["dB"] = 20 log(U_1/U_2)$], [–],
  [Pegelangabe], [$P ["dBm"] = 10 log(P ["mW"])$], [–],
  [Dämpfungsbudget], [$a ["dB"] = P_"Send." ["dBm"] - P_"Empf." ["dBm"]$], [–],
  [Snellius'sches Gesetz], [$n_1 sin(theta_1) = n_2 sin(theta_2)$], [Totalreflexion bei $theta_1 > arcsin(n_2/n_1)$],
  [6 dB], [–], [Faktor 4 Leistung / Faktor 2 Spannung],
)
- Dämpfungsbelag: dB/100 m oder dB/km (steigt mit Frequenz)
- Skin-Effekt: Wechselstrom dringt nur in oberste Schicht ein #sym.arrow.r effektiver Querschnitt sinkt #sym.arrow.r Dämpfung steigt mit Frequenz
- Dispersion: unterschiedliche Laufzeiten für verschiedene Frequenzen #sym.arrow.r Signalverzerrung, begrenzt Bandbreite 

#colbreak()

== Kabelkategorien (Twisted Pair)
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Kategorie*], [*Bandbreite*], [*Max. Bitrate*], [*Max. Distanz*], [*Schirmung*],
  [CAT 5],  [100 MHz],  [1 Gbit/s],   [100 m], [U/UTP],
  [CAT 5e], [100 MHz],  [1 Gbit/s],   [100 m], [U/UTP, F/UTP],
  [CAT 6],  [250 MHz],  [1 Gbit/s],   [100 m], [U/UTP, F/UTP],
  [CAT 6A], [500 MHz],  [10 Gbit/s],  [100 m], [F/UTP, S/FTP],
  [CAT 7],  [600 MHz],  [10 Gbit/s],  [100 m], [S/FTP],
  [CAT 8],  [2000 MHz], [40 Gbit/s],  [30 m],  [S/FTP],
)

== Twisted Pair (Funktionsprinzip)
- Differenzieller Empfänger eliminiert kapazitiv eingekoppelte Störungen (Gleichtakt)
- Verdrillung: kleinere Schleifen #sym.arrow.r gegenpolig induzierte Störspannungen heben sich auf
- STP: Schirm leitet kapazitive Störungen ab (muss geerdet sein)

=== Schirmbezeichnung: xx/yTP
- *Folienschirm:* gegen hochfrequente Störungen, gut für kurze Distanzen
- *Geflechtschirm:* gegen niederfrequente Störungen, gut für lange Distanzen
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Gesamtschirm (xx)*], [*Adernpaarschirm (y)*],
  [U/UTP], [keiner], [keiner],
  [F/UTP], [Folie], [keiner],
  [S/UTP], [Geflecht], [keiner],
  [U/FTP], [keiner], [Folie],
  [S/FTP], [Geflecht], [Folie],
  [SF/FTP], [Geflecht + Folie], [Folie],
)
- U = ungeschirmt, F = Folienschirm, S = Geflechtschirm

== Koaxialkabel
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Typ*], [*Impedanz*], [*Verwendung*], [*Ethernet*],
  [RG-8], [50 #sym.Omega], [Thick Ethernet], [10BASE5],
  [RG-58], [50 #sym.Omega], [Thin Ethernet], [10BASE2],
  [RG-59], [75 #sym.Omega], [TV / CATV], [–],
  [RG-6], [75 #sym.Omega], [TV / CATV (breitband)], [–],
)
- Aufbau: Innenleiter – Dielektrikum – Aussenleiter (Schirm) – Mantel
- 50 #sym.Omega : Datenübertragung; 75 #sym.Omega : Video/HF-Verteilung

== Lichtwellenleiter
- Singlemode: kleiner Kerndurchmesser (~9 #sym.mu m), lange Distanzen (km-Bereich)
- Multimode: größerer Kern, kürzere Distanzen
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Typ*], [*Kern*], [*Klasse*], [*Bandbreite*],
  [OM1], [62.5 #sym.mu m], [MM], [200 MHz #sym.dot.c km],
  [OM2], [50 #sym.mu m],   [MM], [500 MHz #sym.dot.c km],
  [OM3], [50 #sym.mu m],   [MM], [2000 MHz #sym.dot.c km],
  [OM4], [50 #sym.mu m],   [MM], [4700 MHz #sym.dot.c km],
  [OS1], [9 #sym.mu m],    [SM], [–],
  [OS2], [9 #sym.mu m],    [SM], [–],
)
- Max. Distanzen je Protokoll: siehe Ethernet-Varianten
- Dämpfung: 0.2–0.4 dB/km (OS2/SM), 0.5–1 dB/km (OS1/SM), 2–3 dB/km (MM)
- Dispersion: 10–20 ps/nm/km (SM), 100–200 ps/nm/km (MM)
- Gradientenfasern: Kerndurchmesser variiert, reduziert Modendispersion
- Stufenfasern: konstanter Kerndurchmesser, höhere Modendispersion

#colbreak()

= Physical Layer

== Übertragungsverfahren
#text(size: 7.5pt)[
- *Asynchron:* Start-/Stopbit, kein Takt auf Leitung, Pause zwischen Frames möglich
- *Synchron:* kontinuierlicher Bitstrom, Takt in Daten eingebettet (Leitungscode)
]

== Protokolle definieren:
- Mechanische Eigenschaften (Stecker, Pinbelegung)
- Elektrische/optische Eigenschaften (Pegel, Wellenlänge)
- Leitungscodes (Kodierung der Bits auf physikalische Signale)

== Leitungscodes – Anforderungen
- Gleichspannungsfreiheit 
  - Bedeutet: Mittelwert der Signale über Zeit = 0 #sym.arrow keine DC-Komponente #sym.arrow keine Ladungsakkumulation, keine Baseline-Wanderung
- Taktrückgewinnung (regelmässige Übergänge)
- Effiziente Bandbreitennutzung

#table(
  columns: (auto, auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Code*], [*Pegel*], [*Kodierung*], [*DC-frei*], [*Taktrück-\ gewinnung*], [*Verwendung*],
  [NRZ],      [2], [0 #sym.arrow.r 0V, 1 #sym.arrow.r U+],                          [nein], [nein],    [allgemein],
  [NRZI],     [2], [0 #sym.arrow.r kein Übergang, 1 #sym.arrow.r Übergang],          [nein], [bedingt], [100BASE-FX, USB],
  [Manchester],[2], [Übergang Mitte: 0 #sym.arrow.r U + #sym.arrow.r U #sym.minus, 1 #sym.arrow.r U #sym.minus #sym.arrow.r U +], [ja], [ja (2 #sym.times BW)], [10BASE-T/2/5],
  [AMI],      [3], [0 #sym.arrow.r 0V, 1 #sym.arrow.r abwechseln d U+/U #sym.minus],  [ja],   [nein\*],  [ISDN, T1/E1],
  [HDB3],     [3], [AMI + 4 #sym.times Null #sym.arrow.r 000V/B00V], [ja],   [ja],      [E1/E3],
  [MLT-3],    [3], [0 #sym.arrow.r kein Wechsel, 1 #sym.arrow.r nächster Pegel],    [nein], [bedingt], [100BASE-TX],
  [4B5B],     [–], [4 Bit #sym.arrow.r 5-Bit-Code (80% eff.)], [–], [ja],   [100BASE-TX, FDDI],
  [8B10B],    [–], [8 Bit #sym.arrow.r 10-Bit-Code (80% eff.)], [ja], [ja],  [1000BASE-SX/LX],
  [64B66B],   [–], [64 Bit #sym.arrow.r 66-Bit-Code (97% eff.)], [ja], [ja], [10/40/100G Ethernet],
  [PAM-M],    [M], [M Amplitudenstufen; ld(M) Bit/Symbol],  [ja],   [ja],      [PAM-5: 1000BASE-T;\ PAM-4: 25/50G-Ethernet],
)
- \*AMI: lange Nullfolgen unterbrechen Taktrückgewinnung #sym.arrow.r HDB3 als Erweiterung
- HDB3: V-Bit = Regelverletzung (gleiche Polarität wie letzter Impuls); B00V wenn gerade Anzahl Einsen seit letzter Verletzung

#colbreak()

== Symbolrate und Kapazität
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Formel*], [*Bemerkung*],
  [Nyquist\ (Symbolrate)],
  [$f_s <= 2B$ #h(2pt) [Baud]],
  [$B$ = Bandbreite [Hz]],
  [Hartley\ (Bitrate)],
  [$R <= 2B dot "n"$ #h(2pt) [bit/s]],
  [ 
    $M$ = Stufenzahl
    
    $n$ = $"ld"(M)$ [Bit/Symbol]
  ],
  [Hartley\ (mit Rauschen)],
  [$R <= 2B dot "ld"(1 + A\/Delta V)$],
  [$A$ = Signalamplitude, $Delta V$ = Rauschspannung [V]],
  [Shannon-Hartley\ (Kanalkapazität)],
  [$C = B dot "ld"(1 + S\/N)$ #h(2pt) [bit/s]],
  [$S\/N = 10^("SNR"_"dB" \/ 10)$; theoret. Maximum],
)

= Data Link Layer

== Framing

=== Asynchron
- Startbit signalisiert Framebeginn, Pause zwischen Frames
- Frame: Header (Länge) + Daten + Prüfbits (am Ende)

=== Synchron
- Kontinuierlicher Bitstrom, Flag = `01111110` (0x7E) als Start/Ende-Delimiter
- Flag enthält genau 6 aufeinanderfolgende Einsen #sym.arrow.r kommt in Nutzdaten nie natürlich vor (nach Bitstopfen)
- *Bitstopfen (Bit Stuffing):* Sender fügt nach 5 aufeinanderfolgenden 1en automatisch eine 0 ein; Empfänger entfernt sie #sym.arrow.r Flag bleibt eindeutig erkennbar
- Idle: Sender sendet kontinuierlich Flags zwischen Frames (kein Taktunterbruch)

== Frame-Länge

- Nettobitrate: $"Netto" = "Brutto" dot "Nutzdaten"/"Nutzdaten + Header"$
- *Übertragungszeit:* $t_"trans" ["s"] = (L ["bit"]) / (R ["bit/s"])$, $L$ = Datenmenge, $R$ = Bitrate

  Beispiel: 1 MByte bei 100 Mbit/s: $t = (8 dot 10^6) / (100 dot 10^6) = 0.08 "s"$; bei 1 Gbit/s: $0.008 "s"$

- *Framerate:* $f_F ["frames/s"] = ("Brutto" ["bit/s"]) / (N ["bit"])$, $N$ = Frame-Länge in Bit
- Frame-Fehlerwahrscheinlichkeit: $1 - (1-p_e)^N approx N p_e$ für $p_e << 1$
- Optimale Frame-Länge: $N_"opt" approx sqrt(H/p_e)$, $H$ = Header-Länge in Bit
- Langer Frame #sym.arrow.r höhere Nettobitrate, aber höhere Fehlerwahrscheinlichkeit

== Hamming-Distanz

- Minimale Bitänderungen zwischen gültigen Codewörtern
- Erkennbare Fehler: $e = h - 1$
- Korrigierbare Fehler: $k <= (h-1)/2$
- Zusammenhang: $k + e = h - 1$ mit $k <= (h-1)/2$

=== Hamming-Code (Konstruktion)
- *r* Prüfbits, *m* Datenbits: Bedingung $2^r >= m + r + 1$
- Prüfbits an Positionen $2^0, 2^1, 2^2, dots$ (Potenzen von 2); Datenbits füllen restliche Positionen
- Prüfbit $p_i$ deckt alle Positionen ab, bei denen Bit $i$ im Binärwert der Position gesetzt ist
- Bei Fehler: XOR aller fehlerhaften Prüfbits ergibt Fehlerposition (*Syndrom*)
- *SECDED:* zusätzlicher Gesamtparity-Bit #sym.arrow.r $h=4$ (1 Bit korrigierbar, 2 erkennbar)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*m (Datenbits)*], [*r (Prüfbits)*], [*n = m+r*],
  [1], [2], [3],
  [2–4], [3], [5–7],
  [5–11], [4], [9–15],
  [12–26], [5], [17–31],
)

#colbreak()

== Fehlererkennung

=== Parity
- *Even Parity:* Anzahl Einsen inkl. Parity-Bit gerade
- *Odd Parity:* Anzahl Einsen inkl. Parity-Bit ungerade
- Hamming-Distanz 2 #sym.arrow.r erkennt 1 Bitfehler
- Quer- + Längs-Parity: Hamming-Distanz 4 #sym.arrow.r 3 Fehler erkennbar, 1 korrigierbar

=== Prüfsumme (Checksum)
- $P = (sum_(i=0)^(n-1) "Element"[i]) mod 2^m$
- TCP/UDP: Einerkomplement der Summe aller 16-Bit-Wörter

=== CRC (Cyclic Redundancy Check)
1. Datenbits als Polynom interpretieren (1 Bit = Koeffizient, z.B. 1101 = $x^3 + x^2 + 1$)
2. Generatorpolynom: festgelegtes Polynom mit Hamming-Distanz >= 4 (z.B. $G(x) = x^3 + x + 1$)
3. Anhängen von m Nullbits (m = Grad von G) an Daten (Daten #sym.arrow.r D(x) dot $x^m$)
4. Polynomdivision von D(x) durch G(x) (mod 2, Koeffizienten-Arithmetik in GF(2))
5. Rest der Division = CRC-Bits (R(x)), an Daten anhängen: Frame = D(x) dot $x^m$ + R(x)
==== Berechnung
- Datenbits an CRC-Bits anhängen ($"Daten" dot X^m$)
- Polynomdivision durch Generatorpolynom (mod 2, Koeffizienten-Arithmetik in GF(2))
- Rest = CRC-Bits, an Daten anhängen #sym.arrow Frame
==== Fehlererkennung
- Fehler = Addition eines Fehlerpolynoms (mod 2)
- Fehler erkannt, wenn Fehlerpolynom nicht durch Generatorpolynom teilbar ist
- Gute Generatorpolynome erkennen alle Fehler bis zur Hamming-Distanz des Codes

== ARQ (Backward Error Correction)
- Empfänger sendet Quittung (ACK) bei korrektem Frame
- Kein ACK #sym.arrow.r Timeout #sym.arrow.r Sender wiederholt Frame (Stop-and-Wait)
- Forward Error Correction: Empfänger korrigiert direkt (nötig bei hoher BER oder ohne Rückkanal)

== Go Back-N ARQ
- Sender darf bis zu N Frames ohne ACK senden
- Bei Fehler: Empfänger verwirft fehlerhaften Frame + alle folgenden #sym.arrow.r Sender beginnt bei fehlerhaftem Frame neu
- Effizienz höher als Stop-and-Wait, aber bei Fehlern viele Wiederholungen möglich

== Selective Repeat ARQ
- Sender darf bis zu N Frames ohne ACK senden
- Bei Fehler: Empfänger sendet NACK oder kein ACK für fehlerhaften Frame #sym.arrow.r Sender wiederholt nur fehlerhaften Frame
- Effizienz höher als Go Back-N, aber komplexere Implementierung (Pufferung, ACK-Nummern)

== Medienzugriff (MAC)
- *Master/Slave:* deterministisch, Master fragt Slaves ab
- *Token Passing:* deterministisch, Sendeberechtigung reihum
- *CSMA:* Bus prüfen (Carrier Sense), dann senden (Multiple Access)
- *CSMA/CD:* Kollision erkennen #sym.arrow.r abbrechen #sym.arrow.r zufällig warten #sym.arrow.r wiederholen (Ethernet)
- *CSMA/CR:* Kollisionsauflösung durch dominanten Pegel (z.B. CAN-Bus)

== Systematische und nicht-systematische Codes
- *Systematischer Code:* Nutzdaten unverändert im Codewort (z.B. Parity, CRC, Hamming-Code)
- *Nicht-systematischer Code:* Nutzdaten werden transformiert, nicht direkt erkennbar im Codewort

#colbreak()

= Network Layer

== Verbindungsorientiert vs. Verbindungslos
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Eigenschaft*], [*Verbindungsorientiert (MPLS)*], [*Verbindungslos (IP)*],
  [Aufbau], [nötig (SVC) oder fest (PVC)], [keiner],
  [Adressierung], [Verbindungsnummer (Label)], [volle Zieladresse pro Paket],
  [Reihenfolge], [garantiert], [nicht garantiert],
  [Bandbreite], [reservierbar], [nicht reservierbar],
  [Ausfall], [Verbindung bricht ab], [dynamisches Rerouting möglich],
)

== MPLS (Multiprotocol Label Switching)
- Verbindungsorientiertes Verfahren auf Layer 2.5 (zwischen L2 und L3)
- *Label:* 20-Bit-ID; definiert Forwarding-Pfad (LSP) ohne IP-Lookup im Kern
- *LER (Label Edge Router):* Rand-Router; Push (Eingang) / Pop (Ausgang) von Labels
- *LSR (Label Switch Router):* Kern-Router; Swap (Austausch) von Labels
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Operation*], [*Gerät*], [*Aktion*],
  [Push], [LER (Eingang)], [Label auf Stack legen],
  [Swap], [LSR], [Label ersetzen],
  [Pop], [LER (Ausgang)], [Label entfernen],
)
- Label-Stack: 20 Bit Label + 3 Bit TC (QoS/EXP) + 1 Bit S (Bottom-of-Stack) + 8 Bit TTL
- Vorteile: Traffic Engineering, QoS-Garantien, L2/L3 VPN, schnelles Forwarding

= LAN und Switched LAN

== Topologien
- *Bus:* passiv, geteiltes Medium, einfach aber Kollisionen
- *Linie:* aktive Weiterleitung, Ausfall eines Knotens = Netzausfall
- *Ring:* Redundanz (Doppelring), Daten kreisen nicht endlos
- *Stern:* zentraler Hub/Switch, Ausfall des Zentrums = Totalausfall
- *Baum:* hierarchische Kombination von Sternen (Standard heute)

== Übertragungsarten
- *Unicast:* genau ein Empfänger
- *Broadcast:* alle Knoten (Broadcast-Adresse = alle Bits 1)
- *Multicast:* Gruppe von Knoten

== Ethernet / CSMA-CD
- Kollisionserkennung während Übertragung (CD = Collision Detection)
- Bei Kollision: Abbruch + zufällige Wartezeit (Backoff) #sym.arrow.r erneuter Versuch
- Minimale Frame-Grösse abhängig von Kollisionsdomäne und Bitrate
- *IEEE 802.3* definiert Ethernet-Standards

== Ethernet Frame
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Feld*], [*Grösse / Inhalt*],
  [Preamble], [7 Byte, Taktsynchronisation],
  [SFD], [1 Byte (10101011)],
  [Destination MAC], [6 Byte],
  [Source MAC], [6 Byte],
  [Length/Type], [2 Byte],
  [Data/PAD], [46–1500 Byte],
  [FCS (CRC)], [4 Byte],
)
- *IFG (Inter-Frame Gap):* 12 Byte Pause zwischen Frames (kein Teil des Frames)
=== Length/Type-Feld (2 Byte)
- Wert $<= 1500$ (0x05DC): *Length* #sym.arrow.r IEEE 802.3 Frame, gibt Nutzdatenlänge an
- Wert $>= 1536$ (0x0600): *EtherType* #sym.arrow.r Ethernet II Frame, gibt Protokoll an
- Werte 1501–1535: reserviert / ungültig

=== Häufige EtherTypes
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*EtherType*], [*Protokoll*],
  [0x0800], [IPv4],
  [0x0806], [ARP],
  [0x86DD], [IPv6],
  [0x8100], [VLAN-Tag (802.1Q)],
  [0x8847], [MPLS (Unicast)],
  [0x88CC], [LLDP],
)
- VLAN-Tag (802.1Q): Type=0x8100 + PCP (3 Bit) + DEI (1 Bit) + VLAN-ID (12 Bit) + orig. Type

=== Ethernet II vs. IEEE 802.3 MAC Frame
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Feld*], [*Ethernet II (DIX)*], [*IEEE 802.3*],
  [Preamble + SFD], [8 Byte], [8 Byte],
  [Dst + Src MAC], [12 Byte], [12 Byte],
  [Length/Type], [EtherType (#sym.gt.eq 0x0600)], [Length (#sym.lt.eq 1500)],
  [LLC-Header], [–], [3 Byte (DSAP+SSAP+Ctrl)],
  [SNAP (optional)], [–], [5 Byte (OUI+Type)],
  [Daten], [46–1500 Byte], [43–1497 Byte],
  [FCS], [4 Byte], [4 Byte],
)
- *LLC (Logical Link Control):* DSAP + SSAP (je 1 Byte, identifizieren Protokoll) + Control (1–2 Byte)
- *SNAP:* erlaubt EtherType-Nutzung innerhalb IEEE 802.3 (OUI=0x000000 + EtherType)
- Heute dominiert Ethernet II; IEEE 802.3 LLC/SNAP u.a. bei STP, CDP

== Bridges / Switches
- *Transparent Bridging:* unsichtbar für Sender/Empfänger, Promiscuous Mode
- *Address Learning:* Source-Adresse im Frame speichern + Port in Forwarding Database
- *Forwarding:* Frame an Port der Zieladresse (aus Filtering Database)
- *Flooding:* Ziel unbekannt #sym.arrow.r Frame an alle Ports ausser Eingangsport
- *Broadcast Domain:* Bereich, in dem Broadcast-Frames verteilt werden
- *Collision Domain:* Bereich, in dem Kollisionen auftreten können (Switch trennt Collision Domains)
- *Filtering Database:* Portzuordnung für bekannte MAC-Adressierung
- *Aging:* Einträge in Forwarding Database verfallen nach Inaktivität (z.B. 5 min)

=== Weiterleitung
- Store-and-Forward: vollständiges Frame lesen + prüfen, dann weiterleiten
- Cut-Through: weiterleiten nach Empfang der Destination-Adresse (6 Byte) #sym.arrow.r schneller, aber kein CRC-Check

== VLAN (802.1Q)
- Logische Unterteilung in unabhängige Broadcast-Domains
- VLAN-Tag im Ethernet-Frame; Switch ordnet Port einem VLAN zu
- PCP = Priority Code Point (3 Bit, 8 Stufen für QoS)
- Trunk-Ports: übertragen Frames mehrerer VLANs mit Tag
- Access-Ports: nur ein VLAN, Tag wird entfernt. Untagged Frames werden VLAN 1 zugeordnet

#colbreak()

== Spanning Tree (STP / RSTP)
- Verhindert Schleifen in redundant vermaschten Netzen
- Bridge Identifier: Priorität (2 Byte) + MAC-Adresse (6 Byte)
- Root-Bridge = Bridge mit kleinstem Bridge Identifier
- Pfadkosten: abhängig von Link-Geschwindigkeit (z.B. 100 Mbit/s = 19, 1 Gbit/s = 4)
- Port Typen:
  - Root Port: kürzester Pfad zur Root-Bridge
  - Designated Port: kürzester Pfad zu Segment (Root-Bridge: alle Ports Designated)
  - Discarding Port: alle anderen Ports, keine Weiterleitung
- Port States:
  - Blocking/Discarding: kein Datenverkehr, nur BPDUs
  - Listening: empfängt BPDUs, keine Datenweiterleitung
  - Learning: lernt MAC-Adressen, keine Datenweiterleitung
  - Forwarding: Datenweiterleitung, lernt MAC-Adressen
- RSTP: Umschalten in < 1 Sekunde (STP: bis 30 Sek.)
- Alternativ: HSR/PRP (nahtlose Redundanz, 0 ms Unterbrechung)

== Ethernet-Varianten
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Medium*], [*Max. Distanz*], [*Leitungscode*],
  [10BASE5], [Koax 50 #sym.Omega], [500 m], [Manchester],
  [10BASE2], [Koax 50 #sym.Omega], [185 m], [Manchester],
  [10BASE-T], [2 Paar UTP Cat.3], [100 m], [Manchester],
  [100BASE-TX], [2 Paar UTP Cat.5], [100 m], [MLT-3],
  [100BASE-FX], [2 MMF], [2000 m (VD)], [NRZI],
  [1000BASE-T], [4 Paar UTP Cat.5], [100 m], [PAM-5],
  [1000BASE-SX], [OM1 MMF], [275 m], [NRZ 8B10B],
  [1000BASE-SX], [OM2–OM4 MMF], [550 m], [NRZ 8B10B],
  [1000BASE-LX], [OS1/OS2 SMF], [10 km], [NRZ 8B10B],
  [10GBASE-SR], [OM1 MMF], [33 m], [64B66B],
  [10GBASE-SR], [OM2 MMF], [82 m], [64B66B],
  [10GBASE-SR], [OM3 MMF], [300 m], [64B66B],
  [10GBASE-SR], [OM4 MMF], [400 m], [64B66B],
  [10GBASE-LR], [OS1/OS2 SMF], [10 km], [64B66B],
  [10GBASE-ER], [OS2 SMF], [40 km], [64B66B],
)
- *MTU:* 1500 Byte für alle Ethernet-Varianten (IEEE 802.3, Data-Link-Schicht, unabhängig von Geschwindigkeit/Medium)
- *Jumbo Frames:* optionale Erweiterung auf bis zu 9000 Byte; muss auf allen Geräten im Pfad aktiviert sein (nicht standardisiert)
- Autonegotiation: Fast-Link Pulses (FLP) für Geschwindigkeit + Duplex
- MDI/MDI-X: Kreuzung intern im Switch; moderne Geräte auto-crossover

#colbreak()

== WLAN (IEEE 802.11)
- Verwendet *CSMA/CA* (Collision Avoidance) statt CD — Kollisionen nicht zuverlässig erkennbar
- Vor dem Senden: zufällige Backoff-Zeit (DCF); nach freiem Kanal #sym.arrow.r senden
- Jeder Frame wird quittiert (ACK); kein ACK #sym.arrow.r Wiederholung
- *RTS/CTS (optional):* reduziert Hidden-Node-Problem (zwei Clients hören sich nicht)
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Standard*], [*Freq.*], [*Max. Rate*], [*Modulation*], [*Anmerkung*],
  [802.11b], [2.4 GHz], [11 Mbit/s], [DSSS], [–],
  [802.11a], [5 GHz], [54 Mbit/s], [OFDM], [–],
  [802.11g], [2.4 GHz], [54 Mbit/s], [OFDM], [–],
  [802.11n\ (Wi-Fi 4)], [2.4/5 GHz], [600 Mbit/s], [OFDM\ MIMO], [–],
  [802.11ac\ (Wi-Fi 5)], [5 GHz], [6.9 Gbit/s], [OFDM\ MU-MIMO], [–],
  [802.11ax\ (Wi-Fi 6)], [2.4/5/6 GHz], [9.6 Gbit/s], [OFDMA\ MU-MIMO], [–],
)
- *SSID:* Netzwerkname (bis 32 Zeichen); *BSSID:* MAC-Adresse des Access Points
- *BSS:* Basic Service Set (ein AP + Clients); *ESS:* mehrere APs mit gleichem SSID
- 2.4 GHz: 13 Kanäle à 22 MHz, stark überlappend; überschneidungsfrei: 1, 6, 11

== Subnet-Referenz (/1 – /32)
#table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [\*/\*], [*Hosts*], [\*/\*], [*Hosts*], [\*/\*], [*Hosts*], [\*/\*], [*Hosts*],
  [/1],  [2 147 483 646], [/9],  [8 388 606],  [/17], [32 766],   [/25], [126],
  [/2],  [1 073 741 822], [/10], [4 194 302],  [/18], [16 382],   [/26], [62],
  [/3],  [536 870 910],   [/11], [2 097 150],  [/19], [8 190],    [/27], [30],
  [/4],  [268 435 454],   [/12], [1 048 574],  [/20], [4 094],    [/28], [14],
  [/5],  [134 217 726],   [/13], [524 286],    [/21], [2 046],    [/29], [6],
  [/6],  [67 108 862],    [/14], [262 142],    [/22], [1 022],    [/30], [2],
  [/7],  [33 554 430],    [/15], [131 070],    [/23], [510],      [/31], [2 (P2P)],
  [/8],  [16 777 214],    [/16], [65 534],     [/24], [254],      [/32], [1 (Host)],
)
- Hosts = $2^(32-n) - 2$; Ausnahmen: /31 (RFC 3021, P2P-Links, 2 Hosts), /32 (einzelner Host)
- Subnetzmaske letztes Oktet: $256 - 2^(32-n)$ für /25–/32 (z.B. /26: $256-64=192$)

#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Präfix*], [*Maske (letztes Okt.)*], [*Schrittweite*], [*Hosts*],
  [/24], [.0   (00000000)], [256], [254],
  [/25], [.128 (10000000)], [128], [126],
  [/26], [.192 (11000000)], [64],  [62],
  [/27], [.224 (11100000)], [32],  [30],
  [/28], [.240 (11110000)], [16],  [14],
  [/29], [.248 (11111000)], [8],   [6],
  [/30], [.252 (11111100)], [4],   [2],
)
#colbreak()

= Internet Protokolle

== IP-Adressierung (IPv4)
- 32 Bit, Punktnotation (z.B. 192.168.1.1)
- Aufbau: Netz-Anteil | Interface-Anteil
- Subnetzmaske: 1-Bits = Netz, 0-Bits = Interface
- CIDR-Notation: /Präfixlänge (z.B. /24 #sym.eq.est 255.255.255.0)
- Netzadresse: Interface-Teil = 0 (AND mit Maske)
- Broadcast: Interface-Teil = 1 (OR mit invertierter Maske)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bereich*], [*Bezeichnung*], [*Zweck*],
  [10.0.0.0/8], [Private (Kl. A)], [RFC 1918, nicht im Internet routbar],
  [172.16.0.0/12], [Private (Kl. B)], [RFC 1918 (172.16–172.31.x.x)],
  [192.168.0.0/16], [Private (Kl. C)], [RFC 1918],
  [127.0.0.0/8], [Loopback], [lokale Kommunikation (127.0.0.1)],
  [169.254.0.0/16], [APIPA / Link-Local], [auto-konfiguriert wenn kein DHCP],
  [0.0.0.0/8], [Unspecified], [Quelladresse bei DHCP Discover],
  [255.255.255.255/32], [Limited Broadcast], [Broadcast im lokalen Subnetz],
  [100.64.0.0/10], [Shared Address Space], [Carrier-Grade NAT (RFC 6598)],
)

== Classful Routing
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Klasse*], [*Bereich*], [*Knoten*],
  [A (0...)], [1–127.x.x.x], [16'777'214],
  [B (10...)], [128–191.x.x.x], [65'534],
  [C (110...)], [192–223.x.x.x], [254],
  [D (1110...)], [224–239.x.x.x], [Multicast],
)

== IP-Header (IPv4, 20 Byte fix + Optionen)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Feld*], [*Bits*], [*Beschreibung*],
  [Version], [4], [IPv4 = 4],
  [IHL], [4], [Header-Länge in 32-Bit-Words (min. 5 = 20 Byte)],
  [DSCP/ToS], [8], [Dienstklasse / QoS-Markierung],
  [Total Length], [16], [Gesamtlänge inkl. Header + Daten \[Byte\]],
  [Identification], [16], [Fragmentierungskennung],
  [Flags], [3], [Bit 0: reserviert; Bit 1: DF (Don't Fragment); Bit 2: MF (More Fragments)],
  [Fragment Offset], [13], [Position des Fragments in 8-Byte-Einheiten],
  [TTL], [8], [Dekrementiert pro Router; bei 0 #sym.arrow.r verwerfen + ICMP Time Exceeded],
  [Protocol], [8], [1 = ICMP, 6 = TCP, 17 = UDP],
  [Header Checksum], [16], [Prüfsumme des Headers (nicht der Daten)],
  [Source IP], [32], [Quelladresse],
  [Destination IP], [32], [Zieladresse],
  [Options], [var.], [optional, wenn IHL > 5],
)

== Routing-Tabelle
- Einträge: Netzadresse, Netzmaske, Ausgangsport, Gateway
- Longest Match: längste passende Maske gewinnt
- Default Route: 0.0.0.0/0 für alle unbekannten Ziele
- Flaches Routing: alle Router kennen alle Ziele
- Hierarchisches / Default Routing: nur lokale Subnetze + Default-Router

#colbreak()

=== Beispiel (Router mit 3 Interfaces)
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Ziel-Netz*], [*Maske*], [*Gateway*], [*Interface*], [*Herkunft*],
  [192.168.1.0], [/24], [–],           [eth0], [direkt (kein Gateway)],
  [10.0.0.0],   [/8],  [–],           [eth1], [direkt],
  [203.0.113.0],[/30], [–],           [eth2], [direkt],
  [172.16.0.0], [/16], [10.0.0.2],   [eth1], [statisch],
  [0.0.0.0],    [/0],  [203.0.113.2],[eth2], [Default],
)
// - Paket an 10.5.3.7: trifft /8 #sym.arrow.r Interface eth1, kein Gateway (direkt)
// - Paket an 172.16.4.1: trifft /16 #sym.arrow.r via Gateway 10.0.0.2 auf eth1
// - Paket an 8.8.8.8: kein spezifischer Eintrag #sym.arrow.r Default Route via 203.0.113.2

=== DSCP / QoS-Markierung (im ToS-Byte)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*DSCP*], [*Name*], [*Typische Verwendung*],
  [0], [Default (BE)], [Best Effort, normaler Traffic],
  [8], [CS1], [Scavenger / niedrigste Priorität],
  [46], [EF], [Expedited Forwarding (VoIP, Low Latency)],
  [34], [AF41], [Video-Conferencing (Assured Forwarding)],
  [48], [CS6], [Network Control (Routing-Protokolle)],
)
- *AF (Assured Forwarding):* AFxy: x = Klasse (1–4), y = Drop-Precedence (1–3)
- *CS (Class Selector):* rückwärtskompatibel zu IP Precedence (3 Bit)

== IP Fragmentierung
- Fragmentierung: wenn Paket grösser als MTU des nächsten Links
- Fragmentierung durch Sender oder Router möglich
- Fragment-Header: Identifikation (16 Bit), Flags (3 Bit), Fragment Offset (13 Bit)
- IP-Header wird in jedem Fragment dupliziert, aber Total Length und Fragment Offset angepasst
- Reassembly: am Ziel, anhand Identifikation + Fragment Offset
- Path MTU Discovery: Sender sendet mit DF=1; bei Fragmentierungsbedarf #sym.arrow.r ICMP Fragmentation Needed + MTU des Links #sym.arrow.r Sender passt Paketgrösse an
- Berechnung Fragmentgrösse: $L_"Fragment" = floor(("MTU" - 20) / 8) * 8 + 20$ (Daten müssen in 8-Byte-Einheiten passen)
- Berechnung Fragment Offset: $"FO"_(x+1) = "FO"_x + (L_"Fragment" - 20) / 8$

== ARP (Address Resolution Protocol)
- Auflösung IP-Adresse #sym.arrow.r MAC-Adresse im selben Subnetz
- ARP-Request: Broadcast (FF:FF:FF:FF:FF:FF), "Who has IP x.x.x.x? Tell y.y.y.y"
- ARP-Reply: Unicast, "IP x.x.x.x is at MAC aa:bb:cc:dd:ee:ff"
- ARP-Cache: temporär gespeichert, wird automatisch gelöscht
- Gratuitous ARP-Request: erkennt IP-Adresskonflikte (eigene IP anfragen)
- *Proxy ARP:* Router antwortet auf ARP-Requests für Hosts in anderen Subnetzen mit eigener MAC #sym.arrow.r Host benötigt keine korrekte Subnetzmaske
- RARP: umgekehrt (MAC #sym.arrow.r IP), heute durch DHCP ersetzt
- Ablauf:
  + Host A will Host B erreichen: prüft ARP-Cache
  + Kein Eintrag #sym.arrow.r ARP-Request (Broadcast bzw. Ethernet-Adresse FF:FF:FF:FF:FF:FF)
  + Host B antwortet mit ARP-Reply (Unicast)
  + Host A speichert MAC-Adresse von B im Cache


== ICMP (Internet Control Message Protocol)
- Fehlermeldungen und Informationen über IP
- Im IP-Datagramm gekapselt (Protocol = 1)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Typ*], [*Name*], [*Beschreibung*],
  [0 / 8], [Echo Reply / Request], [ping],
  [3], [Destination Unreachable], [Code: 0=net, 1=host, 3=port, 4=frag. needed],
  [5], [Redirect], [Router meldet bessere Route],
  [11], [Time Exceeded], [TTL=0 oder Reassembly-Timeout],
)
- traceroute: UDP-Pakete mit steigendem TTL #sym.arrow.r Time Exceeded von jedem Router

#colbreak()

== Static vs. Dynamic Routing
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Protokoll*], [*Typ*], [*Metrik*], [*Konvergenz*], [*Einsatz*],
  [Static], [–], [–], [–], [stabile, einfache Netze],
  [RIP], [Distanzvektor], [Hops (max 15)], [langsam (30s)], [kleine LANs],
  [OSPF], [Link-State], [Kosten (BW)], [schnell], [Enterprise, ISP],
  [BGP], [Path-Vector], [Policy], [langsam], [Internet-Routing],
)

=== Administrative Distanz
- Bei mehreren Routen zum gleichen Ziel: niedrigste AD gewinnt (nach Longest Match)
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Quelle*], [*AD*],
  [Direkt verbunden], [0],
  [Static Route], [1],
  [OSPF], [110],
  [RIP], [120],
  [Unbekannt / nicht nutzbar], [255],
)

=== OSPF Details
- *Areas:* hierarchische Gliederung; *Area 0* = Backbone; alle anderen Areas müssen an Area 0 grenzen
- *DR / BDR:* auf Broadcast-Segmenten gewählt (höchste Priority, dann höchste Router-ID); reduziert LSA-Flooding
- *Router-ID:* höchste Loopback-IP, sonst höchste Interface-IP (manuell konfigurierbar)
- *LSA (Link State Advertisement):* Topologieinformationen, geflutet innerhalb der Area
- *SPF:* Dijkstra-Algorithmus berechnet kürzeste Pfade aus LSDB

== Subnetz-Rechnung
- Präfixlänge: direkt als /n oder aus Maske: Anzahl 1-Bits (z.B. 255.255.255.192 = 26 Einsen #sym.arrow.r /26)
- *Netz-Bits (n):* durch Klasse (A=/8, B=/16, C=/24)
- *Subnetz-Bits (s):* Präfixlänge − n
- *Host-Bits (h):* $32 - "Präfixlänge"$
- *Anzahl Subnetze:* $2^s$
- *Hosts/Subnetz:* $2^h - 2$ (−2 für Netz + Broadcast)
- *Subnetzadresse:* IP AND Maske
- *Broadcast:* Subnetzadr. OR NOT Maske

=== VLSM (Variable Length Subnet Masking)
#text(size: 7.4pt)[
- Verschiedene Subnetzmasken innerhalb desselben Adressraums #sym.arrow.r effizientere Nutzung
- Gegensatz zu Classful: dort alle Subnetze gleich groß
- Voraussetzung: Routing-Protokoll überträgt Masken mit (OSPF, RIP v2, BGP)
- Vorgehen: grösste Subnetze zuerst vergeben, Rest in verbleibenden Raum einpassen

- *Beispiel* 192.168.10.0/26:
  + Klasse C #sym.arrow.r n = 24; s = 26 − 24 = 2; h = 32 − 26 = 6
  + Subnetze: $2^2 = 4$; Hosts/Subnetz: $2^6 - 2 = 62$
  + Schrittweite: $2^h = 64$ #sym.arrow.r Subnetze: .0, .64, .128, .192
  + Subnetz von .70: .64 (AND /26); Broadcast: .127
]

#colbreak()

= Transport Layer

== UDP (User Datagram Protocol)
- Verbindungslos, unzuverlässig, schnell
- Header: Source Port (16) | Dest Port (16) | Length (16) | Checksum (16)
- Prüfsumme optional (0 = keine), über Pseudo-Header + Header + Daten
- Anwendung: DNS, TFTP, DHCP, Audio/Video-Streaming, NTP
- Fragmentierung: wie bei IP, aber jedes Fragment hat eigenen UDP-Header

== TCP (Transmission Control Protocol)
- Verbindungsorientiert, zuverlässig, geordnet, Vollduplex
- Eigenschaften: Stream-Interface, adaptives Timeout, Sliding Window, 3-Way-Handshake

=== Seq- und ACK-Nummern
- *Seq:* Byte-Offset des *ersten* Nutzdaten-Bytes im Segment
- *Ack:* nächstes *erwartetes* Byte der Gegenseite (= letzte Seq + Datenlänge)
- SYN und FIN verbrauchen je 1 Sequenznummer (obwohl keine Nutzdaten)
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Sender*], [*Empfänger*], [*Daten*], [*Seq*], [*Ack*],
  [Client], [Server], [0 Byte (SYN)],     [1000], [–],
  [Server], [Client], [0 Byte (SYN+ACK)], [3000], [1001],
  [Client], [Server], [0 Byte (ACK)],     [1001], [3001],
  [Client], [Server], [200 Byte],         [1001], [3001],
  [Server], [Client], [0 Byte (ACK)],     [3001], [1201],
  [Server], [Client], [150 Byte],         [3001], [1201],
  [Client], [Server], [0 Byte (ACK)],     [1201], [3151],
)
- Seq startet nach Handshake bei ISN+1 (hier: Client 1001, Server 3001)
- Ack = Seq der Gegenseite + Anzahl empfangener Bytes (SYN/FIN zählt als 1 Byte)

=== TCP 3-Way-Handshake (Verbindungsaufbau)
+ Client #sym.arrow.r Server: SYN (Seq=a)
+ Server #sym.arrow.r Client: SYN+ACK (Seq=b, Ack=a+1)
+ Client #sym.arrow.r Server: ACK (Ack=b+1)

=== Verbindungsabbau (4-Weg)
+ Active: FIN #sym.arrow.r Passive: ACK #sym.arrow.r Passive: FIN #sym.arrow.r Active: ACK
- TIME-WAIT: Active wartet 2 #sym.times MSL (#sym.approx 4 min) vor finalem CLOSED
- Half-Closed: eine Richtung geschlossen, andere noch offen

=== TCP-Zustände
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Zustand*], [*Seite*], [*Beschreibung*],
  [CLOSED],       [beide],   [Keine Verbindung aktiv],
  [LISTEN],       [Server],  [Wartet auf eingehende SYN],
  [SYN-SENT],     [Client],  [SYN gesendet, wartet auf SYN+ACK],
  [SYN-RECEIVED], [Server],  [SYN+ACK gesendet, wartet auf ACK],
  [ESTABLISHED],  [beide],   [Verbindung offen, Datenaustausch möglich],
  [FIN-WAIT-1],   [Active],  [FIN gesendet, wartet auf ACK],
  [FIN-WAIT-2],   [Active],  [ACK erhalten, wartet auf FIN der Gegenseite],
  [CLOSE-WAIT],   [Passive], [FIN erhalten + ACK gesendet; App muss noch schliessen],
  [LAST-ACK],     [Passive], [FIN gesendet, wartet auf finales ACK],
  [CLOSING],      [beide],   [Beide senden gleichzeitig FIN (seltener Fall)],
  [TIME-WAIT],    [Active],  [Warte 2×MSL (~4 min) vor CLOSED; verhindert alte Segmente],
)

=== Zuverlässigkeit / Retransmission
- Timer startet beim Senden; bei Timeout #sym.arrow.r Segment wird wiederholt
- Adaptive RTT-Schätzung: $"SRTT"_n ["s"] = (1-alpha) "SRTT"_(n-1) + alpha dot "RTT"_n$, $alpha = 0.125$
- Streuung: $"RTTVAR"_n ["s"] = (1-beta) "RTTVAR"_(n-1) + beta |"SRTT"_n - "RTT"_n|$, $beta = 0.25$
- $"RTO" ["s"] = "SRTT" + 4 dot "RTTVAR"$

#colbreak()

=== Sliding Window / Fluss-Steuerung
- Fenster = Anzahl Bytes, die ohne ACK gesendet werden dürfen
- Window Advertisement: Empfänger teilt verfügbaren Buffer mit
- Zero Window: Sender muss warten, bis Empfänger positive Window-Grösse signalisiert
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Formel*], [*Bemerkung*],
  [Übertragungszeit],
  [$T_"frame" = L / R$ #h(2pt) [s]],
  [$L$ = Segmentgrösse [bit], $R$ = Bitrate [bit/s]],
  [Ausbreitungsverzögerung],
  [$T_"prop" = d / v$ #h(2pt) [s]],
  [$d$ = Distanz [m], $v approx 2/3 c_0 = 2 dot 10^8$ m/s],
  [Normiertes BDP],
  [$a = T_"prop" / T_"frame"$],
  [Bandbreiten-Verzögerungs-Produkt normiert],
  [Effizienz],
  [$R = cases(1 & W >= 1+2a, W/(1+2a) & W < 1+2a)$],
  [$W$ = Fenstergrösse [Frames]],
  [Durchsatz],
  [$"TP" = R dot "Bitrate"= (W dot L) / (2T_"prop" + T_"frame")$],
  [TP in [bit/s]],
)

=== Stop-and-Wait
- Sender sendet ein Segment, wartet auf ACK
- Einfach, aber ineffizient bei hoher RTT oder hoher Bandbreite (Bandbreiten-Delay-Produkt > 1 Segment)
- Effizienz: $R = "Segmentgröße" / ("Segmentgröße" + 2 dot t_"prop" dot "Bitrate")$

=== TCP Congestion Control
- effektives Fenster = min(cwnd, rwnd); *AIMD:* faire Bandbreitenaufteilung
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Ereignis*], [*cwnd*], [*ssthresh*], [*Zustand*],
  [Start], [1 MSS], [#sym.infinity], [Slow Start],
  [cwnd < ssthresh], [#sym.times 2 / RTT], [–], [Slow Start (exp.)],
  [cwnd #sym.gt.eq ssthresh], [+1 MSS / RTT], [–], [Congestion Avoidance],
  [Timeout], [1 MSS], [cwnd/2], [Slow Start],
  [3 #sym.times dup. ACK], [ssthresh], [cwnd/2], [Congestion Avoidance],
)


=== TCP-Header (20 Byte fix + Optionen)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Feld*], [*Bits*], [*Beschreibung*],
  [Source Port], [16], [Quell-Port],
  [Destination Port], [16], [Ziel-Port],
  [Sequence Number], [32], [Byte-Offset des ersten Nutzdaten-Bytes],
  [Acknowledgment Number], [32], [Nächstes erwartetes Byte (nur wenn ACK-Flag gesetzt)],
  [Data Offset], [4], [Header-Länge in 32-Bit-Words (min. 5 = 20 Byte)],
  [Reserved], [3], [Reserviert (= 0)],
  [Flags], [9], [CWR, ECE, URG, ACK, PSH, RST, SYN, FIN],
  [Window], [16], [Empfangsbuffer-Grösse in Byte (Flow-Ctl)],
  [Checksum], [16], [Prüfsumme über Pseudo-Header + TCP-Header + Daten],
  [Urgent Pointer], [16], [Offset zum Ende dringlicher Daten (nur wenn URG gesetzt)],
  [Options], [var.], [z.B. MSS, Window Scale, SACK, Timestamps],
)
- *Flags:* SYN = Verbindungsaufbau, ACK = Quittung, FIN = Verbindungsabbau, RST = Abbruch, PSH = sofort weiterleiten, URG = dringlich

#colbreak()

== TLS (Transport Layer Security)
- Sicherungsschicht über TCP (zwischen Transport- und Anwendungsschicht)
- *Vertraulichkeit:* symmetrische Verschlüsselung (AES-GCM, ChaCha20-Poly1305)
- *Integrität:* AEAD / HMAC; *Authentizität:* X.509-Zertifikate (RSA, ECDSA)
- *TLS-Handshake:* ClientHello #sym.arrow.r ServerHello + Zertifikat #sym.arrow.r Key Exchange #sym.arrow.r Finished
- TLS 1.3: 1-RTT-Handshake, Forward Secrecy immer erzwungen (ECDHE)
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Protokoll*], [*Port (TLS)*],
  [HTTPS], [443],
  [SMTPS], [465],
  [IMAPS], [993],
  [POP3S], [995],
  [FTPS], [990],
)

== Port-Nummern
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bereich*], [*Bezeichnung*], [*Beispiele*],
  [0–1023], [Well Known Ports], [HTTP=80, HTTPS=443, SMTP=25, DNS=53, FTP=21, SSH=22],
  [1024–49151], [User / Registered Ports], [–],
  [49152–65535], [Dynamic / Ephemeral Ports], [–],
)

== MIME-Typen (Multipurpose Internet Mail Extensions)
- Format: `Typ/Subtyp` (z.B. `text/html`), optional mit Parameter: `text/html; charset=utf-8`
- Verwendet in HTTP (`Content-Type`-Header) und E-Mail
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*MIME-Typ*], [*Beschreibung*],
  [text/plain], [Reiner Text],
  [text/html], [HTML-Dokument],
  [text/css], [CSS-Stylesheet],
  [application/json], [JSON-Daten],
  [application/xml], [XML-Daten],
  [application/octet-stream], [Beliebige Binärdaten (Default für unbekannte Typen)],
  [application/pdf], [PDF-Dokument],
  [image/png], [PNG-Bild],
  [image/jpeg], [JPEG-Bild],
  [audio/mpeg], [MP3-Audio],
  [video/mp4], [MP4-Video],
  [multipart/form-data], [Formulardaten mit Datei-Upload],
)
- *Haupttypen:* `text`, `image`, `audio`, `video`, `application`, `multipart`

=== Base64 – Binärdaten als Text übertragen
- Binärdaten können nicht direkt über textbasierte Protokolle (HTTP, SMTP) gesendet werden
- *Base64* kodiert je 3 Byte (24 Bit) in 4 druckbare ASCII-Zeichen (je 6 Bit #sym.arrow.r 64 Zeichen: A–Z, a–z, 0–9, +, /)
- Overhead: $4/3 approx 33%$ mehr Daten; Padding mit `=` auf Vielfaches von 4 Zeichen
- Beispiel: `Man` (3 Byte) #sym.arrow.r `TWFu` (4 Zeichen)
- Verwendung: `Content-Transfer-Encoding: base64` in E-Mail; `data:`-URLs im Browser; HTTP Basic Auth (`user:pass` base64-kodiert im `Authorization`-Header)

#colbreak()

=== Quoted-Printable – Text mit Sonderzeichen übertragen
- Für Text mit überwiegend ASCII-Inhalt und wenigen Sonderzeichen (z.B. Umlaute in E-Mails)
- Druckbare ASCII-Zeichen (0x21–0x7E, ausser `=`) bleiben unverändert; Leerzeichen und Tab erlaubt
- Nicht-ASCII-Bytes und `=` werden als `=XX` kodiert (XX = Hex-Wert des Bytes)
- Beispiel: `ä` (UTF-8: 0xC3 0xA4) #sym.arrow.r `=C3=A4`; `Preis=10` #sym.arrow.r `Preis=3D10`
- Zeilenlänge max. 76 Zeichen; Soft Line Break: `=` am Zeilenende (wird vom Empfänger entfernt)
- Overhead: nur für Sonderzeichen (3 Zeichen pro Byte); bei reinem ASCII kein Overhead
- Verwendung: `Content-Transfer-Encoding: quoted-printable` in E-Mail (MIME)

#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Verfahren*], [*Geeignet für*], [*Overhead*],
  [Base64], [Binärdaten, Bilder, Anhänge], [immer $+ 1/3$],
  [Quoted-Printable], [Text mit wenigen Sonderzeichen], [nur bei Sonderzeichen],
)

= Netzwerk-Applikationen

== DNS (Domain Name System)
- Hierarchisch: Root #sym.arrow.r TLD (.ch, .com) #sym.arrow.r Domain #sym.arrow.r Host
- Recursive Query: Resolver fragt im Auftrag des Clients
- Iterative Query: Client/Resolver fragt nacheinander
- Port 53 (UDP für Queries #sym.lt.eq 512 Byte, TCP für grosse Antworten/Zonentransfer)
- TTL: Caching-Dauer von Einträgen beim Resolver

=== DNS Resource Records
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Typ*], [*Beschreibung*],
  [A], [IPv4-Adresse (32 Bit)],
  [AAAA], [IPv6-Adresse (128 Bit)],
  [CNAME], [Alias #sym.arrow.r kanonischer Name],
  [MX], [Mail-Server der Domain (mit Priorität)],
  [NS], [Nameserver der Domain],
  [PTR], [Reverse-Lookup: IP #sym.arrow.r Name (in-addr.arpa)],
  [TXT], [Freitext (SPF, DKIM, Verifikation)],
  [SOA], [Start of Authority: primärer NS, Serial, Refresh, TTL],
)

== DHCP
- Dynamische IP-Adresszuteilung (Weiterentwicklung von BOOTP)
- Ablauf: DISCOVER #sym.arrow.r OFFER #sym.arrow.r REQUEST #sym.arrow.r ACK
- Liefert: IP-Adresse, Subnetzmaske, Default-Gateway, DNS-Server

== NAT (Network Address Translation)
- Basic NAT: 1:1-Umsetzung privater auf öffentliche Adressen
- NAPT (Port-Mapping): mehrere private Hosts über eine öffentliche Adresse
- Problem: verhindert direkte Verbindungen von aussen

== E-Mail Protokolle
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Protokoll*], [*Port*], [*Funktion*],
  [SMTP], [25 (S #sym.arrow.l.r S), 587 (C #sym.arrow.r S+Auth), 465 (TLS)], [E-Mail senden],
  [POP3], [110], [Mails herunterladen + lokal löschen],
  [IMAP], [143], [Mails auf Server verwalten (synchronisiert)],
)
- SMTP-Befehle (TCP, textbasiert): `EHLO`, `MAIL FROM`, `RCPT TO`, `DATA`, `QUIT`

#colbreak()

== HTTP
- Request/Reply-Protokoll (TCP Port 80), HTTPS Port 443
- Methoden: GET, POST, PUT, DELETE, HEAD, OPTIONS
- Zustandslos: jede Anfrage unabhängig
- Request-Format: `Methode Pfad HTTP/Version\r\n`, Header-Zeilen, Leerzeile, Body
- Response-Format: `HTTP/Version Statuscode Text\r\n`, Header-Zeilen, Leerzeile, Body
#table(
  columns: (auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Version*], [*Merkmal*],
  [HTTP/1.0], [neue TCP-Verbindung pro Anfrage (nicht-persistent)],
  [HTTP/1.1], [persistente Verbindung (keep-alive), Pipelining],
  [HTTP/2], [Multiplexing, Header-Kompression (HPACK)],
)
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*2xx*], [*3xx*], [*4xx*], [*5xx*],
  [200 OK], [301 Moved Perm.], [400 Bad Request], [500 Server Error],
  [201 Created], [304 Not Modified], [401 Unauthorized], [–],
)

= IPv6

== Adressierung
- 128 Bit, Hex-Notation, 8 Gruppen à 16 Bit, getrennt durch `:` (z.B. `2001:0db8:0000:0000:0000:0000:0000:0001`)
- Kürzungsregeln:
  - Führende Nullen je Gruppe weglassen: `0db8` #sym.arrow.r `db8`
  - Eine zusammenhängende Folge von Null-Gruppen durch `::` ersetzen (nur einmal)
  - Beispiel: `2001:db8::1`
- Präfixlänge wie CIDR: z.B. `2001:db8::/32`

== Adresstypen
- *Unicast:* ein Empfänger
  - Global Unicast: `2000::/3` (öffentlich routbar)
  - Link-Local: `fe80::/10` (nur im lokalen Segment, automatisch konfiguriert)
  - Loopback: `::1/128`
  - Unspecified: `::/128`
- *Multicast:*
  - Broadcast in IPv4 #sym.arrow.r Multicast in IPv6
  - Adressbereich: `ff00::/8`
  - Flags (4 Bit), Scope (4 Bit, z.B. 1 = Interface-Local, 2 = Link-Local, 5 = Site-Local, 8 = Organization-Local, E = Global)
- *MAC-Multicast:* `33:33:xx:xx:xx:xx` (IPv6-Multicast auf Ethernet)
- *Anycast:* eine Adresse, nächster Knoten antwortet (kein eigener Adressbereich)
- Kein Broadcast in IPv6

#colbreak()

== IPv6-Header (40 Byte fix)
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Feld*], [*Bits*], [*Beschreibung*],
  [Version], [4], [IPv6 = 6],
  [Traffic Class], [8], [QoS / DSCP-Markierung (wie ToS in IPv4)],
  [Flow Label], [20], [Kennzeichnung zusammengehörender Pakete (z.B. für QoS)],
  [Payload Length], [16], [Länge der Nutzdaten inkl. Extension Headers \[Byte\]],
  [Next Header], [8], [Typ des nächsten Headers (wie Protocol in IPv4): 6=TCP, 17=UDP, 58=ICMPv6],
  [Hop Limit], [8], [wie TTL; wird pro Router dekrementiert],
  [Source Address], [128], [Quelladresse],
  [Destination Address], [128], [Zieladresse],
)
- Keine Fragmentierung durch Router (nur Sender); kein Header-Checksum (Aufgabe der höheren Schichten)
- Extension Headers: optional, verkettet über Next Header (z.B. Fragment, Routing, Authentication)

== IPv6 vs. IPv4
#table(
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Eigenschaft*], [*IPv4*], [*IPv6*],
  [Adresslänge], [32 Bit], [128 Bit],
  [Header-Grösse], [20 Byte (variabel)], [40 Byte (fix)],
  [Broadcast], [ja], [nein (Multicast)],
  [Fragmentierung], [Router + Sender], [nur Sender],
  [Header Checksum], [ja], [nein],
  [NAT], [nötig], [nicht nötig],
  [Autokonfiguration], [DHCP], [SLAAC / DHCPv6],
  [ARP], [ARP (Broadcast)], [NDP / ICMPv6 (Multicast)],
)

== NDP (Neighbor Discovery Protocol, ICMPv6)
#text(size: 7.5pt)[
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Nachricht*], [*Typ*], [*Ziel*], [*Funktion*],
  [Router Solicitation (RS)], [133], [ff02::2 (alle Router)], [Host fragt nach Routern beim Einschalten],
  [Router Advertisement (RA)], [134], [ff02::1 (alle Hosts)], [Router kündigt Präfix, Gateway, MTU an],
  [Neighbor Solicitation (NS)], [135], [Solicited-Node Multicast], [Adressauflösung (wie ARP) / DAD],
  [Neighbor Advertisement (NA)], [136], [Unicast / alle Hosts], [Antwort auf NS mit MAC-Adresse],
  [Redirect], [137], [Unicast], [Router teilt bessere Route mit],
)
]

=== Router Solicitation / Advertisement Ablauf
+ Host sendet RS an `ff02::2` (alle Router) #sym.arrow.r ICMPv6 Typ 133
+ Router antwortet mit RA an `ff02::1` (alle Hosts) #sym.arrow.r ICMPv6 Typ 134
+ RA enthält: Präfix(e), Präfixlänge, Router-Lifetime, MTU, Flags (M/O)
  - *M-Flag (Managed):* DHCPv6 für Adressen verwenden
  - *O-Flag (Other):* DHCPv6 nur für sonstige Infos (DNS etc.)
+ Router sendet RAs auch periodisch unaufgefordert (alle 200 s)

== SLAAC (Stateless Address Autoconfiguration)
- Host generiert Link-Local-Adresse: `fe80::` + Interface Identifier (aus MAC via EUI-64)
- EUI-64: MAC (48 Bit) #sym.arrow.r 64-Bit-ID: OUI + `ff:fe` + Rest, 7. Bit invertiert
- RS/RA-Austausch liefert globalen Präfix #sym.arrow.r Host hängt Interface Identifier an
- DAD (Duplicate Address Detection): NS auf eigene Adresse #sym.arrow.r keine NA #sym.arrow.r Adresse nutzbar
- Keine DHCPv6-Server nötig; DNS via RA (RDNSS-Option)

#colbreak()

= ASCII Tabelle
#table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  fill: (col, row) => {
    if row == 0 { luma(200) }
    else {
      let group = calc.floor(col / 3)
      let base = (
        rgb("#ffd9d9"),  // 0–31: Steuerzeichen (rot)
        rgb("#fff9cc"),  // 32–63: Sonderzeichen + Ziffern (gelb)
        rgb("#d9eeff"),  // 64–95: Grossbuchstaben (blau)
        rgb("#d9ffd9"),  // 96–127: Kleinbuchstaben (grün)
      ).at(group)
      if calc.even(row) { base.lighten(25%) } else { base }
    }
  },
  [*D*], [*H*], [*Z*], [*D*], [*H*], [*Z*], [*D*], [*H*], [*Z*], [*D*], [*H*], [*Z*],
  [0],[00],[NUL],   [32],[20],[SP],   [64],[40],[\@],  [96],[60],[\`],
  [1],[01],[SOH],   [33],[21],[!],    [65],[41],[A],   [97],[61],[a],
  [2],[02],[STX],   [34],[22],["],    [66],[42],[B],   [98],[62],[b],
  [3],[03],[ETX],   [35],[23],[\#],   [67],[43],[C],   [99],[63],[c],
  [4],[04],[EOT],   [36],[24],[\$],   [68],[44],[D],   [100],[64],[d],
  [5],[05],[ENQ],   [37],[25],[%],    [69],[45],[E],   [101],[65],[e],
  [6],[06],[ACK],   [38],[26],[&],    [70],[46],[F],   [102],[66],[f],
  [7],[07],[BEL],   [39],[27],['],    [71],[47],[G],   [103],[67],[g],
  [8],[08],[BS],    [40],[28],[(],    [72],[48],[H],   [104],[68],[h],
  [9],[09],[HT],    [41],[29],[)],    [73],[49],[I],   [105],[69],[i],
  [10],[0A],[LF],   [42],[2A],[\*],   [74],[4A],[J],   [106],[6A],[j],
  [11],[0B],[VT],   [43],[2B],[+],    [75],[4B],[K],   [107],[6B],[k],
  [12],[0C],[FF],   [44],[2C],[,],    [76],[4C],[L],   [108],[6C],[l],
  [13],[0D],[CR],   [45],[2D],[-],    [77],[4D],[M],   [109],[6D],[m],
  [14],[0E],[SO],   [46],[2E],[.],    [78],[4E],[N],   [110],[6E],[n],
  [15],[0F],[SI],   [47],[2F],[/],    [79],[4F],[O],   [111],[6F],[o],
  [16],[10],[DLE],  [48],[30],[0],    [80],[50],[P],   [112],[70],[p],
  [17],[11],[DC1],  [49],[31],[1],    [81],[51],[Q],   [113],[71],[q],
  [18],[12],[DC2],  [50],[32],[2],    [82],[52],[R],   [114],[72],[r],
  [19],[13],[DC3],  [51],[33],[3],    [83],[53],[S],   [115],[73],[s],
  [20],[14],[DC4],  [52],[34],[4],    [84],[54],[T],   [116],[74],[t],
  [21],[15],[NAK],  [53],[35],[5],    [85],[55],[U],   [117],[75],[u],
  [22],[16],[SYN],  [54],[36],[6],    [86],[56],[V],   [118],[76],[v],
  [23],[17],[ETB],  [55],[37],[7],    [87],[57],[W],   [119],[77],[w],
  [24],[18],[CAN],  [56],[38],[8],    [88],[58],[X],   [120],[78],[x],
  [25],[19],[EM],   [57],[39],[9],    [89],[59],[Y],   [121],[79],[y],
  [26],[1A],[SUB],  [58],[3A],[:],    [90],[5A],[Z],   [122],[7A],[z],
  [27],[1B],[ESC],  [59],[3B],[;],    [91],[5B],[\[],  [123],[7B],[\{],
  [28],[1C],[FS],   [60],[3C],[<],    [92],[5C],[\\],  [124],[7C],[|],
  [29],[1D],[GS],   [61],[3D],[=],    [93],[5D],[\]],  [125],[7D],[\}],
  [30],[1E],[RS],   [62],[3E],[>],    [94],[5E],[^],   [126],[7E],[\~],
  [31],[1F],[US],   [63],[3F],[?],    [95],[5F],[\_],  [127],[7F],[DEL],
)

= CRC-Generatorpolynome
#table(
  columns: (auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Name*], [*Grad*], [*Polynom (hex)*], [*HD*], [*Verwendung*],
  [CRC-8 / ATM HEC],     [8],  [0x07],       [4], [ATM, DVB],
  [CRC-16-IBM],          [16], [0x8005],      [4], [USB, Modbus],
  [CRC-16-CCITT],        [16], [0x1021],      [4], [HDLC, X.25, Bluetooth],
  [CRC-32 (IEEE 802.3)], [32], [0x04C11DB7],  [4], [Ethernet FCS, ZIP, PNG],
  [CRC-32C (Castagnoli)],[32], [0x1EDC6F41],  [6], [iSCSI, SCTP, TCP Opt.],
)
- CRC-32 (Ethernet): erkennt alle Burst-Fehler ≤ 32 Bit, alle 1- und 2-Bit-Fehler
- *Darstellung:* normale Form (MSB zuerst, führendes 1-Bit weggelassen)

= SI-Präfixe
#table(
  columns: (auto, auto, auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Präfix*], [*Symbol*], [*Potenz*],
  [*Präfix*], [*Symbol*], [*Potenz*],
  [Tera],  [T], [$10^(12)$], 
  [Giga],  [G], [$10^9$],
  [Mega],  [M], [$10^6$],
  [Kilo],  [k], [$10^3$],
  [Milli], [m], [$10^(-3)$],
  [Mikro], [µ], [$10^(-6)$],
  [Nano],  [n], [$10^(-9)$],
  [Piko],  [p], [$10^(-12)$],
)

= Twisted Pair Kabel
#image("assets/twisted-pair.png")

- *Y-Achse oben — NEXT (Near-End CrossTalk) [dB]:* Übersprechdämpfung zwischen benachbarten Aderpaaren; *höher = besser* (weniger Störeinkopplung). Fällt mit steigender Frequenz.
- *Y-Achse unten — Insertion Loss (dB/100 m):* Signaldämpfung pro 100 m; *niedriger = besser*. Steigt mit steigender Frequenz (Skin-Effekt).
- Ein gutes Kabel hat bei der Nutzfrequenz hohen NEXT *und* niedrigen Insertion Loss.
- Cat 7 hält NEXT bis ~600 MHz konstant hoch (Schirmung aller Paare), während Cat 3 bereits ab ~10 MHz stark abfällt.
