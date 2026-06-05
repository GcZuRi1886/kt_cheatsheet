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
  [4], [Transport], [Ende-zu-Ende: TCP (verbindungsorientiert), UDP (verbindungslos)],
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
- Lichtgeschwindigkeit im Medium (Ausbreitungsgeschwindigkeit):
  
  $c_"Med" approx 2/3 c_0 = 200 000 "km/s"$

- Dämpfung (Leistung): $a ["dB"] = 10 log(P_1/P_2)$
- Dämpfung (Spannung): $a ["dB"] = 20 log(U_1/U_2)$
- Leistung: $P ["dBm"] = 10 log(P ["mW"])$
- Dämpfungsbudgets: $a ["dB"] = P_"Sendeleistung" ["dBm"] - P_"Empfangsleistung" ["dBm"]$
- 6 dB #sym.eq.est Faktor 4 in Leistung / Faktor 2 in Spannung
- Dämpfungsbelag: dB/100 m oder dB/km (steigt mit Frequenz)
- Skin-Effekt: Wechselstrom dringt nur in oberste Schicht ein #sym.arrow.r effektiver Querschnitt sinkt #sym.arrow.r Dämpfung steigt mit Frequenz
- Dispersion: unterschiedliche Laufzeiten für verschiedene Frequenzen #sym.arrow.r Signalverzerrung, begrenzt Bandbreite 

== Kabelkategorien (Twisted Pair)
- *CAT 5:* 100 MHz, bis 1000 Mbit/s, max. 100 m
- *CAT 6:* 250 MHz, Gigabit Ethernet
- *CAT 7:* 600 MHz, 10 GbE, S/FTP (Einzel- + Gesamtschirm)
- *CAT 8:* 2000 MHz, max. 30 m, Rechenzentren

#colbreak()

== Twisted Pair (Funktionsprinzip)
- Differenzieller Empfänger eliminiert kapazitiv eingekoppelte Störungen (Gleichtakt)
- Verdrillung: kleinere Schleifen #sym.arrow.r gegenpolig induzierte Störspannungen heben sich auf
- STP: Schirm leitet kapazitive Störungen ab (muss geerdet sein)

=== Schirmbezeichnung: xx/yTP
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
  [RG-8], [50 Ω], [Thick Ethernet], [10BASE5],
  [RG-58], [50 Ω], [Thin Ethernet], [10BASE2],
  [RG-59], [75 Ω], [TV / CATV], [–],
  [RG-6], [75 Ω], [TV / CATV (breitband)], [–],
)
- Aufbau: Innenleiter – Dielektrikum – Aussenleiter (Schirm) – Mantel
- 50 Ω: Datenübertragung; 75 Ω: Video/HF-Verteilung

== Lichtwellenleiter
- Singlemode: kleiner Kerndurchmesser (~9 #sym.mu m), lange Distanzen (km-Bereich)
- Multimode: größerer Kern, kürzere Distanzen
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Typ*], [*Kern*], [*Klasse*], [*Bandbreite*],
  [OM1], [62.5 #sym.mu m], [MM], [200 MHz·km],
  [OM2], [50 #sym.mu m], [MM], [500 MHz·km],
  [OM3], [50 #sym.mu m], [MM], [2000 MHz·km],
  [OM4], [50 #sym.mu m], [MM], [4700 MHz·km],
  [OS1/OS2], [9 #sym.mu m], [SM], [unbegrenzt],
)
- Dämpfung: 0.2–0.5 dB/km (SM), 1–3 dB/km (MM)
- Dispersion: 10–20 ps/nm/km (SM), 100–200 ps/nm/km (MM)
- Gradientenfasern: Kerndurchmesser variiert, reduziert Modendispersion
- Stufenfasern: konstanter Kerndurchmesser, höhere Modendispersion

#colbreak()

= Physical Layer

== Übertragungsverfahren
- *Asynchron:* Start-/Stopbit, kein Takt auf Leitung, Pause zwischen Frames möglich
- *Synchron:* kontinuierlicher Bitstrom, Takt in Daten eingebettet (Leitungscode)

== Protokolle definieren:
- Mechanische Eigenschaften (Stecker, Pinbelegung)
- Elektrische/optische Eigenschaften (Pegel, Wellenlänge)
- Leitungscodes (Kodierung der Bits auf physikalische Signale)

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

=== MLT-3 (Multi-Level Transmit 3)
- 3 Pegel: +1, 0, −1; Sequenz: +1 #sym.arrow.r 0 #sym.arrow.r −1 #sym.arrow.r 0 #sym.arrow.r +1 ...
- 0 #sym.arrow.r kein Pegelwechsel, 1 #sym.arrow.r nächster Pegel in Sequenz
- Geringere Bandbreite als NRZ/NRZI (max. Übergangsfrequenz = f_s/4), aber keine Gleichspannungsfreiheit garantiert
- Verwendet in 100BASE-TX (zusammen mit 4B5B-Kodierung für Taktrückgewinnung)

=== PAM-5 (Pulse Amplitude Modulation)
- 5 Pegel: 0, #sym.plus.minus 1, #sym.plus.minus 2 (5-stufig)
- Verwendet in 1000BASE-T (Gigabit Ethernet über Twisted Pair)
- ld(5) ≈ 2.32 Bit/Symbol theoretisch möglich, effektiv nur 2 Bit/Symbol genutzt (Overhead für Fehlerkorrektur)

== Symbolrate und Kapazität
- $M = 2^n$ (n = Bits/Symbol, M = Anzahl Symbole)
- *Nyquist Rate (Symbolrate):* $f_s <= 2B$ [Baud], $B$ = Bandbreite in Hz
- *Hartley (Bitrate):* $R ["bit/s"] <= 2B ["Hz"] dot "ld"(M) = 2B dot "ld"(1 + A/Delta V)$, $A$ [V] = Amplitude, $Delta V$ [V] = Rauschspannung
- *Shannon-Hartley (Kanalkapazität):* $C ["bit/s"] = B ["Hz"] dot "ld"(1 + S/N)$, $S/N = 10^("SNR"/10)$, $"SNR"$ = Signal-Rausch-Verhältnis in dB
- Symbolrate #sym.eq.not Bitrate; $R ["bit/s"] = f_s ["Baud"] dot "ld"(M)$

#colbreak()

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
- *Übertragungszeit:* $t_"trans" ["s"] = (L ["bit"]) / (R ["bit/s"])$, $L$ = Datenmenge, $R$ = Bitrate

  Beispiel: 1 MByte bei 100 Mbit/s: $t = (8 dot 10^6) / (100 dot 10^6) = 0.08 "s"$; bei 1 Gbit/s: $0.008 "s"$

- *Framerate:* $f_F ["frames/s"] = ("Brutto" ["bit/s"]) / N ["bit"]$, $N$ = Frame-Länge in Bit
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
  [Length/Type], [EtherType (≥0x0600)], [Length (≤1500)],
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

== Spanning Tree (STP / RSTP)
- Verhindert Schleifen in redundant vermaschten Netzen
- Bridge Identifier: Priorität (2 Byte) + MAC-Adresse (6 Byte)
- Root-Bridge = Bridge mit kleinstem Bridge Identifier
- Pfadkosten: abhängig von Link-Geschwindigkeit (z.B. 100 Mbit/s = 19, 1 Gbit/s = 4)
- Port Typen:
  - Root Port: kürzester Pfad zur Root-Bridge
  - Designated Port: kürzester Pfad zu Segment (kann Root Port sein)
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
  [10BASE5], [Koax 50Ω], [500 m], [Manchester],
  [10BASE2], [Koax 50Ω], [185 m], [Manchester],
  [10BASE-T], [2 Paar UTP Cat.3], [100 m], [Manchester],
  [100BASE-TX], [2 Paar UTP Cat.5], [100 m], [MLT-3],
  [100BASE-FX], [2 MMF], [2000 m (VD)], [NRZI],
  [1000BASE-T], [4 Paar UTP Cat.5], [100 m], [PAM-5],
)
- *MTU:* 1500 Byte für alle Ethernet-Varianten (IEEE 802.3, Data-Link-Schicht, unabhängig von Geschwindigkeit/Medium)
- *Jumbo Frames:* optionale Erweiterung auf bis zu 9000 Byte; muss auf allen Geräten im Pfad aktiviert sein (nicht standardisiert)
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
  [TTL], [8], [Dekrementiert pro Router; bei 0 → verwerfen + ICMP Time Exceeded],
  [Protocol], [8], [1 = ICMP, 6 = TCP, 17 = UDP],
  [Header Checksum], [16], [Prüfsumme des Headers (nicht der Daten)],
  [Source IP], [32], [Quelladresse],
  [Destination IP], [32], [Zieladresse],
  [Options], [var.], [optional, wenn IHL > 5],
)

== IP Fragmentierung
- Fragmentierung: wenn Paket grösser als MTU des nächsten Links
- Fragmentierung durch Sender oder Router möglich
- Fragment-Header: Identifikation (16 Bit), Flags (3 Bit), Fragment Offset (13 Bit)
- Reassembly: am Ziel, anhand Identifikation + Fragment Offset
- Path MTU Discovery: Sender sendet mit DF=1; bei Fragmentierungsbedarf #sym.arrow.r ICMP Fragmentation Needed + MTU des Links #sym.arrow.r Sender passt Paketgrösse an

== ARP (Address Resolution Protocol)
- Auflösung IP-Adresse #sym.arrow.r MAC-Adresse im selben Subnetz
- ARP-Request: Broadcast (FF:FF:FF:FF:FF:FF), "Who has IP x.x.x.x? Tell y.y.y.y"
- ARP-Reply: Unicast, "IP x.x.x.x is at MAC aa:bb:cc:dd:ee:ff"
- ARP-Cache: temporär gespeichert, wird automatisch gelöscht
- Gratuitous ARP-Request: erkennt IP-Adresskonflikte (eigene IP anfragen)
- RARP: umgekehrt (MAC #sym.arrow.r IP), heute durch DHCP ersetzt
- Ablauf:
  + Host A will Host B erreichen: prüft ARP-Cache
  + Kein Eintrag #sym.arrow.r ARP-Request (Broadcast bzw. Ethernet-Adresse FF:FF:FF:FF:FF:FF)
  + Host B antwortet mit ARP-Reply (Unicast)
  + Host A speichert MAC-Adresse von B im Cache


== ICMP (Internet Control Message Protocol)
- Fehlermeldungen und Informationen über IP
- Im IP-Datagramm gekapselt (Protocol = 1)
- Wichtige Typen:
  - Typ 0/8: Echo Reply / Echo Request (ping)
  - Typ 3: Destination Unreachable (Code 0 = net, 1 = host, 3 = port, 4 = frag. needed)
  - Typ 11: Time Exceeded (TTL=0 oder Reassembly-Timeout)
  - Typ 5: Redirect
- traceroute: UDP-Pakete mit steigendem TTL #sym.arrow.r Time Exceeded von jedem Router

== Static vs. Dynamic Routing
- Static: manuell konfiguriert, einfach, aber unflexibel bei Topologieänderungen
- Dynamic: Routing-Protokolle (RIP, OSPF, BGP) passen Routen automatisch an
- RIP: Distanzvektor, max. 15 Hops, alle 30s Updates, langsam konvergierend
- OSPF: Link-State, hierarchisch, schneller konvergierend, unterstützt VLSM
- BGP: Path-Vector, für Internet-Routing, Policy-basiert, langsam konvergierend

== Subnetz-Rechnung
- Präfixlänge: direkt als /n angegeben oder aus Subnetzmaske: Anzahl 1-Bits zählen (z.B. 255.255.255.192 = 26 Einsen #sym.arrow.r /26)
#table(
  columns: (auto, auto, auto, auto),
  inset: 3pt,
  stroke: 0.5pt,
  [*Maske (letztes Oktet)*], [*Präfix*], [*h*], [*Hosts*],
  [.0 (00000000)], [/24], [8], [254],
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
- *Anzahl Subnetze:* $2^s$
- *Hosts/Subnetz:* $2^h - 2$ (−2 für Netz + Broadcast)
- *Subnetzadresse:* IP AND Maske
- *Broadcast:* Subnetzadr. OR NOT Maske
- *Beispiel* 192.168.10.0/26:
  + Klasse C #sym.arrow.r n = 24; s = 26 − 24 = 2; h = 32 − 26 = 6
  + Subnetze: $2^2 = 4$; Hosts/Subnetz: $2^6 - 2 = 62$
  + Schrittweite: $2^h = 64$ #sym.arrow.r Subnetze: .0, .64, .128, .192
  + Subnetz von .70: .64 (AND /26); Broadcast: .127

#colbreak()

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
- Adaptive RTT-Schätzung: $"SRTT"_n ["s"] = (1-alpha) "SRTT"_(n-1) + alpha dot "RTT"_n$, $alpha = 0.125$
- Streuung: $"RTTVAR"_n ["s"] = (1-beta) "RTTVAR"_(n-1) + beta |"SRTT"_n - "RTT"_n|$, $beta = 0.25$
- $"RTO" ["s"] = "SRTT" + 4 dot "RTTVAR"$

=== Sliding Window / Fluss-Steuerung
- Fenster = Anzahl Bytes, die ohne ACK gesendet werden dürfen
- Window Advertisement: Empfänger teilt verfügbaren Buffer mit
- Zero Window: Sender muss warten, bis Empfänger positive Window-Grösse signalisiert
- Effizienz: $R = (W ["Frames"] dot T_"frame" ["s"]) / (2 T_"prop" ["s"] + T_"frame" ["s"] + T_"ack" ["s"])$, $R$ dimensionslos (0–1)
- Übertragungsrate: $"Throughput" ["bit/s"] = R dot "Bitrate" ["bit/s"] = (W dot L) / (2 T_"prop" + T_"frame" + T_"ack")$, $L$ = Segmentgrösse [bit]
- Sliding Window: deutlich höhere Auslastung bei grosser Propagation Delay

=== Stop-and-Wait
- Sender sendet ein Segment, wartet auf ACK
- Einfach, aber ineffizient bei hoher RTT oder hoher Bandbreite (Bandbreiten-Delay-Produkt > 1 Segment)
- Effizienz: $R = "Segmentgröße" / ("Segmentgröße" + 2 dot t_"prop" dot "Bitrate")$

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

== Port-Nummern
- 0–1023: Well Known Ports (z.B. HTTP=80, HTTPS=443, SMTP=25, DNS=53, FTP=21, SSH=22)
- 1024–49151: User Ports
- 49152–65535: Dynamic Ports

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

#colbreak()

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
- Zustandslos: jede Anfrage unabhängig; nicht-persistent (HTTP/1.0: neue TCP-Verbindung pro Anfrage) oder persistent (HTTP/1.1)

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
