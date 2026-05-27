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
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Nr.*], [*Name*], [*Funktion*],
  [7], [Application], [Anwendungsprotokolle (HTTP, FTP, SMTP, DNS)],
  [6], [Presentation], [Datendarstellung, Kodierung, Verschlüsselung],
  [5], [Session], [Sitzungsauf- und -abbau],
  [4], [Transport], [Ende-zu-Ende: TCP (verbindungsorentiert), UDP (verbindungslos)],
  [3], [Network], [Routing, IP-Adressierung, Datagramme],
  [2], [Data Link], [Framing, Fehlererkennung, MAC-Adressierung, Medienzugriff],
  [1], [Physical], [Bitübertragung, elektr./opt. Eigenschaften, Codierung],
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

== Verbindungsorientiert vs. Verbindungslos (Layer 3)

*Verbindungsorientiert (z.B. MPLS):*
- Verbindungsaufbau/abbau nötig (SVC) oder fest (PVC)
- Pakete tragen Verbindungsnummer (Label), kein Routing pro Paket
- Reihenfolge garantiert, Bandbreite reservierbar

*Verbindungslos (z.B. IP/Datagramm):*
- Jedes Paket trägt volle Zieladresse, unabhängiges Routing
- Reihenfolge nicht garantiert, kein Verbindungsaufwand
- Dynamisch bei Ausfall anderer Routen

= Übertragungsmedien

== Signaldämpfung und Formeln
- Lichtgeschwindigkeit im Medium: $c_"Med" approx 2/3 c_0 = 200 000 "km/s"$
- Dämpfung (Leistung): $a ["dB"] = 10 log(P_1/P_2)$
- Dämpfung (Spannung): $a ["dB"] = 20 log(U_1/U_2)$
- Leistung: $P ["dBm"] = 10 log(P ["mW"])$
- Dämpfungsbudgets: $a ["dB"] = P_"Sendeleistung" ["dBm"] - P_"Empfangsleistung" ["dBm"]$
- 6 dB #sym.eq.est Faktor 4 in Leistung / Faktor 2 in Spannung
- Dämpfungsbelag: dB/100 m oder dB/km (steigt mit Frequenz)
- Skin-Effekt: Wechselstrom dringt nur in oberste Schicht ein #sym.arrow.r effektiver Querschnitt sinkt #sym.arrow.r Dämpfung steigt mit Frequenz

== Kabelkategorien (Twisted Pair)
- *CAT 5:* 100 MHz, bis 1000 Mbit/s, max. 100 m
- *CAT 6:* 250 MHz, Gigabit Ethernet
- *CAT 7:* 600 MHz, 10 GbE, S/FTP (Einzel- + Gesamtschirm)
- *CAT 8:* 2000 MHz, max. 30 m, Rechenzentren

== Twisted Pair (Funktionsprinzip)
- Differenzieller Empfänger eliminiert kapazitiv eingekoppelte Störungen (Gleichtakt)
- Verdrillung: kleinere Schleifen #sym.arrow.r gegenpolig induzierte Störspannungen heben sich auf
- STP: Schirm leitet kapazitive Störungen ab (muss geerdet sein)
- UTP / STP / S/FTP Schirmbezeichnung: xx/yTP

== Lichtwellenleiter
- Singlemode: kleiner Kerndurchmesser, lange Distanzen (km-Bereich)
- Multimode: größerer Kern, kürzere Distanzen (MMF 62.5 #sym.mu m)

#colbreak()

= Physical Layer

== Übertragungsverfahren
- *Asynchron:* Start-/Stopbit, kein Takt auf Leitung, Pause zwischen Frames möglich
- *Synchron:* kontinuierlicher Bitstrom, Takt in Daten eingebettet (Leitungscode)

== Leitungscodes – Anforderungen
- Gleichspannungsfreiheit 
  - Bedeutet: Mittelwert der Signale über Zeit = 0 #sym.arrow keine DC-Komponente #sym.arrow keine Ladungsakkumulation, keine Baseline-Wanderung
- Taktrückgewinnung (regelmässige Übergänge)
- Effiziente Bandbreitennutzung

=== AMI (Alternate Mark Inversion)
- 0 #sym.arrow.r 0V, 1 #sym.arrow.r abwechselnd U+ / U#sym.minus  (ternär)
- Gleichspannungsfrei, aber lange Nullfolgen #sym.arrow.r keine Taktrückgewinnung

=== HDB3 (High Density Bipolar 3)
- AMI + Ersatz von 4 Nullen durch 000V- oder B00V-Sequenz
- V-Bit = Regelverletzung (gleiche Polarität wie letzter Impuls)
- B00V wenn gerade Anzahl Einsen seit letzter Verletzung (Gleichspannungsfreiheit)

=== Manchester
- 0 #sym.arrow.r U+ / 1 #sym.arrow.r U#sym.minus  (bipolar)
- Übergang in der Mitte jedes Bits (Taktrückgewinnung), aber doppelte Bandbreite nötig

=== NRZ (Non-Return to Zero)
- 0 #sym.arrow.r 0V, 1 #sym.arrow.r U+ (unipolar) oder 0 #sym.arrow.r U#sym.minus, 1 #sym.arrow.r U+ (bipolar)
- Effizient, aber keine Taktrückgewinnung, lange Gleichspannungsphasen möglich

=== NRZI (Non-Return to Zero Inverted)
- 0 #sym.arrow.r kein Übergang, 1 #sym.arrow.r Übergang
- Bessere Taktrückgewinnung als NRZ, aber immer noch Gleichspannungsphasen möglich

=== PAM-5 (Pulse Amplitude Modulation)
- 5 Pegel: 0, #sym.plus.minus 1, #sym.plus.minus 2 (5-stufig)
- Verwendet in 1000BASE-T (Gigabit Ethernet über Twisted Pair)
- 2 Bit/Symbol, aber nur 2.5 Bit/Symbol effektiv (wegen Fehlerwahrscheinlichkeit)

== Symbolrate und Kapazität

- *Nyquist Rate (Symbolrate):* $f_s <= 2B$ [Baud], $B$ = Bandbreite in Hz
- *Hartley (Bitrate):* $R <= 2B dot "ld"(M) = 2B dot "ld"(1 + A/Delta V)$
- *Shannon-Hartley (Kanalkapazität):* $C = B dot "ld"(1 + S/N)$
- Symbolrate #sym.eq.not Bitrate; $R ["bit/s"] = f_s ["Baud"] dot "ld"(M)$

= Data Link Layer

== Framing

=== Asynchron
- Startbit signalisiert Framebeginn, Pause zwischen Frames
- Frame: Header (Länge) + Daten + Prüfbits (am Ende)

=== Synchron
- Kontinuierlicher Bitstrom, Flag = 01111110 als Start/Ende
- *Bitstopfen:* Sender fügt nach 5 aufeinanderfolgenden 1en eine 0 ein; Empfänger entfernt sie

== Frame-Länge

- Nettobitrate: $"Netto" = "Brutto" dot "Nutzdaten"/"Nutzdaten + Header"$
- Frame-Fehlerwahrscheinlichkeit: $1 - (1-p_e)^N approx N p_e$ für $p_e << 1$
- Optimale Frame-Länge: $N_"opt" approx sqrt(H/p_e)$, $H$ = Header-Länge in Bit
- Langer Frame #sym.arrow.r höhere Nettobitrate, aber höhere Fehlerwahrscheinlichkeit

== Hamming-Distanz

- Minimale Bitänderungen zwischen gültigen Codewörtern
- Erkennbare Fehler: $e = h - 1$
- Korrigierbare Fehler: $k <= (h-1)/2$
- Zusammenhang: $k + e = h - 1$ mit $k <= (h-1)/2$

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
4. Polynomdivision von D(x) durch G(x) (mod 2, ohne Rest)
5. Rest der Division = CRC-Bits (R(x)), an Daten anhängen: Frame = D(x) dot $x^m$ + R(x)
==== Berechnung
- Datenbits an CRC-Bits anhängen ($"Daten" dot X^m$)
- Polynomdivision durch Generatorpolynom (mod 2, ohne Rest)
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

== Synstematische und nicht-synstematische Codes
- *Systematischer Code:* Nutzdaten unverändert im Codewort (z.B. Parity, CRC)
- *Nicht-systematischer Code:* Nutzdaten werden in Codewort eingebettet (z.B. Hamming-Code)

#colbreak()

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
  [IFG], [12 Byte Pause],
)
- VLAN-Tag (802.1Q): Type=0x8100 + PCP (3 Bit) + DEI (1 Bit) + VLAN-ID (12 Bit) + orig. Type

== Bridges / Switches
- *Transparent Bridging:* unsichtbar für Sender/Empfänger, Promiscuous Mode
- *Address Learning:* Source-Adresse im Frame speichern + Port in Forwarding Database
- *Forwarding:* Frame an Port der Zieladresse (aus Filtering Database)
- *Flooding:* Ziel unbekannt #sym.arrow.r Frame an alle Ports ausser Eingangsport
- *Broadcast Domain:* Bereich, in dem Broadcast-Frames verteilt werden

=== Weiterleitung
- Store-and-Forward: vollständiges Frame lesen + prüfen, dann weiterleiten
- Cut-Through: weiterleiten nach Empfang der Destination-Adresse (6 Byte) #sym.arrow.r schneller, aber kein CRC-Check

== VLAN (802.1Q)
- Logische Unterteilung in unabhängige Broadcast-Domains
- VLAN-Tag im Ethernet-Frame; Switch ordnet Port einem VLAN zu
- PCP = Priority Code Point (3 Bit, 8 Stufen für QoS)

== Spanning Tree (STP / RSTP)
- Verhindert Schleifen in redundant vermaschten Netzen
- Root-Bridge = Bridge mit kleinstem Bridge Identifier (Priorität + MAC)
- Gesperrte Ports im Normalbetrieb ungenutzt
- RSTP: Umschalten in < 1 Sekunde (STP: bis 30 Sek.)
- Alternativ: HSR/PRP (nahtlose Redundanz, 0 ms Unterbrechung)

== Ethernet-Varianten
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Medium*], [*Max. Distanz*], [*Leitungscode*],
  [10BASE5], [Koax 50Ω], [500 m], [Manchester],
  [10BASE2], [Koax 50Ω], [185 m], [Manchester],
  [10BASE-T], [2 Paar UTP Cat.3], [100 m], [Manchester],
  [100BASE-TX], [2 Paar UTP Cat.5], [100 m], [MLT-3],
  [100BASE-FX], [2 MMF], [2000 m (VD)], [NRZI],
  [1000BASE-T], [4 Paar UTP Cat.5], [100 m], [PAM-5]
)
- Autonegotiation: Fast-Link Pulses (FLP) für Geschwindigkeit + Duplex
- MDI/MDI-X: Kreuzung intern im Switch; moderne Geräte auto-crossover

= Internet Protokolle

== IP-Adressierung (IPv4)
- 32 Bit, Punktnotation (z.B. 192.168.1.1)
- Aufbau: Netz-Anteil | Interface-Anteil
- Subnetzmaske: 1-Bits = Netz, 0-Bits = Interface
- CIDR-Notation: /Präfixlänge (z.B. /24 #sym.eq.est 255.255.255.0)
- Netzadresse: Interface-Teil = 0 (AND mit Maske)
- Broadcast: Interface-Teil = 1 (OR mit invertierter Maske)
- Private Adressen (RFC 1918):
  - 10.0.0.0/8 (Klasse A)
  - 172.16.0.0–172.31.0.0/16 (Klasse B)
  - 192.168.0.0–192.168.255.0/24 (Klasse C)
- Loopback: 127.x.x.x (kein Netzzugang)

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

== Routing-Tabelle
- Einträge: Netzadresse, Netzmaske, Ausgangsport, Gateway
- Longest Match: längste passende Maske gewinnt
- Default Route: 0.0.0.0/0 für alle unbekannten Ziele
- Flaches Routing: alle Router kennen alle Ziele
- Hierarchisches / Default Routing: nur lokale Subnetze + Default-Router

== IP-Header (Auswahl)
- Version (4 Bit), IHL (4 Bit, Länge in 32-Bit-Words, min. 5 = 20 Byte)
- Total Length (16 Bit, inkl. Header + Daten)
- TTL (8 Bit): wird von jedem Router dekrementiert; bei 0 #sym.arrow.r verwerfen + ICMP Time Exceeded
- Protocol (8 Bit): 1 = ICMP, 6 = TCP, 17 = UDP
- Flags: DF (Don't Fragment), MF (More Fragments)
- Fragment Offset (13 Bit, in 8-Byte-Einheiten)

== IP Fragmentierung
- Fragmentierung: wenn Paket grösser als MTU des nächsten Links
- Fragmentierung durch Sender oder Router möglich
- Fragment-Header: Identifikation (32 Bit), Flags, Fragment Offset
- Reassembly: am Ziel, anhand Identifikation + Fragment Offset
- Path MTU Discovery: Sender sendet mit DF=1; bei Fragmentierungsbedarf #sym.arrow.r ICMP Fragmentation Needed + MTU des Links #sym.arrow.r Sender passt Paketgrösse an

== ARP (Address Resolution Protocol)
- Auflösung IP-Adresse #sym.arrow.r MAC-Adresse im selben Subnetz
- ARP-Request: Broadcast; ARP-Reply: Unicast
- ARP-Cache: temporär gespeichert, wird automatisch gelöscht
- Gratuitous ARP-Request: erkennt IP-Adresskonflikte (eigene IP anfragen)
- RARP: umgekehrt (MAC #sym.arrow.r IP), heute durch DHCP ersetzt

== ICMP (Internet Control Message Protocol)
- Fehlermeldungen und Informationen über IP
- Im IP-Datagramm gekapselt (Protocol = 1)
- Wichtige Typen:
  - Typ 0/8: Echo Reply / Echo Request (ping)
 erhafte Frame und alle nachfolgen - Typ 3: Destination Unreachable (Code 0 = net, 1 = host, 3 = port, 4 = frag. needed)
  - Typ 11: Time Exceeded (TTL=0 oder Reassembly-Timeout)
  - Typ 5: Redirect
- traceroute: UDP-Pakete mit steigendem TTL #sym.arrow.r Time Exceeded von jedem Router

== Static vs. Dynamic Routing
- Static: manuell konfiguriert, einfach, aber unflexibel bei Topologieänderungen
- Dynamic: Routing-Protokolle (RIP, OSPF, BGP) passen Routen automatisch an
- RIP: Distanzvektor, max. 15 Hops, alle 30s Updates, langsam konvergierend
- OSPF: Link-State, hierarchisch, schneller konvergierend, unterstützt VLSM
- BGP: Path-Vector, für Internet-Routing, Policy-basiert, langsam konvergierend

#colbreak()

== Subnetz-Rechnung
- Präfixlänge: direkt als /n angegeben oder aus Subnetzmaske: Anzahl 1-Bits zählen (z.B. 255.255.255.192 = 26 Einsen #sym.arrow.r /26)
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Maske (letztes Oktet)*], [*Präfix*], [*h*], [*Hosts*],
  [.128 (10000000)], [/25], [7], [126],
  [.192 (11000000)], [/26], [6], [62],
  [.224 (11100000)], [/27], [5], [30],
  [.240 (11110000)], [/28], [4], [14],
  [.248 (11111000)], [/29], [3], [6],
  [.252 (11111100)], [/30], [2], [2],
)
- *Netz-Bits (n):* durch Klasse (A=/8, B=/16, C=/24)
- *Subnetz-Bits (s):* Präfixlänge − n
- *Host-Bits (h):* $32 - "Präfixlänge"$
- Anzahl Subnetze: $2^s$; Hosts/Subnetz: $2^h - 2$ (−2 für Netz + Broadcast)
- Subnetzadresse: IP AND Maske; Broadcast: Subnetzadr. OR NOT Maske
- *Beispiel* 192.168.10.0/26:
  + Klasse C #sym.arrow.r n = 24; s = 26 − 24 = 2; h = 32 − 26 = 6
  + Subnetze: $2^2 = 4$; Hosts/Subnetz: $2^6 - 2 = 62$
  + Schrittweite: $2^h = 64$ #sym.arrow.r Subnetze: .0, .64, .128, .192
  + Subnetz von .70: .64 (AND /26); Broadcast: .127

= Transport Layer

== UDP (User Datagram Protocol)
- Verbindungslos, unzuverlässig, schnell
- Header: Source Port (16) | Dest Port (16) | Length (16) | Checksum (16)
- Prüfsumme optional (0 = keine), über Pseudo-Header + Header + Daten
- Anwendung: DNS, TFTP, DHCP, Audio/Video-Streaming, NTP

== TCP (Transmission Control Protocol)
- Verbindungsorientiert, zuverlässig, geordnet, Vollduplex
- Eigenschaften: Stream-Interface, adaptives Timeout, Sliding Window, 3-Way-Handshake

=== TCP 3-Way-Handshake (Verbindungsaufbau)
+ Client #sym.arrow.r Server: SYN (Seq=a)
+ Server #sym.arrow.r Client: SYN+ACK (Seq=b, Ack=a+1)
+ Client #sym.arrow.r Server: ACK (Ack=b+1)
- States: CLOSED #sym.arrow.r SYN-SENT #sym.arrow.r ESTABLISHED (Client)
- States: LISTEN #sym.arrow.r SYN-RECEIVED #sym.arrow.r ESTABLISHED (Server)

=== Verbindungsabbau (4-Weg)
+ Active: FIN #sym.arrow.r Passive: ACK #sym.arrow.r Passive: FIN #sym.arrow.r Active: ACK
- TIME-WAIT: Active wartet 2#sym.times MSL (#sym.approx 4 min) vor finalem CLOSED
- Half-Closed: eine Richtung geschlossen, andere noch offen

=== Zuverlässigkeit / Retransmission
- Timer startet beim Senden; bei Timeout #sym.arrow.r Segment wird wiederholt
- Adaptive RTT-Schätzung: $"SRTT"_n = (1-alpha) "SRTT"_(n-1) + alpha dot "RTT"_n$, $alpha = 0.125$
- Streuung: $"RTTVAR"_n = (1-beta) "RTTVAR"_(n-1) + beta |"SRTT"_n - "RTT"_n|$, $beta = 0.25$
- $"RTO" = "SRTT" + 4 dot "RTTVAR"$

=== Sliding Window / Fluss-Steuerung
- Fenster = Anzahl Bytes, die ohne ACK gesendet werden dürfen
- Window Advertisement: Empfänger teilt verfügbaren Buffer mit
- Zero Window: Sender muss warten, bis Empfänger positive Window-Grösse signalisiert
- Effizienz: $R = W dot T_"frame" / (T_"prop" + T_"frame" + T_"ack")$
- Sliding Window: deutlich höhere Auslastung bei grosser Propagation Delay

=== Stop-and-Wait
- Sender sendet ein Segment, wartet auf ACK
- Einfach, aber ineffizient bei hoher RTT oder hoher Bandbreite (Bandbreiten-Delay-Produkt > 1 Segment)
- Effizienz: $R = "Segmentgröße" / ("Segmentgröße" + 2 dot t_"prop" dot "Bitrate")$

=== TCP-Header (Auswahl)
- Source Port (16) + Destination Port (16)
- Sequence Number (32): Byte-Offset der Nutzdaten
- Acknowledgment Number (32): nächstes erwartetes Byte
- Window (16): Empfangsbuffer-Grösse
- Flags: SYN, ACK, FIN, RST, PSH, URG

== Port-Nummern
- 0–1023: Well Known Ports (z.B. HTTP=80, HTTPS=443, SMTP=25, DNS=53, FTP=21, SSH=22)
- 1024–49151: User Ports
- 49152–65535: Dynamic Ports

= Netzwerk-Applikationen

== DNS (Domain Name System)
- Hierarchisch: Root #sym.arrow.r TLD (.ch, .com) #sym.arrow.r Domain #sym.arrow.r Host
- Recursive Query: Resolver fragt im Auftrag des Clients
- Iterative Query: Client/Resolver fragt nacheinander
- Port 53 (UDP/TCP)

== DHCP
- Dynamische IP-Adresszuteilung (Weiterentwicklung von BOOTP)
- Ablauf: DISCOVER #sym.arrow.r OFFER #sym.arrow.r REQUEST #sym.arrow.r ACK
- Liefert: IP-Adresse, Subnetzmaske, Default-Gateway, DNS-Server

== NAT (Network Address Translation)
- Basic NAT: 1:1-Umsetzung privater auf öffentliche Adressen
- NAPT (Port-Mapping): mehrere private Hosts über eine öffentliche Adresse
- Problem: verhindert direkte Verbindungen von aussen

== HTTP
- Request/Reply-Protokoll (TCP Port 80)
- Methoden: GET, POST, PUT, DELETE, HEAD
- Status-Codes: 200 OK, 301 Moved, 404 Not Found, 500 Server Error
- Verbindungslos: jede Anfrage eine neue TCP-Verbindung (HTTP/1.0) oder persistent (HTTP/1.1)
