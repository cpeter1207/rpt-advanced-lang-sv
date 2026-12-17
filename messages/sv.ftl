no-links =
    .text = Inga länkar
    .tts = Inga länkar
    .morse = INGA LANKAR

incoming-text =
    .text = { $source } säger: { $body }
    .tts = { $kind ->
        [node] Nod { $source } säger: { $body }
       *[callsign] { $source } säger: { $body }
        }
    .morse = { $source } SAGER { $body }

peer-connected-local =
    .text = { $peer } ansluten
    .tts = { $peer } ansluten
    .morse = { $peer } ANSLUTEN

peer-disconnected-local =
    .text = { $peer } frånkopplad
    .tts = { $peer } frånkopplad
    .morse = { $peer } FRANKOPPLAD

link-status =
    .text = { $count ->
        [1] Länk till { $peer }, { $mode ->
            [transceive] sändning och mottagning
            [monitor] endast lyssning
           *[local] lokal
        }
       *[other] { $count } länkar. { $peer }, { $mode ->
            [transceive] sändning och mottagning
            [monitor] endast lyssning
           *[local] lokal
        }
    }
    .tts = { $count ->
        [1] Länk till { $peer }, { $mode ->
            [transceive] sändning och mottagning
            [monitor] endast lyssning
           *[local] lokal
        }
       *[other] { $count } länkar. { $peer }, { $mode ->
            [transceive] sändning och mottagning
            [monitor] endast lyssning
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] LANK { $peer } { $mode ->
            [transceive] SAND MOTTAG
            [monitor] LYSSNA
           *[local] LOKAL
        }
       *[other] { $count } LANKAR { $peer } { $mode ->
            [transceive] SAND MOTTAG
            [monitor] LYSSNA
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = Ingen sändning
    .tts = Ingen station har sänt än
    .morse = INGEN SANDNING

last-keyed =
    .text = Senaste sändning: { $peer }
    .tts = Nod { $peer } sände senast
    .morse = SENASTE TX { $peer }

peer-connected-third-party =
    .text = { $first } ansluten till { $second }
    .tts = { $first } ansluten till { $second }
    .morse = { $first } ANSLUTEN TILL { $second }

peer-disconnected-third-party =
    .text = { $first } frånkopplad från { $second }
    .tts = { $first } frånkopplad från { $second }
    .morse = { $first } FRANKOPPLAD FRAN { $second }

day-of-week =
    .text = { $day ->
        [sunday] Söndag
        [monday] Måndag
        [tuesday] Tisdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lördag
    }
    .tts = { $day ->
        [sunday] Söndag
        [monday] Måndag
        [tuesday] Tisdag
        [wednesday] Onsdag
        [thursday] Torsdag
        [friday] Fredag
        *[saturday] Lördag
    }
    .morse = { $day ->
        [sunday] SONDAG
        [monday] MANDAG
        [tuesday] TISDAG
        [wednesday] ONSDAG
        [thursday] TORSDAG
        [friday] FREDAG
        *[saturday] LORDAG
    }

greeting-morning =
    .text = God morgon
    .tts = God morgon
    .morse = GOD MORGON

greeting-afternoon =
    .text = God eftermiddag
    .tts = God eftermiddag
    .morse = GOD EFTERMIDDAG

greeting-evening =
    .text = God kväll
    .tts = God kväll
    .morse = GOD KVALL

time-announcement =
    .text = { $greeting_text }. Klockan är { $time }.
    .tts = { $greeting_tts }. Klockan är { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] prick
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }och{ $join }{ $second_number ->
                [1] en sekund
               *[other] { $second }{ $join }sekunder
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] { $hour ->
            [tolv] på natten
            [ett] på natten
            [tre] på natten
            [fyra] på natten
            [fem] på morgonen
            [sex] på morgonen
            [sju] på morgonen
            [nio] på morgonen
            [tio] på förmiddagen
            [elva] på förmiddagen
           *[other] före klockan tolv på dagen
        }
       *[pm] { $hour ->
            [tolv] på dagen
            [ett] på eftermiddagen
            [tre] på eftermiddagen
            [fyra] på eftermiddagen
            [fem] på eftermiddagen
            [sex] på kvällen
            [sju] på kvällen
            [nio] på kvällen
            [tio] på kvällen
            [elva] på kvällen
           *[other] efter klockan tolv på dagen
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] prick
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }och{ $join }{ $second_number ->
                [1] en sekund
               *[other] { $second }{ $join }sekunder
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = noll{ $join }{ $number ->
        [0] noll
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] noll
        [1] ett
        [2] två
        [3] tre
        [4] fyra
        [5] fem
        [6] sex
        [7] sju
        [8] åtta
        [9] nio
        [10] tio
        [11] elva
        [12] tolv
        [13] tretton
        [14] fjorton
        [15] femton
        [16] sexton
        [17] sjutton
        [18] arton
        [19] nitton
        [20] tjugo
        [21] tjugoett
        [22] tjugotvå
        [23] tjugotre
        [24] tjugofyra
        [25] tjugofem
        [26] tjugosex
        [27] tjugosju
        [28] tjugoåtta
        [29] tjugonio
        [30] trettio
        [31] trettioett
        [32] trettiotvå
        [33] trettiotre
        [34] trettiofyra
        [35] trettiofem
        [36] trettiosex
        [37] trettiosju
        [38] trettioåtta
        [39] trettionio
        [40] fyrtio
        [41] fyrtioett
        [42] fyrtiotvå
        [43] fyrtiotre
        [44] fyrtiofyra
        [45] fyrtiofem
        [46] fyrtiosex
        [47] fyrtiosju
        [48] fyrtioåtta
        [49] fyrtionio
        [50] femtio
        [51] femtioett
        [52] femtiotvå
        [53] femtiotre
        [54] femtiofyra
        [55] femtiofem
        [56] femtiosex
        [57] femtiosju
        [58] femtioåtta
        [59] femtionio
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Nod,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Klockan är { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatur: { $temperature }
    .tts = Temperaturen är { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } otillgänglig
    .tts = { $label } är otillgänglig.
    .morse = { $label } EJ TILLG

site-query-unavailable =
    .text = Begärt mätvärde saknas
    .tts = Det begärda mätvärdet saknas.
    .morse = MATVARDE SAKNAS

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktiv
    .tts = { $label } är aktiv.
    .morse = { $label } AKTIV

site-input-inactive =
    .text = { $label } inaktiv
    .tts = { $label } är inaktiv.
    .morse = { $label } INAKTIV

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = grader Celsius
    .tts = grader Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = varv/min
    .tts = varv per minut
    .morse = varv/min

site-unit-percent =
    .text = procent
    .tts = procent
    .morse = PROCENT

loop-rejected =
    .text = Länk till nod { $node } nekad: skulle skapa en slinga
    .tts = Anslutning till { $node } nekad för att undvika en länkslinga.
    .morse = LANK TILL { $node } NEKAD SLINGA

remote-command-unsupported =
    .text = Nod { $node } stöder inte fjärrkommandon
    .tts = { $node } stöder inte fjärrkommandon.
    .morse = Nod { $node } stoder inte fjarrkommandon

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nod { $node } { $callsign }
       *[node] nod { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nod { $node } { $callsign }
       *[node] nod { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NOD { $node } { $callsign }
       *[node] NOD { $node }
    }

priority-group-selected =
    .text = { $group }: nod { $peer } ansluten
    .tts = { $group }. { $peer } ansluten.
    .morse = { $group } NOD { $peer } ANSLUTEN

priority-group-unavailable =
    .text = { $group } är otillgänglig
    .tts = { $group } är otillgänglig.
    .morse = { $group } EJ TILLG

scheduled-link-change =
    .text = { $direction ->
        [connect] Ansluter till { $target } om { $time_remaining }
       *[disconnect] Kopplar från { $target } om { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LANK TILL { $target } OM { $time_remaining }
       *[disconnect] FRAN { $target } OM { $time_remaining }
        }

repeater-timed-out =
    .text = Repeaterns sändtidsgräns nåddes efter { $duration }.
    .tts = Repeaterns sändtidsgräns nåddes efter { $duration }.
    .morse = SANDTID UTE EFTER { $duration }

repeater-timeout-cleared =
    .text = Repeaterns sändtidsgräns är återställd.
    .tts = Repeaterns sändtidsgräns är återställd.
    .morse = SANDTID ATERSTALLD

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } månad
           *[other] { $count } månader
            }
        [week] { $count ->
            [one] { $count } vecka
           *[other] { $count } veckor
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dagar
            }
        [hour] { $count ->
            [one] { $count } timme
           *[other] { $count } timmar
            }
        [minute] { $count ->
            [one] { $count } minut
           *[other] { $count } minuter
            }
       *[second] { $count ->
            [one] { $count } sekund
           *[other] { $count } sekunder
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } och { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .tts = Toppnivå { $peak_dbfs } dBFS. Effektivnivå { $rms_dbfs } dBFS.
    .morse = TOPP { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = inga siffror
    .tts = inga siffror
    .morse = INGA SIFFROR
pad-test-overflow =
    .text = för många siffror
    .tts = för många siffror
    .morse = FOR MANGA SIFFROR
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] stjärna
        [pound] fyrkant
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STJARNA
        [pound] FYRKANT
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Fjärrkommandot utfördes.
    .morse = FJARR OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Fjärradion är upptagen. Försök igen.
        [stopped] Fjärradion är inte tillgänglig.
        [stale_source] Fjärrkommandot avbröts.
       *[rejected] Fjärrkommandot misslyckades. Fel { $code }.
        }
    .morse = FJARR { $reason ->
        [busy] UPPTAGEN
        [stopped] STOPP
        [stale_source] AVBR
       *[rejected] FEL { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] decibel
        [5] ord per minut
        [6] förhållande
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] KVOT
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Mottagningsfrekvens
        [2] Sändningsfrekvens
        [3] Trafikslag
        [4] Passbandets bredd
        [5] Mottagarens V F O
        [6] Sändarens V F O
        [7] Split
        [8] Repeaterskift
        [9] Fininställning av mottagning
        [10] Fininställning av sändning
        [11] Sändareffekt
        [12] C T C S S vid sändning
        [13] C T C S S vid mottagning
        [14] D C S vid sändning
        [15] D C S vid mottagning
        [16] C T C S S-kodning
        [17] C T C S S-avkodning
        [20] Sändarknapp
        [21] Bärvågsdetektering
        [100] Ljudförstärkning
        [101] Radiofrekvensförstärkning
        [102] Mikrofonförstärkning
        [103] Brusspärr
        [104] Kompression
        [105] Automatisk förstärkningsreglering
        [106] Mellanfrekvensförskjutning
        [107] Förförstärkare
        [108] Dämpare
        [109] Brusreducering
        [110] Spärrfilter
        [111] Nycklingshastighet
        [200] Antenn
        [300] Störpulsspärr
        [301] Brusreducering aktiv
        [302] Automatiskt spärrfilter
        [303] Manuellt spärrfilter
        [304] Kompressor aktiv
        [305] Antennanpassare aktiv
        [306] Medhörning
        [307] Fininställning av mottagning aktiv
        [308] Fininställning av sändning aktiv
        [400] Kodningskälla
        [401] Signalkälla för avkodning
        [402] Programmeringskälla för avkodning
        [403] Inverterad D C S vid sändning
        [404] Inverterad D C S vid mottagning
       *[other] Inställning { $selector }
        }
    .morse = INST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Begärda inställningar.
        [applied] Tillämpade inställningar.
        [observed] Avlästa inställningar.
       *[memory] Minnesinställningar.
        } { $available ->
        [0] Inte tillgängligt.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] BEG
        [applied] TILL
        [observed] AVL
       *[memory] MIN
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Mottagningsfrekvens i hertz
        [tx_hz] Sändningsfrekvens i hertz
        [mode] Trafikslag
        [bandwidth_hz] Passband i hertz
        [rx_vfo] Mottagarens V F O
        [tx_vfo] Sändarens V F O
        [split] Split aktiv
        [offset_hz] Skift i hertz
        [rit_hz] Fininställning mottagning i hertz
        [rit_enabled] Fininställning av mottagning aktiv
        [xit_hz] Fininställning sändning i hertz
        [xit_enabled] Fininställning av sändning aktiv
        [power_mw] Effekt i milliwatt
        [channel] Kanal
        [encode_source] Kodarkälla
        [encode_control_source] Kodningsstyrkälla
        [encode_enabled] Kodare aktiv
        [encode_ctcss_tenths_hz] C T C S S-kodningsfrekvens i hertz
        [encode_dcs_bits] D C S-kod för kodning
        [encode_inverted] Kodning inverterad
        [decode_source] Avkodarkälla
        [decode_control_source] Avkodningsstyrkälla
        [decode_enabled] Avkodare aktiv
        [decode_ctcss_tenths_hz] C T C S S-avkodningsfrekvens i hertz
        [decode_dcs_bits] D C S-kod för avkodning
        [decode_inverted] Avkodning inverterad
        [tx_inhibited] Sändning spärrad
        [receive_permitted] Mottagning tillåten
        [serviced_ptt] Verkställt sändarknappläge
        [running] Sökning pågår
        [paused] Sökning pausad
        [list] Söklista
        [activity_hold] Sökstopp vid aktivitet
        [direction] Sökriktning
        [priority] Prioritetsminne
        [failed_memory] Misslyckat minne
        [last_error] Senaste sökfel
        [deadline_ms] Tid till nästa steg i millisekunder
        [skipped] Överhoppade poster
        [dwell_ms] Uppehållstid i millisekunder
        [resume_delay_ms] Återstartsfördröjning i millisekunder
       *[memory] Aktuellt minne
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MIN
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Övre sidband
            [4] Nedre sidband
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] Styrenhetens D S P
            [2] Extern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] Styrenhetens D S P
            [2] Extern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] inte tillgängligt
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Minne
       *[scans] Söklista
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MIN
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, kod { $selector }. Läs { $read }, skriv { $write }. { $minimum } till { $maximum } { remote-unit.tts }, { $places } decimaler.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kod { $selector }, val { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Inga fler { $catalog ->
        [capabilities] inställningar
        [memories] minnen
       *[scans] söklistor
        }.
    .morse = SLUT { $catalog ->
        [capabilities] SET
        [memories] MIN
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Kommandosekvensen stoppades
    .tts = Kommandosekvensen stoppades
    .morse = MAKRO STOPPAT

phone-authentication =
    .text = { $state ->
        [login] Ange brevlådans nummer följt av fyrkant
        [password] Ange lösenordet följt av fyrkant
        [authenticated] Inloggad i brevlådan
        [unavailable] Begärd åtgärd är inte tillgänglig
        [failed] Kommandot misslyckades
       *[retry] Inloggningen misslyckades. Ange brevlådans nummer följt av fyrkant.
        }
    .tts = { $state ->
        [login] Ange din brevlådas nummer följt av fyrkant
        [password] Ange din kod och tryck fyrkant
        [authenticated] Inloggad i brevlådan
        [unavailable] Begärd åtgärd är inte tillgänglig
        [failed] Kommandot misslyckades
       *[retry] Inloggningen misslyckades. Ange brevlådans nummer följt av fyrkant.
        }
    .morse = { $state ->
        [login] BREVLADA FYRKANT
        [password] LOSENORD FYRKANT
        [authenticated] INLOGGAD
        [unavailable] ATGARD EJ TILLG
        [failed] KOMMANDOFEL
       *[retry] INLOGGNINGSFEL BREVLADA FYRKANT
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Begärd åtgärd är inte tillgänglig
        [muted] Ljudet avstängt
        [unmuted] Ljudet påslaget
        [failed] Kommandot misslyckades
       *[completed] Kommandot utfördes
        }
    .morse = { $result ->
        [unavailable] ATGARD EJ TILLG
        [muted] LJUD AV
        [unmuted] LJUD PA
        [failed] KOMMANDOFEL
       *[completed] KOMMANDO OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Linjen är upptagen.
        [unanswered] Samtalet besvarades inte.
        [declined] Samtalet avvisades.
       *[failed] Samtalet kunde inte kopplas fram.
        }
    .morse = SAMTALSFEL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Ange brevlådans nummer följt av { $terminator }.
        [pin] Ange koden följd av { $terminator }. { voice-menu-back.tts }
        [retry] Inloggningen misslyckades. Ange brevlådans nummer och { $terminator }.
        [menu] { $voice ->
                [shown] Meddelanden: 1. Lämna meddelande: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon till radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Meddelanden för utsändning: 4.
               *[hidden] { "" }
            } Avsluta med { $terminator }.
        [folders] Inkorg: 1. Sparat: 2. { voice-menu-back.tts }
        [inbox] Spela upp: 1. Hoppa över: 2. Spara: 3. Radera: 4. { voice-menu-back.tts }
        [empty] Inga fler meddelanden. { voice-menu-back.tts }
        [destination] Ange mottagarens brevlådenummer och { $terminator }. { voice-menu-back.tts }
        [record-rf] Håll sändarknappen intryckt för att spela in. Släpp för att avsluta. { voice-menu-back.tts }
        [record-phone] Tala efter tonen. Tryck { $terminator } för att avsluta. { voice-menu-back.tts }
        [review] Inspelning klar. 1 spela upp, 2 spela in igen, 3 { $review_action ->
                [send] skicka
               *[save] spara
            }. { voice-menu-back.tts }
        [saved] Sparat.
        [full] Det finns inte plats för fler meddelanden.
        [interval] Intervall i minuter, följt av { $terminator }. { voice-menu-back.tts }
        [announcement] Nytt utsändningsmeddelande: 0. Befintliga: 1. { voice-menu-back.tts }
       *[unavailable] Begärd åtgärd är inte tillgänglig.
        }
    .morse = { $state ->
        [mailbox] Ange brevladans nummer foljt av { $terminator }.
        [pin] Ange koden foljd av { $terminator }. { voice-menu-back.morse }
        [retry] Inloggningen misslyckades. Ange brevladans nummer och { $terminator }.
        [menu] { $voice ->
                [shown] Meddelanden: 1. Lamna meddelande: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon till radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Meddelanden for utsandning: 4.
               *[hidden] { "" }
            } Avsluta med { $terminator }.
        [folders] Inkorg: 1. Sparat: 2. { voice-menu-back.morse }
        [inbox] Spela upp: 1. Hoppa over: 2. Spara: 3. Radera: 4. { voice-menu-back.morse }
        [empty] Inga fler meddelanden. { voice-menu-back.morse }
        [destination] Ange mottagarens brevladenummer och { $terminator }. { voice-menu-back.morse }
        [record-rf] HALL IN PTT FOR INSPELNING. SLAPP FOR ATT AVSLUTA. { voice-menu-back.morse }
        [record-phone] TALA EFTER TONEN. AVSLUTA MED { $terminator }. { voice-menu-back.morse }
        [review] Inspelning klar. 1 spela upp, 2 spela in igen, 3 { $review_action ->
                [send] skicka
               *[save] spara
            }. { voice-menu-back.morse }
        [saved] Sparat.
        [full] Meddelandelagret ar fullt.
        [interval] Intervall i minuter, foljt av { $terminator }. { voice-menu-back.morse }
        [announcement] Nytt utsandningsmeddelande: 0. Befintliga: 1. { voice-menu-back.morse }
       *[unavailable] Begard aatgard ar inte tillganglig.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Tillbaka: ange { $back } noll följt av { $terminator }.
    .morse = Tillbaka: ange { $back } noll foljt av { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } har ett nytt meddelande.
       *[other] { $callsign } har { $count } nya meddelanden.
        }
    .morse = { $count ->
        [one] { $callsign } har ett nytt meddelande.
       *[other] { $callsign } har { $count } nya meddelanden.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Nästa: 1. Intervall: 2. Ersätt inspelningen: 3. { voice-menu-back.tts }
    .morse = { $name }. NASTA 1 INTERVALL 2 ERSATT INSPELNINGEN 3. { voice-menu-back.morse }
