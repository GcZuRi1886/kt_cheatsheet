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

- *Kapselung:* Jede Schicht fügt Header (und ggf. Trailer) hinzu → Babuschka-Prinzip
- *SAP (Service Access Point):* Schnittstelle zwischen Schichten
- *Peer-to-Peer-Protokoll:* Kommunikation gleichartiger Instanzen (logisch horizontal)
- *Physisch:* Kommunikation vertikal über Schichten, nur Layer 1 horizontal über Medium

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
- 6 dB ≙ Faktor 4 in Leistung / Faktor 2 in Spannung
- Dämpfungsbelag: dB/100 m oder dB/km (steigt mit Frequenz)

== Kabelkategorien (Twisted Pair)
- *CAT 5:* 100 MHz, bis 1000 Mbit/s, max. 100 m
- *CAT 6:* 250 MHz, Gigabit Ethernet
- *CAT 7:* 600 MHz, 10 GbE, S/FTP (Einzel- + Gesamtschirm)
- *CAT 8:* 2000 MHz, max. 30 m, Rechenzentren

== Twisted Pair (Funktionsprinzip)
- Differenzieller Empfänger eliminiert kapazitiv eingekoppelte Störungen (Gleichtakt)
- Verdrillung: kleinere Schleifen → gegenpolig induzierte Störspannungen heben sich auf
- STP: Schirm leitet kapazitive Störungen ab (muss geerdet sein)
- UTP / STP / S/FTP Schirmbezeichnung: xx/yTP

== Lichtwellenleiter
- Singlemode: kleiner Kerndurchmesser, lange Distanzen (km-Bereich)
- Multimode: größerer Kern, kürzere Distanzen (MMF 62.5 µm)

#colbreak()

= Physical Layer

== Übertragungsverfahren
- *Asynchron:* Start-/Stopbit, kein Takt auf Leitung, Pause zwischen Frames möglich
- *Synchron:* kontinuierlicher Bitstrom, Takt in Daten eingebettet (Leitungscode)

== Leitungscodes – Anforderungen
- Gleichspannungsfreiheit (galvanische Trennung via Übertrager)
- Taktrückgewinnung (regelmässige Übergänge)
- Effiziente Bandbreitennutzung

=== AMI (Alternate Mark Inversion)
- 0 → 0V, 1 → abwechselnd U+ / U−  (ternär)
- Gleichspannungsfrei, aber lange Nullfolgen → keine Taktrückgewinnung

=== HDB3 (High Density Bipolar 3)
- AMI + Ersatz von 4 Nullen durch 000V- oder B00V-Sequenz
- V-Bit = Regelverletzung (gleiche Polarität wie letzter Impuls)
- B00V wenn gerade Anzahl Einsen seit letzter Verletzung (Gleichspannungsfreiheit)

== Symbolrate und Kapazität

- *Nyquist Rate (Symbolrate):* $f_s <= 2B$ [Baud], $B$ = Bandbreite in Hz
- *Hartley (Bitrate):* $R <= 2B dot "ld"(M) = 2B dot "ld"(1 + A/Delta V)$
- *Shannon-Hartley (Kanalkapazität):* $C = B dot "ld"(1 + S/N)$
- Symbolrate ≠ Bitrate; $R ["bit/s"] = f_s ["Baud"] dot "ld"(M)$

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
- Langer Frame → höhere Nettobitrate, aber höhere Fehlerwahrscheinlichkeit

== Hamming-Distanz

- Minimale Bitänderungen zwischen gültigen Codewörtern
- Erkennbare Fehler: $e = h - 1$
- Korrigierbare Fehler: $k <= (h-1)/2$
- Zusammenhang: $k + e = h - 1$ mit $k <= (h-1)/2$

== Fehlererkennung

=== Parity
- *Even Parity:* Anzahl Einsen inkl. Parity-Bit gerade
- *Odd Parity:* Anzahl Einsen inkl. Parity-Bit ungerade
- Hamming-Distanz 2 → erkennt 1 Bitfehler
- Quer- + Längs-Parity: Hamming-Distanz 4 → 3 Fehler erkennbar, 1 korrigierbar

=== Prüfsumme (Checksum)
- $P = (sum_(i=0)^(n-1) "Element"[i]) mod 2^m$
- TCP/UDP: Einerkomplement der Summe aller 16-Bit-Wörter

=== CRC (Cyclic Redundancy Check)
- Polynomdivision des Datenstroms durch Generatorpolynom
- Rest = CRC-Bits (werden mit Daten übertragen)
- Realisierung: Schieberegister (Sender + Empfänger identisch)
- Empfänger: Rest nach Division muss 0 sein (kein Fehler)
- Beispiel: $X^4 + X + 1$ ≙ 10011₂

== ARQ (Backward Error Correction)
- Empfänger sendet Quittung (ACK) bei korrektem Frame
- Kein ACK → Timeout → Sender wiederholt Frame (Stop-and-Wait)
- Forward Error Correction: Empfänger korrigiert direkt (nötig bei hoher BER oder ohne Rückkanal)

== Medienzugriff (MAC)
- *Master/Slave:* deterministisch, Master fragt Slaves ab
- *Token Passing:* deterministisch, Sendeberechtigung reihum
- *CSMA:* Bus prüfen (Carrier Sense), dann senden (Multiple Access)
- *CSMA/CD:* Kollision erkennen → abbrechen → zufällig warten → wiederholen (Ethernet)
- *CSMA/CR:* Kollisionsauflösung durch dominanten Pegel (z.B. CAN-Bus)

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
- Bei Kollision: Abbruch + zufällige Wartezeit (Backoff) → erneuter Versuch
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
- *Address Learning:* Source-Adresse → Port in Filtering Database eintragen
- *Forwarding:* Frame an Port der Zieladresse (aus Filtering Database)
- *Flooding:* Ziel unbekannt → Frame an alle Ports ausser Eingangsport
- *Broadcast Domain:* Bereich, in dem Broadcast-Frames verteilt werden

=== Weiterleitung
- Store-and-Forward: vollständiges Frame lesen + prüfen, dann weiterleiten
- Cut-Through: weiterleiten nach Empfang der Destination-Adresse (6 Byte) → schneller, aber kein CRC-Check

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
  columns: (auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Bezeichnung*], [*Medium*], [*Max. Distanz*],
  [10BASE5], [Koax 50Ω], [500 m],
  [10BASE2], [Koax 50Ω], [185 m],
  [10BASE-T], [2 Paar UTP Cat.3], [100 m],
  [100BASE-TX], [2 Paar UTP Cat.5], [100 m],
  [100BASE-FX], [2 MMF], [2000 m (VD)],
  [1000BASE-T], [4 Paar UTP Cat.5], [100 m],
)
- Autonegotiation: Fast-Link Pulses (FLP) für Geschwindigkeit + Duplex
- MDI/MDI-X: Kreuzung intern im Switch; moderne Geräte auto-crossover

= Internet Protokolle

== IP-Adressierung (IPv4)
- 32 Bit, Punktnotation (z.B. 192.168.1.1)
- Aufbau: Netz-Anteil | Interface-Anteil
- Subnetzmaske: 1-Bits = Netz, 0-Bits = Interface
- CIDR-Notation: /Präfixlänge (z.B. /24 ≙ 255.255.255.0)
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
- TTL (8 Bit): wird von jedem Router dekrementiert; bei 0 → verwerfen + ICMP Time Exceeded
- Protocol (8 Bit): 1 = ICMP, 6 = TCP, 17 = UDP
- Flags: DF (Don't Fragment), MF (More Fragments)
- Fragment Offset (13 Bit, in 8-Byte-Einheiten)

== ARP (Address Resolution Protocol)
- Auflösung IP-Adresse → MAC-Adresse im selben Subnetz
- ARP-Request: Broadcast; ARP-Reply: Unicast
- ARP-Cache: temporär gespeichert, wird automatisch gelöscht
- Gratuitous ARP-Request: erkennt IP-Adresskonflikte (eigene IP anfragen)
- RARP: umgekehrt (MAC → IP), heute durch DHCP ersetzt

== ICMP (Internet Control Message Protocol)
- Fehlermeldungen und Informationen über IP
- Im IP-Datagramm gekapselt (Protocol = 1)
- Wichtige Typen:
  - Typ 0/8: Echo Reply / Echo Request (ping)
  - Typ 3: Destination Unreachable (Code 0 = net, 1 = host, 3 = port, 4 = frag. needed)
  - Typ 11: Time Exceeded (TTL=0 oder Reassembly-Timeout)
  - Typ 5: Redirect
- traceroute: UDP-Pakete mit steigendem TTL → Time Exceeded von jedem Router

= Transport Layer

== UDP (User Datagram Protocol)
- Verbindungslos, unzuverlässig, schnell
- Header: Source Port (16) | Dest Port (16) | Length (16) | Checksum (16)
- Prüfsumme optional (0 = keine), über Pseudo-Header + Header + Daten
- Anwendung: DNS, TFTP, DHCP, Audio/Video-Streaming, NTP

#colbreak() 

== TCP (Transmission Control Protocol)
- Verbindungsorientiert, zuverlässig, geordnet, Vollduplex
- Eigenschaften: Stream-Interface, adaptives Timeout, Sliding Window, 3-Way-Handshake

=== TCP 3-Way-Handshake (Verbindungsaufbau)
+ Client → Server: SYN (Seq=a)
+ Server → Client: SYN+ACK (Seq=b, Ack=a+1)
+ Client → Server: ACK (Ack=b+1)
- States: CLOSED → SYN-SENT → ESTABLISHED (Client)
- States: LISTEN → SYN-RECEIVED → ESTABLISHED (Server)

=== Verbindungsabbau (4-Weg)
+ Active: FIN → Passive: ACK → Passive: FIN → Active: ACK
- TIME-WAIT: Active wartet 2×MSL (≈4 min) vor finalem CLOSED
- Half-Closed: eine Richtung geschlossen, andere noch offen

=== Zuverlässigkeit / Retransmission
- Timer startet beim Senden; bei Timeout → Segment wird wiederholt
- Adaptive RTT-Schätzung: $"SRTT"_n = (1-alpha) "SRTT"_(n-1) + alpha dot "RTT"_n$, $alpha = 0.125$
- Streuung: $"RTTVAR"_n = (1-beta) "RTTVAR"_(n-1) + beta |"SRTT"_n - "RTT"_n|$, $beta = 0.25$
- $"RTO" = "SRTT" + 4 dot "RTTVAR"$

=== Sliding Window / Fluss-Steuerung
- Fenster = Anzahl Bytes, die ohne ACK gesendet werden dürfen
- Window Advertisement: Empfänger teilt verfügbaren Buffer mit
- Zero Window: Sender muss warten, bis Empfänger positive Window-Grösse signalisiert
- Effizienz Stop-and-Wait: nur $t_"Frame"/(2t_"prop") dot "Bitrate"$
- Sliding Window: deutlich höhere Auslastung bei grosser Propagation Delay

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
- IP-Protokoll-Nummern: TCP=6, UDP=17, ICMP=1

= Netzwerk-Applikationen

== DNS (Domain Name System)
- Hierarchisch: Root → TLD (.ch, .com) → Domain → Host
- Recursive Query: Resolver fragt im Auftrag des Clients
- Iterative Query: Client/Resolver fragt nacheinander
- Port 53 (UDP/TCP)

== DHCP
- Dynamische IP-Adresszuteilung (Weiterentwicklung von BOOTP)
- Ablauf: DISCOVER → OFFER → REQUEST → ACK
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
