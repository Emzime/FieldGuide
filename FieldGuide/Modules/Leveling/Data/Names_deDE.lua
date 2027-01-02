-- Names of quests, creatures and objects (deDE), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
if GetLocale() ~= "deDE" then return end
local ns = select(2, ...).Leveling.module
ns.NAMES.q_loc = [[
2	Klaue von Scharfkralle
5	Jitters' knurrender Magen
6	Kopfgeld auf Garrick Padfoot
7	Säuberung im Koboldlager
8	Ein Schurkenhandel
9	Tod auf den Feldern
10	Die Erlösung von Scrimshank
11	Kopfgeld auf die Flusspfotengnolle
12	Die Volksmiliz
13	Die Volksmiliz
14	Die Volksmiliz
15	Überprüfung der Echokammmine
18	Bruderschaft der Diebe
20	Bedrohung durch die Blackrock
21	Scharmützel in der Echokammmine
22	Pastete aus Geiferzahnleber
23	Ursangus' Tatze
24	Schattumbras Kopf
25	Stillstand am Steinkrallenpfad
26	Eine wertvolle Lektion
27	Eine wertvolle Lektion
28	Prüfung des Sees
29	Prüfung des Sees
30	Prüfung des Seelöwen
31	Wassergestalt
32	Aufstieg der Silithid
33	Wölfe an der Grenze
34	Ein ungebetener Gast
35	Weitere Sorgen
36	Westfall-Eintopf
37	Suche nach den vermissten Wachen
38	Westfall-Eintopf
39	Zustellung von Thomas' Bericht
40	Gefahr aus dem Wasser
45	Rolfs Schicksal
46	Kopfgeld auf die Murlocs
47	Tauschhandel mit Goldstaub
48	Goldbrauner Samt
49	Goldbrauner Samt
52	Grenzschutz
53	Goldbrauner Samt
54	Meldung in Goldhain
55	Morbent Teufel
56	Die Nachtwache
57	Die Nachtwache
58	Die Nachtwache
59	Rüstung aus Tuch und aus Leder
60	Koboldkerzen
61	Lieferung nach Stormwind
62	Die Tiefenschachtmine
63	Ruf des Wassers
64	Das vergessene Erbstück
65	Die Bruderschaft der Defias
66	Die Legende von Stalvan
67	Die Legende von Stalvan
68	Die Legende von Stalvan
69	Die Legende von Stalvan
70	Die Legende von Stalvan
71	Meldung an Thomas
72	Die Legende von Stalvan
74	Die Legende von Stalvan
75	Die Legende von Stalvan
76	Die Jaspismine
77	Eine schwierige Situation
78	Die Legende von Stalvan
79	Die Legende von Stalvan
80	Die Legende von Stalvan
81	Wellenlieferung
82	Erkundung des Giftigen Unterschlupfes
83	Rote Leinenwaren
84	Zurück zu Billy
85	Die verlorene Halskette
86	Pastete für Billy
87	Goldzahn
88	Prinzessin muss sterben!
89	Die Immerruhbrücke
90	Gewürzter Wolfskebab
91	Das Gesetz des Solomon
92	Rotkammgulasch
93	Schwärzliche Krebsküchlein
94	Ein wachsames Auge
95	Svens Rache
96	Ruf des Wassers
97	Die Legende von Stalvan
98	Die Legende von Stalvan
99	Arugals Torheit
100	Ruf des Wassers
101	Das Totem des Gegenschlages
102	Auf Patrouille durch Westfall
103	Bewahrer der Flamme
104	Bedrohung an der Küste
105	Weh dir, Andorhal
106	Junge Liebende
107	Nachricht an William
109	Meldung bei Gryan Stoutmantle
110	Insektenteil-Analyse
111	Gespräch mit Oma
112	Die Suche nach dem Tang
113	Insektenteil-Analyse
114	Die Flucht
115	Schattenmagie
116	Trockene Zeiten
118	Der Preis für Hufeisen
119	Zurück zu Verner
120	Botschaft nach Stormwind
121	Botschaft nach Stormwind
122	Bauchschuppen
123	Der Sammler
124	Das Bellen der Gnolle
125	Die verlorenen Werkzeuge
126	Geheul in den Hügeln
127	Fischhandel
128	Kopfgeld auf die Blackrocks
129	Ein geschenktes Mittagessen
130	Besuch im Kräuterladen
131	Narzissen für eine Dame
132	Die Bruderschaft der Defias
133	Ein Ghulbildnis
134	Ogerdiebe
135	Die Bruderschaft der Defias
136	Käpt'n Sanders Versteckter Schatz
138	Käpt'n Sanders versteckter Schatz
139	Käpt'n Sanders Versteckter Schatz
140	Käpt'n Sanders Versteckter Schatz
141	Die Bruderschaft der Defias
142	Die Bruderschaft der Defias
143	Botschaft nach Westfall
144	Botschaft nach Westfall
145	Botschaft nach Dunkelhain
146	Botschaft nach Dunkelhain
147	Menschenjagd
148	Lieferung aus Dunkelhain
149	Geisterhaarfaden
150	Murlocwilderer
151	Die arme Graumähne
152	Ärger an der Küste
153	Rote Lederkopftücher
154	Rückkehr mit dem Kamm
155	Die Bruderschaft der Defias
156	Das Sammeln von Faulblüten
157	Abliefern des Fadens
158	Zombiesaft
159	Saftlieferung
160	Ein Brief für den Bürgermeister
161	Eine dunkle Bedrohung
162	Aufstieg der Silithid
163	Rabenflucht
164	Lieferung an Sven
165	Der Einsiedler
167	Oh Bruder...
168	Die Suche nach Andenken
169	GESUCHT: Gath'Ilzogg
170	Eine neue Bedrohung
173	Worgs in den Wäldern
174	Der Blick zu den Sternen
175	Der Blick zu den Sternen
176	GESUCHT: "Hogger"
177	Der Blick zu den Sternen
178	Wiederbeschaffung für Theocritus
179	Zwergenausstatter
180	GESUCHT: Lieutenant Fangor
181	Der Blick zu den Sternen
182	Die Trollhöhle
183	Der Eberjäger
184	Furlbrows Urkunde
185	Beherrschen der Tigerjagd
186	Beherrschen der Tigerjagd
187	Beherrschen der Tigerjagd
188	Beherrschen der Tigerjagd
189	Ohren der Bloodscalp
190	Beherrschen der Pantherjagd
191	Beherrschen der Pantherjagd
192	Beherrschen der Pantherjagd
193	Beherrschen der Pantherjagd
194	Beherrschen der Raptorenjagd
195	Beherrschen der Raptorenjagd
196	Beherrschen der Raptorenjagd
197	Beherrschen der Raptorenjagd
198	Vorräte für den Gefreiten Thorsen
199	Eine dunkle Bedrohung
200	Buchmacher Herod
201	Untersuchung des Lagers
203	Die zweite Rebellion
204	Schlechte Medizin
205	Troll-Hexerei
207	Das Geheimnis um Kurzen
208	Großwildjagd
209	Hauer der Skullsplitter
210	Kochen mit Krazek
211	Weh dir, Andorhal
212	Eine kalte Mahlzeit
213	Feindliche Übernahme
215	Geheimnisse im Dschungel
216	Hart auf hart
217	Verteidigung der Länder des Königs
218	Das gestohlene Tagebuch
219	Vermisst
220	Ruf des Wassers
221	Worgs in den Wäldern
222	Worgs in den Wäldern
223	Worgs in den Wäldern
224	Verteidigung der Länder des Königs
225	Das verwitterte Grab
226	Wölfe auf den Fersen
229	Die überlebende Tochter
230	Svens Lager
231	Die Liebe einer Tochter
232	Kurierdienst für Apothekerin Zinge
233	Postbeförderung im Coldridgetal
234	Postbeförderung im Coldridgetal
235	Die Jagd in Ashenvale
237	Verteidigung der Länder des Königs
238	Kurierdienst für Apothekerin Zinge
239	Hilfe für die Weststromgarnison
240	Rückkehr zu Jitters
243	Auf ins Feld
244	Eindringende Gnolle
245	Gefahr auf acht Beinen
246	Einschätzung der Gefahr
247	Die Jagd ist abgeschlossen
248	Weitere Beobachtungen
250	Eine dunkle Bedrohung
251	Übersetzung von Calvinius' Notiz
252	Übersetzung für Ello
253	Braut des Einbalsamierers
255	Söldner
256	GESUCHT: Chok'sul
257	Das Prahlen eines Jägers
258	Die Herausforderung eines Jägers
261	Auf dem Scharlachroten Pfad
262	Die Schattengestalt
263	Verteidigung der Länder des Königs
264	Bis dass der Tod uns scheidet
265	Die Schattensuche geht weiter
266	Nachforschungen im Gasthaus
267	Die Bedrohung durch die Troggs
268	Rückkehr zu Sven
269	Auf der Suche nach Weisheit
270	Die verlorene Flotte
271	Vyrins Rache
272	Prüfung des Seelöwen
273	Nachschub für die Ausgrabungsstätte
274	Eine dunkle Bedrohung
275	Schwärendes Land
276	Stapfende Pfoten
277	Feuer-Tabu
278	Eine dunkle Bedrohung
279	Klauen aus der Tiefe
280	Eine dunkle Bedrohung
281	Waren-Wiederbeschaffung
282	Senirs Beobachtungen
283	Eine dunkle Bedrohung
284	Die Suche geht weiter
285	Suche in weiteren Hütten
286	Rückgabe der Statuette
287	Höhle der Frostmane
288	Die Dritte Flotte
289	Die verfluchte Crew
290	Brechen des Fluchs
291	Die Berichte
292	Das Auge von Paleth
293	Die Reinigung des Auges
294	Ormers Rache
295	Ormers Rache
296	Ormers Rache
297	Götzen sammeln
298	Bericht über den Fortschritt der Ausgrabungen
299	Enthüllung der Vergangenheit
301	Meldung in Ironforge
302	Pulver für Ironband
303	Der Dunkeleisenkrieg
304	Eine grausige Aufgabe
305	Auf der Suche nach dem Ausgrabungstrupp
306	Auf der Suche nach dem Ausgrabungstrupp
307	Schmutzige Pfoten
309	Beschützen der Fracht
310	Bittere Rivalen
311	Rückkehr zu Marleth
312	Tundra MacGranns gestohlene Vorräte
313	Der altgediente Bau
314	Die Herde beschützen
315	Das Perfekte Starkbier
317	Vorräte für Jetsteam
318	Immerschimmer
319	Ein Gefallen für etwas Immerschimmer
320	Rückkehr zu Bellowfiz
321	Lichtgeschmiedetes Eisen
322	Gesegnete Waffe
323	Bewährungsprobe
324	Die verlorenen Blöcke
325	Bewaffnet und bereit
328	Der versteckte Schlüssel
329	Der entlarvte Spion
330	Patrouillen-Pläne
331	Meldung bei Doren
332	Weinladen-Werbung
333	Harlan braucht Nachschub
334	Eine Lieferung für Thurman
335	Ein nobles Bräu
336	Ein nobles Bräu
337	Ein altes Geschichtsbuch
338	Die Grünen Hügel des Schlingendorntals
339	Kapitel I
340	Kapitel II
341	Kapitel III
342	Kapitel IV
343	Reden über Kraft
344	Bruder Paxton
345	Tinten-Zutaten
346	Rückkehr zu Kristoff
347	Rethbanerz
348	Schlingendornfieber
350	Auf einen alten Freund verlassen
351	Findet OOX-17/TN!
353	Stormpikes Lieferung
354	Todesfälle in der Familie
355	Gespräch mit Sevren
356	Patrouille zur Rückendeckung
357	Die Identität des Lichs
358	Grabräuber
359	Verlassenen-Pflichten
360	Rückkehr zum Magistrat
361	Ein nie zugestellter Brief
362	Die Spuk-Mühle
363	Unsanftes Erwachen
364	Die Hirnlosen
365	Felder des Kummers
366	Rückgabe des Buches
367	Eine neue Seuche
368	Eine neue Seuche
369	Eine neue Seuche
370	Im Krieg mit dem Scharlachroten Kreuzzug
371	Krieg mit dem Scharlachroten Kreuzzug
372	Krieg mit dem Scharlachroten Kreuzzug
373	Der nie verschickte Brief
374	Beweise des Ablebens
375	Die Kälte des Todes
376	Die Verdammten
379	Durstlöscher
380	Nachtweber
381	Der Scharlachrote Kreuzzug
382	Der Rote Bote
383	Entscheidende Informationen
384	Eberrippchen in Biersauce
385	Krokiliskenjagd
392	Der seltsame Besucher
393	Schatten der Vergangenheit
394	Der Kopf des Ganzen
395	Das Ende der Bruderschaft
396	Eine Audienz beim König
397	Ihr habt uns gut gedient
398	GESUCHT: Madenauge
399	Ein bescheidener Anfang
400	Werkzeuge für Steelgrill
401	Wartet, bis Sirra fertig ist
404	Eine eitrige Aufgabe
405	Der abtrünnige Lich
407	Felder des Kummers
408	Die Familiengruft
409	Treuebeweis
411	Die Rückkehr des abtrünnigen Lichs
412	Operation Rekombobulationsgerät
413	Schimmerstarkbier
414	Starkbier für Kadrell
415	Rejolds neues Gebräu
416	Rattenfang
417	Pilotenrache
418	Thelsamar-Blutwurst
419	Der vermisste Pilot
420	Senirs Beobachtungen
421	Wertbeweis
422	Arugals Torheit
423	Arugals Torheit
424	Arugals Torheit
425	Ivar der Verfaulte
426	Die überrannte Mühle
427	Im Krieg mit dem Scharlachroten Kreuzzug
428	Die verlorenen Todespirscher
429	Wilde Herzen
430	Rückkehr zu Quinn
432	Diese verfluchten Troggs!
433	Im Dienste des Volkes
434	Der Angriff!
435	Eskorte für Erland
436	Ironbands Ausgrabungsstätte
437	Das Todesfeld
438	Die verfallene Fähre
439	Auf den Spuren der Moderfelle
440	Der gravierte Ring
441	Raleigh und Undercity
442	Sturm auf die Insel Fenris
443	Moderfellsekret
444	Die Ursprünge der Moderfelle
445	Lieferung in den Silberwald
446	Thule Rabenklaue
447	Rezept für den Tod
448	Meldung bei Hadrec
449	Der Bericht der Todespirscher
450	Rezept für den Tod
451	Rezept für den Tod
452	Der Pyrewood-Überfall
453	Auf der Suche nach der Schattengestalt
454	Nach dem Hinterhalt
455	Der Algaz-Spießrutenlauf
456	Das Gleichgewicht der Natur
457	Das Gleichgewicht der Natur
458	Die Beschützerin des Waldlandes
459	Die Beschützerin des Waldlandes
460	In Stücken begraben
461	Die versteckte Nische
463	Der Sumpfhüter
464	Kriegsflaggen
465	Nek'roshs Schachzug
466	Auf der Suche nach Pyrophor
467	Stonegears Suche
468	Meldung bei Gebirgsjäger Rockgar
469	Tägliche Lieferung
470	Stochern im Brühschlamm
471	Lehrlingspflichten
472	Der Fall von Dun Modr
473	Meldung bei Captain Stoutfist
474	Sieg über Nek'rosh
475	Ein beunruhigender Wind
476	Die Verderbnis der Knarzklauen
477	Grenzübergänge
478	Karten und Runen
479	Ambermill-Nachforschungen
480	Der Wirker
481	Dalars Analyse
482	Dalaran Absichten
483	Die Relikte des Erwachens
485	Sucht OOX-09/HL!
486	Ursal der Raufer
487	Die Straße nach Darnassus
488	Zenns Aufträge
489	Sucht Befreiung!
490	Kopfgeld: Knarzklauenfurbolg
491	Zauberstab an Bethor
492	Eine neue Seuche
493	Reise in das Vorgebirge von Hillsbrad
494	Zeit zum Zuschlagen
495	Die Krone des Willens
496	Elixier des Leidens
498	Die Rettung
499	Elixier des Leidens
500	Crushridge-Kopfgeld
501	Elixier der Schmerzen
502	Elixier der Schmerzen
504	Crushridge-Kriegstreiber
505	Auftragsmörder des Syndikats
506	Blackmoores Vermächtnis
508	Tarethas Geschenk
509	Elixier der Pein
510	Furchteinflößende Pläne
511	Verschlüsselter Brief
512	Tod der Edlen
513	Elixier der Pein
514	Brief an Stormpike
516	Berens List
517	Elixier der Pein
518	Die Krone des Willens
519	Die Krone des Willens
520	Die Krone des Willens
521	Die Krone des Willens
522	Auftragsmördervertrag
523	Ableben des Barons
524	Elixier der Pein
525	Weitere Geheimnisse
526	Lichtschmiedeblöcke
527	Kampf um Hillsbrad
528	Kampf um Hillsbrad
529	Kampf um Hillsbrad
530	Rache eines Ehemanns
531	Vyrins Rache
532	Kampf um Hillsbrad
533	Unterwanderung
536	Die Küste entlang
537	Der Dunkle Rat
538	Süderstade
539	Kampf um Hillsbrad
540	Wissen bewahren
541	Kampf um Hillsbrad
542	Rückkehr zu Milton
543	Die Perenolde-Tiara
544	Gefängnis-Einbruch
545	Patrouillen von Dalaran
546	Andenken des Todes
547	Humberts Schwert
549	GESUCHT: Syndikatspersonal
550	Kampf um Hillsbrad
551	Das Verhexte Pergament
552	Helculars Rache
553	Helculars Rache
554	Stormpikes Entschlüsselung
555	Milde Schildkrötensuppe
556	Steinmarken
557	Armschienen der Bindung
559	Farrens Beweis
560	Farrens Beweis
561	Farrens Beweis
562	Sturmwind Ho!
563	Versetzungen
564	Teure Bedrohung
566	GESUCHT: Baron Vardus
567	Gefährlich!
568	Die Verteidigung von Grom'gol
569	Die Verteidigung von Grom'gol
570	Mok'Thardins Verzauberung
571	Mok'Thardins Verzauberung
572	Mok'Thardins Verzauberung
573	Mok'Thardins Verzauberung
574	Spezialtruppe
575	Angebot und Nachfrage
576	Ein Auge offen halten
577	Etwas Zusammenbau benötigt
578	Der Stein der Gezeiten
580	Whiskey Slim's verlorener Grog
581	Die Suche nach Yenniku
582	Kopfjägerei
583	Willkommen im Dschungel
584	Köpfe des Bloodscalpklans
585	Mit Nezzliok sprechen
586	Mit Gan'zulah sprechen
587	Auf dem Schnupftabak
588	Yennikus Schicksal
589	Die singenden Kristalle
590	Ein Schurkenhandel
591	Das Gedankenauge
592	Yennikus Rettung
594	Flaschenpost
595	Die Blutsegelbukaniere
596	Blutige Knochenhalskette
597	Die Blutsegelbukaniere
598	Spaltknochenhalskette
599	Die Blutsegelbukaniere
600	Venture Company-Bergbau
601	Wasserelementare
602	Magische Analyse
603	Ansirems Schlüssel
604	Die Blutsegelbukaniere
605	Singende blaue Splitter
606	Zitterhand Angst einjagen
607	Rückkehr zu MacKinley
608	Die Blutsegelbukaniere
609	Voodooschulden
610	Schönling Duncan
611	Der Fluch der Gezeiten
613	Maurys Fuß aufbrechen
616	Die Spukinsel
617	Bündelweise Akiris
621	Zanzils Geheimnis
622	Rückkehr zu Corporal Kaleb
623	Bündelweise Akiris
624	Cortellos Rätsel
625	Cortellos Rätsel
626	Cortellos Rätsel
627	Gefallen für Krazek
628	Exzelsior
629	Das finstere Riff
630	Flaschenpost
631	Der Thandol-Übergang
632	Der Thandol-Übergang
633	Der Thandol-Übergang
634	Hilfegesuch an die Allianz
635	Kristall in den Bergen
637	Sully Balloos Brief
638	Trollbann
639	Siegelzeichen von Strom
640	Das zerbrochene Siegelzeichen
641	Siegelzeichen des Thoradin
642	Die gefangene Prinzessin
643	Siegelzeichen von Arathor
644	Siegelzeichen von Trollbane
647	MacKreels Fusel
648	Rettet OOX-17/TN!
649	Bergung der Welle
650	Bergung der Welle
651	Steine der Bindung
652	Den Hauptstein zerbrechen
653	Myzraels Verbündete
656	Beschwören der Prinzessin
657	Hinweise auf eine neue Seuche?
658	Hinweise auf eine neue Seuche?
659	Hinweise auf eine neue Seuche?
660	Hinweise auf eine neue Seuche?
661	Hinweise auf eine neue Seuche?
662	Tiefsee-Bergung
663	Land in Sicht!
664	Ertrunkene Trauer
665	Versunkener Schatz
666	Versunkener Schatz
667	Tod von unten
668	Versunkener Schatz
669	Versunkener Schatz
670	Versunkener Schatz
671	Elende Magien
672	Mut machen
673	Elende Magien
674	Mut machen
675	Mut machen
676	Der Hammer kann fallen
677	Zu den Waffen
678	Zu den Waffen
679	Zu den Waffen
680	Die echte Bedrohung
681	Northfold-Anwesen
682	Abzeichen von Stromgarde
683	Sara Balloos Hilfegesuch
684	GESUCHT: Marez Cowl
685	GESUCHT: Falkenstein und Otto
686	Ehrerbietung von einem König
687	Theldurin der Verirrte
688	Myzraels Verbündete
689	Ehrerbietung von einem König
690	Malins Gesuch
691	Das Gewicht in Gold wert
692	Die verlorenen Fragmente
693	Zauberstab gegen Faust
694	Trelanes Verteidigung
695	Des Lehrlings Verzauberung
696	Angriff auf den Turm
697	Malins Gesuch
698	Mangelnde Reserven
699	Mangelnde Reserven
700	Ehrerbietung von einem König
701	Arglist des Raptors
702	Arglist des Raptors
703	Gegrillte Bussardflügel
705	Perlentauchen
706	Feuerverzauberungen
707	Ironband sucht Euch!
710	Element-Studie: Fels
711	Element-Studie: Fels
712	Element-Studie: Fels
713	Kühlaufsätze setzen sich durch
714	Gyro... Was?
717	Erdbeben
718	Illusionen
719	Ein Zwerg und sein Werkzeug
720	Ein Hoffnungsschimmer
723	Ein Funken Hoffnung
724	Ein Funken Hoffnung
725	Kunde über die Bedrohung breitet sich aus
726	Kunde über die Bedrohung breitet sich aus
727	Auf nach Ironforge zu 'Yagyins Zusammenstellung'
728	Auf nach Undercity zu 'Yagyins Zusammenstellung'
729	Der geistesabwesende Ausgrabungsleiter
730	Ärger in Dunkelküste?
731	Der geistesabwesende Ausgrabungsleiter
732	Erdbeben
733	Schnorrerei
734	Das wird schwierig
735	Der Stern, die Hand und das Herz
736	Der Stern, die Hand und das Herz
737	Verbotenes Wissen
738	Sucht Agmond
741	Der geistesabwesende Ausgrabungsleiter
742	Die Jagd in Ashenvale
743	Windfuriengefahr
744	Vorbereitungen auf die Zeremonie
745	Gemeinsame Nutzung des Landes
746	Zwergen-Buddelei
747	Die Jagd beginnt
748	Vergiftetes Wasser
749	Die überfallene Karawane
750	Die Jagd geht weiter
751	Die überfallene Karawane
752	Eine bescheidene Bitte
753	Eine bescheidene Bitte
754	Säuberung von Winterhoof
755	Riten der Erdenmutter
756	Thunderhorn-Totem
757	Ritus der Kraft
758	Säuberung von Thunderhorn
759	Wildmane-Totem
760	Säuberung von Wildmane
761	Sturzfliegerjagd
762	Ein Botschafter des Bösen
763	Riten der Erdenmutter
764	Die Venture Company
765	Vorsteher Fizsprocket
766	Mazzranach
767	Ritus der Sicht
769	Kodobalgtasche
770	Der Dämonennarbenumhang
771	Ritus der Sicht
772	Ritus der Sicht
773	Ritus der Weisheit
775	Reise nach Thunder Bluff
776	Riten der Erdenmutter
777	Das wird schwierig
778	Das wird schwierig
780	Die Kampfeber
781	Angriff auf Camp Narache
782	Zerbrochene Allianzen
783	Die Bedrohung von innen
784	Vernichtet die Verräter
786	Vereitelung der Kolkaraggression
788	Scharfe Zähne
789	Stich des Skorpiden
791	Akzeptiert Euer Schicksal
792	Üble Familiare
793	Zerbrochene Allianzen
794	Medaillon der Burning Blade
805	Bericht erstatten in Sen'jin
806	Dunkle Stürme
808	Minshinas Schädel
812	Heilmittel benötigt
815	Zerbrecht ein paar Eier
816	Verloren, aber nicht vergessen
817	Praktische Beute
818	Ein geistvolles Getränk
819	Chens leeres Fässchen
821	Chens leeres Fässchen
823	Bericht an Orgnil
824	Je'neu vom Irdenen Ring
825	Aus den Wrackteilen geborgen...
827	Die Knochenhöhle
829	Neeru Feuerklinge
830	Die Befehle des Admirals
831	Die Befehle des Admirals
832	Brennende Schatten
833	Eine heilige Bestattung
834	Wind in der Wüste
835	Sicherung der Linien
836	Rettet OOX-09/HL!
837	Übergriff
840	Freiwilliger der Horde
842	Crossroads-Wehrpflicht
843	Ganns Rekultivierung
844	Ebenenschreiter-Bedrohung
845	Die Zhevras
846	Ganns Rache
847	Arglist des Raptors
848	Pilzsporen
849	Ganns Rache
850	Anführer der Kolkar
851	Verog der Derwisch
852	Hezrul Blutmal
853	Apothekerin Zamah
854	Reise nach Crossroads
855	Zentaurenarmschienen
857	Die Träne der Monde
858	Zündung
860	Sergra Dunkeldorn
861	Der Weg der Jäger
863	Die Flucht
864	Kehrt zu Apothekerin Zinge zurück
865	Raptorhörner
867	Räuberische Harpyien
868	Eierjagd
869	Raptorendiebe
870	Die vergessenen Teiche
871	Vereitelung der Angriffe
872	Das Ende der Unterbrechungen
874	Mahren Himmelsdeuter
875	Offiziere der Harpyien
876	Serena Blutfeder
877	Die brackige Oase
878	Stämme im Krieg
879	Verräter in den eigenen Reihen
880	Veränderte Wesen
886	Die Oasen des Brachlandes
887	Südmeerfreibeuter
888	Gestohlene Beute
890	Die verloren gegangene Lieferung
891	Die Kanonen von Northwatch
892	Die verloren gegangene Lieferung
893	Ausgewählte Waffen
894	Samophlang
895	GESUCHT: Baron Küstenschipper
896	Des Minenarbeiters Vermögen
897	Der Ernter
898	Aus der Gefangenschaft befreit
899	Von Hass zerfressen
900	Samophlang
901	Samophlang
902	Samophlang
903	Streuner des Brachlandes
905	Die wütenden Sensenklauen
906	Verräter in den eigenen Reihen
907	Wütende Donnerechsen
913	Der Ruf des Donnerfalken
916	Waldwebergift
917	Waldweberei
918	Bäumlingssamenkörner
919	Bäumlingssprossen
920	Tenarons Einladung
921	Krone der Erde
922	Rellian Grünwipfel
923	Tumore
924	Die Dämonensaat
927	Das moosumschlungene Herz
928	Krone der Erde
929	Krone der Erde
930	Die leuchtende Frucht
931	Der schimmernde Wedel
932	Krankhafter Hass
933	Krone der Erde
935	Krone der Erde
936	Erzdruide Runetotem helfen
937	Die verzauberte Lichtung
938	Nebel
939	Flöte des Xavaric
941	Das Einpflanzen des Herzens
942	Der geistesabwesende Ausgrabungsleiter
943	Der geistesabwesende Ausgrabungsleiter
944	Die Meistergleve
945	Therylunes Flucht
947	Höhlenpilze
949	Das Twilight-Lager
950	Rückkehr zu Onu
951	Mathystra-Relikte
952	Der Hain der Uralten
953	Der Untergang von Ameth'Aran
958	Werkzeuge der Hochgeborenen
959	Ärger auf den Docks
962	Schlangenflaum
963	In ewiger Liebe
964	Skelettfragmente
965	Der Turm von Althalaxx
966	Der Turm von Althalaxx
967	Der Turm von Althalaxx
968	Die Macht in der Tiefe
969	Das Glück sei mit Euch
970	Der Turm von Althalaxx
973	Der Turm von Althalaxx
974	Die Quelle finden
975	Behälter von Mau'ari
976	Nachschub für Auberdine
977	Sind wir endlich da, Yeti?
978	Mondbestrahltes Wildekin
979	Ranshalla suchen
980	Die neuen Quellen
981	Der Turm von Althalaxx
982	Tiefer Ozean, weites Meer
983	Dröhnkiste 827
984	Wie groß ist die Bedrohung?
985	Wie groß ist die Bedrohung?
986	Ein verirrter Meister
990	Marsch nach Ashenvale
991	Raenes Säuberung
992	Gadgetzan Wassersondierung
993	Ein verirrter Meister
994	Flucht durch Gewalt
995	Flucht durch Verstohlenheit
997	Denalans Erde
1000	Die neue Grenze
1001	Dröhnkiste 411
1002	Dröhnkiste 323
1003	Dröhnkiste 525
1004	Die neue Grenze
1007	Die antike Statuette
1008	Der Zoramstrand
1010	Bathranshaar
1011	Verlassenenkrankheit
1012	Irrsinnige Druiden
1015	Die neue Grenze
1017	Magier-Beschwörer
1018	Die neue Grenze
1019	Die neue Grenze
1020	Orendils Heilmittel
1021	Elende Satyrn! Die Dryaden sind in Gefahr!
1022	Das heulende Tal
1023	Raenes Säuberung
1024	Raenes Säuberung
1025	Eine aggressive Verteidigung
1026	Raenes Säuberung
1027	Raenes Säuberung
1028	Raenes Säuberung
1029	Raenes Säuberung
1030	Raenes Säuberung
1031	Der Zweig des Cenarius
1032	Satyrn schlachten!
1033	Elunes Träne
1034	Die Sternenstaubruinen
1035	Fallenskysee
1037	Velinde Sternensang
1038	Velindes Besitztümer
1039	Der Brachlandhafen
1040	Passage nach Booty Bay
1041	Die Karawanenstraße
1042	Die Familie Carevin
1043	Die Sense von Elune
1044	Beantwortete Fragen
1045	Raenes Säuberung
1046	Raenes Säuberung
1047	Die neue Grenze
1052	Auf dem Scharlachroten Pfad
1054	Die Auswahl der Bedrohung
1055	Raenes Säuberung
1056	Reise zum Steinkrallengipfel
1057	Die Rückeroberung des verbrannten Tals
1058	Jin'Zils Waldmagie
1059	Die Rückeroberung des verbrannten Tals
1060	Brief an Jin'Zil
1061	Die Geister des Steinkrallengebirges
1062	Goblin-Eindringlinge
1063	Die Ältestengreisin
1064	Die Hilfe der Verlassenen
1065	Reise nach Tarrens Mühle
1066	Das Blut Unschuldiger
1067	Rückkehr nach Thunder Bluff
1068	Schreddermaschinen
1069	Eier der Kluftmoosspinnen
1070	Wache halten im Steinkrallengebirge
1071	Der Aufschub des Gnoms
1072	Ein alter Kollege
1074	Stümperhaftigkeit + Chemikalien = Riesenspaß!
1075	Eine Rolle von Mauren
1076	Teufel in Westfall
1077	Speziallieferung für Gaxim
1078	Suche für Mauren
1079	Geheimoperation Alpha
1080	Geheimoperation Beta
1081	Tyrandes Empfang
1082	Neuigkeiten für Schildwache Thenysil
1083	Wütende Geister
1084	Verletzte Urtume
1085	Wache halten im Steinkrallengebirge
1086	Der Flugapparathafen
1087	Cenarius' Vermächtnis
1089	Der Höhlenbau
1090	Gerenzos Befehle
1091	Kaelas Update
1092	Gerenzos Befehle
1093	Superschnitter 6000
1094	Weitere Instruktionen
1095	Weitere Instruktionen
1096	Gerenzo Pfeifzang
1097	Elmores Aufgabe
1100	Lonebrows Tagebuch
1104	Salziges Gift
1105	Gehärtete Schalen
1106	Martek der Verbannte
1107	Verkrustete Schwanzflossen
1110	Raketenwagenteile
1111	Werftmeister Dizzywig
1112	Teile für Kravel
1113	Herzen des Eifers
1114	Lieferung für die Gnome
1115	Der Gerüchteverbreiter
1116	Traumstaub im Sumpf
1117	Gerüchte für Kravel
1118	Zurück nach Booty Bay
1119	Zanzils Mixtur und Fools Starkbier
1120	Die Gnome betrunken machen
1121	Die Goblins betrunken machen
1122	Meldet Euch bei Fizzlebub
1124	Einöde
1125	Die Geister vom Südwindposten
1126	Schwarmbau im Turm
1130	Melor schickt Kunde
1131	Stahlbiss
1132	Fiora Langohr
1133	Reise nach Astranaar
1134	Prachtschwingen des Steinkrallengebirges
1135	Steilhanggift
1136	Frostrachen
1137	Neuigkeiten für Fizzle
1138	Meeresfrüchte
1140	Der Turm von Althalaxx
1141	Die Familie und die Angel
1143	Der Turm von Althalaxx
1145	Der Schwarm wächst
1146	Der Schwarm wächst
1147	Der Schwarm wächst
1148	Teile des Schwarms
1149	Test des Glaubens
1150	Test der Belastbarkeit
1151	Test der Kraft
1152	Test der Lehre
1153	Eine neue Erzprobe
1154	Test der Lehre
1159	Test der Lehre
1164	Von Dieben stehlen
1166	Oberanführer Mok'Morokks Sorgen
1167	Der Turm von Althalaxx
1168	Armee des schwarzen Großdrachen
1169	Die Brut identifizieren
1170	Die Brut von Onyxia
1171	Die Brut von Onyxia
1172	Die Brut von Onyxia
1173	Fordert Oberanführer Mok'Morokk heraus
1175	Eine Straßenunebenheit
1176	Gewicht reduzieren
1177	Hunger!
1178	Goblin-Sponsoring
1179	Die Brüder Brassbolt
1180	Goblin-Sponsoring
1181	Goblin-Sponsoring
1182	Goblin-Sponsoring
1183	Goblin-Sponsoring
1184	Teile des Schwarms
1185	Unter dem Chitin war...
1186	Der achtzehnte Rennfahrer
1187	Razzerics Basteln
1188	Sicherheit zuerst
1189	Sicherheit zuerst
1190	Tempo halten
1194	Rizzles Baupläne
1195	Die heilige Flamme
1196	Die heilige Flamme
1197	Die heilige Flamme
1201	Theramores Spione
1202	Die Docks von Theramore
1204	Schlammpanzersuppe mit Käfern
1205	Schlammwühler
1206	Jarl braucht Augen
1218	Feine Gewürze
1219	Der Orc-Bericht
1220	Captain Mumm
1238	Der verlorene Bericht
1239	Der abgetrennte Kopf
1240	Der Troll-Hexendoktor
1241	Der vermisste Diplomat
1242	Der vermisste Diplomat
1243	Der vermisste Diplomat
1244	Der vermisste Diplomat
1245	Der vermisste Diplomat
1246	Der vermisste Diplomat
1247	Der vermisste Diplomat
1248	Der vermisste Diplomat
1249	Der vermisste Diplomat
1250	Der vermisste Diplomat
1251	Der Schwarze Schild
1252	Leutnant Paval Reethe
1253	Der Schwarze Schild
1258	...und Käfer
1259	Leutnant Paval Reethe
1261	Marg spricht
1262	Bei Zor melden
1264	Der vermisste Diplomat
1265	Der vermisste Diplomat
1266	Der vermisste Diplomat
1267	Der vermisste Diplomat
1268	Verdächtige Hufabdrücke
1269	Leutnant Paval Reethe
1271	Festmahl im Blauen Eremiten
1273	Befragt Reethe
1274	Der vermisste Diplomat
1276	Der Schwarze Schild
1282	Sie nennen ihn den lächelnden Jim
1284	Verdächtige Hufabdrücke
1285	Daelins Männer
1286	Die Deserteure
1287	Die Deserteure
1319	Der Schwarze Schild
1320	Der Schwarze Schild
1321	Der Schwarze Schild
1322	Der Schwarze Schild
1323	Der Schwarze Schild
1324	Der vermisste Diplomat
1338	Stormpikes Bestellung
1339	Gebirgsjäger Stormpikes Aufgabe
1358	Probe für Helbrim
1359	Zinges Lieferung
1361	Regthar Totenfurt
1362	Die Kolkar von Desolace
1363	Mazens Befehl
1364	Mazens Befehl
1366	Zentaurenkopfgeld
1367	Allianz mit den Magram
1368	Allianz mit den Gelkis
1369	Zerbrochene Tränen
1370	Diebstahl von Vorräten
1372	Nichts als die Wahrheit
1382	Seltsame Allianz
1383	Nichts als die Wahrheit
1384	Überfall auf die Kolkar
1385	Brutale Politik
1386	Angriff auf die Kolkar
1387	Zentaurenkopfgeld
1388	Nichts als die Wahrheit
1389	Draenethystkristalle
1391	Nichts als die Wahrheit
1392	Noboru der Knüppel
1393	Galens Flucht
1394	Letzte Überfahrt
1395	Vorräte für Nethergarde
1396	Lauernde Tierwelt
1398	Treibholz
1418	Neeka Blutnarbe
1419	Kojoten-Diebe
1420	Bericht für Helgrum
1421	Die verlorene Karawane
1422	Gefahr aus dem Meer
1424	Tränenteich
1425	Überbringen der Lieferung
1426	Gefahr aus dem Meer
1427	Gefahr aus dem Meer
1428	Fortwährende Gefahr
1429	Der Verbannte der Atal'ai
1430	Frischfleisch
1431	Allianz-Beziehungen
1432	Allianz-Beziehungen
1433	Allianz-Beziehungen
1434	Beschmutzt durch Satyrn
1435	Brennender Geist
1436	Allianz-Beziehungen
1437	Vahlarriels Suche
1438	Vahlarriels Suche
1439	Suche nach Tyranis
1440	Rückkehr nach Vahlarriel
1444	Rückkehr zu Fel'Zerul
1447	Der vermisste Diplomat
1448	Auf der Suche nach dem Tempel
1449	Ins Hinterland
1450	Greifenmeister Talonaxe
1451	Rhapsody-Shindigger
1452	Rhapsodys Kalimdor-Cocktail
1453	Die Geschäfte der Wiederholer in Desolace
1454	Karnitols Schiffbruch
1455	Karnitols Schiffbruch
1456	Karnitols Schiffbruch
1457	Karnitols Schiffbruch
1458	Reagenzien für die Wiederholer AG
1459	Reagenzien für die Wiederholer AG
1465	Vahlarriels Suche
1466	Reagenzien für die Wiederholer AG
1467	Reagenzien für die Wiederholer AG.
1469	Rhapsodys Geschichte
1470	Der zerrissene Schleier
1471	Die Bindung
1472	Verschlinger der Seelen
1473	Kreatur der Leere
1474	Die Bindung
1476	Herzen der Reinen
1477	Überaus wichtige Vorräte
1478	Halgars Beschwörung
1480	Der Verderber
1481	Der Verderber
1482	Der Verderber
1484	Der Verderber
1485	Üble Familiare
1488	Der Verderber
1489	Hamuul Runentotem
1490	Nara Wildmähne
1492	Werftmeister Dizzywig
1498	Weg der Verteidigung
1499	Üble Familiare
1501	Kreatur der Leere
1502	Thun'grim Brandblick
1503	Geschmiedeter Stahl
1504	Die Bindung
1506	Gan'ruls Beschwörung
1507	Verschlinger der Seelen
1508	Der blinde Cazul
1509	Neuigkeiten von Dogran
1510	Neuigkeiten von Dogran
1511	Ken'ziglas Trunk
1512	Die Liebesgabe
1513	Die Bindung
1515	Dograns Gefangenschaft
1516	Ruf der Erde
1517	Ruf der Erde
1518	Ruf der Erde
1519	Ruf der Erde
1520	Ruf der Erde
1521	Ruf der Erde
1523	Ruf des Feuers
1524	Ruf des Feuers
1525	Ruf des Feuers
1526	Ruf des Feuers
1527	Ruf des Feuers
1528	Ruf des Wassers
1529	Ruf des Wassers
1530	Ruf des Wassers
1531	Ruf der Luft
1532	Ruf der Luft
1534	Ruf des Wassers
1535	Ruf des Wassers
1536	Ruf des Wassers
1560	Toogas Bitte
1598	Der gestohlene Foliant
1599	Anfänge
1638	Die Ausbildung eines Kriegers
1639	Bartleby der Trunkenbold
1640	Besiegt Bartleby
1642	Der Foliant der Offenbarung
1643	Der Foliant der Offenbarung
1644	Der Foliant der Offenbarung
1646	Der Foliant der Offenbarung
1647	Der Foliant der Offenbarung
1648	Der Foliant der Offenbarung
1649	Der Foliant der Ehre
1650	Der Foliant der Ehre
1651	Der Foliant der Ehre
1652	Der Foliant der Ehre
1656	Eine unvollendete Aufgabe
1661	Der Foliant des Adels
1665	Bartlebys Becher
1666	Marschall Haggard
1667	Stumpfzahn Jack
1679	Muren Sturmlanze
1680	Tormus Tiefenschmied
1681	Ironbands Truppenlager
1682	Waffen aus grauem Eisen
1683	Vorlus Elendshuf
1685	Gakins Beschwörung
1686	Eluras Schemen
1689	Die Bindung
1690	Wüstenläufergerechtigkeit
1691	Noch mehr Wüstenläufergerechtigkeit
1692	Schmied Mathiel
1698	Yorus Gerstenbräu
1699	Der Rethban-Spießrutenlauf
1701	Feuergehärteter Panzer
1702	Der Schildschmied
1705	Brennendes Blut
1706	Grimands Rüstung
1707	Wasserbeutelkopfgeld
1708	Eisenkoralle
1710	Sonnenverbrannte Schalen
1713	Die Beschwörung
1715	Zum Geschlachteten Lamm
1716	Verschlinger der Seelen
1717	Gakins Beschwörung
1718	Der Inselbewohner
1719	Der Ringkampf
1738	Herzholz
1739	Die Bindung
1758	Foliant der Kabale
1778	Der Foliant der Offenbarung
1779	Der Foliant der Offenbarung
1780	Der Foliant der Offenbarung
1781	Der Foliant der Offenbarung
1783	Der Foliant der Offenbarung
1784	Der Foliant der Offenbarung
1785	Der Foliant der Offenbarung
1786	Der Foliant der Offenbarung
1787	Der Foliant der Offenbarung
1788	Der Foliant der Offenbarung
1791	Der Windbehüter
1795	Die Bindung
1798	Die Suche nach Strahad
1799	Fragmente der Kugel von Orahil
1801	Foliant der Kabale
1802	Foliant der Kabale
1803	Foliant der Kabale
1804	Foliant der Kabale
1805	Foliant der Kabale
1806	Die Prüfung der Rechtschaffenheit
1818	Gespräch mit Dillinger
1819	Ulag der Spalter
1820	Gespräch mit Coleman
1821	Agamand-Erbstücke
1822	Erbstückwaffe
1823	Gespräch mit Ruga
1824	Prüfung auf dem Feld der Riesen
1825	Gespräch mit Thun'grim
1839	Ula'elek und die brutalen Stulpen
1840	Orm Stonehoof und der brutale Helm
1841	Velora Nitely und die brutalen Beinschützer
1842	Satyrhufe
1844	Schimärenhorn
1846	Schienbeinknochen der Dragonmaw
1858	Die Shattered-Hand
1860	Gespräch mit Jennea
1861	Spiegelsee
1879	Gespräch mit Bink
1880	Magitastischer Gizmonitor
1881	Gespräch mit Anastasia
1882	Balnirs Bauernhof
1883	Gespräch mit Un'thuwa
1884	Jujuhaufen
1886	Die Todespirscher
1898	Die Todespirscher
1899	Die Todespirscher
1918	Das beschmutzte Element
1919	Meldung bei Jennea
1920	Untersuchungen im Blauen Eremiten
1921	Materialsammlung
1938	Urs Abhandlung über Schattenmagie
1939	Zaubermeister Andromath
1940	Makellose Spinnenseide
1941	Managewirkte Robe
1942	Astralknotengewand
1943	Gespräch mit Deino
1944	Wasser von Xavian
1945	Lachende Schwestern
1946	Netherspitzengewand
1947	Reise in die Marschen
1948	Gegenstände der Macht
1949	Verborgene Geheimnisse
1950	Der Knüller schlechthin
1952	Der Zauberstab des Magiers
1953	Rückkehr in die Marschen
1954	Die Höllenkugel
1955	Die Austreibung
1957	Manawogen
1958	Himmlische Macht
1959	Meldung bei Anastasia
1960	Untersuchungen im Alchimistenladen
1961	Materialsammlung
1962	Roben des Zauberfeuers
1963	Die Shattered-Hand
1978	Die Todespirscher
1999	Werkzeuge des Handwerks
2038	Bingles' verschwundene Werkzeuge
2039	Sucht Bingles
2041	Sprecht mit Shoni
2078	Gyromasts Rache
2098	Gyromasts Rettung
2118	Verseuchtes Land
2138	Ausrottung der Infizierten
2139	Tharnariuns Hoffnung
2158	Ruhe und Entspannung
2159	Dolanaar-Lieferung
2160	Vorräte für Tannok
2161	Die Bürde eines Peons
2205	Aufsuchen des SI: 7
2206	Schneller Eingriff
2218	Straße der Rettung
2238	Einfache List
2239	Onins Bericht
2241	Der Apfel fällt
2242	Das Schicksal ruft
2258	Reagenzien-Suche im Ödland
2259	Erion Schattenflüsterer
2260	Erions Befehl
2281	Rendezvous im Rotkammgebirge
2282	Althers Mühle
2298	Königliche Erpressung
2299	Auf Hulfdan!
2300	Der SI:7
2359	Klavens Turm
2360	Mathias und die Defias
2378	Suche nach der Shattered-Hand
2380	Nach Orgrimmar!
2381	Das Ausplündern der Plünderer
2382	Wrenix aus Ratchet
2383	Einfaches Pergament
2438	Der smaragdgrüne Traumfänger
2439	Die Platinscheiben
2440	Die Platinscheiben
2458	Undercover
2459	Ferocitas der Traumfresser
2460	Der Shattered-Gruß
2478	Mission: möglich, aber nicht sehr wahrscheinlich
2479	Hinotts Hilfe
2480	Hinotts Hilfe
2498	Rückkehr zu Denalan
2499	Grimmeiche
2500	Reagenzien-Suche im Ödland
2518	Tränen des Mondes
2519	Der Tempel des Mondes
2520	Sathrahs Opferung
2541	Der schlafende Druide
2561	Druide der Klaue
2581	Kicherfangunterkiefer
2583	Lebenskraft des Ebers
2585	Der Entscheidungsschlag
2601	Der Biss des Basilisken
2603	Lebensenergie des Geiers
2605	Der durstige Goblin
2606	Dem guten Geschmacke
2607	Die Berührung von Zanzil
2608	Die Berührung von Zanzil
2609	Die Berührung von Zanzil
2621	Der Entehrte
2622	Die fehlenden Befehle
2623	Der Sumpfredner
2641	Sprinkles Geheimzutat
2661	Lieferung für Marin
2662	Noggenfogger-Elixier
2681	Die Steine, die uns binden
2701	Helden der Vergangenheit
2702	Helden der Vergangenheit
2742	Rin'ji steckt in der Falle!
2743	Der Mantel der Dunkelheit
2744	Der Dämonenjäger
2745	Eindringen ins Schloss
2746	Nicht unwichtige Gegenstände
2766	Findet OOX-22/FE!
2767	Die Rettung von OOX-22/FE
2781	GESUCHT: Kalif Skorpidstich
2782	Rin'jis Geheimnis
2783	Kleinliches Gezänk
2784	In Ungnade fallen
2801	Eine Geschichte voller Leid
2821	Das Zeichen der Qualität
2822	Das Zeichen der Qualität
2844	Der Riesenwächter
2845	Streunende Shay
2862	Krieg gegen die Waldpfoten
2863	Schlag gegen die Alphas
2866	Die Ruinen von Solarsal
2867	Kehrt zur Festung Feathermoon zurück
2869	Gegen die Hasskämme
2870	Gegen Lord Shalzaru
2871	Überbringung des Relikts
2872	Stoleys Schuld
2873	Stoleys Lieferung
2874	Lieferung für MacKinley
2875	GESUCHT: Andre Feuerbart
2876	Schiffzeitpläne
2877	Skulk Rock-Aufräumen
2879	Der Stock von Equinex
2880	Kopfgeld für Trollhalsketten
2902	Waldpfotennachforschung
2903	Die Schlachtpläne
2933	Giftflaschen
2934	Unbeschädigter Giftbeutel
2935	Konsultiert Meister Gadrin
2937	Die Beschwörung von Shadra
2938	Gift für Undercity
2939	Auf der Suche nach Wissen
2940	Feralas: Ein historischer Abriss
2941	Der Borger
2942	Der Morgenstein
2943	Rückkehr zu Troyas
2944	Der Superschnapper FX
2946	Mal sehen, was passiert...
2948	Gnomen-Verbesserungen
2950	Noggs Ringerneuerung
2954	Der Steinbehüter
2963	Omen von Uldum
2964	Eine zukünftige Aufgabe
2965	Omen von Uldum
2966	Mal sehen, was passiert...
2967	Rückkehr nach Thunder Bluff
2968	Eine zukünftige Aufgabe
2969	Freiheit für alle Kreaturen
2970	Gerechtigkeit üben
2972	Gerechtigkeit üben
2973	Schimmer für einen neuen Umhang
2974	Eine grausige Entdeckung
2975	Die Oger von Feralas
2976	Eine grausige Entdeckung
2977	Rückkehr nach Ironforge
2978	Die Gordunnischriftrolle
2979	Dunkle Zeremonie
2980	Die Oger von Feralas
2981	Eine Bedrohung in Feralas
2982	Die obere Wildnis
2983	Ruf des Feuers
2984	Ruf des Feuers
2987	Gordunnikobalt
2988	Käfige der Witherbark
2989	Der Altar von Zul
2990	Thadius Grimmschatten
2992	Der Rutengang
2993	Rückkehr ins Hinterland
2994	Scharfschnabels Rettung
2995	Nachrichtenwege
2996	Die Suche nach Strahad
2997	Foliant der Offenbarung
2998	Foliant der Offenbarung
2999	Foliant der Offenbarung
3001	Die Suche nach Strahad
3002	Die Gordunnikugel
3022	Vorsichtig behandeln
3062	Dunkles Herz
3063	Rache an den Nordschwingen
3065	Einfache Schrifttafel
3082	Geätzte Schrifttafel
3083	Verschlüsselte Schrifttafel
3084	Mit Runen beschriftete Schrifttafel
3085	Geheiligte Schrifttafel
3086	Glyphen-Schrifttafel
3087	Geätztes Pergament
3088	Verschlüsseltes Pergament
3089	Mit Runen beschriftetes Pergament
3090	Besudeltes Pergament
3091	Einfache Notiz
3092	Geätzte Notiz
3093	Mit Runen beschriftete Notiz
3094	Tiefgrüne Notiz
3095	Einfache Rolle
3096	Verschlüsselte Rolle
3097	Geheiligte Rolle
3098	Glyphen-Rolle
3099	Besudelte Rolle
3100	Einfacher Brief
3101	Geweihter Brief
3102	Verschlüsselter Brief
3103	Geheiligter Brief
3104	Glyphen-Brief
3105	Besudelter Brief
3106	Einfache Rune
3107	Geweihte Rune
3108	Geätzte Rune
3109	Verschlüsselte Rune
3110	Geheiligte Rune
3112	Einfaches Memorandum
3113	Verschlüsseltes Memorandum
3114	Glyphen-Memorandum
3115	Besudeltes Memorandum
3116	Einfaches Siegelzeichen
3117	Geätztes Siegelzeichen
3118	Verschlüsselte Siegelzeichen
3119	Geheiligtes Siegelzeichen
3120	Tiefgrünes Siegelzeichen
3121	Eine seltsame Anforderung
3122	Kehrt zu Hexendoktor Uzer'i zurück
3123	Das Gefäß wird getestet
3124	Muisek von Hippogryphen
3125	Muisek von Feendrachen
3126	Muisek von Treants
3127	Muisek von Bergriesen
3128	Natürliche Materialien
3129	Waffen des Geistes
3130	Gegen die Hasskämme
3181	Das Horn der Bestie
3182	Besitznachweis
3201	Endlich!
3221	Sprecht mit Renferrel
3261	Jorn Himmelsdeuter
3281	Gestohlenes Silber
3301	Mura Runentotem
3361	Dilemma eines Flüchtlings
3362	Disteltal
3364	Lieferung des kochend heißen Morgengebräus
3365	Den Becher zurückbringen
3367	Suntara-Steine
3368	Suntara-Steine
3369	Alptraum
3370	Alptraum
3371	Zwergengerechtigkeit
3372	Erlöst sie
3374	Die Essenz des Eranikus
3376	Tötet Spitzhauer!
3377	Gebet an Elune
3378	Gebet an Elune
3441	Göttliche Vergeltung
3442	Die fehlerlose Flamme
3443	Das Schmieden des Schafts
3444	Der runde Stein
3445	Der versunkene Tempel
3448	Die Bürde weitergeben
3449	Arkane Runen
3450	Eine einfache Ladung
3451	Signal zum Abholen
3452	Die Ummantelung der Flamme
3453	Die Fackel der Vergeltung
3454	Die Fackel der Vergeltung
3461	Rückkehr zu Magier Tymor
3462	Knappe Maltrake
3463	Setzt sie in Brand!
3481	Plunder...
3501	Im Dutzend besser
3505	Verraten
3508	Den Zauberschutz brechen
3509	Der Name der Bestie
3510	Der Name der Bestie
3511	Der Name der Bestie
3512	Mit Eranikus' eigenen Worten
3513	Die runenverzierte Rolle
3514	Hordenpräsenz
3517	Wissen stehlen
3518	Lieferung an Magatha
3519	Ein Freund in Not
3520	Kreischergeister
3521	Iverrons Gegengift
3522	Iverrons Gegengift
3524	An Land gespült
3541	Lieferung an Jes'rimon
3542	Lieferung an Andron Gant
3561	Lieferung für Erzmagier Xylem
3562	Magathas Bezahlung für Jediga
3563	Jes'rimons Bezahlung für Jediga
3564	Androns Bezahlung für Jediga
3565	Xylems Bezahlung für Jediga
3566	Erhebt Euch, Obsidion!
3568	Verbreitete Verderbnis
3569	Verbreitete Verderbnis
3601	Kim'jael, fürwahr!
3602	Azsharit
3621	Die Herstellung von Teufelsbann
3625	Verzauberte Azsharit-Teufelswaffe
3626	Rückkehr in die verwüsteten Lande
3627	Das zerbrochene Amulett vereinen
3628	Ihr seid Rakh'likh, Dämon
3631	Teufelsross beschwören
3661	Elunes Lieblinge?
3681	Foliant der Offenbarung
3701	Die glimmenden Ruinen von Thaurissan
3702	Die glimmenden Ruinen von Thaurissan
3721	Ein eigener OOX
3741	Hilarys Halskette
3761	Un'Goro-Erde
3762	Erzdruide Runetotem helfen
3763	Erzdruide Staghelm helfen
3764	Un'Goro-Erde
3765	Verderbnis in der Fremde
3781	Morgenkornforschung
3782	Morgenkornforschung
3783	Sind wir endlich da, Yeti?
3784	Erzdruide Runetotem helfen
3787	Jonespyres Bitte
3788	Jonespyres Bitte
3789	Erzdruide Staghelm helfen
3790	Erzdruide Staghelm helfen
3821	Schreckensfels
3823	Die Feuermagenoger auslöschen
3824	Gor'tesh der Schläger-Lord
3825	Ogerkopf auf einem Pfahl = Party
3841	Waise sucht Zuhause
3843	Das neueste Mitglied der Familie
3844	Es ist für jeden ein Geheimnis
3845	Es ist für jeden ein Geheimnis
3881	Rettungsexpedition
3882	Knochenklappern
3883	Eine fremdartige Ökologie
3884	Willidens Tagebuch
3901	Klappernde Skelette
3902	Beutesuche in Deathknell
3903	Milly Geltmark
3904	Millys Ernte
3905	Traubenliste
3908	Es ist für jeden ein Geheimnis
3909	Das Videre-Elixier
3912	Treffen am Grab
3913	Grabesstille
3914	Linkens Schwert
3921	Wenikee Kübelbolz
3922	Nugget-Patronen
3923	Rilli Schmierklump
3941	Die Hilfe des Gnoms
3942	Linkens Andenken
3961	Linkens Abenteuer
3962	Allein ist es gefährlich
4021	Gegenangriff!
4022	Eine Kostprobe der Flamme
4023	Eine Kostprobe der Flamme
4061	Aufstieg der Maschinen
4062	Aufstieg der Maschinen
4084	Silberherz
4101	Den Teufelswald säubern
4102	Den Teufelswald säubern
4120	Die Kraft der Verderbnis
4124	Der vermisste Kurier
4125	Der vermisste Kurier
4127	Havarie
4129	Das wieder aufgetauchte Messer
4130	Psychometrie-Sitzung
4131	Die Waldpfotengnolle
4135	Die verwundene Tiefe
4141	Muigin und Larion
4142	Ein Besuch bei Gregan
4145	Larion und Muigin
4146	Schrumpf-Treibstoff
4147	Marvons Werkstatt
4182	Drachkin-Bedrohung
4183	Die wahren Meister
4184	Die wahren Meister
4185	Die wahren Meister
4186	Die wahren Meister
4223	Die wahren Meister
4224	Die wahren Meister
4261	Alter Geist
4265	Flucht aus dem Schwarmbau
4266	Der Empfang eines Helden
4267	Aufstieg der Silithid
4281	Thalanaar-Lieferung
4283	FÜNFZIG! Jawoll!
4284	Machtkristalle
4285	Der Nordpylon
4287	Der Ostpylon
4288	Der Westpylon
4289	Die Affen von Un'Goro
4290	Lar'korwis Mahl
4291	Lar'korwis Fährte
4292	Ein Köder für Lar'korwi
4293	Eine Brühschleimerprobe...
4294	...und eine Menge Brühschlammer
4296	Schrifttafel der Sieben
4297	Essen für das Baby
4298	Elternfreuden
4300	Knochenklingenwaffen
4301	Der mächtige U'cha
4321	Die Sache verstehen
4402	Galgars Kaktusapfel Surprise
4421	Die Verderbnis der Jadefeuer
4441	Gebundene Urtume
4442	Geläutert!
4449	Eingesperrt!
4450	Geschäftsbuch aus Tanaris
4451	Der Schlüssel zur Freiheit
4485	Der Foliant des Adels
4486	Der Foliant des Adels
4487	Teufelsross beschwören
4488	Teufelsross beschwören
4489	Teufelsross beschwören
4490	Teufelsross beschwören
4493	Der Marsch der Silithiden
4494	Der Marsch der Silithiden
4495	Ein guter Freund
4496	Dschungelei
4501	Vorsicht, Pterrordax!
4502	Vulkanische Aktivität
4503	Shizzles Flieger
4504	Superkleber
4505	Brunnen der Verderbnis
4506	Verderbte Säbler
4507	Bauer schlägt Dame
4508	Die Ruhe vor dem Sturm
4509	Die Ruhe vor dem Sturm
4510	Die Ruhe vor dem Sturm
4511	Die Ruhe vor dem Sturm
4512	Brühschleimer auf Abwegen
4513	Brühschleimer auf Abwegen
4521	Wilde Wächter
4542	Nachricht zum Freiwindposten
4641	Euer Platz in der Welt
4642	Vereinigung von Einflüssen
4681	An Land gespült
4721	Wilde Wächter
4722	Gestrandete Meeresschildkröte
4723	Gestrandete Meereskreatur
4725	Gestrandete Meeresschildkröte
4726	Brutlingessenz
4727	Gestrandete Meeresschildkröte
4728	Gestrandete Meereskreatur
4730	Gestrandete Meereskreatur
4731	Gestrandete Meeresschildkröte
4732	Gestrandete Meeresschildkröte
4733	Gestrandete Meereskreatur
4736	Auf der Suche nach Menara Voidrender
4737	Auf der Suche nach Menara Voidrender
4738	Auf der Suche nach Menara Voidrender
4739	Auf der Suche nach Menara Voidrender
4740	GESUCHT: Gurgelbacke!
4741	Wilde Wächter
4761	Thundris Windwirker
4762	Der Cliffspring
4763	Die verderbten Schwarzfelle
4765	Lieferung an Ridgewell
4767	Windreiter
4770	Auf der Heimreise
4781	Komponenten für die verzauberte Goldblutrobe
4782	Komponenten für die verzauberte Goldblutrobe
4783	Komponenten für die verzauberte Goldblutrobe
4784	Komponenten für die verzauberte Goldblutrobe
4786	Die fertig gestellte Robe
4787	Das uralte Ei
4808	Felnok Stahlfeder
4809	Hörner der Eiswindschimären
4810	Rückkehr zu Tinkee
4811	Der rote Kristall
4812	Wenn das Wasser fließt
4813	Die Fragmente im Inneren
4821	Fremdartiges Ei
4841	Befriedung der Zentauren
4842	Sonderbare Quellen
4861	Wütende Wildekin
4863	Wütende Wildekin
4864	Wütende Wildekin
4865	Wilde Schlange
4881	Auftragsmordplan
4882	Geheimnisse bewachen
4883	Geheimnisse bewahren
4901	Wächter des Altars
4902	Wildekin von Elune
4903	Befehl des Kriegsherrn
4904	Endlich frei
4906	Weitere Verderbnis
4921	In der Schlacht vermisst
4941	Eitriggs Weisheit
4961	Die Säuberung der Kugel von Orahil
4962	Splitter eines Teufelshundes
4963	Splitter einer Höllenbestie
4964	Die fertig gestellte Kugel von Dar'Orahil
4965	Wissen der Kugel von Orahil
4966	Kanati Greycloud schützen
4967	Wissen der Kugel von Orahil
4968	Wissen der Kugel von Orahil
4969	Wissen der Kugel von Orahil
4971	Eine Frage der Zeit
4972	Tempus fugit
4974	Für die Horde!
4975	Die fertig gestellte Kugel von Noh'Orahil
4976	Ablieferung der gesäuberten Kugel
4984	Die Tierwelt leidet auch
4985	Die Tierwelt leidet auch
4986	Glyphenverzierter Eichenast
4987	Glyphenverzierter Eichenast
5021	Besser spät als nie
5022	Besser spät als nie
5023	Besser spät als nie
5041	Vorräte für Crossroads
5048	Emma die Nette
5049	Der Jammer des Jeremiah
5050	Glücksbringer
5052	Blutsplitter von Agammagan
5054	Ursius von den Splitterzahnbären
5055	Brumeran von den Eiswindschimären
5061	Wassergestalt
5062	Hochheiliges Feuer
5064	Grimmtotemspionage
5065	Die verlorenen Schrifttafeln von Mosh'aru
5066	Der Ruf zu den Waffen: Die Pestländer!
5082	Bedrohung durch die Winterfelle
5083	Feuerwasser der Winterfelle
5084	Der Verderbnis erliegen
5085	Geheimnisvoller Glibber
5086	Toxinschrecken
5087	Läufer der Winterfelle
5090	Der Ruf zu den Waffen: Die Pestländer!
5091	Der Ruf zu den Waffen: Die Pestländer!
5092	Den Weg räumen
5093	Der Ruf zu den Waffen: Die Pestländer!
5094	Der Ruf zu den Waffen: Die Pestländer!
5095	Der Ruf zu den Waffen: Die Pestländer!
5096	Scharlachrote Ablenkung
5097	Turm um Turm
5098	Turm um Turm
5121	Oberhäuptling der Winterfelle
5123	Das letzte Stück
5128	Worte des Oberhäuptlings
5142	Klein-Pamela
5147	GESUCHT: Arnak Grimmtotem
5151	Hyperkondensator-Dingsda
5152	Tante Marlene
5153	Ein seltsamer Historiker
5154	Die Annalen von Darrowshire
5155	Streitmacht von Jaedenar
5156	Die Verderbnis überprüfen
5157	Verderbtes Wasser sammeln
5158	Spirituelle Hilfe suchen
5159	Gesäubertes Wasser wird zum Teufelswald gebracht
5161	Der Zorn des blauen Drachenschwarms
5162	Der Zorn des blauen Drachenschwarms
5163	Sind wir endlich da, Yeti?
5164	Verzeichnis der Abtrünnigen
5165	Übergießen der Flammen des Schutzes
5166	Brustplatte des Chromatischen Drachenschwarms
5167	Beinplatten des chromatischen Widersetzers
5168	Helden von Darrowshire
5181	Bösewichte von Darrowshire
5202	Ein merkwürdiger roter Schlüssel
5203	Rettung aus Jaedenar
5204	Vergeltung des Lichts
5206	Marodeure von Darrowshire
5210	Bruder Carlin
5211	Verteidiger von Darrowshire
5215	Die Geißelkessel
5216	Ziel: Teufelssteinfeld
5217	Rückkehr zum Chillwind-Lager
5219	Ziel: Dalsons Tränenfeld
5220	Rückkehr zum Chillwind-Lager
5222	Ziel: Das trostlose Feld
5223	Rückkehr zum Chillwind-Lager
5225	Ziel: Gahrrons Trauerfeld
5226	Rückkehr zum Chillwind-Lager
5228	Die Geißelkessel
5229	Ziel: Teufelssteinfeld
5230	Rückkehr zum Bollwerk
5231	Ziel: Dalsons Tränenfeld
5232	Rückkehr zum Bollwerk
5233	Ziel: Das trostlose Feld
5234	Rückkehr zum Bollwerk
5235	Ziel: Gahrrons Trauerfeld
5236	Rückkehr zum Bollwerk
5237	Mission erfüllt!
5238	Mission erfüllt!
5241	Onkel Carlin
5242	Der endgültige Schlag
5244	Die Ruinen von Kel'Theril
5245	Die gequälten Seelen von Kel'Theril
5246	Fragmente der Vergangenheit
5249	Nach Winterspring!
5250	Sternfall
5261	Eagan Pelzschneider
5265	Der Argentumtresor
5321	Der Schläfer ist erwacht
5342	Der letzte Barov
5344	Der letzte Barov
5361	Stammbaum
5381	Hand von Iruxos
5385	Die Überreste von Trey Lightforge
5386	Der Fang des Tages
5401	Anstecknadel der Argentumdämmerung
5405	Anstecknadel der Argentumdämmerung
5441	Faule Peons
5461	Der Mensch Ras Frostraunen
5462	Der Sterbende Ras Frostraunen
5465	Seelengebundenes Andenken
5481	Gordos Aufgabe
5482	Verdammniskraut
5501	Knochensammler
5503	Anstecknadel der Argentumdämmerung
5505	Der Schlüssel zur Scholomance
5511	Der Schlüssel zur Scholomance
5514	Sold reimt sich auf...
5527	Ein Reliquiar der Reinheit
5534	Kim'jaels 'fehlende' Ausrüstung
5535	Spirituelle Unruhe
5536	Ein Land voller Hass
5537	Skelettfragmente
5538	Sold reimt sich auf...
5541	Munition für Rumbleshot
5542	Dämonenhunde
5543	Blutgefärbter Himmel
5544	Aassammlung
5545	Ein Bündel Probleme
5561	Kodozusammentrieb
5581	Portale der Legion
5601	Schwester Pamela
5621	Gewänder des Mondes
5622	Elune geneigt
5623	Dem Licht geneigt
5624	Gewänder des Lichts
5625	Gewänder des Lichts
5626	Dem Licht geneigt
5627	Sterne von Elune
5629	Heimkehr
5637	Verzweifeltes Gebet
5642	Schattenwache
5643	Schattenwache
5644	Verschlingende Seuche
5646	Verschlingende Seuche
5648	Gewänder der Spiritualität
5649	Der Spiritualität geneigt
5650	Gewänder der Dunkelheit
5651	Der Dunkelheit geneigt
5652	Verhexung der Schwäche
5654	Verhexung der Schwäche
5658	Berührung der Schwäche
5660	Berührung der Schwäche
5662	Berührung der Schwäche
5673	Elunes Anmut
5676	Arkane Rückkopplung
5677	Arkane Rückkopplung
5679	Verschlingende Seuche
5680	Schattenwache
5713	Ein Schuss, ein Treffer
5726	Verborgene Feinde
5727	Verborgene Feinde
5729	Verborgene Feinde
5730	Verborgene Feinde
5741	Szepter des Lichts
5742	Erlösung
5762	Hemet Nesingwary Jr.
5763	Jagd im Schlingendorntal
5781	Von vergessenen Erinnerungen
5801	Feuerfeder geschmiedet
5802	Feuerfeder geschmiedet
5803	Arajs Skarabäus
5804	Arajs Skarabäus
5821	Leibwache zu mieten
5845	Von verlorener Ehre
5846	Von Liebe und Familie
5861	Myranda suchen
5862	Scharlachrote Täuschung
5863	Das Truppenlager der Dünenbrecher
5881	Hinzurufen der Reserve
5882	Salbe durch Jagd
5901	Eine Plage komme über Euch
5902	Eine Plage komme über Euch
5903	Eine Plage komme über Euch
5904	Eine Plage komme über Euch
5921	Mondlichtung
5922	Mondlichtung
5923	Dem Ruf folgen
5924	Dem Ruf folgen
5925	Dem Ruf folgen
5926	Dem Ruf folgen
5928	Dem Ruf folgen
5929	Großer Bärengeist
5930	Großer Bärengeist
5931	Zurück nach Darnassus
5932	Zurück nach Thunder Bluff
5941	Rückkehr zu Chromie
5943	Gizeltons Karawane
5944	In den Träumen
5961	Der Champion der Bansheekönigin
6001	Körper und Herz
6002	Körper und Herz
6004	Offene Rechnungen
6021	Zaeldarr der Ausgestoßene
6023	Offene Rechnungen
6024	Hameyas Bitte
6025	Offene Rechnungen
6027	Buch der Uralten
6028	Der Everlook-Bericht
6029	Der Everlook-Bericht
6030	Fürst Nicholas Zverenhoff
6042	Die kleinen Ärgernisse des Un-Lebens
6061	Die Zähmung der Bestie
6062	Die Zähmung der Bestie
6063	Die Zähmung der Bestie
6064	Die Zähmung der Bestie
6066	Der Weg des Jägers
6069	Der Weg des Jägers
6071	Der Weg des Jägers
6072	Der Weg des Jägers
6073	Der Weg des Jägers
6075	Der Weg des Jägers
6081	Die Ausbildung des Tiers
6082	Die Zähmung der Bestie
6083	Die Zähmung der Bestie
6084	Die Zähmung der Bestie
6085	Die Zähmung der Bestie
6086	Die Ausbildung des Tiers
6087	Die Zähmung der Bestie
6088	Die Zähmung der Bestie
6089	Die Ausbildung des Tiers
6101	Die Zähmung der Bestie
6102	Die Zähmung der Bestie
6103	Die Ausbildung des Tiers
6121	Neue Lektionen
6122	Die eigentliche Ursache
6123	Das Heilmittel sammeln
6124	Heilung der Kranken
6125	Macht über Gift
6126	Neue Lektionen
6127	Die eigentliche Ursache
6128	Das Heilmittel sammeln
6129	Heilung der Kranken
6130	Macht über Gift
6132	Holt mich hier raus!
6133	Das Ersuchen des Waldläuferlords
6134	Geisterplasmasuche
6135	Dämmerschwinge, oh, wie ich Euch hasse...
6136	Der Korpulente
6141	Bruder Anton
6142	Muschelköder
6143	Andere Fische zu grillen
6144	Der Befehl
6145	Der Purpurrote Kurier
6146	Nathanos' List
6147	Kehrt zu Nathanos zurück.
6148	Das Scharlachrote Orakel Demetria
6161	Nehmt Rackmores Schatz!
6162	Eines Ehemanns letzter Kampf
6164	Augustus' Rezeptbuch
6181	Eine eilige Nachricht
6182	Der Erste und Letzte
6183	Ehret die Toten
6184	Flint Schattenmoor
6185	Die östlichen Pestländer
6186	Der Blightcaller kommt
6261	Dungar Trinkfest
6281	Weiter nach Stormwind
6282	Harpyien drohen
6283	Blutfuriengeschlecht
6284	Arachnophobie
6285	Zurück zu Lewis
6301	Zyklus der Wiedergeburt
6321	Nachschub für das Grabmal
6323	Flug nach Undercity
6324	Rückkehr zu Podrig
6341	Die Arten von Teldrassil
6342	Flug nach Auberdine
6343	Rückkehr zu Nessa
6344	Nessa Schattensang
6361	Ein Bündel Bälge
6362	Flug nach Thunder Bluff
6363	Tal der Windreitermeister
6364	Rückkehr zu Jahan
6365	Fleisch für Orgrimmar
6381	Neues Leben
6382	Die Jagd in Ashenvale
6383	Die Jagd in Ashenvale
6384	Flug nach Orgrimmar
6385	Doras der Windreitermeister
6386	Kehrt nach Crossroads zurück
6387	Ehrenstudenten
6389	Eine Plage komme über Euch
6390	Eine Plage komme über Euch
6391	Flug nach Ironforge
6392	Rückkehr zu Brock
6393	Krieg der Elementare
6394	Thazz'rils Hacke
6395	Marlas letzter Wunsch
6401	Kaya lebt
6402	Treffen in Stormwind
6403	Die große Maskerade
6421	Steinschlagklamm
6441	Satyrhörner
6442	Die Naga am Zoramstrand
6461	Blutfresser
6462	Troll-Glücksbringer
6481	Der Irdene erhebt sich
6482	Freiheit für Ruul
6501	Das Großdrachenauge
6502	Drachenfeueramulett
6503	Die Kundschafter von Ashenvale
6523	Schützt Kaya
6541	Meldung bei Kadrak
6542	Meldung bei Kadrak
6543	Die Warsongberichte
6544	Toreks Angriff
6548	Rächt mein Dorf
6566	Was der Wind erzählt
6567	Der Champion der Horde
6568	Nachricht von Rexxar
6569	Oculus-Illusionen
6570	Aschenschwinge
6571	Warsongnachschub
6582	Die Prüfung der Schädel, Scryer
6583	Die Prüfung der Schädel, Somnus
6584	Die Prüfung der Schädel, Chronalis
6585	Die Prüfung der Schädel, Axtroz
6601	Aufstieg...
6602	Blut des schwarzen Großdrachen-Helden
6603	Probleme in Winterspring
6604	Wütende Wildekin
6605	Eine seltsame Person
6621	König der Fäulnisklauen
6627	Test der Lehre
6628	Test der Lehre
6629	Tötet Grundig Finsterwolke
6641	Vorsha die Peitscherin
6681	Das Anwesen, Ravenholdt
6721	Der Weg des Jägers
6761	Die neue Grenze
6844	Umber, Archivar
6845	Enthüllung von Geheimnissen der Vergangenheit
6981	Der leuchtende Splitter
7003	Geschrumpfte Riesen
7383	Krone der Erde
7541	Dienst an der Horde
7562	Mor'zul Blutbringer
7563	Kochendes Blut
7564	Garzeeki Wildeyes
7582	Die Gefängnishülle
7601	Nibys Anweisungen
7602	Reine Teufelsessenz
7603	Kroshius Höllenbestienkern
7623	Lord Schattenfluch
7624	Ulathek der Verräter
7625	Xorothianischer Sternenstaub
7627	Das Rad des Schwarzen Marsches
7628	Die Altarkerze des Jüngsten Gerichts
7637	Ein Opfer darbieten
7638	Lord Grayson Schattenbruch
7639	Lass Gerechtigkeit walten
7640	Der Exorzismus des Schreckenstals
7641	Grimand Elmores Werk
7645	Mit Mana angereichertes Pferdefutter
7646	Das Orakel der Anrufung
7648	Grimands feinste Arbeit
7667	Materielle Unterstützung
7701	GESUCHT: Vorarbeiter Maltorius
7721	Treibstoff fürs Schrumpfen
7722	Was zum Fluxus?!
7723	Verdammt seien diese fetten Finger
7724	Feurige Bedrohung!
7727	Incendosaurier? Was-auch-immer-Saurier?
7728	GESTOHLEN: Schmiedewindform und ein Ausguck-Handfernrohr
7729	STELLE ZU VERGEBEN: Erledige die Konkurrenz
7730	Zukk'ash-Plage
7731	Zornstachel
7732	Bericht über die Zukk'ash
7733	Beste Qualität
7734	Beste Qualität
7790	Flussende
7791	Spendet Wolle
7792	Spendet Wolle
7793	Spendet Seide
7794	Spendet Magiestoff
7795	Spendet Runenstoff
7798	Spendet Seide
7799	Spendet Magiestoff
7800	Spendet Runenstoff
7802	Spendet Wolle
7803	Spendet Seide
7804	Spendet Magiestoff
7805	Spendet Runenstoff
7807	Spendet Wolle
7808	Spendet Seide
7809	Spendet Magiestoff
7811	Spendet Runenstoff
7813	Spendet Wolle
7814	Spendet Seide
7815	Schnappkiefer, Alter!
7816	Gammerita, Alter!
7817	Spendet Magiestoff
7818	Spendet Runenstoff
7820	Spendet Wolle
7821	Spendet Seide
7822	Spendet Magiestoff
7823	Spendet Runenstoff
7824	Spendet Runenstoff
7826	Spendet Wolle
7827	Spendet Seide
7828	Die Pirsch auf die Pirscher
7829	Jagt die Wilden
7830	Die Gefallenen rächen
7831	Spendet Magiestoff
7833	Spendet Wolle
7834	Spendet Seide
7835	Spendet Magiestoff
7836	Spendet Runenstoff
7839	Schläger der Vilebranch
7840	Lards vergessene Brotzeit
7844	Kannibalistische Vettern
7845	Die Entführung des Älteren Torntusk
7846	Erlangt den Schlüssel!
7847	Rückkehr zu Primal Torntusk
7849	Die getrennten Brüder
7850	Dunkle Gefäße
7861	GESUCHT: Üble Priesterin Hexx und ihre Diener
7862	Offener Posten: Wachbefehlshaber von Revantusk
7905	Der Dunkelmond-Jahrmarkt
7926	Der Dunkelmond-Jahrmarkt
8151	Der Talisman des Jägers
8153	Gehörnte Renner
8231	Wellenjagd
8233	Ein simples Anliegen
8234	Die versiegelte azurblaue Tasche
8235	Verschlüsselte Fragmente
8250	Geschick der Magier
8251	Magischer Staub
8252	Die Koralle der Sirenen
8254	Cenarische Hilfe
8255	Renner für einen höheren Zweck
8256	Sekret des Untodes
8273	Orans Dankbarkeit
8275	Die Rückeroberung von Silithus
8276	Die Rückeroberung von Silithus
8277	Tödliches Wüstengift
8278	Noggles letzte Hoffnung
8279	Das Lexikon der Twilight
8280	Sicherung der Versorgungslinien
8281	Verstärkte Sicherheit
8282	Noggles verlorener Ranzen
8283	GESUCHT: Totenstachel, Terror der Wüste
8284	Das Geheimnis der Twilight-Hammer
8285	Der Deserteur
8287	Ein teuflischer Plan
8304	Liebste Natalia
8306	Der Schlund des Wahnsinns
8308	Der verlorene Brief von Brann Bronzebeard
8309	Glyphenjagd
8310	Knackt den Kode
8318	Geheime Nachrichten
8320	Geolords der Twilight
8321	Vyral der Üble
8323	Wahrer Glauben
8365	Piratenhüte Ahoy!
8366	Gaunerei und Erpressung im Südmeer
8410	Elementarbeherrschung
8411	Die Beherrschung der Elemente
8412	Geistertotem
8414	Austreibung des Bösen
8415	Chillwindspitze
8416	Gereinigte Geißelsteine
8417	Ein geplagter Geist
8419	Die Bitte eines Wichtels
8421	Das richtige Zeug
8423	Kriegerverwandtschaft
8424	Krieg den Schattenanbetern
8460	Verbündeter der Holzschlundfeste
8461	Totenwaldfelle des Nordens
8462	Sprecht mit Nafien
8464	Aktivität der Winterfelle
8465	Sprecht mit Salfa
8470	Ritualtotem der Totenwaldfelle
8471	Ritualtotem der Winterfelle
8551	Die Truhe des Kapitäns
8552	Die Schärpe mit Monogramm
8553	Der Entersäbel des Kapitäns
8554	Negolash entgegentreten
8922	Ein übernatürlicher Apparat
8923	Ein übernatürlicher Apparat
8924	Ektoplasmajagd
8925	Eine portable Energiequelle
8928	Ein verschlagener Händler
8929	Suche nach Anthion
8930	Suche nach Anthion
8960	Bodleys trauriges Schicksal
8963	Komponenten von großer Wichtigkeit
8964	Komponenten von großer Wichtigkeit
8965	Komponenten von großer Wichtigkeit
8977	Rückkehr zu Deliana
8978	Rückkehr zu Mokvar
8986	Mehr Komponenten von großer Wichtigkeit
8988	Mehr Komponenten von großer Wichtigkeit
8997	Zurück zum Anfang
9051	Giftexperiment
9052	Blutblütengift
9063	Torwa Pfadfinder
9364	Gespaltene Magie
65593	Herzen der Liebenden
65597	Die Bindung
65601	Liebe kann schmerzhaft sein
65602	Alles aus Liebe
65603	Die Bindung
65604	Die Bindung
65610	Irgendwo anders
76156	Schleicht mit der Erdenmutter
76160	Schleicht mit der Erdenmutter
76240	Schleicht mit der Erdenmutter
78088	Ein seltsames Artefakt
78089	Rat aus Stormwind
78090	Eine zweite Meinung
78091	Verdient Euch Euer Salz
78092	Sie muss zerstört werden
78093	Kehrt zu Delgren zurück
78124	Almanach von Nar'thalas
78127	Die Dalaranauswahl
78142	Betörungen und Verzauberungen
78143	Geheimnisse der Träumer
78145	Handbuch arkanischer Systeme
78146	Goaz' Schriftrollen
78147	Verbrechen gegen die Anatomie
78148	Runen der Zaubererkönige
78149	Zorn des Landes
78150	Freund der Bibliothek
78261	Das Horn von Xelthos
78270	Goblinischer Schlossknacker
78676	Das Auge von Bhossca
78823	Schrecken des Wüstenhimmels
78830	Schrecken des Wüstenhimmels
79007	... und diese Notiz, die Ihr gefunden habt.
79008	... und diese Notiz, die Ihr gefunden habt.
79092	Forschungsaufzeichnungen von Erzmagier Theocritus
79093	Rumi von Gnomeregan: Die gesammelten Werke
79095	Metaphysische Fibel des Apothekers
79096	Ataeric: Arkane Merkwürdigkeiten
79097	Baxtan: Über zerstörerische Magie
79192	Trittsteine
79229	Straßenraub
79235	Auf der Flucht
79236	Eine Kirsche für Eure Gedanken
79242	Keine Ehre unter Dieben
79358	Sturm, Erde und Feuer
79360	Elementare Hilfe
79362	Grants Schild
79363	Silvias Schwert
79364	Blick zum Himmel
79365	Mit Wind unter Euren Schwingen
79366	Hört meinen Ruf
79442	Die Waffen des Sturmgewitters
79535	Basilisken: Muss man Angst vor der Versteinerung haben?
79536	Großer Freund der Bibliothek
79624	Kochen kann jeder
79677	Ein kurzer Blick auf die Liste
79678	Geschmacksprobe
79939	Der kaputte Hammer
79940	Ein verlorener Bruder
79947	Geomantie: Der steinige Weg zur Wahrheit
79948	Das Einmaleins der Verteidigungsmagie
79949	Ein Netz aus Lügen: Die Entzauberung von Mythen und Legenden
79950	Dämonen und Ihr
79951	Mumien: Ein Ratgeber zu unappetitlichen Untoten
79974	Feuchte Angelegenheit
79975	Adlerfaust
79976	Das muss der Ort sein
79980	Weg hier
80411	Der Talisman von Kazdor
80453	Beste ausgeheckte Pläne
80454	Eine letzte Lieferung
80455	Sich Zeit nehmen
80526	Schande über mich
81762	Gute Nachrichten
81764	Der rätselhafte Händler
81765	Elrick, Paladin der Silbernen Hand
81790	Bedeutende Materialien
81885	Das Ritual
81900	Die brennende Bestie
81917	Bindende Ketten
81919	Unter Kontrolle
81924	Weisheit der Wächter
81944	Eine neu entdeckte Bestimmung
81947	Blutige Zauberei
81949	Legenden der Gezeitenweisen
81952	Alltägliche Etikette
81953	Steinwerkentwürfe
81954	Giftige Reisen
81955	Möglichkeiten des Metalls
81956	Beschwörerkodex
82084	Eine Lektion in Sachen Schriftkundigkeit
82135	Der Preis der Hoffnung
82208	Großer Freund der Bibliothek
83934	Her mit dem Geld!
84135	Strandbot
84137	Mechanische Romanze
84138	Frostige Gefallen
84146	Roter Taschenblues
84147	Ein aufrichtiges Angebot
84148	Ein aufrichtiges Angebot
84149	Ein aufrichtiges Angebot
84150	Ein aufrichtiges Angebot
84151	Ein aufrichtiges Angebot
84152	Ein aufrichtiges Angebot
84153	Ein aufrichtiges Angebot
84154	Ein aufrichtiges Angebot
84155	Ein aufrichtiges Angebot
84156	Ein aufrichtiges Angebot
84157	Ein aufrichtiges Angebot
84158	Ein aufrichtiges Angebot
84159	Ein aufrichtiges Angebot
84160	Ein aufrichtiges Angebot
84161	Ein aufrichtiges Angebot
84162	Ein aufrichtiges Angebot
84163	Die angemessene Entlohnung
84165	Die angemessene Entlohnung
84166	Die angemessene Entlohnung
84167	Die angemessene Entlohnung
84168	Die angemessene Entlohnung
84169	Die angemessene Entlohnung
84170	Die angemessene Entlohnung
84171	Die angemessene Entlohnung
84172	Die angemessene Entlohnung
84173	Die angemessene Entlohnung
84174	Die angemessene Entlohnung
84175	Die angemessene Entlohnung
84177	Die angemessene Entlohnung
84179	Anthions Abschiedsworte
84182	Anthions Abschiedsworte
84186	Anthions Abschiedsworte
84187	Anthions Abschiedsworte
84198	Das Beste gibt's zum Schluss
84211	Plündererhöhle
84212	Rückbuchung
84213	Fortgerissen
84318	Ey!
84319	Oh nein, nichts da!
84330	Ein kleines bisschen Nekromantie
84332	Die Dankbarkeit eines Thans
84377	Das Ende der Dunklen Horde
84394	Großer Freund der Bibliothek
84395	Untote Kartoffeln
84396	Magma oder Lava?
84397	Nordkalimdor - ein umfassender Reiseführer
84398	Eine Studie des Lichts
84399	Krabumm!
84400	Der Ritter und die Dame
84401	Die Geißel: Untote Plage oder bloß missverstanden?
84402	Einmaleins der Nekromantie
84414	Bringt mich auf den Weg
86574	Versorgungsgüter fürs Steinkrallengebirge
86576	Blutfurienzierrat
86577	Proben der Fäulnis
86585	Banner der Gefallenen
86611	Schmuckstück des Hirschlords
86612	Schmuckstück des Hirschlords
86613	Ausgrabungswerkzeuge
86614	Silberschatz der Wellen
86615	Vertragliche Verpflichtungen
86616	Zweckentfremdete Totems
86620	Rettung der Nestlinge
86667	Eingeschneit
86746	Die Bedrohung durch die Legashi
86752	Donnerschrei Bericht erstatten
86757	Den Vormarsch der Orcs aufhalten
86758	Ist dies ein Dolch
86776	Material für die Schmiede
86777	Meister Gräuelbart
86784	Stöcke und Knochen
86791	Vermisste Schwarzschlundspäher
86792	Die Streitkräfte ausdünnen
86796	Später, Satyr
86797	Rückkehr zu Donnerschrei
86798	Verstärkungen der Holzschlundfurbolgs
86799	Schleichende Verderbnis
86804	Eine unwahrscheinliche Quelle
86812	Transmutierte Tinktur
86813	Ein potenzielles Allheilmittel
86814	Der Gegenangriff der Schwarzschlundfurbolgs
86925	Doppelt plagt Euch, mengt und mischt
86926	Kessel brodelt, Teufelsfeuer zischt
86927	Laufendes Feuerwasser
87288	Weiche Säblerpelze
87295	Der perfekte Schild
87346	Häuptling Blutmagen
87491	Funke der Freiheit
87492	Unheimlicher Kristall
87494	Mikrokristallkontamination
87760	Auf heiliger Tauchmission
88756	Vor dem großen Knall
88807	Tötet die Grollflossen
88809	Die Bewahrung von Eldarath
88812	Die Rückeroberung von Ravencrest
88813	Der Kopf des Schlange
88821	Kontaktaufnahme
88857	Die Rettung einer Schildwache
88884	Tafeln der Hochgeborenen
88917	Schlängelnde Schurken
89001	Zuhause auf dem Land
89013	Ein fleißiges Bienchen
89015	Der tödlichste Fang
89037	Diebische Murlocs
89038	Eine monumentale Aufgabe
89053	Eure abschließende Belohnung
89228	Angeln an Winters Schwelle
89470	Üble Neuigkeiten
90487	Uralte Verbündete
90647	Der Stab des Berges
90702	Gestörte Ruhe
90750	Noch mehr Arbeit?
90789	Schuppenbart
90854	Leder für schlechtes Wetter
90865	Die Augen der Beobachter
90902	Das Licht wiederentdecken
91208	Trauerbewältigung
91209	Setzt Eure Ausbildung fort
91282	Ein zweites Zuhause
91285	Murlocs vor der Toren
91294	Ein Rundgang durch die Anlage
91316	Reparaturen
91317	Der Befleckte
91488	Zuhause auf dem Land
91497	Siegel der Sin'dorei
91500	Ein explosiver Schachzug
91531	Rache genommen
91538	Sin'doreifoliant der Beschwörung
91547	Sin'doreifoliant der Beschwörung
91564	Reparieren geht über Studieren
91568	Lange Spaziergänge am Strand
91569	Blaues Gold
91608	Ein fleißiges Bienchen
91610	Angeln an Winters Schwelle
91611	Der tödlichste Fang
91685	Leychtes Geld
91688	Zum Gipfel der Ewigkeit
91696	Jagdsaison
91697	Audienz bei den Ältesten
91698	Baumrindenbefreiung
91723	Empfindliche Instrumente
91724	Empfindliche Instrumente
91725	Gestohlene Verzauberkunstmaterialien
91732	Guter Stahl
91733	Flussabwärts
91734	Entfernter Kontakt
91735	Entfernter Kontakt
91737	Entfernter Kontakt
91740	Quakis Kopf
91741	Angeknabbertes Buch
91743	Nervige Nager
91745	Bergbauberater
91746	Ulmpfotes Kopf
91751	Raue Wolfspelze
91752	Das große Ganze
91753	Verzaubernde Erkenntnisse
91754	Etwas Dreck in die Wunde
91755	Von Blättern zu Verbänden
91758	Folgt diesem Kobold!
91770	Borkenbiss
91772	Pssst! Wir jagen Kobolde
91775	Buchrückgabe
91777	Seltene Bücher
91794	Die Flaggen unserer Vorfahren
91858	Diplomatischer Zwischenfall
91859	Ein seltsames Paar
91860	Ein grausiges Schicksal
91861	In die Burg Fenris
91877	Dämonenjägerjäger
91881	Der westliche Posten
91882	Das große Bündnis
91883	Der Speer des Himmelsfürsten
91920	Wilde Augen
91921	(Erneute) Rückkehr zu Quinn
91923	Celastrus der Bittere
91952	Die Quelle der Verderbnis
92008	Premiumteile
92009	Knappe Kiste
92011	Schrottgestöber
92014	Fuchsbau
92015	Gefahrenzone: Stinktier
92016	Wurzelarbeit
92017	Reinigende Winde
92020	Hol'anyees großes Buch der großen Echsen
92064	Ein Baum und ein Traum
92065	De Rückeroberung des Schwarzschlunds
92066	Die Zwillingsbären
92069	Reißende Klauen, durchbohrende Hauer
92070	Ein verlorenes Andenken
92100	Irgendwo, nur nicht hier
92101	Vom Vermächtnis beflügelt
92102	Lob
92109	Mein erstes Alchimieset
92110	Mein erster echter Trank
92111	Von Freund und Fell
92124	Bücherliste
92147	Hochfederhelfer
92169	Rache am Pakt
92171	Auf zu neuen Höhen
92189	Zurück an die Arbeit
92317	Gestohlenes Leben
92328	Belagerungskunst
92329	Ärger zusammentrommeln
92335	Asche des Legionsaufstiegs
92343	Die Wurzel des Problems
92344	Die Wurzel des Problems
92345	Unter Nordrassil
92346	Unter Nordrassil
92415	Denk daran, ich liebe dich
92432	Eine alarmierende Bitte
92433	Ran an die Buletten
92434	Blut in den Straßen
92446	Kopfkratzer
92449	Nie mehr Verseuchung
92456	Eine grüne Probe
92457	Verhungernder Arkaner
92458	Das Herz der Störung
92459	Freund der Kirin Tor
92460	Erwachsen werden
92461	Harmonisches Gleichgewicht
92462	Befallsbegutachtung
92463	Die Zirrusfliegenkönigin
92464	Unruhige Elemente
92465	Aufrührer
92466	Ruf der Erde
92467	Ruf der Erde
92468	Ruf der Erde
92469	Rückkehr zu Rorian
92470	Widerwärtige Matriarchin
92471	Aetheen von den Winden
92472	Der nächste Schritt
92473	Aggressive Übergriffe
92474	Fallen mit Stil
92479	Ein gekritzelter Brief
92481	Ein Schüler des Arkanen
92482	Der Weg des Jägers
92483	Zu Hause in den Schatten
92484	Hingabe zu den Elementen
92485	Ein Schüler der Natur
92489	Überwältigende Macht
92500	Ein Stück des Himmels
92514	Willkommen in Shen'dar
92515	Das Problem mit Rudelkrallen
92516	Hippogryphenschikane
92517	Das kriminelle Element
92519	Wiederauffüllung der Station
92528	Inmitten der Gläubigen
92529	Falaath
92532	Der Pfad des Kriegers
92533	Verdrehte Werkzeuge
92544	Schläger der Al'Aketh
92550	Verwüstung im Hochland
92551	Gestohlene Versorgungsgüter
92553	Die Vorratskammern auffüllen
92579	Nach Valanaar
92591	Ein für alle Mal tot
92592	Ein für alle Mal tot
92593	Welle der Korruption
92594	Zunder im Zaum
92595	Die Windformer
92596	Der Hohe Orden
92597	In den Leylinien lesen
92598	Die Gabe der Himmelssicht
92609	Fliegende Federn
92612	Hilfe aus Moonglade
92640	Verzweifelte Zeiten
92642	Störung der Logistik
92643	Der Abtrünnige
92644	Bedauerliche Neuigkeiten
92645	Die Brecherin brechen
92646	Konfrontiert Lorthuna
92679	Blutzoll
92682	Macht Euch nützlich
92683	Flatterfliegenstaub
92684	Störrische störrische Windschreiter
92685	Die Hügel der Augen
92693	Standhaft bleiben
92698	Was ist meine Funktion?
92699	Der oberste Magister
92700	Die hohe Himmelseherin
92701	Nach Valanaar
92702	Astreine Landung
92703	Überbringung der Neuigkeiten
92706	GESUCHT: Bruuz
92707	Der Riese in der Höhle
92708	Ein großes Abenteuer
92709	Ein großes Abenteuer
92727	Der vermisste Gelehrte
92741	Unwillkommene Besucher
92742	Test der Brunnen
92743	Die Krone des Eroberers
92744	Murlochkiemen
92745	Der Status der Minen
92747	Moonbrookspionage
92748	Explosive Beratung
92750	Detonation aus der Ferne
92751	Detonation aus der Ferne
92752	Explosive Beratung
92753	Zerstörung in den Todesminen
92754	Ein neuer Bedarf an Schattenschutz
92814	Tapferes Schneiderlein
92817	Lederweisen
92818	Große, nein, MASSIVE Eisenäxte
92819	Zerstörung in den Todesminen
92833	Ve'hans Ende
92834	Zehnfache Vergeltung
92840	Windfang
92841	Tal der Knochen
92842	Ein Cousin in der Ferne
92844	Berg aus Knochen
92846	Ausgestoßene Totenbeschwörer
92847	Verderbende Tränen
92849	Der vermisste Gelehrte
92850	Der vermisste Gelehrte
92858	GESUCHT: Ohk'zi
92859	Schleier der Winterwildnis
92860	Im Dienste von Zephras
92867	Zu wartender Boden
92871	Für Zephras
92872	Pflichtbewusste Schritte
92873	Machbarkeitsnachweis
92878	Um Worte verlegen
92880	Rückkehr nach Valanaar
92881	Das Gesuch des Hochältesten
92893	Keine Gnade den Schwachen
92894	Gebeinerweckung
92909	Die Ernter ernten
92910	Die Ernter ernten
92911	Die Ernter ernten
92914	Seltsame Pylonen
92947	Unser Aufbruch
92959	Die sterbenden Urtume
92960	Entzogene ephemere Essenz
93016	Eine kurze Geschichtsstunde
93030	Der Ritter der Trauer
93034	Tal der Knochen
93035	Verwüstende Verheerer
93036	Den Kult infiltrieren
93037	Aufgedeckte Außenseiter
93041	Im Angesicht der Wahrheit
93044	Ein reinigender Schrei
93045	Die Probe aufs Exempel
93058	Die Eigenen retten
93062	Gebeinbestattung
93065	Bereit für die Schlacht
93066	Rückzugsort der Borstennacken
93072	Langzeitlösungen
93089	Was kommt als Nächstes
93090	Nächste Schritte
93122	Die Dinge überprüfen
93125	Auf nach Hause
93127	Gipfelwachen
93129	Gefahr des Hungertodes
93159	Der seltsame Einsiedler
93160	Die Schätze des Waldes
93165	Unerhörte Gnade
93172	Die Hüllen befreien
93176	Meine kleinen Freunde
93188	Zurück zu Orgrul
93197	Instandsetzung der Kommunikation
93224	Geschnitzte Zentaurentotem
93225	Geschnitzte Zentaurentotem
93226	Erkaufte Freundschaft: Magram
93227	Erkaufte Freundschaft: Gelkis
93269	Spitzen-Post
93317	Krabbensaison
93318	GESUCHT: Vulgara der Unersättliche
93319	Gestohlene Windsteine
93320	Turmverteidigung
93341	Verlorene Gärten
93362	Keine Rosen ohne Dornen
93383	Inhalt unter Druck
93394	Ein Treffen mit dem Magister
93404	Fäulnis und Bedauern
93406	Frostfreie Lieferung
93407	Ein Dorn in der Tatze
93422	Blackthorne-Blackout
93429	Blut meines Blutes
93430	Den Köder einholen
93443	Die verlorene Transportkiste
93444	Ein Köder für die Bestie
93450	Geisterhafte Probleme
93461	Willkommen in Shen'dar
93464	Magier auf Besuch
93465	Notizen über Draenethyst
93510	Erinnerungen wecken
93521	Götterdieb
93546	Spektraleisenerz
93547	Eine dornige Lösung
93551	Lob
93552	Windsteine anzapfen
93567	Das Ende aller Wege
93584	Das Ende eines Kults
93585	Mein Licht
93594	Wort aus dem Wald
93601	Die Frage nach der Schuld
93604	Agamaggans Blut
93606	Grunzstille
93615	Streunende Kätzchen
93617	Jäger und Gejagte
93663	Auf dem Sendungsweg verloren
93678	Gekürzte Notizen über Draenethyst
93679	Visionen eines Anderen
93680	Schlüssel zur Stadt
93684	Der Gefundene
93685	Ein Dienst für Kum'isha
93735	Das kaputte Konstrukt
93736	Unerwünschte Geister
93737	Das kaputte Konstrukt
93738	Das kaputte Konstrukt
93739	Erkundung der Horde
93740	Blut für Blut
93746	Eine entschiedene Reaktion
93747	Von Gewalt zu Vegetation
93759	Die Fülle der Natur
93773	Der Pakt
93786	Eine blutige Botschaft
93787	Das Füllhorn plündern
93788	Geliehene Klingen
93791	Sprecht mit Belann
93797	Zweige im Wind
93825	Baumrindensegen
93826	Tod den Totenwaldfellen
93827	Tosender Schutz des Windes
93828	Höhlenkräuter
93830	Wasser von Hyjal
93831	Süßtatzenmarmelade
93832	Die Steinwächter zermahlen
93833	Grausame Weisheit
93834	Höhlenkäfer
93835	Konfrontiert Lorthuna
93836	Das Schicksal Zephras'
93848	Gute Arbeit
93862	Kistenerstattung
93926	Die Westwacht
93927	Eine letzte Bitte
93948	Überbringt das Siegel
93949	Geplagt
93951	Ein wenig Schönheit
93952	Gestärktes Gleichgewicht
93958	Das Innere Sanktum
93963	Erkundung der Allianz
94003	Das Bollwerk der Himmelsbrecher
94006	Der große Urserageist
94007	Die Bestie zähmen
94013	Die Bestie zähmen
94050	Die Bestie abrichten
94369	Das Schicksal Zephras'
94373	Ruf der Erde
94374	Ruf der Erde
94375	Ruf der Erde
94399	Ravasaurusverpflegung
94411	Einmischende Magier
94413	Ein magischer Affront
94414	Die Anker von Zephras
94427	Eine Lektion in Sachen Göttlichkeit
94434	Eine Lektion in Sachen Göttlichkeit
94435	Eine Lektion in Sachen Göttlichkeit
94436	Eine Lektion in Sachen Göttlichkeit
94438	Eine Lektion in Sachen Göttlichkeit
94440	Eine Lektion in Sachen Göttlichkeit
94441	Eine Lektion in Sachen Göttlichkeit
94449	Ruf des Feuers
94465	Ruf des Feuers
94466	Ruf des Feuers
94467	Ruf des Feuers
94468	Ruf des Feuers
94479	Des einen Müll
94483	Zeigt ihnen, wie es geht
94484	Unangenehme Stille
94485	Die Tränen einer Dame
94486	Verbindende Federn
94487	Ungewollt und unwürdig
94488	Blutsbande
94489	Der Schmerz des Verrats
94490	Zerfetztes Schreiben
94491	Das Schicksal der Höhle
94493	Ein vergebenes Opfer
94494	Ruf des Wassers
94495	Ruf des Wassers
94497	Ruf des Wassers
94499	Ruf des Wassers
94500	Ruf des Wassers
94501	Ruf des Wassers
94502	Ruf des Wassers
94503	Ruf des Wassers
94504	Ein kleiner Schritt bei den Baumrindenfurbolgs
94505	Ruf des Wassers
94568	Die wahren Pläne des Kults
94614	Süßwasserscheusale
94615	Fohles Spiel
94617	Kojotenjagd
94618	Wheelers flüchtige Rösser
94638	Stärke und Gnade
94773	Göttliche Anmut
94774	Göttliche Anmut
94782	Der westliche Posten
94789	Ruf der Luft
94792	Die Bestie zähmen
94793	Die Bestie abrichten
94817	Verwirrender Lichtblitz
94819	Notfallplan
94824	Verwirrender Lichtblitz
94829	Was wir verloren haben
94832	Belles Ring
94841	Die verlorene Transportkiste
94842	Ungesunde Pflanzennahrung
94843	Von der Saat zum Keim
94857	Wenn ein Baum fällt und niemand hört zu...
94858	Alles, was bleibt
94863	Die Bestie zähmen
94864	Die Bestie zähmen
94872	Erkaufte Freundschaft: Magram
94873	Erkaufte Freundschaft: Gelkis
94879	Verstreutes Wissen
94881	Seltsame Schmuckstücke
94884	Eine beunruhigende Entdeckung
94885	Logbuch des Feldmarschalls
94890	Bringt mir seinen Kopf
94891	Neuigkeiten für Farholde
94894	Die Twilight-Bedrohung
94895	Die verlorene Transportkiste
94896	Hilfe für die Flüchtlinge
94897	Das Schicksal eines Geliebten
94911	Kind der Natur
94912	Kind der Natur
94926	Das ist der Hammer
94929	Die zweite Lieferung überbringen
94930	Die verlorene Transportkiste
94931	Gestohlene Sägen
94946	Die magische Stadt Dalaran
94947	Willkommen in Azeroth
94963	Beißt die Hand
94968	Auge von Mugg
94971	Das Ross eines Paladins
94972	Twilightfoliant
94974	Schlüsselzutaten
94975	Ein Symbol der Rache
94978	Die Bestie zähmen
94979	Die Bestie zähmen
94980	Abguss von Krol'Dok
94981	Schlüsselzutaten
94982	Auge von Mugg
94983	Twilight-Andenken
94997	Verweilende Essenz
94998	Kuriose Kuriosität
95006	Gestohlene Macht
95026	Nie mehr Verseuchung
95027	Fliegende Federn
95034	Die Schuld
95036	Eine mondgeküsste Klinge
95041	Datenhamsterer
95059	Frazzlesparks Kiste
95062	Frazzlesparks Kiste
95065	Zeit zu fischen
95107	Ein letzter tiefer Schrei
95108	Mystische Mischung
95111	Ein unterschätztes Talent
95118	Brackwasserbarbaren
95119	Feindschaftlicher Wettbewerb
95121	Schmeckt nach Meer
95122	Ungezügelte Expansion
95123	Schickt sie zu den Haien!
95124	Admiral Lemora
95125	Otts Meisterwerk
95126	Die Mondsilberklinge
95140	Feuerauge der Alte
95141	Berichtet in Rog'mar
95143	Auf der Suche nach Tan'jani
95144	Lieferung nach Übersee
95156	Ausgestopft und aufgespießt
95161	Denk daran, ich liebe dich
95165	Schönen Flug, Ihr Salzwasserhalunken!
95184	Die schärfste aller Klingen
95189	Wappen von Lordaeron
95194	Der Spitzel von Theramore
95196	Nur kein Aufsehen erregen!
95198	Die Rückkehr des Königs?
95212	Kein Sattel ohne Qualität
95213	Gestohlenes Sprengpulver
95214	Gestohlenes Sprengpulver
95217	Der Schmied des Steinbruchs
95218	Kreisende Gedanken
95219	Mehr Schein als Wein
95248	Zum Gipfel der Ewigkeit
95254	GESUCHT: Fallenklaue
95260	Schrecken der Tiefe
95264	Das muss Shaw hören
95267	Das Ungeheuer taucht auf
95273	Wasser von Hyjal
95283	Die vermissten Kor'kron
95284	Die Elite der Elite
95285	Zur falschen Zeit am rechten Ort
95288	Schmugglerparadies
95293	Schmugglerspezialität
95295	Ich kenn da jemanden
95296	Versand & Logistik
95314	Ein Elixier so grün wie das Schattental
95315	Der Flusslanden-Bericht
95316	Der experimentelle Ansatz
95317	Aufzeichnungen nicht vergessen
95318	Asche auf mein Haupt
95319	Kristalline Kollektion
95320	Eine kuriose Frage
95322	Wo ist die Ware?
95325	Wir wurden beraubt!
95326	Das große Heimzahlen
95327	Ende gut, alles gut
95328	Überreste des flüsternden Schreckens
95330	Liebe deinen Nächsten
95349	Der Irdene Ring
95350	Willkommen in Azeroth
95378	Der Kopf der Hydra
95379	Süße Rache
95380	Eine fruchtbare Quelle
95428	Clugfists Erlass
95494	Verletzter Stolz und Löwenbalg
95495	Der einsiedlerische Kürschner
95507	Vrangs Spiel
95508	Unwillkommene Gäste
95511	Euer erstes Kätzchen
95534	Das Geheimnis von Strahnbrad
95561	Der Apfel fällt nicht weit vom Stamm
95562	Ab mit den Köpfen
95568	Samen für eine neue Jahreszeit
95569	Hoffnung für die Jungtiere
95603	Fledermäuse im Glockenturm
95611	Riten des Respekts
95613	Der Letzte macht das Licht an
95615	In Gedenken an
95621	Ärger im Tal
95642	Monströse Magie
95643	Willkürliche Säuberung
95646	Schrecken im Hochland
95663	Gerüchte von den Dragonmaw
95682	Her damit
95697	Geschmackswandel
95737	Suche nach Caitlin
95748	Die alten Legenden der Gurubashi
95753	Herausforderung des Wüstenwolfs
95766	Feiner gefiederter Freund
95769	Nach Strich und Faden
95770	Die Suche nach der verlorenen Stadt
95773	Feinde im Wasser
95774	Ihr Name ist Olgra
95775	Die Versunkene Stadt
95776	...ist eine gute Laugenschuppe
95786	Eine Bekanntschaft in Southshore
95787	Zwei mit Wasser einnehmen
95788	Die Magie der Versunkenen Stadt
95789	Zwielichtige Salzseher
95791	Der Kapitän der Salzseher
95793	Die Dämonenflut aufhalten
95798	Das Netz der Magie
95799	Bericht für die Forscherliga
95803	Ein Zeichen des guten Glaubens
95805	Gunst von An'she und Mu'sha
95810	Reliktbeförderung
95882	GESUCHT: Spähmeister Vargas
95883	Die gequälte Seele
95884	Der Opfergabenstein
95885	Die Opfergabe des Blutes
95913	Einer Prinzessin würdig
95924	Keine Panik auf der... Grabungsstätte
95925	Alles auf eine Karte
95926	Der dunkle Kristall
95928	Kristalline Elemente
95943	Großknecht in Not
95951	Schnitzen und Stibitzen
95955	Stecht sie
95961	Ausgestiegen
95981	Straßensperre
95982	Sind wir hier im Zirkus?
95991	GESUCHT: Geisterrachen
95992	GESUCHT: Geisterrachen
95998	Die große weite Welt
95999	GESUCHT: Verbrenner Gar'im
96003	Das Böse auslaugen
96009	Hoch hinaus
96010	Die Fragmente der Pylonen
96016	Die Waffen des Sturmgewitters
96018	Energie für die Pylonen
96025	Vogelfluglinie
96031	Grundlagen des Zeltens: Lederverarbeitung
96044	Grundlagen des Zeltens: Schmiedekunst
96045	Grundlagen des Zeltens: Alchimie
96046	Grundlagen des Zeltens: Bergbau
96047	Grundlagen des Zeltens: Erste Hilfe
96050	Grundlagen des Zeltens: Angeln
96055	Grundlagen des Zeltens: Kräuterkunde
96056	Grundlagen des Zeltens: Kürschnerei
96057	Grundlagen des Zeltens: Schneiderei
96058	Grundlagen des Zeltens: Ingenieurskunst
96059	Grundlagen des Zeltens: Verzauberkunst
96060	Gestählte Erwartungen
96075	Gefragt: Akten vom Blackrock
96077	Belles Ring
96078	Eine Geschichte am Feuer
96081	Wundverbände
96084	Da ist was im Wasser
96085	Kontamination im Fluss
96088	Gefragt: Relikte der Titanen
96101	Die große weite Welt
96102	Grundlagen des Zeltens: Schneiderei
96107	Federn lassen
96108	Giftspitzen
96125	Erholung benötigt
96131	Ganz schön alt, alter Freund
96135	Hört meinen Ruf
96136	Ruf der Luft
96137	Iras Dolch
96138	Merricks Bogen
96139	Die Familie Valor
96145	Vorbei an Schwinge und Klaue
96204	Der Zorn der Windformerin
96209	Orokai das Urtum
96241	Giftgespräche
96246	Schwarzschlundbeutel
96252	Besudelte Schätze
96255	Verschmolzenes Mark
96259	Die Toten verteidigen
96260	Härter als Stahl
96261	Die Brutmutter
96262	Stachelige Kiefernzapfen
96264	Elementare Hilfe
96296	Stinkende Verderbnis
96301	Hochdruckreinigung
96302	Die Absolution des Bogens
96303	Nebel der Erinnerung
96321	Der sterbende Gott
96322	Bittere Rache
96332	Ein wenig Vergeltung
96334	Blutrote Kopftücher
96339	Vermächtnisbelohnung: Replika des Ironforge-Luftgewehrs
96376	Staatsgeheimnisse
96379	Staatsgeheimnisse
96381	Blut und Wasser
96390	Erstickt sie im Keim
96391	Karte des Untergrunds
96392	Farsens Wacht
96408	Ein Besucher in Dun Morogh
96435	Ein passendes Ende
96438	Die Schlacht an Mannorocs Koven
96449	Aeonas geheime Zuflucht
96476	Auf der Suche nach Aeonas
96494	Ein Sturm zieht auf
96529	Ein Pakt mit Shaw
96550	Erinnerung an die Schlacht
96558	Des Soldaten Trost
96559	Versorgungspaket
96603	Instabile Magie
96604	Die große weite Welt
96605	Die große weite Welt
96606	Die große weite Welt
96607	Die große weite Welt
96608	Die große weite Welt
96609	Ein Geschmack von Heimat
96616	Kräuter für die Müden und Verletzten
96622	Ruhe ohne Schmerz
96626	Grundlagen des Zeltens: Kochen
96627	Der Abenteurer
96628	Der Abenteurer
96629	Grundlagen des Zeltens: Kochen
96630	Die Abenteurerin
96634	Grundlagen des Zeltens: Kochen
96638	Der Abenteurer
96646	Grundlagen des Zeltens: Kochen
96652	Der Abenteurer
96655	Grundlagen des Zeltens: Kochen
96656	Der Abenteurer
96658	Grundlagen des Zeltens: Kochen
96659	Der Abenteurer
96661	Grundlagen des Zeltens: Kochen
96666	Neue Bande im Bau
96674	Das Schaf in der Landschaft
96676	Unterwanderung des Blackthorne-Pakts
96770	Der Kopf des Hexendoktors
96771	Rache der Hochgeborenen
96772	Das Tagebuch des Drachen
96773	Das Auge des Kältebringers
96774	Uralter Götze der Gurubashi
96775	Zum'rahs Kopf
96776	An'shes Strahlen
96779	Sabotage des Syndikats
96781	Was haben sie vor?
96782	Verdeckte Exfiltration
96783	Ein Weg hinein
96784	Meister der Verkleidung
96785	Wer kann das schon sagen
96786	Der Stich des Syndikats
96796	Die Werkstatt im Walde
96797	Die Waise
96798	In die Finsternis
96799	Eine schwere Verantwortung
96800	Überfällig
96811	Den Schatten entkommen
96812	Dicker als Wasser
96821	Nehmt die Beine in die Hand
96822	Für die Ehre
96825	Diese Frucht beißt zurück
96830	Wegweisende Scharfsicht
96833	Giftige Mäuler
96873	Ein Dorn im Nacken
96874	Vom Stachel zur Axt
96876	Ukors verlorener Beutel
96877	Halikors Huf
96895	Der Argentumabgesandte
96896	Für die gerechte Sache
96897	Der Kult der Verdammten
96898	Überreste des Krieges
96899	Die Bandarionfestung
96912	Feld der Ehre: Woche 1
96913	Feld der Ehre: Woche 2
96914	Feld der Ehre: Woche 3
96930	Ein verschmitzter Vogel
96931	Hoch oben auf dem Berg
96939	Der Grat zwischen Leben und Tod
96957	Trautes Heim, Knochenbein
96959	Die Lagerfeuer des Klingenmeisters
96964	Eine gerissene Kreatur
96971	Die Fabel von dem Fuchs und dem Dämon
96978	Aggressives Wildbret
96979	Heilige Erfrischung
96982	Euer erster Reitkodo
96983	Yashiros Windlauf
96984	Das Herz der Störung
96986	Der Grabritter
96988	Quelle der Macht
96989	Euer erster Reitraptor
96991	Fährtenhilfe
96992	Nachschub
96994	Euer erster Reitwolf
96996	Euer erster Windschreiter zum Reiten
96997	Ein Ross im Tode wie im Leben
96998	Stammesfarben
96999	Rollenrückgabe
97000	Bleibendes Andenken
97001	Sawyers Erbe
97003	Chol'aruk der Verschlinger
97005	Chol'aruk der Verschlinger
97006	Beglaubigter Anspruch
97007	Wertvolles Holz
97009	Maerions Elend
97010	Blinde Rache
97017	Euer erster Widder zum Reiten
97018	Reiten lernen
97022	Meldung bei Danitha
97045	Euer erstes Pferd
97046	Euer erster Roboschreiter
97047	Der Koch im Käfig
97048	Zurück in die Bucht
97049	Essenz sickernder Schleime
97074	Reiten lernen
97119	Ran an die Buletten
97130	Uralte Geheimnisse der Gurubashi
97168	Materielle Unterstützung
97169	Die Bedrohung durch Schattensichel
97170	Reiten lernen
97171	Euer erstes Pferd
97173	Magie des Schwarzschlunds
97174	Ein würdiges Unterfangen
97175	Notwendiges Opfer
97176	Der Exorzismus des Schreckenstals
97177	Gnadenakt
97178	Ott aus Tarrens Mühle
97179	Materialsammlung
97180	Otts feinste Arbeit
97184	Das Orakel der Anrufung
97186	Mit Mana angereichertes Pferdefutter
97188	Reiten lernen
97194	Reiten lernen
97196	Das Auge des Kältebringers
97197	Fragment der Feuerlande
97198	Magie des Schwarzschlunds
97200	Reiten lernen
97203	Reiten lernen
97204	Reiten lernen
97205	Reiten lernen
97220	Philmors Bitte
97222	Torhauswaren
97223	Blutkrallenmatriarchin
97225	Vergessene Loagötzen
97234	Lesezimmer
97236	Fangzahn von Githyiss
97237	Regalverlesen
97242	Yelmaks Mischmasch
97243	Ruf des Feuers
97244	Ruf des Feuers
97245	Ruf des Feuers
97246	Mahlzeit oder Spielzeit
97249	Lieblingsessen
97250	Falsch verurteilt, angemessen vergolten
97253	Teile und Stücke
97257	Ruf des Feuers
97263	Post ist da!
97264	Den Splitterzahn ziehen
97265	Zürnt den Zornsäern
97275	Whuut Ding will Weile haben
97277	Grund und Gozwin
97279	Verlorene Waffen
97281	Ein Sturm braut sich zusammen
97282	Elektrisierende Aussichten
97284	Vahlarriels Rache
97286	Forscherzugang
97287	Geschickte Verhandlungen
97289	Endlose Qual
97290	Endlose Qual
97291	Endlose Qual
97292	Endlose Qual
97319	Ein Cousin in der Ferne
97326	Felsen zum Faulenzen
97327	Schwarzschlundbeutel
97328	Alles von Wert
97329	Wo ist der Schlüssel?
97331	Zimmix' große Flucht
97332	Zweimal enttäuschtes Vertrauen
97378	Spiegelschuppe
97386	Die Offensive von Grom'gol
97403	Zweiköpfige Verwüster
97404	Das Los der Matriarchinnen
97405	Lärmbeschwerden
97411	Ein aufrichtiges Angebot
97412	Die angemessene Entlohnung
97413	Anthions Abschiedsworte
97420	Verringerung, Verwertung, Versöhnung
97447	Ein aufrichtiges Angebot
97448	Die angemessene Entlohnung
97453	Schönheitsschnitt
97485	Traditionen von Thunder Bluff
97490	Hitzeschutz von Hagelschuft
97530	Was die Dünenbrecher stahlen
97534	Ein schmutziges Geschäft
97536	Gnomischer Müll
97538	Pigmente für Farben
97539	Am seidenen Faden
97540	Oase
97558	Häute, Bälge, Membranen
97617	Sicherheitskontrolle
97663	Vorräte und Forscherdrang
97883	Das Ende der Dunklen Horde
97891	Zügige Tranklieferung
97894	Geschäfte in Auberdine
97899	Grundlagen des Zeltens: Alchimie
97900	Grundlagen des Zeltens: Schmiedekunst
97901	Grundlagen des Zeltens: Verzauberkunst
97902	Grundlagen des Zeltens: Ingenieurskunst
97903	Grundlagen des Zeltens: Erste Hilfe
97904	Grundlagen des Zeltens: Angeln
97905	Grundlagen des Zeltens: Kräuterkunde
97906	Grundlagen des Zeltens: Lederverarbeitung
97907	Grundlagen des Zeltens: Bergbau
97908	Grundlagen des Zeltens: Kürschnerei
97914	Neue Horizonte
97915	Grundlagen des Zeltens: Alchimie
97916	Grundlagen des Zeltens: Schmiedekunst
97917	Grundlagen des Zeltens: Verzauberkunst
97918	Grundlagen des Zeltens: Ingenieurskunst
97919	Grundlagen des Zeltens: Erste Hilfe
97920	Grundlagen des Zeltens: Angeln
97921	Grundlagen des Zeltens: Kräuterkunde
97922	Grundlagen des Zeltens: Lederverarbeitung
97923	Grundlagen des Zeltens: Bergbau
97924	Grundlagen des Zeltens: Kürschnerei
97925	Grundlagen des Zeltens: Schneiderei
97926	Auf sich allein gestellt
97927	Grundlagen des Zeltens: Alchimie
97928	Grundlagen des Zeltens: Schmiedekunst
97929	Grundlagen des Zeltens: Verzauberkunst
97931	Grundlagen des Zeltens: Erste Hilfe
97932	Grundlagen des Zeltens: Angeln
97933	Grundlagen des Zeltens: Kräuterkunde
97934	Grundlagen des Zeltens: Lederverarbeitung
97935	Grundlagen des Zeltens: Bergbau
97936	Grundlagen des Zeltens: Kürschnerei
97938	Grundlagen des Zeltens: Alchimie
97939	Grundlagen des Zeltens: Schmiedekunst
97940	Grundlagen des Zeltens: Verzauberkunst
97941	Grundlagen des Zeltens: Ingenieurskunst
97942	Grundlagen des Zeltens: Erste Hilfe
97943	Grundlagen des Zeltens: Angeln
97944	Grundlagen des Zeltens: Kräuterkunde
97946	Grundlagen des Zeltens: Lederverarbeitung
97948	Grundlagen des Zeltens: Bergbau
97949	Grundlagen des Zeltens: Kürschnerei
97950	Grundlagen des Zeltens: Schneiderei
97951	Grundlagen des Zeltens: Alchimie
97952	Grundlagen des Zeltens: Schmiedekunst
97953	Grundlagen des Zeltens: Verzauberkunst
97954	Grundlagen des Zeltens: Ingenieurskunst
97955	Grundlagen des Zeltens: Erste Hilfe
97956	Grundlagen des Zeltens: Angeln
97957	Grundlagen des Zeltens: Kräuterkunde
97958	Grundlagen des Zeltens: Lederverarbeitung
97959	Grundlagen des Zeltens: Bergbau
97960	Grundlagen des Zeltens: Kürschnerei
97961	Grundlagen des Zeltens: Schneiderei
97963	Grundlagen des Zeltens: Alchimie
97964	Grundlagen des Zeltens: Schmiedekunst
97965	Grundlagen des Zeltens: Erste Hilfe
97967	Grundlagen des Zeltens: Angeln
97968	Grundlagen des Zeltens: Kräuterkunde
97969	Grundlagen des Zeltens: Lederverarbeitung
97970	Grundlagen des Zeltens: Bergbau
97971	Grundlagen des Zeltens: Kürschnerei
97972	Grundlagen des Zeltens: Schneiderei
97973	Grundlagen des Zeltens: Schneiderei
97977	Ruf der Natur
97979	Das Geschenk der Göttin
97985	Donnernde Herzen
97987	Der Hohe Orden von Stormwind
97988	Die Windformer von Orgrimmar
98013	Wachsende Streitmacht
98021	Reise zur Späherkuppe
98024	Reise nach Crossroads
98025	GEUSCHT: Jai'vhanel
98027	Leuchtende Mondsichelhalskette
98042	Ein Blick in den Abgrund
98046	Krone der Erde
98059	Die Hamsterer von Hillsbrad
98065	Krone der Erde
98067	Die Augen der Schildwache
98069	Gestohlene Vorräte vom Freiwindposten
98070	Ausgekreischt
98071	Brauerhandel
98072	Krokis der Himmel
98093	Das Feld säubern
98094	Späherunterstützung
98095	Nützliche Vorteile
98096	Pflichtbewusste Schwestern
98155	Makellose Pestfleckenpelze
98156	Paket mit makellosen Fellen
98189	Die Statue zurückbringen
98190	Ein Freund der Familie
98191	Ein Freund der Familie
98192	Vorsichtig häuten
98197	Kriegsbeute
98203	Hexendoktor Ti'ik
98205	Welpenplage
98208	Blüte der Himmel
98209	Blüte der Himmel
98215	Wie Schuppen von den Augen
98216	Unsere Gegenwart verstehen
98219	Der beschämte Lieutenant
98221	Aus der Asche
98223	Macht der Gewohnheit
98230	Dieses Land war ihr Land
98231	Wirkstoff
98233	Schwert im Schleim
98240	Purpurrote Kistenlieferung
98245	Scharfzahnschneiderei
98246	Harte Zeiten
98251	Keine Rückkehr
98252	Ein Leerenpfad
98282	Alchimistische Gefahren
98283	Gemetzel
98284	Grundlagen des Zeltens: Verzauberkunst
98285	Grundlagen des Zeltens: Ingenieurskunst
98286	Grundlagen des Zeltens: Verzauberkunst
98291	Tod den Dragonmaw
98293	Erzwungene Abrüstung
98297	Den Kreislauf durchbrechen
98298	Arugals Torheit
98299	Die Ausbreitung eindämmen
98300	Nachricht an Ironforge
98310	Ein Blick in unsere Zukunft
98313	Zur weiteren Untersuchung
98319	Sichert den Pass
98321	Flintfires Lieferung
98322	Sichert den Pass
98323	Sichert den Pass
98325	Blut und Donner
98326	Eisheuler
98340	Der große Katzengeist
98341	Der Große windgetragene Katzengeist
98342	Der große Katzengeist
98362	Nach Thunder Bluff
98386	Althers Mühle
98387	Die Blockade der Blackrock
98389	Ein Licht in der Dunkelheit
98391	Die Schwesternschaft von Elune
98392	Dunkel auf der Lichtung
98393	Der große Katzengeist
98394	Der große Katzengeist
98396	Der große Katzengeist
98397	Auf nach Darnassus
98398	Der Orakelbaum
98403	Krankhafter Hass
98404	Der Große windgetragene Katzengeist
98405	Der große Katzengeist
98407	Machtdemonstration
98417	Auf dem Pfad der Rache
98418	Geteilte Wut
98423	Das Abkommen des Einvernehmens
98424	Fizsprockets Notizen
98427	Schluss damit!
98430	Die Langläufer
98435	Thunderhorns Bericht
98459	Tugendhaft? Von wegen!
98461	Unerwiderte Liebe
98462	Schleier der Winterwildnis
98463	Empfehlung des Hauses
98477	Instabile Magie
98512	Auftragsmörder der Al'Aketh
98545	Leonids Brief
98574	Geheiligtes Memorandum
98575	Besudelte Tafel
98576	Glyphenpergament
98581	Archaische Rune
98601	Ein schwieriger Pfad
98731	Segen des großen Katzengeistes
98738	Segen des großen windgetragenen Katzengeistes
98739	Segen des großen Katzengeistes
98815	Hochlandbälge
98824	Prähistorisches Prisma
98887	Konflikt auf den Darkspear-Inseln
98889	Konflikt auf den Darkspear-Inseln
98891	Konflikt auf den Darkspear-Inseln
98893	Konflikt auf den Darkspear-Inseln
98895	Kampf um die Darkspear-Inseln
98897	Kampf um die Darkspear-Inseln
98899	Kampf um die Darkspear-Inseln
98901	Kampf um die Darkspear-Inseln
98903	Die Schlacht um die Darkspear-Inseln!
98904	Die Schlacht um die Darkspear-Inseln!
98905	Die Schlacht um die Darkspear-Inseln!
98906	Die Schlacht um die Darkspear-Inseln!
98907	Die Schlacht um die Darkspear-Inseln!
98908	Die Schlacht um die Darkspear-Inseln!
99046	Die verlorene Botin
99047	Noch nicht tot
99048	Hand vermisst
99049	Bedrohung von unten
99050	Gaben des Großen Baums
99051	Bedrohung von unten
99052	Bedrohung von unten
99053	Flucht aus Ban'ethil
99073	Leidlinderung
99079	Langläuferin Malah
99080	Vertreibt sie
99081	Schwieriges Unterfangen
99082	Der Oberhäuptling
99101	Unser uralter Feind
99108	Sparringskampf
99123	Verloren in den Schatten
99127	Schlechtes Netz
99128	Eine schleimige Bedrohung
99129	Ein Problem, ein Mann, eine Lösung
99130	Ein verlockendes Angebot
99131	Ein Köder für Erfolg
99134	Disziplin
99141	Geduld
99142	Grabkraut
99143	Glitschiger Glitzerkram
99144	Auf der Suche nach Sicherheit
99152	Wie oben, so auch unten
99153	Das Eine, das entkam
99156	Patrouille zur Rückendeckung
99158	Dämmerung in den Bergen
99159	Auf der Suche nach Wärme
99160	Raufreifraserei
99161	Raufreifraserei
99162	Heimtückische Kälte
99187	Das Reliquiar von Tyr
99193	Spendet Magiestoff
99194	Spendet Runenstoff
99196	Spendet Wolle
99198	Spendet Magiestoff
99199	Spendet Runenstoff
99202	Schnell wie der Wind
99203	Schnell wie der Wind
99204	Schnell wie der Wind
99205	Schnell wie der Wind
99208	Schnell wie der Wind
99209	Schnell wie der Wind
99210	Eine epische Fortbewegungsmethode
99214	Eine epische Fortbewegungsmethode
99215	Eine epische Fortbewegungsmethode
99217	Eine epische Fortbewegungsmethode
99257	Ein Herz aus Kristall
99258	Manamanie
99260	Fillions Mission
99411	Kyle wird vermisst!
99435	Die große Maskerade
99670	Rückkehr zu Jereman
]]
ns.NAMES.n_loc = [[
3	Fleischfresser
6	Koboldgezücht
36	Erntegolem
38	Rohling der Defias
40	Koboldminenarbeiter
46	Murlocfutterwühler
48	Skelettkrieger
68	Stadtwache von Stormwind
80	Koboldhilfsarbeiter
92	Felselementar
94	Taschendieb der Defias
95	Schmuggler der Defias
97	Wicht der Flusspfoten
98	Zuchtmeister der Flusspfoten
114	Erntebehüter
115	Ernteschnitter
117	Gnoll der Flusspfoten
118	Streuner
121	Pfadpirscher der Defias
122	Straßenräuber der Defias
124	Schläger der Flusspfoten
126	Murlocküstenläufer
127	Murlocgezeitenjäger
171	Murlockrieger
202	Skelettschrecken
203	Skelettmagier
205	Dunkelläufer der Nachtheuler
206	Faulreißer der Nachtheuler
210	Knochenkauer
212	Krieger der Splitterfäuste
213	Ausgehungerter Terrorwolf
215	Nachtläufer der Defias
219	Burgwart Lomar
228	Avette Felwood
232	Bauer Ray
233	Bauer Saldean
237	Bauer Furlbrow
239	Grimbooze Donnerbräu
241	Remy "Zweifach"
244	Mutter Stonefield
246	Tantchen Bernice Stonefield
248	Oma Stonefield
257	Koboldtagelöhner
261	Wache Thomas
264	Kommandantin Althea Ebonlocke
266	Wiley der Schwarze
267	Amtmann Daltry
272	Küchenchef Grual
273	Schankwart Smitts
289	Calvinius
295	Gastwirt Farley
297	Verwalter Folsom
302	Die blinde Mary
332	Meister Mathias Shaw
341	Großknecht Oslow
343	Küchenchefin Breanna
344	Magistrat Solomon
346	Barkeeper Daniels
375	Priesterin Anetta
376	Hohepriesterin Laurena
377	Priesterin Josetta
381	Dockmeister Baren
422	Murlocfleischfresser
423	Bastard der Rotkammgnolle
424	Wilderer der Rotkammgnolle
426	Schläger der Rotkammgnolle
429	Dunkelwirker der Schattenfelle
430	Mystiker der Rotkammgnolle
431	Töter der Schattenfelle
432	Schläger der Schattenfelle
433	Gnoll der Schattenfelle
434	Tollwütiger Gnoll der Schattenfelle
435	Held der Blackrock
437	Renegat der Blackrock
440	Grunzer der Blackrock
442	Tarantel
445	Alpha der Rotkammgnolle
446	Berster der Rotkammgnolle
449	Knöchelhauer der Defias
452	Bandit der Flusspfoten
453	Mystiker der Flusspfoten
456	Schwaches Murlocorakel
458	Murlocjäger
464	Wache Parker
467	Der Verräter der Defias
474	Abtrünniger Hexer der Defias
475	Koboldtunnelgräber
476	Koboldgeomant
478	Kundschafter der Flusspfoten
480	Rostiger Erntegolem
485	Kundschafter der Blackrock
491	Rüstmeister Lewis
500	Späher der Flusspfoten
501	Kräuterkundiger der Flusspfoten
504	Fallensteller der Defias
505	Große Tarantel
513	Murlocnetzer
514	Schmied Argus
515	Murlocräuber
517	Murlocorakel
524	Felsnischeneber
531	Skelettsatanskreatur
533	Schattenwirker der Nachtheuler
539	Zwerggiftweberspinne
545	Murlocgezeitenrufer
548	Schwacher Murlocgezeitenrufer
565	Tollwütiger Terrorwolf
568	Krieger der Schattenfelle
570	Hirnfresser
576	Behüterin Ladimore
578	Murlocspäher
580	Zwangsarbeiter der Rotkammgnolle
588	Späher der Bloodscalp
589	Plünderer der Defias
590	Ausplünderer der Defias
595	Jäger der Bloodscalp
597	Berserker der Bloodscalp
604	Seuchenverbreiter
615	Fährtenleser der Blackrock
628	Schwarzer Verheerer
639	Edwin van Cleef
660	Hexendoktor der Bloodscalp
669	Jäger der Skullsplitter
670	Hexendoktor der Skullsplitter
671	Kopfjäger der Bloodscalp
674	Akkordminenarbeiter der Venture Co.
678	Raufer der Mosh'Ogg
679	Schamane der Mosh'Ogg
681	Junger Schlingendorntiger
682	Schlingendorntiger
683	Junger Panther
684	Schattentatzenpanther
685	Schlingendornraptor
686	Schmetterschwanz
687	Dschungelpirscher
689	Kristallrückenbasilisk
690	Kaltaugenbasilisk
691	Geringer Wasserelementar
701	Mystiker der Bloodscalp
702	Aasfresser der Bloodscalp
706	Trollwelpe der Frostmane
707	Trogg der Felsenkiefer
708	Kleiner Klippeneber
709	Kriegstreiber der Mosh'Ogg
710	Zauberkundiger der Mosh'Ogg
712	Hauer der Rotkammgnolle
718	Sire S. J. Erlgadin
724	Bulliger Trogg der Felsenkiefer
732	Murloclauerer
735	Murlocbachläufer
738	Gefreiter Thorsen
739	Bruder Nimetz
740	Halbwüchsiger Welpe
744	Grüne Bannschuppe
747	Marschenmurloc
750	Marschentintenspucker
751	Marschenfleischfresser
752	Marschenorakel
755	Matschlauerer der Verirrten
759	Jäger der Verirrten
760	Matschkrabbler der Verirrten
764	Sumpfwandler
767	Sumpfjaguar
769	Todesstoßtarantel
781	Kopfjäger der Skullsplitter
783	Berserker der Skullsplitter
785	Skelettwärter
787	Skelettheiler
819	Diener von Ilgalar
822	Junger Waldbär
824	Buddler der Defias
840	Behüter Backus
853	Gebirgsjäger von Coldridge
858	Trauerspinner
878	Späher Galiaan
888	Behüter Dodds
889	Oger der Splitterfäuste
892	Zuchtmeister der Splitterfäuste
898	Worg der Nachtheuler
900	Büttel Conacher
903	Wache Howe
909	Nachtklinge der Defias
910	Verzauberer der Defias
918	Osborne der Nachtmensch
920	Besudelter Nachtheuler
923	Junger schwarzer Verheerer
925	Bruder Sammuel
927	Bruder Wilhelm
937	Kurzens Dschungelkämpfer
938	Kurzens Kommandosoldat
939	Kurzens Elitesoldat
940	Kurzens Medizinmann
941	Kurzens Kopfschrumpfer
946	Novize der Frostmane
950	Sumpfredner
951	Bruder Paxton
952	Bruder Neals
978	Kurzens Stabschef
1007	Gnoll der Moosfelle
1008	Bastard der Moosfelle
1010	Moorläufer der Moosfelle
1011	Fallensteller der Moosfelle
1012	Schläger der Moosfelle
1015	Hochlandraptor
1016	Hochlandschmetterschwanz
1017	Hochlandsensenklaue
1018	Hochlandscharfzahn
1019	Alter Scharfzahn
1020	Scheckiger Raptor
1021	Scheckiger Kreischer
1022	Scheckige Sensenklaue
1023	Scheckiger Scharfzahn
1024	Murloc der Blaukiemen
1025	Pfützenspringer der Blaukiemen
1028	Matschkrabbler der Blaukiemen
1031	Purpurroter Brühschlammer
1033	Monströser Brühschlammer
1034	Räuber der Dragonmaw
1040	Moorkrabbler
1043	Verirrter Welpe
1051	Dunkeleisenzwerg
1052	Saboteur der Dunkeleisenzwerge
1053	Tunnelgräber der Dunkeleisenzwerge
1054	Demolierer der Dunkeleisenzwerge
1057	Knochenwärter der Dragonmaw
1064	Grunzer von Grom'gol
1069	Purpurroter Welpe
1071	Longbraid der Grimmige
1077	Ausgrabungsleiter Whelgar
1082	Sägezahnkrokilisk
1083	Murlocküstenschläger
1084	Junger Sägezahnkrokilisk
1085	Alter Schlingendorntiger
1089	Gebirgsjäger Cobbleflint
1090	Gebirgsjäger Wallbang
1091	Gebirgsjäger Gravelgaw
1093	Chefingenieur Hinderweir VII.
1094	Minenarbeiter der Venture Co.
1096	Geologe der Venture Co.
1108	Nebeltalgorilla
1110	Skeletträuber
1111	Egelpirscher
1115	Schädelhauer der Felsenkiefer
1116	Wegelagerer der Felsenkiefer
1117	Knochenknacker der Felsenkiefer
1118	Kreuzbrecher der Felsenkiefer
1120	Troll der Frostmane
1122	Balgabzieher der Frostmane
1123	Kopfjäger der Frostmane
1126	Großer Klippeneber
1127	Alter Klippeneber
1131	Winterwolf
1134	Junger Wendigo
1139	Magistrat Bluntnose
1142	Schläger der Mosh'Ogg
1144	Hexendoktor der Mosh'Ogg
1151	Salzwasserkrokilisk
1157	Verfluchter Seemann
1158	Verfluchter Marinesoldat
1161	Splittersteintrogg
1162	Späher der Splittersteintroggs
1163	Schädelhauer der Splittersteintroggs
1164	Knochenknacker der Splittersteintroggs
1165	Geomant der Splittersteintroggs
1166	Seher der Splittersteintroggs
1167	Buddler der Splittersteintroggs
1169	Aufrührer der Dunkeleisenzwerge
1172	Gezücht der Tunnelratten
1173	Späher der Tunnelratten
1174	Geomant der Tunnelratten
1175	Buddler der Tunnelratten
1178	Oger der Mo'grosh
1179	Vollstrecker der Mo'grosh
1180	Schläger der Mo'grosh
1182	Bruder Anton
1185	Holzlauerer
1187	Daryl der Jüngling
1188	Ergrauter Schwarzbär
1192	Alter Bergeber
1193	Lochfrenzy
1194	Bergbussard
1196	Eisklauenbär
1197	Schamane der Splittersteintroggs
1199	Halbwüchsiger Schneeleopard
1201	Schneeleopard
1206	Knirscher
1207	Muskelprotz
1211	Lepragnom
1212	Bischof Farthing
1215	Alchimist Mallory
1218	Kräuterkundige Pomeroy
1236	Koboldbuddler
1239	Erster Maat Fitzsimmons
1244	Rethiel der Sumpfhüter
1247	Gastwirt Belm
1251	Feuertreiber der Splitterfäuste
1253	Vater Gavin
1254	Großknecht Stonebrow
1256	Steinbruchmeister Thesten
1267	Ragnar Donnerbräu
1270	Stinkender Leichnam
1284	Erzbischof Benedictus
1340	Gebirgsjäger Kadrell
1342	Gebirgsjäger Rockgar
1343	Gebirgsjäger Stormpike
1344	Ausgrabungsleiter Ironband
1356	Ausgrabungsleiter Stormpike
1374	Rejold Gerstenbräu
1375	Marleth Gerstenbräu
1397	Seher der Frostmane
1418	Räuber der Blaukiemen
1423	Wache von Stormwind
1426	Minenarbeiter der Flusspfoten
1434	Wachposten von Menethil
1435	Zardeth von den Blackclaw
1442	Helgrum der Hurtige
1444	Bruder Kristoff
1464	Gastwirt Helbrek
1495	Todeswache Linnea
1496	Todeswache Dillinger
1499	Magistrat Sevren
1501	Hirnloser Zombie
1502	Elender Zombie
1504	Junger Nachtweber
1505	Nachtweber
1506	Scharlachroter Konvertit
1507	Scharlachroter Initiand
1515	Exekutor Zygand
1518	Apotheker Johaan
1519	Todeswache Simmer
1520	Klappernder Skelettsoldat
1523	Trümmerschädelsoldat
1525	Faulender Toter
1526	Verheerter Kadaver
1527	Hungernder Toter
1529	Blutender Schrecken
1530	Faulender Vorfahr
1532	Wandernder Geist
1534	Klagende Vorfahrin
1535	Scharlachroter Krieger
1536	Scharlachroter Missionar
1537	Scharlachroter Zelot
1538	Scharlachrotes Ordensmitglied
1540	Scharlachroter Vorposten
1543	Pfützenspringer der Finsterflossen
1548	Verfluchter Schattenhund
1549	Gefräßiger Schattenhund
1550	Donnerschwanzbasilisk
1551	Eisenkieferbasilisk
1554	Vampirnachtsauger
1555	Heimtückischer Nachtweber
1557	Alter Nebeltalgorilla
1558	Silberrückenpatriarch
1563	Schwadroneur der Blutsegelbukaniere
1564	Hexenmeister der Blutsegelbukaniere
1568	Totengräber Mordo
1569	Schattenpriester Sarvis
1570	Exekutor Arren
1652	Todeswache Burgess
1660	Scharlachrote Leibwache
1661	Novize Elreth
1674	Gnoll der Moderfelle
1675	Bastard der Moderfelle
1693	Lochkrokilisk
1696	Targorr der Schreckliche
1713	Alter Schattentatzenpanther
1718	Räuber der Felsenkiefer
1719	Aufseher Thelwater
1720	Bruegal Eisenfaust
1727	Tagelöhner der Defias
1738	Todeswache Terrence
1740	Todeswache Saltain
1742	Todeswache Bartholomew
1746	Todeswache Cyrus
1748	Hochlord Bolvar Fordragon
1755	Marzon die Stille Klinge
1767	Schredder der Finsterflossen
1768	Gezeitenjäger der Finsterflossen
1769	Moonrage-Weißskalp
1770	Moonrage-Dunkelläufer
1772	Lichtungsläufer der Moderfelle
1780	Moospirscher
1781	Nebelkrabbler
1782	Moonrage-Dunkelseele
1783	Skelettschinder
1784	Skelettzauberhexer
1785	Skelettschrecker
1787	Skeletthenker
1791	Sabbernder Ghul
1793	Faulender Ghul
1796	Eiskalter Ghul
1802	Hungerndes Gespenst
1804	Klagender Tod
1806	Böser Brühschleimer
1808	Verschlingender Brühschlammer
1812	Faulendes Ungetüm
1815	Kranker Schwarzbär
1816	Kranker Grizzly
1817	Kranker Wolf
1822	Giftnebellauerer
1826	Scharlachroter Magier
1831	Scharlachroter Jäger
1833	Scharlachroter Ritter
1842	Hochlord Taelan Fordring
1854	Hohepriester Thel'danis
1865	Räuber von Rabenklaue
1866	Sklave von Rabenklaue
1867	Lehrling von Dalaran
1868	Diener von Rabenklaue
1869	Held von Rabenklaue
1883	Scharlachroter Tagelöhner
1884	Scharlachroter Holzfäller
1888	Behüter von Dalaran
1889	Hexer von Dalaran
1890	Klapperndes Skelett
1907	Forscher der Naga
1908	Orakel der Finsterflossen
1909	Seepirscher der Finsterflossen
1912	Beschützer von Dalaran
1913	Wärter von Dalaran
1914	Magier von Dalaran
1915	Herbeizauberer von Dalaran
1922	Grauer Forstwolf
1923	Blutschnauzenworg
1931	Gefangener Scharlachroter Zelot
1934	Bauer von Tirisfal
1935	Landarbeiter von Tirisfal
1937	Apotheker Renferrel
1940	Seuchenwirker der Moderfelle
1941	Grabräuber der Moderfelle
1942	Wilder der Moderfelle
1943	Tobendes Moderfell
1949	Diener von Azora
1952	Hochexekutor Hadrec
1953	Seeschleicher
1955	Seekrabbler
1956	Alter Seekrabbler
1957	Küstenkrabbler der Finsterflossen
1958	Gezeitenrufer der Finsterflossen
1959	Gebirgsjäger Gerstenbräu
1965	Gebirgsjäger Thalos
1973	Wächter von Rabenklaue
1974	Zwangsarbeiter von Rabenklaue
1978	Todespirscher Erland
1984	Junger Disteleber
1985	Disteleber
1986	Waldweberspinne
1996	Strigidkreischer
1998	Waldweberlauerer
2002	Frecher Grimmling
2003	Schattengrimmling
2004	Dunkler Grimmling
2005	Heimtückischer Grell
2008	Krieger der Knarzklauen
2009	Schamane der Knarzklauen
2010	Verteidiger der Knarzklauen
2011	Augur der Knarzklauen
2012	Pfadfinder der Knarzklauen
2013	Rächer der Knarzklauen
2015	Harpyie der Blutfedern
2017	Schurkin der Blutfedern
2021	Matriarchin der Blutfedern
2022	Bäumling
2027	Bäumlingtrampler
2029	Morastbäumling
2030	Alter Bäumling
2031	Junger Nachtsäbler
2032	Räudiger Nachtsäbler
2039	Ursal der Raufer
2043	Pirschender Nachtsäbler
2053	Hagerer Flüchtling
2054	Kränklicher Flüchtling
2055	Apothekermeister Faranell
2058	Todespirscherin Faerleia
2060	Ratsherr Smithers
2079	Konservator Ilthalaine
2081	Schildwache Kyra Starsong
2089	Riesiger Sumpflandkrokilisk
2102	Grunzer der Dragonmaw
2103	Späher der Dragonmaw
2121	Schattenpriester Allister
2123	Dunkler Kleriker Duesten
2129	Dunkler Kleriker Beryl
2151	Mondpriesterin Amara
2152	Wegelagerer der Knarzklauen
2155	Schildwache Shayla Nightbreeze
2156	Gesprungener Golem
2164	Tollwütiger Distelbär
2165	Ergrauter Distelbär
2167	Pfadfinder der Schwarzfelle
2168	Krieger der Schwarzfelle
2169	Totemiker der Schwarzfelle
2170	Ursa der Schwarzfelle
2176	Verfluchte Hochgeborene
2177	Zuckender Hochgeborener
2178	Klagende Hochgeborene
2179	Wellenreiter der Sturmschuppen
2180	Sirene der Sturmschuppen
2181	Myrmidone der Sturmschuppen
2182	Zauberhexerin der Sturmschuppen
2183	Krieger der Sturmschuppen
2187	Alter Dunkelküstendrescher
2189	Übler Grimmling
2190	Wilder Grell
2198	Ausrufer Goodman
2203	Seher der Grauflossen
2211	Gefangener Gebirgsjäger
2214	Todespirscherin Lesh
2215	Hochexekutorin Darthalia
2216	Apotheker Lydon
2237	Mondpirscherpatriarch
2240	Schleicher des Syndikats
2241	Dieb des Syndikats
2242	Spion des Syndikats
2243	Wachposten des Syndikats
2244	Schattenmagier des Syndikats
2246	Auftragsmörder des Syndikats
2247	Vollstrecker des Syndikats
2248	Höhlenyeti
2249	Wilder Yeti
2250	Bergyeti
2251	Riesenyeti
2252	Crushridge-Oger
2253	Crushridge-Schläger
2254	Crushridge-Raufer
2260	Schurke des Syndikats
2261	Wachmann des Syndikats
2265	Schmiedelehrling von Hillsbrad
2266	Bauer von Hillsbrad
2267	Arbeiter von Hillsbrad
2268	Fußsoldat von Hillsbrad
2269	Minenarbeiter von Hillsbrad
2270	Wachposten von Hillsbrad
2271	Schildwache von Dalaran
2276	Magistrat Henry Maleb
2277	Meister der Lehren Dibbs
2285	Graf Remington Ridgewell
2287	Crushridge-Kriegstreiber
2304	Captain Eisenberg
2305	Großknecht Bonds
2318	Schattenmagier der Arguswacht
2319	Hexer des Syndikats
2324	Windsprecher der Schwarzfelle
2333	Handlanger Valik
2335	Magistrat Burnside
2336	Fanatikerin des dunklen Strangs
2339	Twilight-Rohling
2344	Gebirgsjäger von Dun Garok
2345	Scharfschütze von Dun Garok
2346	Priester von Dun Garok
2348	Alter Mooskrabbler
2349	Riesiger Mooskrabbler
2350	Waldmooskrabbler
2352	Gastwirt Anderson
2358	Beschwörer von Dalaran
2359	Elementarsklave
2360	Landarbeiter von Hillsbrad
2366	Barkeeper Kelly
2368	Küstenpirscher der Säbelflossen
2369	Küstenjäger der Säbelflossen
2371	Sirene der Säbelflossen
2372	Gnoll der Morastschnauzen
2373	Schamane der Morastschnauzen
2374	Matschkrabbler der Fetzenflossen
2375	Küstenläufer der Fetzenflossen
2376	Orakel der Fetzenflossen
2377	Gezeitenjäger der Fetzenflossen
2384	Verhungernder Berglöwe
2386	Wache von Southshore
2387	Ratsherr von Hillsbrad
2388	Gastwirt Shay
2403	Bauer Getz
2404	Schmied Verringtan
2405	Todeswache von Tarrens Mühle
2406	Berglöwe
2407	Titanischer Berglöwe
2418	Todeswache Samsa
2419	Todeswache Humbert
2429	Novize Thaivand
2430	Küchenchef Jessen
2431	Kerkermeister Borhuin
2437	Bewahrer Bel'varil
2448	Amtmann Horatio Whitesteed
2449	Bürger Wilkes
2450	Minenarbeiter Hackett
2451	Bäuerin Kalaba
2464	Kommandant Aggro'gosh
2465	Scharfseher Mok'thardin
2487	Flottenmeister Seehorn
2490	Erster Maat Crazz
2494	Freibeuter Bloads
2500	Kapitän Hecklebury Smotts
2501	Seewolf MacKinley
2502	Zitterhand Phillipe
2503	Großknecht von Hillsbrad
2505	Salzwasserschnappkiefer
2521	Blaumähnengorilla
2522	Jagueropirscher
2542	Catelyn die Klinge
2543	Erzmagier Ansirem Runeweaver
2546	Flottenmeister Firallon
2548	Käpt'n Kielhol
2550	Kapitän Stillwasser
2554	Axtwerfer der Witherbark
2555	Hexendoktor der Witherbark
2556	Kopfjäger der Witherbark
2557	Schattenjäger der Witherbark
2558	Berserker der Witherbark
2561	Hochlandfleischpirscher
2562	Oger der Felsfäuste
2564	Vollstrecker der Felsfäuste
2566	Schläger der Felsfäuste
2567	Magus der Felsfäuste
2569	Raufer der Felsfäuste
2570	Schamane der Felsfäuste
2571	Lord der Felsfäuste
2572	Kobold der Trockenstoppel
2573	Feldvermesser der Trockenstoppel
2574	Buddler der Trockenstoppel
2581	Miliz der Dabyries
2582	Hilfsarbeiter der Dabyries
2586	Straßenräuber des Syndikats
2587	Pfadpirscher des Syndikats
2588	Streuner des Syndikats
2589	Söldner des Syndikats
2590	Herbeizauberer des Syndikats
2592	Rumpelnder Verbannter
2595	Räuber der Säbelflossen
2596	Zauberhexerin der Säbelflossen
2616	Freibeuter Groy
2618	Peon von Hammerfall
2619	Grunzer von Hammerfall
2621	Wächter von Hammerfall
2634	Prinzessin Poobah
2640	Hexendoktor der Vilebranch
2643	Berserker der Vilebranch
2645	Schattenjäger der Vilebranch
2646	Bluttrinker der Vilebranch
2647	Seelenfresser der Vilebranch
2648	Aman'zasiwache der Vilebranch
2649	Skalpierer der Witherbark
2650	Zelot der Witherbark
2651	Balgabzieher der Witherbark
2652	Giftmischer der Witherbark
2655	Grüner Schlamm
2656	Jadegrüner Brühschlammer
2686	Brutwache der Witherbark
2692	Hochtalspäher
2693	Hochtalschütze
2705	Braumeister Bilger
2708	Erzmagier Malin
2716	Wyrmjäger der Staubspeier
2717	Raufer der Staubspeier
2719	Lord der Staubspeier
2720	Ogermagier der Staubspeier
2723	Steingolem
2725	Brühender Welpe
2727	Klippenkojote
2728	Wilder Klippenkojote
2730	Tollwütiger Klippenkojote
2731	Kammpirscher
2734	Kammpirscherpatriarch
2735	Kleiner Felselementar
2736	Großer Felselementar
2739	Tunnelgräber der Schattenschmiede
2740	Dunkelwirker der Schattenschmiede
2742	Sänger der Schattenschmiede
2743	Krieger der Schattenschmiede
2760	Brennender Verbannter
2761	Schäumender Verbannter
2762	Donnernder Verbannter
2766	Lolo der Ausguck
2767	Erster Maat Nilzlix
2769	Kapitän Steelgut
2774	Doktor Draxlegauge
2782	Verwalter Alaric
2784	König Magni Bronzebeard
2785	Theldurin der Verirrte
2788	Lehrling Kryten
2790	Großsteinmetz Marblesten
2791	Wütender Felselementar
2831	Riesenbussard
2893	Knochenknacker der Steingrufttroggs
2910	Ausgrabungsleiter Ryedol
2911	Archäologe Flagongut
2912	Chefarchäologe Greywhisker
2913	Archäologin Hollee
2916	Historiker Karnik
2917	Ausgrabungsleiter Remtravel
2918	Berater Belgrum
2923	Räudige Silbermähne
2925	Silbermähnenheuler
2926	Silbermähnenpirscher
2929	Wilde Eulenbestie
2930	Schildwache Glynda Nal'Shea
2934	Bewahrer Bel'dugur
2949	Gerber der Bleichmähnen
2950	Kürschner der Bleichmähnen
2951	Wilderer der Bleichmähnen
2952	Stacheleber der Borstennacken
2953	Schamane der Borstennacken
2954	Kampfeber der Borstennacken
2956	Erwachsener Ebenenschreiter
2959	Präriepirscher
2962	Harpyie der Windfurien
2963	Windhexe der Windfurien
2964	Zauberhexerin der Windfurien
2965	Matriarchin der Windfurien
2966	Kampfeber
2967	Zentaur der Galak
2968	Kundschafter der Galak
2970	Sturzflieger
2975	Mietling der Venture Co.
2976	Hilfsarbeiter der Venture Co.
2978	Tagelöhner der Venture Co.
2979	Vorsteher der Venture Co.
2981	Häuptling Hawkwind
2982	Seher Graytongue
2984	Seher Wiserunner
2989	Buddler von Bael'dun
2990	Gutachter von Bael'dun
2991	Großmutter Hawkwind
2994	Vorfahrengeist
3047	Erzmagier Shymm
3084	Behüter von Thunder Bluff
3098	Scheckiger Eber
3099	Scheckiger Terroreber
3101	Übler Familiar
3102	Teufelspirscher
3107	Brandungskriecher
3110	Schaudermagenkrokilisk
3111	Stacheleber der Grimmhauer
3112	Späher der Grimmhauer
3113	Staubläufer der Grimmhauer
3114	Schlachtwache der Grimmhauer
3115	Harpyie der Staubschwingen
3116	Plünderin der Staubschwingen
3117	Wilde der Staubschwingen
3118	Sturmhexe der Staubschwingen
3119	Zwangsarbeiter der Kolkar
3120	Kundschafter der Kolkar
3121	Durotar-Tiger
3123	Blutkrallensensenschlund
3126	Gepanzerter Skorpid
3128	Matrose von Kul Tiras
3129	Marinesoldat von Kul Tiras
3130	Donnerechse
3131	Blitzechse
3144	Etrigg
3188	Meister Gadrin
3191	Koch Torka
3195	Rohling der Burning Blade
3196	Neophyt der Burning Blade
3197	Fanatiker der Burning Blade
3198	Lehrling der Burning Blade
3199	Kultist der Burning Blade
3206	Voodootroll
3207	Verhexter Troll
3209	Kriegerheldin Windfeather
3222	Kriegerheld Wildrunner
3232	Eindringling der Borstennacken
3233	Hüter des Wissens Raintotem
3238	Sturmechse
3252	Silithidschwärmer
3260	Wassersucher der Borstennacken
3261	Dornenwirker der Borstennacken
3263	Geomant der Borstennacken
3265	Jäger der Grimmhauer
3266	Verteidiger der Grimmhauer
3267	Wassersucher der Grimmhauer
3268	Dornenwirker der Grimmhauer
3269	Geomant der Grimmhauer
3276	Harpyie der Hexenschwingen
3277	Wildfeder der Hexenschwingen
3278	Töterin der Hexenschwingen
3280	Windruferin der Hexenschwingen
3282	Söldner der Venture Co.
3283	Vollstrecker der Venture Co.
3284	Zwangsarbeiter der Venture Co.
3285	Peon der Venture Co.
3286	Vorarbeiter der Venture Co.
3292	Braumeister Drohn
3297	Behüter von Sen'jin
3304	Meister Vornal
3374	Ausgräber von Bael'dun
3375	Großknecht von Bael'dun
3376	Soldat von Bael'dun
3377	Scharfschütze von Bael'dun
3378	Offizier von Bael'dun
3379	Haudrauf der Burning Blade
3380	Akolyt der Burning Blade
3381	Brigant der Südmeerfreibeuter
3382	Kanonier der Südmeerfreibeuter
3383	Halsabschneider der Südmeerfreibeuter
3384	Kaperer der Südmeerfreibeuter
3385	Marinesoldat von Theramore
3390	Apotheker Helbrim
3393	Captain Hellstieg
3416	Savannenmatriarchin
3419	Apothekerin Zamah
3421	Feegly der Verbannte
3430	Quetschzahn
3439	Wizzlecranks Schredder
3453	Werftmeister Dizzywig
3454	Kanonier Hecksler
3455	Kanonier Knoch
3456	Pfadfinder der Grimmhauer
3457	Schleicher der Grimmhauer
3458	Seher der Grimmhauer
3459	Kriegsberserker der Grimmhauer
3461	Oasenschnappkiefer
3516	Erzdruide Fandral Staghelm
3519	Schildwache Arynia Cloudsbreak
3520	Alte Emma
3566	Flachlandstreuner
3568	Nebel
3586	Minenarbeiter Johnson
3639	Schildwache Tysha Moonblade
3649	Thundris Windwirker
3657	Schildwache Elissa Starbreeze
3663	Delgren der Läuterer
3665	Kranführer Bigglefuzz
3669	Lord Kobrahn
3694	Schildwache Selarin
3711	Myrmidone der Rächerflossen
3712	Klingenschwanz der Rächerflossen
3713	Wellenreiter der Rächerflossen
3717	Zauberhexerin der Rächerflossen
3725	Kultist des dunklen Strangs
3732	Sucher der Verlassenen
3743	Krieger der Fäulnisklauen
3746	Höhlenbehüter der Fäulnisklauen
3749	Ursa der Fäulnisklauen
3750	Totemiker der Fäulnisklauen
3752	Schurke von Xavian
3754	Verräter von Xavian
3755	Teufelsanbeter von Xavian
3757	Höllenrufer von Xavian
3763	Schattenpirscher der Teufelshufe
3767	Schwindler der Herzschinder
3770	Schattenpirscher der Herzschinder
3772	Geringe Teufelswache
3774	Teufelstöter
3780	Schattendickichtmoosfresser
3783	Schattendickichtregenrufer
3789	Terrowulf-Fleischreißer
3799	Abtrünniger Druide
3806	Spitzel der Verlassenen
3807	Auftragsmörder der Verlassenen
3808	Dunkelpirscher der Verlassenen
3809	Ashenvalebär
3817	Schattenhornhirsch
3836	Gebirgsjägerin Pebblebitty
3872	Todeshöriger Captain
3880	Schildwache Melyria Frostschatten
3885	Schildwache Velene Starstrike
3886	Klingenklaue der Metzger
3891	Teronis' Leichnam
3917	Beschmutzter Wasserelementar
3919	Welkes Urtum
3921	Ursa der Distelfelle
3922	Totemiker der Distelfelle
3923	Höhlenbehüter der Distelfelle
3924	Schamane der Distelfelle
3925	Rächer der Distelfelle
3927	Wolfmeister Nandos
3932	Wache von Blutreißer
3934	Gastwirt Boorand Plainswind
3944	Priesterin der Rächerflossen
3945	Karawanenführer Ruzzgot
3974	Hundemeister Loksey
3977	Hochinquisitor Whitemane
3980	Raleigh der Andächtige
3983	Befrager Vishas
3989	Holzarbeiter der Venture Co.
3991	Roder der Venture Co.
3994	Bewahrer Albagorm
3995	Hexendoktor Jin'Zil
3999	Buddler der Scherwindmine
4003	Geomant der Scherwindmine
4004	Oberanführer der Scherwindmine
4005	Kluftmooskrabbler
4006	Kluftmoosnetzweber
4007	Kluftmoosgiftspucker
4008	Klippenstürmer
4013	Prachtschwingenhimmelsjäger
4020	Blutsaftbestie
4022	Harpyie der Blutfurien
4023	Wildfeder der Blutfurien
4024	Töterin der Blutfurien
4025	Wegelagerin der Blutfurien
4026	Windruferin der Blutfurien
4027	Sturmhexe der Blutfurien
4040	Höhlenpirscher
4046	Magatha Grimmtotem
4051	Cenarischer Botaniker
4053	Tochter des Cenarius
4054	Lachende Schwester
4057	Cenarius Sohn
4067	Mondlichtläufer
4079	Schildwache Thenysil
4093	Zänker der Galak
4094	Späher der Galak
4095	Raufer der Galak
4096	Windhetzerin der Galak
4097	Sturmruferin der Galak
4099	Marodeur der Galak
4100	Kreischende Harpyie
4101	Kreischende Wildfeder
4104	Kreischende Windruferin
4107	Steilhangflügeldrache
4119	Alte Wolkenschlange
4126	Klippenpirscher
4128	Fleischreißerpirscher
4130	Silithidsucher
4131	Silithideindringling
4133	Silithidschwarmdrohne
4147	Salzsteinbasilisk
4150	Salzsteinstarrer
4151	Salzsteinkristallhaut
4248	Pestfleckenhyäne
4249	Pestfleckenkläffer
4262	Schildwache von Darnassus
4274	Fenrus der Verschlinger
4275	Erzmagier Arugal
4278	Kommandant Springvale
4279	Odo der Blindseher
4323	Sengendes Jungtier
4324	Sengender Welpe
4328	Bannschuppe der Feuermähnen
4329	Späher der Feuermähnen
4331	Aschenschweif der Feuermähnen
4341	Staubsuhlerkrokilisk
4344	Scheckiger Staubsuhlerkrokilisk
4351	Blutsumpfraptor
4352	Blutsumpfkreischer
4356	Blutsumpfscharfzahn
4357	Blutsumpfschmetterschwanz
4358	Pfützenspringer der Schlammflossen
4359	Murloc der Schlammflossen
4360	Krieger der Schlammflossen
4361	Matschkrabbler der Schlammflossen
4362	Küstenläufer der Schlammflossen
4363	Orakel der Schlammflossen
4376	Graunebelspinne
4377	Graunebellauerer
4378	Graunebelremit
4379	Graunebelseidenspinner
4393	Säurehaltiger Sumpfbrühschlammer
4402	Matschpanzerschnappklaue
4403	Matschpanzerzange
4405	Matschpanzerklingenklaue
4415	Riesige Dunkelzahnspinne
4420	Oberanführer Rammhauer
4422	Agathelos der Tobende
4424	Aggem Dornfluch
4425	Blinder Jäger
4428	Todessprecher Jargba
4438	Speerbalg von Razorfen
4461	Krieger der Düsterkiemen
4463	Beschwörer der Blackrock
4466	Skalpierer der Vilebranch
4467	Sterndeuter der Vilebranch
4472	Spukvision
4474	Faulender Kadaver
4475	Verseuchter Zombie
4495	Gnomen-Boxenboss
4496	Goblin-Boxenboss
4500	Oberanführer Mok'Morokk
4542	Hochinquisitor Fairbanks
4543	Blutmagier Thalnos
4607	Vater Lankester
4618	Martek der Verbannte
4629	Rennstreckenleiter Zherin
4631	Werftmeister Lozgil
4632	Zentaur der Kolkar
4633	Späher der Kolkar
4634	Raufer der Kolkar
4636	Kampflord der Kolkar
4649	Windhetzer der Gelkis
4651	Erdenrufer der Gelkis
4652	Raufer der Gelkis
4653	Marodeur der Gelkis
4657	Windhetzer der Maraudine
4661	Rumpler der Gelkis
4663	Augur der Burning Blade
4664	Häscher der Burning Blade
4665	Adept der Burning Blade
4666	Teufelsanbeter der Burning Blade
4670	Schurke der Zornsäer
4671	Schwindler der Zornsäer
4672	Teufelsanbeter der Zornsäer
4673	Verräter der Zornsäer
4674	Schattenpirscher der Zornsäer
4675	Höllenrufer der Zornsäer
4695	Aasschrecken
4700	Gealterter Kodo
4711	Naga der Zackenkämme
4712	Zauberhexerin der Zackenkämme
4714	Myrmidone der Zackenkämme
4719	Meerhexe der Zackenkämme
4792	Sumpfauge Jarl
4832	Twilight-Lord Kelris
4834	Spitzel von Theramore
4842	Erdenrufer Halmgar
4921	Wache Byron
4944	Captain Garran Mumm
4947	Lieutenant von Theramore
4960	Bischof DeLavey
4964	Kommandant Samaul
4966	Gefreiter Hendel
4967	Erzmagier Tervosh
4979	Wache von Theramore
5057	Deserteur von Theramore
5083	Amtmann Lendry
5085	Wache der Späherwacht
5111	Gastwirt Firebrew
5184	Wachposten von Theramore
5204	Apothekerin Zinge
5229	Oger der Gordunni
5232	Schläger der Gordunni
5234	Raufer der Gordunni
5236	Schamane der Gordunni
5237	Ogermagier der Gordunni
5238	Kampfmeister der Gordunni
5240	Hexenmeister der Gordunni
5245	Wespe der Zukk'ash
5246	Arbeiter der Zukk'ash
5247	Tunnelgräber der Zukk'ash
5249	Bastard der Waldpfoten
5251	Fallensteller der Waldpfoten
5253	Schläger der Waldpfoten
5254	Mystiker der Waldpfoten
5255	Häscher der Waldpfoten
5258	Alpha der Waldpfoten
5260	Groddoc-Affe
5272	Grauer Eisenfellbär
5292	Wildschrammyeti
5293	Titanischer Wildschrammyeti
5295	Wütender Wildschrammyeti
5300	Fransenfederhippogryph
5304	Fransenfederflügler
5305	Fransenfederhimmelsstürmer
5333	Schlangenwache der Hasskämme
5334	Myrmidone der Hasskämme
5335	Kreischer der Hasskämme
5336	Zauberhexerin der Hasskämme
5362	Harpyie der Nordschwingen
5363	Wildfeder der Nordschwingen
5364	Töterin der Nordschwingen
5366	Windruferin der Nordschwingen
5385	Behüter Mahar Ba
5386	Akolyt Dellis
5387	Hochforscher Magellas
5393	Rüstmeister Lungertz
5397	Uthek die Weise
5414	Apotheker Faustin
5416	Spitzel Marksen
5418	Todespirscher Zraedus
5430	Sengender Roc
5452	Arbeiter der Hazzali
5454	Sandhäscher der Hazzali
5455	Wespe der Centipaar
5456	Stecher der Centipaar
5458	Arbeiter der Centipaar
5464	Wachhauptmann Sorigal
5472	Vollstrecker der Dünenbrecher
5474	Schläger der Dünenbrecher
5476	Behüter Biggs
5485	Distelwurzelformer
5489	Bruder Joshua
5490	Knorriger Distelwandler
5492	Katharina die Reine
5594	Alchimist Pestlezugg
5595	Wache von Ironforge
5598	Verbannter der Atal'ai
5615	Schurke der Wüstenläufer
5616	Dieb der Wüstenläufer
5617	Schattenmagier der Wüstenläufer
5618	Bandit der Wüstenläufer
5623	Auftragsmörder der Wüstenläufer
5624	Wächter von Undercity
5636	Greifenmeister Talonaxe
5676	Beschworener Leerwandler
5677	Beschworener Sukkubus
5688	Gastwirtin Renee
5694	Zaubermeister Andromath
5709	Eranikus' Schemen
5710	Jammal'an der Prophet
5759	Schwester Neela
5766	Savannenjunges
5769	Erzdruide Hamuul Runetotem
5775	Verdan der Ewiglebende
5814	Gastwirt Thulbek
5839	Geologe der Dunkeleisenzwerge
5844	Sklavenhändler der Dunkeleisenzwerge
5846	Zuchtmeister der Dunkeleisenzwerge
5854	Schwerer Kriegsgolem
5855	Magmaelementar
5857	Sengende Lavaspinne
5858	Große Lavaspinne
5888	Seherin Ravenfeather
5891	Schwache Erdmanifestation
5895	Schwache Wassermanifestation
5908	Grunzer Dogran
5911	Grunzer Logmar
5912	Deviatfeendrache
5952	Grunzer des Höhlenbaus
5953	Grunzer von Klingenhügel
5974	Schreckensfelsoger
5976	Schläger der Schreckensfelsoger
5977	Raufer der Schreckensfelsoger
5978	Hexenmeister der Schreckensfelsoger
5982	Schwarzer Töter
5984	Verhungernder Kicherfang
5988	Skorpokstecher
5993	Hölleneber
5996	Minenarbeiter von Nethergarde
5997	Ingenieur von Nethergarde
5999	Soldat von Nethergarde
6004	Kultist der Schattenanbeter
6005	Rohling der Schattenanbeter
6006	Adept der Schattenanbeter
6020	Schleimschalenmakrura
6073	Sengende Höllenbestie
6087	Schildwache von Astranaar
6115	Teufelswache
6116	Erscheinung einer Hochgeborenen
6117	Lichling eines Hochgeborenen
6122	Gakin der Dunkelbinder
6123	Spion der Dunkeleisenzwerge
6125	Satyr der Haldarr
6126	Schwindler der Haldarr
6127	Teufelsanbeter der Haldarr
6135	Arkkoranklacker
6137	Arkkoranzange
6138	Arkkoranorakel
6166	Yorus Gerstenbräu
6176	Bath'rah der Windbehüter
6185	Krieger der Holzschlundfeste
6188	Schamane der Holzschlundfeste
6189	Ursa der Holzschlundfeste
6190	Krieger der Grollflossen
6193	Kreischerin der Grollflossen
6198	Blutelfenfeldmesser
6199	Blutelfenwiederbeschafferin
6200	Satyr der Legashi
6201	Schurke der Legashi
6202	Höllenrufer der Legashi
6221	Verwirrter Aussätziger
6228	Botschafter der Dunkeleisenzwerge
6229	Meute-Verprügler 9-60
6235	Elektrokutionator 6000
6244	Takar der Seher
6252	Akolyt Magaz
6254	Akolyt Wytula
6268	Beschworener Teufelsjäger
6272	Gastwirtin Janene
6375	Donnerkopfhippogryph
6382	Jubaal Corpseseeker
6389	Todeswache Podrig
6390	Ulag der Spalter
6487	Arkanist Doan
6488	Gestürzter Held
6489	Eisenrücken
6490	Azshir der Schlaflose
6498	Teufelssaurier
6506	Ravasaurusläufer
6507	Ravasaurusjäger
6508	Gifthautravasaurus
6509	Blutblütenpeitscher
6510	Blutblütenschinder
6511	Blutblütendrescher
6512	Blutblütenfalle
6513	Un'Goro-Stampfer
6514	Un'Goro-Gorilla
6516	Un'Goro-Donnerer
6518	Teerlauerer
6521	Lebendiges Feuer
6549	Dämon der Kugel
6550	Manawoge
6553	Häscher der Gorishi
6555	Tunnelgräber der Gorishi
6579	Shoni die Schtille
6626	Eisenherz Johnson
6669	Der Dreschonator 4100
6670	Westfall-Holzarbeiter
6727	Gastwirtin Brianna
6734	Gastwirt Hearthstove
6735	Gastwirtin Saelienne
6736	Gastwirt Keldamyr
6737	Gastwirtin Shaussiy
6738	Gastwirtin Kimlya
6739	Gastwirt Bates
6740	Gastwirtin Allison
6741	Gastwirt Norman
6746	Gastwirtin Pala
6747	Gastwirt Kauth
6788	Höhlenmutter
6790	Gastwirtin Trelayne
6791	Gastwirt Wiley
6807	Gastwirt Skindle
6928	Gastwirt Grosk
6929	Gastwirtin Gryshka
6930	Gastwirt Karakul
6946	Renzik "Das Messer"
7023	Obsidianschildwache
7024	Agentin Kearnen
7027	Töter der Blackrock
7028	Hexenmeister der Blackrock
7029	Kampfmeister der Blackrock
7033	Oger der Feuermägen
7034	Ogermagier der Feuermägen
7035	Schläger der Feuermägen
7039	Kriegshäscher
7040	Schwarze Großdrachenbrut
7041	Schwarzwyrmkin
7044	Schwarzdrache
7047	Schwarzer Brutling
7079	Verflüssigte Ablagerung
7086	Verfluchter Brühschlammer
7092	Besudelter Brühschlammer
7093	Übler Brühschlammer
7100	Wucherborkenschinder
7105	Jadefeuersatyr
7106	Jadefeuerschurke
7107	Jadefeuerschwindler
7108	Jadefeuerverräter
7109	Jadefeuerteufelsanbeter
7110	Jadefeuerschattenpirscher
7111	Jadefeuerhöllenrufer
7112	Kultist von Jaedenar
7113	Wächter von Jaedenar
7115	Adept von Jaedenar
7118	Dunkelwirker von Jaedenar
7125	Hund von Jaedenar
7132	Toxinschrecken
7139	Donnerstampfer der Eisenstämme
7153	Krieger der Totenwaldfelle
7154	Gärtner der Totenwaldfelle
7155	Pfadfinder der Totenwaldfelle
7156	Höhlenbehüter der Totenwaldfelle
7157	Rächer der Totenwaldfelle
7158	Schamane der Totenwaldfelle
7161	Wrenix der Jämmerliche
7206	Uralter Steinbewahrer
7233	Zuchtmeister Fizzule
7235	Mystiker der Knarzklauen
7267	Häuptling Ukorz Sandscalp
7271	Hexendoktor Zum'rah
7272	Theka der Märtyrer
7291	Galgann Feuerhammer
7307	Ausguck der Venture Co.
7308	Patrouille der Venture Co.
7310	Mutierte Drohne der Venture Co.
7313	Priesterin A'moora
7316	Schwester Aquinne
7317	Oben Zornklaue
7318	Zornklaue
7354	Struppmähne
7357	Mordresh Feuerauge
7358	Amnennar der Kältebringer
7363	Kum'isha der Sammler
7370	Ruheloser Schemen
7371	Raufer der Totenwindoger
7407	Chefingenieur Bilgewhizzle
7408	Leitungshahnmaschinist Luglunket
7431	Frostsäbler
7433	Frostsäblerjägerin
7438	Ursa der Winterfelle
7439	Schamane der Winterfelle
7440	Höhlenbehüter der Winterfelle
7441	Totemiker der Winterfelle
7442	Pfadfinder der Winterfelle
7445	Alter Splitterzahn
7446	Tollwütiger Splitterzahn
7449	Eiswindverheerer
7450	Struppige Eulenbestie
7451	Tobende Eulenbestie
7453	Mondbestrahlte Eulenbestie
7454	Berserkereulenbestie
7460	Eisdistelpatriarch
7505	Blutmagier Drazial
7506	Blutmagierin Lynnore
7523	Leidender Hochgeborener
7524	Gepeinigter Hochgeborener
7572	Gefallener Held der Horde
7623	Zentralen-Kommandant Ruag
7668	Diener von Razelikh
7669	Diener von Grol
7670	Diener von Allistarj
7671	Diener von Sevine
7714	Gastwirt Byula
7724	Leitender Feldmesser Fizzledowser
7725	Räuber der Grimmtotem
7726	Naturalist der Grimmtotem
7727	Schamane der Grimmtotem
7729	Geist von Kirith
7730	Grunzer des Steinkrallengebirges
7731	Gastwirt Jayka
7733	Gastwirt Fizzgrimble
7736	Gastwirtin Shyria
7737	Gastwirtin Greul
7744	Gastwirt Thulfram
7765	Felsbeißer
7784	Leitroboter OOX-17/TN
7795	Wasserbeschwörerin Velratha
7800	Robogenieur Thermaplugg
7802	Galvan der Alte
7806	Leitroboter OOX-09/HL
7807	Leitroboter OOX-22/FE
7826	Botschafter Ardalan
7855	Pirat der Südmeerfreibeuter
7856	Seeräuber der Südmeerfreibeuter
7857	Dockarbeiter der Südmeerfreibeuter
7858	Schwadroneur der Südmeerfreibeuter
7865	Wachposten der Wildhammer
7882	Sicherheitchef Bilgewhizzle
7885	Kampfmeister der Grollflossen
7886	Verzauberin der Grollflossen
7918	Steinbehüter von Norgannon
7937	Hochtüftler Mekkatorque
7939	Feathermoon-Schildwache
7975	Beschützer von Mulgore
7995	Üble Priesterin Hexx
8016	Wache des Brachlandes
8115	Hexendoktor Uzer'i
8147	Kriegerheld von Camp Mojache
8151	Wache der Nijelspitze
8155	Grunzer von Kargath
8256	Kurator Thorius
8379	Erzmagier Xylem
8390	Chemiker Cuely
8396	Schildwache Dalia Sunblade
8417	Sterbender Archäologe
8479	Kalaran Windblade
8509	Knappe Maltrake
8518	Rynthariel die Schlüsselmeisterin
8520	Seuchenverheerer
8526	Dunkler Zauberer
8527	Wache der Geißel
8541	Hassschriller
8542	Todessänger
8546	Dunkler Adept
8548	Übler Tutor
8550	Schattenmagier
8555	Gruftsatanskreatur
8557	Gruftschrecken
8558	Grufttöter
8560	Späher der Moosschinder
8561	Schattenjäger der Moosschinder
8563	Waldmann
8564	Waldläufer
8565	Pfadschreiter
8567	Nimmersatt
8588	Umbranse der Geistsprecher
8596	Kleiner Seuchenhund
8597	Seuchenhund
8598	Rasender Seuchenhund
8600	Seuchenfledermaus
8601	Giftige Seuchenfledermaus
8602	Monströse Seuchenfledermaus
8606	Lebender Verfall
8612	Kreischergeist
8837	Dreckplatscher
8879	Königliche Historikerin Archesonus
8923	Panzor der Unbesiegbare
8929	Prinzessin Moira Bronzebeard
8931	Gastwirtin Heather
8957	Wutklauengrizzly
8961	Teufelspfotenverheerer
8983	Golemlord Argelmach
9018	Verhörmeisterin Gerstahn
9019	Imperator Dagran Thaurissan
9024	Pyromant Weiskorn
9033	General Zornesschmied
9041	Wärter Stilgiss
9077	Kriegsherr Goretooth
9079	Hierophantin Theodora Mulvadania
9156	Botschafter Flammenschlag
9165	Pterrordaxjunges
9167	Rasender Pterrordax
9196	Hochlord Omokk
9217	Maguslord der Felsspitzoger
9218	Kampflord der Felsspitzoger
9219	Metzger der Felsspitzoger
9236	Schattenjägerin Vosh'gajin
9237	Kriegsmeister Voone
9318	Incendosaurier
9319	Hundemeister Grebmar
9356	Gastwirt Shul'kar
9376	Sturmflamme
9465	Golhine der Kapuzenträger
9501	Gastwirt Adegwa
9525	Kriegerheld des Freiwindpostens
9563	Struppiger John
9568	Oberanführer Wyrmthalak
9596	Bannok Grimmaxt
9718	Ghok Haudrauf
9736	Rüstmeister Zigris
9778	Flammkinfackler
9779	Flammkinwüterich
9816	Feuerwache Glutseher
9878	Entropische Bestie
9879	Entropischer Schrecken
10036	Vollstrecker von Brackenwall
10079	Kriegerheld Moonhorn
10080	Sandarr der Wüstenräuber
10081	Karaburan
10136	Chemiker Fuely
10160	Tobender Moonkin
10181	Fürstin Sylvanas Windrunner
10307	Hexendoktorin Mau'ari
10321	Aschenschwinge
10323	Gurgelbacke
10376	Kristallfangzahn
10430	Die Bestie
10435	Magistrat Barthilas
10438	Maleki der Leichenblasse
10460	Ausgrabungsleiter Ironboot
10505	Instrukteurin Malicia
10507	Der Ravenier
10508	Ras Frostraunen
10509	Jed Runenblick
10516	Der Unverziehene
10537	Klippenbehüter Longhorn
10556	Fauler Peon
10558	Herdsinger Forresten
10596	Mutter Glimmernetz
10605	Scharlachroter Sanitäter
10616	Vorsteherin Raelen
10665	Jungapotheker Holland
10668	Geschlagener Kadaver
10696	Verteidiger der Zuflucht
10717	Temporaler Parasit
10720	Auftragsmörder der Galak
10738	Oberhäuptling der Winterfelle
10757	Siedender Elementar
10759	Donnerstampfer der Grimmtotem
10760	Geomant der Grimmtotem
10761	Häscher der Grimmtotem
10778	Janice Teufelsstein
10781	Königlicher Vorarbeiter Bauhaus
10782	Königlicher Disponent Bathrilor
10801	Plappernder Ghul
10809	Steinbuckel
10811	Archivar Galford
10837	Hochexekutor Derrington
10838	Kommandant Ashlam Valorfist
10839	Argentumoffizier Garush
10840	Argentumoffizier Pureheart
10877	Kurier Hammerfall
10878	Herold Moonstalker
10879	Künder Balthazad
10880	Kriegsrufer Gorlach
10881	Kliffläufer Windstrider
10901	Hüter des Wissens Polkelt
10902	Turm 1 von Andorhal
10903	Turm 2 von Andorhal
10904	Turm 3 von Andorhal
10905	Turm 4 von Andorhal
10997	Kanonenmeister Willey
11016	Gefangener Arko'narin
11020	Überreste von Trey Lightforge
11032	Malor der Eifrige
11036	Leonid Barthalomew der Geachtete
11038	Verwalter Alen
11039	Fürst Nicholas Zverenhoff
11044	Doktor Martin Felben
11053	Hohepriesterin MacDonnell
11055	Schattenpriesterin Vandis
11056	Alchimist Arbington
11057	Apotheker Dithers
11064	Geist von Darrowshire
11103	Gastwirtin Lyshaerya
11106	Gastwirtin Sikewa
11116	Gastwirt Abeqwa
11118	Gastwirt Vizzie
11180	Kriegerheld des Blutgiftpostens
11261	Doktor Theolen Krastinov
11286	Magistrat Marduke
11290	Zombie der Moosschinder
11291	Untoter der Moosschinder
11378	Großknecht Thazz'ril
11401	Priesterin Alathea
11406	Hohepriester Rohan
11486	Prinz Tortheldrin
11488	Illyanna Rabeneiche
11489	Tendris Wucherborke
11490	Zevrim Dornhuf
11492	Alzzin der Wildformer
11501	König Gordok
11516	Wärter der Holzschlundfeste
11517	Flintauge
11518	Jergosh der Herbeirufer
11520	Taragaman der Hungerleider
11555	Gorn Einauge
11559	Ausgestoßener Totenbeschwörer
11561	Untoter Verheerer
11562	Kaltschnappkriecher
11611	Chevalier Durgen
11613	Jägerin Radley
11622	Blutrippe
11681	Roder der Horde
11682	Grunzer der Horde
11683	Schamane der Horde
11697	Mannoroc-Peitscher
11711	Schildwache Aynasha
11740	Baggerschläger
11741	Baggerbrecher
11744	Staubstürmer
11746	Wüstenrumpler
11806	Schildwache Onaeya
11858	Grundig Finsterwolke
11872	Myranda die Vettel
11881	Geolord der Twilight
11882	Steinrufer der Twilight
11896	Blutschlinger
11898	Kreuzzüglerlord Valdelmar
11910	Grobian der Grimmtotem
11911	Söldner der Grimmtotem
11912	Schläger der Grimmtotem
11913	Zauberhexer der Grimmtotem
11915	Felsbewahrer der Gogger
11917	Geomant der Gogger
11918	Steinklopfer der Gogger
11936	Grafiker Renfray
11937	Dämonenportalwächter
11957	Großer Katzengeist
12031	Mail'Lahii
12046	Gor'marok der Verheerer
12144	Geist von Mondklaue
12160	Shadowglen-Schildwache
12178	Gequälter Druide
12179	Gequälte Schildwache
12196	Gastwirtin Kaylisk
12201	Prinzessin Theradras
12203	Erdrutsch
12225	Celebras der Verfluchte
12236	Lord Schlangenzunge
12237	Meshlok der Ernter
12247	Geißelbauwerk
12258	Schlingwurzler
12296	Kränkliche Gazelle
12298	Kränkliches Reh
12336	Bruder Crowley
12338	Shadowprey-Wächter
12352	Scharlachroter Reitersoldat
12377	Klagendes Schreckgespenst
12378	Verdammte Seele
12380	Untoter Einwohner
12384	Augustus der Meschuggene
12423	Wache Roberts
12427	Gebirgsjäger Dolf
12428	Todeswache Kel
12429	Schildwache Shaya
12430	Grunzer Kor'ja
12856	Kundschafter von Ashenvale
12863	Warsongläufer
12896	Schildwache der Silverwing
12897	Krieger der Silverwing
12903	Splintertree-Wache
12920	Doktor Gregory Victor
12940	Vorsha die Peitscherin
13076	Gebirgsjäger von Dun Morogh
13155	Todespirscheragent
13280	Hydrobrut
13596	Faulschnapper
13601	Tüftler Gizlock
14304	Elitesoldat der Kor'kron
14321	Wache Fengus
14322	Stampfer Kreeg
14323	Wache Slip'kik
14324	Cho'Rush der Beobachter
14326	Wache Mol'dar
14450	Waisenmatrone Nightingale
14463	Daio der Klapprige
14469	Niby der Allmächtige
14564	Schreckenstalgeist
14624	Meisterschmied Burninate
14626	Zuchtmeister Scrange
14634	Ausguck Captain Lolo Longstriker
14640	Geschrumpfter Klippenriese
14730	Behüter der Revantusk
14737	Schmied Slagtree
14739	Mystikerin Yayo'jin
14740	Katoom der Angler
14741	Jäger Markhor
14757	Älterer Torntusk
14990	Abgesandter der Entweihten
15105	Abgesandter der Warsong
15106	Abgesandter der Frostwolf
15165	Eingebildete Modeschöpferin
15181	Kommandant Mar'alith
15183	Geologin Larksbane
15187	Abgesandte Jademoon
15188	Abgesandter Blackhoof
15191	Windruferin Proudhorn
15194	Ortell der Einsiedler
15201	Flammenhäscher der Twilight
15215	Herrin Natalia Mar'alith
15350	Kriegshetzer der Horde
15351	Brigadegeneral der Allianz
15466	Diener von Omen
15692	Entführer der Dunkeleisenzwerge
16422	Skelettsoldat
16423	Spektrale Erscheinung
16437	Spektraler Geist
16438	Skelettreitsoldat
16458	Gastwirtin Faralia
16479	Verwandelte Kopie
17804	Knappe Rowe
20735	Erzmagier Lan'dalock
29049	Arille Azurblick
31439	Erzmagier Timear
34365	Waisenmatrone Aria
40833	Tiala Weißmähne
185335	Beschworener Inkubus
185336	Jezelles Inkubus
205729	Eberton Schattentotem
212753	Gequälte Seele
214529	Kriegerheld Stonetorch
215655	Illari Dämmerfeder
217412	Amaryllis Weber
217957	Getöteter Scharlachroter Kreuzzügler
218160	Aeonas der Verteidigte
218229	Kapitänin Aransas
221269	Maseara Herbstmond
221587	Aeonas der Verteidigte
222478	Schildwache Keldara Sonnenklinge
222856	Seltsames Totem
222857	Seltsames Totem
228956	Sebastian Jürgens
229018	Verwesende Zwergenleiche
235906	Älteste Bramblesnap
235909	Fellse
236573	Torhüter Donnerschrei
236867	Seelendieb der Legashi
236874	Aufwiegler der Legashi
236876	Schwarzwache der Legashi
239822	Kommandantin Truesong
244425	Matriarchin der Baumrindenfurbolgs
246016	Arkanes Mysterium
246143	Verängstigter Paladin
246344	Alodan der Hoffnungsvolle
246349	Brenton Samuels
246389	Hilda die Brecherin
247126	Atrexis der Grabritter
247264	Abgesandter Jacques
247449	Sin'doreifoliant der Beschwörung
247473	Izvi Glidfizz
248395	Besudeltes Gebüsch
248709	Rindenriss
249052	Welkbart
249228	Fleischschinderräuber
249229	Teufelswächter
249234	Johun "Haudrauf" Dillas
249237	Ewiger Wachposten
249247	Vergessener Soldat
249363	Yala Windwächter
249551	Kultist der Blackthorne
249713	Seltsames Kind
249853	Hüter des Wissens Nok
250282	Seher der Finsterflossen
250283	Angreifer der Finsterflossen
250539	Paladinschüler
250541	Paladinschüler
250873	Junger Vuldren
250874	Vuldrenalpha
250926	Magerer Ursera
250927	Schattenwindursera
250929	Fehlerhaftes Wirbelsturmkonstrukt
250937	Urseraplünderer
251096	Verbitterter Geist
251143	Aufgewühlte Winde
251145	Schläger der Al'Aketh
251160	Konvertit der Al'Aketh
251166	Schwache Erdmanifestation
251169	Lästige Zirrusfliege
251261	Hippogryphenmatriarchin
251284	Hippogryphenbeschützer
251291	Junger Hippogryph
251320	Arbeiter
251361	Rorian der Tagsucher
251363	Dalia die Sammlerin
251366	Aetheen von den Winden
251373	Xyton Silberwind
251374	Windformer Boro
251402	Zirrusfliegensoldat
251404	Zirrusfliegenkönigin
251448	Neophyt der Al'Aketh
251451	Wegelagerin der Al'Aketh
251523	Wachtmeisterin Aonda
251662	Lebendiger Blitz
251676	Windhülle
251684	Seltsamer Einsiedler
251707	Störrischer Windschreiter
251727	Himmelshüpfer
251918	Hochlandbandit
251964	Klingenmeisterin Ren
252019	Abra Kadabra
252063	Höhlenwächter der Totenwaldfelle
252068	Sturmrufer der Al'Aketh
252085	Erzmagierin Celindra
252096	Teufelspfleger der Totenwaldfelle
252116	Totemiker der Totenwaldfelle
252155	Friedensbewahrer Vaaniel
252664	Sturmjäger der Al'Aketh
252665	Fußsoldat der Al'Aketh
252666	Kommandantin Belguilos
252762	Wächter der Al'Aketh
252763	Geistrufer der Al'Aketh
252764	Himmelspriester der Al'Aketh
252765	Klingenmeister der Al'Aketh
252767	Ehrenwache der Al'Aketh
252802	Hungriger Bandit
252863	Ferauu der Knüttel
252875	Banditenhandlanger
253282	Kreischlingjunges
253283	Kreischlingmatriarchin
253372	Toter Kultist
253431	Gefangener der Gelkis
253446	Verwahrloste Knochen
253511	Plünderer der Al'Aketh
253524	Nomade der Borstennacken
253525	Dornenwirker der Borstennacken
253526	Schädelbrecher der Borstennacken
253527	Kog'thug der Tapfere
253782	Angreifer der Al'Aketh
254078	Tom "Halbfisch" Wilson
254131	Himmelsfürst Omnuron
254283	Ausgestoßener Späher
254284	Ausgestoßener Marodeur
254294	Magier des Hohen Ordens
254296	Schamane der Windformer
254501	Ast
254588	Windweisenkriecher
254596	Heiler der Al'Aketh
254626	Auftragsmörder der Al'Aketh
254644	Persönliches Überlebenspaket
254674	Waldemar
255009	Veteran des Dritten Krieges
255038	Veteran des Dritten Krieges
255191	Veteran des Dritten Krieges
255305	Veteran des Dritten Krieges
255486	Historiker Biraxas
255534	"Übelwind" Bennic
255597	Vater Tuttle
255678	Quolga die Weise
255771	Flüsterfell
255830	Bösartiger Sturm
255894	Gastwirtin Zizplink
255898	Murlocorakel
255995	Soldat der Strashaz
256108	Schattenwindkreischer
256250	Lebendiger Sturm
256359	Hexer von Dalaran
256383	Landarbeiter von Wiesenbach
256618	Schamane der Windformer
256619	Magier des Hohen Ordens
256627	Älteste Mistpaw
256650	Ältester Pinespeaker
256675	Gastwirtin Toka
256801	Murlockrieger
256809	Räuberischer Hyjalhirsch
256831	Lehrling Claire
256966	Himmelspriester Aanders
256996	Krieger der Al'Aketh
257065	Missionar Jasaan
257521	Lehrling des Hohen Ordens
257532	Sehernovize der Windformer
257595	Barackenmeister Harlan
257655	Todeswache Billmuth
257663	Todeswache Falgan
257753	Seltsame Krähe
257861	Admiral Lemora
257901	Bukanier der östlichen See
257910	Musketier der östlichen See
257915	Räuber der östlichen See
257916	Bombenschütze der östlichen See
257926	Späherlehrling von Farholde
258573	Orakel der Schlickflossen
258574	Krieger der Schlickflossen
258697	Bauer Elbrim
258785	Hohepriesterin Mims
259046	Süßwasserkrokilisk
259058	Schamane der Windformer
259060	Magier des Hohen Ordens
259254	Verirrtes Pferd
259352	Behüter Cornelius
259377	Verletzte Todeswache
259433	Befleckter Fanatiker
259434	Befleckter Akkordarbeiter
259611	Todeswache Baldren
259875	Häuptling Deeproar
259897	Feuerauge der Alte
259961	Werftmeister Whizzbuzz
260101	Paladinschüler
260405	Werftmeister Steamfizzle
260422	Aschenakolyth
260428	Schattentalschlinger
260430	Schattentalmystiker
260431	Schattentalschlinger
260432	Schattentalmystiker
261529	Gestreifter Frostsäbler
261578	Gestreifter Nachtsäbler
261579	Gefleckter Frostsäbler
261711	Machterfüllter Grobian
262031	Schwester Rowland
262037	Nistender Nachtsauger
262169	Twilight-Ritualist
263394	Bethra'zel der Gebrechliche
263613	Bruder Lowley
263615	Krek der Toxische
264072	Yorn Grimmtotem
264079	Schlüpfling der Düsteranhöhe
264082	Brutmutter Valraxx
264083	Soldat der Düsteranhöhe
264287	Windschreiterführer
264306	Erweckter Teufelsascheschleim
264508	Kurierin der Blackthorne
264570	Adept der Blackthorne
264936	Erdseher Farsen
265375	Veteran des Dritten Krieges
265472	Gestreifter Dämmersäbler
265675	Magier des Hohen Ordens
266524	Leutnant Connar
266849	Kammschattenlauerer
266850	Kammschattenkrabbler
267006	Dunkler Neophyt
267008	Leonid Barthalomew der Geachtete
267182	Ve'han Krallengriff
267216	Weißer Reitkodo
267226	Grauer Reitkodo
267227	Brauner Kodo
267291	Smaragdgrüner Reitraptor
267297	Türkisfarbener Reitraptor
267298	Violetter Reitraptor
267299	Brauner Wolf
267300	Terrorwolf
267301	Waldwolf
267302	Schwarzer Wolf
267304	Himmelswindschreiter
267305	Stürmischer Windschreiter
267306	Umbrabrauner Windschreiter
267354	Schwarzes Skelettpferd
267357	Rotes Skelettpferd
267358	Blaues Skelettpferd
267364	Braunes Skelettpferd
267439	Verdammniswache Xarkul
267473	Brauner Widder
267474	Weißer Widder
267475	Grauer Widder
267674	Braunes Pferd
267677	Kastanienbraune Stute
267678	Schecke
267683	Roter Roboschreiter
267684	Grüner Roboschreiter
267687	Blauer Roboschreiter
267688	Unlackierter Roboschreiter
268313	Rappe
268314	Braunes Pferd
268316	Kastanienbraune Stute
268318	Schecke
268511	Ladungsbuchhalter Philmor
268622	Eindringender Soldat
268623	Erzürnter Plünderer
268679	Kohlenpfanne der ewigen Flamme
268762	Kohlenpfanne der Opfergabe
268765	Totem des Lavaschwalls
268925	Nachtelfenkurier
269075	Schneeleopardenpirscher
269127	Abbild der Erzmagierin Modera
269153	Gebirgsjägerin Ylva
269175	Fleischfressendes Unkraut
269185	Kopfspalter
269730	Auferstandenes Streitross
270191	Gefallene Himmelsgeborene
270201	Muskelprotz der Al'Aketh
270263	Scharfseherin Maret Firetend
270438	Todespirscher Masoj
270667	Priesterinitiand von Farholde
271167	Wache Jameson
271181	Auge von Kilrogg
271346	Infiltrator der Dragonmaw
271348	Seelenbinder der Dragonmaw
271351	Pionier der Dragonmaw
271373	Unterjochte Drachenbrut
271481	Gefangener Feuerelementar
271546	Gebirgsjägerin Gretchen
271613	Unfertige Monstrosität
271961	Eingesponnener Verlassener
271968	Abenteurer der Verlassenen
272054	Avatar von Saeyleenan
272096	Besudelter Waldweber
273967	Bote des Hohen Ordens
274834	Immerdar
274873	Kampfschmied Vaelgrim
274916	Achtsame Todeswache
275103	Veteran der Todeswache
275437	Dunkler Vollstrecker
275683	Schildwache Eralya Leafshadow
275744	Schildwache Lynessa Duskblossom
275767	Herak der Plünderer
275954	Bareth Dämmerstein
276003	Kleiner Eiselementar
276110	Ritter der Trauer
276170	Belanaa Windschleier
276171	Oura Sturmspinner
276215	Vollstrecker der Kirin Tor
276401	Entstehender Pylonenbeschützer
276415	Wächter der Windformer
276416	Elementarist der Windformer
276730	Schneller Sturmsäbler
276731	Schneller Schattensäbler
276732	Schneller Frostsäbler
276737	Schneller grauer Widder
276779	Schneller brauner Widder
276783	Schneller weißer Widder
276805	Schneller grauer Wolf
276832	Schneller Waldwolf
276833	Schneller brauner Wolf
276876	Großer brauner Kodo
276877	Großer grauer Kodo
276879	Großer weißer Kodo
277154	Kyle der Wilde
]]
ns.NAMES.o_loc = [[
31	Alte Löwenstatue
33	Verschlossene Truhe
34	Alter Henkelkrug
35	Schließkiste des Captains
36	Zerbrochenes Fass
47	GESUCHT: Lieutenant Fangor
55	Ein halb aufgefressener Körper
56	Rolfs Leichnam
59	Lockerer Erdhaufen
60	GESUCHT: Gath’Ilzogg
61	Ein verwittertes Grab
68	Steckbrief
76	Ein leerer Krug
256	GESUCHT
257	Verdächtiges Fass
259	Halb vergrabenes Fass
261	Beschädigte Kiste
269	Bewachtes Fass mit Donnerbier
270	Unbewachtes Fass mit Donnerbier
287	Buchhalter Herods Aufzeichnungen
288	Buchhalter Herods Geldkassette
711	GESUCHT!
1561	Versiegelte Kiste
1585	Sprengladung
1593	Boot mit Leichen
1599	Flaches Grab
1609	Katapult der Dragonmaw
1627	Kiste aus Dalaran
1721	Verschlossene Kugel und Kette
1722	Verschlossene Kugel und Kette
1728	Staubiger Teppich
1738	Dokumente des Syndikats
1739	Dokumente des Syndikats
1740	Dokumente des Syndikats
1761	Proklamation von Hillsbrad
1763	GESUCHT
1767	Helculars Grab
1768	Flamme von Azel
1769	Flamme von Veraz
1770	Flamme von Uzel
2008	Gefährlich!
2059	Eine Zwergenleiche
2076	Blubbernder Kessel
2083	Blutsegelkorrespondenz
2553	Eine glitschige Rolle
2555	Modrige Rolle
2556	Cortellos Schatz
2652	Ebenezer Rustlockes Leichnam
2688	Hauptstein
2701	Regenbogenfarbene Splitter
2702	Stein der inneren Bindung
2703	Trollbanes Grabmal
2704	Sprengstofflager
2713	Steckbriefbrett
2734	Durchnässte Truhe
2868	Zerknitterte Karte
2875	Ramponiertes Zwergenskelett
2908	Versiegelte Vorratskiste
3189	Angriffsplan: Tal der Prüfungen
3190	Angriffsplan: Sen’jin
3192	Angriffsplan: Orgrimmar
3525	Der Altar des Feuers
3643	Alte Schließkiste
3644	Bael-Modan-Flugapparat
3737	Blubbernder Felsspalt
3972	GESUCHT
4072	Hauptsteuerventil
4141	Steuerkonsole
6751	Sonderbare fruchtbeladene Pflanze
6752	Sonderbare wedelbestückte Pflanze
6906	Rotraptornest
6907	Blauraptornest
6908	Gelbraptornest
7923	Denalans Blumentopf
10076	Wahrsageschale
12666	Twilight-Foliant
15885	Der Schrein von Remulos
16393	Uralte Flamme
17182	Dröhnkiste 827
17183	Dröhnkiste 411
17184	Dröhnkiste 323
17185	Dröhnkiste 525
17188	Die Lage von Ameth’Aran
17189	Der Untergang von Ameth’Aran
19024	Verborgener Schrein
19027	Foliant von Mel’Thandris
19030	Erdhaufen
19594	Hubschrauberlandeplatz der Venture Co.
19599	Krallenbau-Hort
19901	Kreis der Gefangenschaft
20352	Kreis der Gefangenschaft
20359	Ei von Onyxia
20805	Rizzles Pläne
20985	Lockerer Dreck
20992	Schwarzer Schild
21015	Hufabdrücke
21016	Hufabdrücke
21042	Abzeichen der Wache von Theramore
24776	Yurivs Grabstein
32569	Galens Geldkassette
35251	Karnitols Truhe
50961	Malem-Truhe
61934	Kohlenpfanne der schlafenden Flamme
61935	Regelventil
61936	Treibstoffzufuhrventil
102986	Jujuhaufen
112888	Staubiges Regal
112948	Verschlossene Geldkassette der INTREPID
113791	Kohlenpfanne von Everfount
138492	Splitter von Myzrael
138498	Brunnen des Tempels des Mondes
141980	Geisterhafte Schließkassette
142122	GESUCHT: Kalif Skorpidstich
142127	Rin’jis Geheimnis
142151	Versiegeltes Fass
142179	Solarsal Pavillon
142195	Schlachtplan der Waldpfoten
142343	Uldum-Sockel
142702	Giftflasche
142703	Giftflasche
142704	Giftflasche
142705	Giftflasche
142958	Feralas: Ein historischer Abriss
144063	Equinex-Monolith
144066	Erster Käfig der Witherbark
144067	Zweiter Käfig der Witherbark
144068	Dritter Käfig der Witherbark
144070	Scharfschnabels Käfig
144071	Hochtalaufzeichnungen
144072	Hochtalnotizen
144073	Hochtalbericht
148498	Altar von Suntara
148503	Heiße Stelle des Feuersäulengrats
148504	Ein verdächtiger Grabstein
149025	Wachposten-Kohlenpfanne
149030	Wachposten-Kohlenpfanne
149031	Wachposten-Kohlenpfanne
149032	Wachposten-Kohlenpfanne
149047	Fackel der Vergeltung
149502	Hort des Schwarzdrachenschwarms
150075	Steckbrief
151286	Kaldorei Foliant des Beschwörens
153556	Thauris-Relikt
156561	Steckbrief
160840	Weicher Erdhaufen
161504	Ein kleines Pack
161505	Ein havariertes Floß
164909	Havariertes Ruderboot
164953	Große Lederrucksäcke
164954	Kapsel der Zukk’ash
164955	Nördlicher Kristallpylon
164956	Westlicher Kristallpylon
164957	Östlicher Kristallpylon
173265	Hölzernes Plumpsklo
174682	Vorsicht, Pterrordax!
175226	Gestrandete Meereskreatur
175227	Gestrandete Meereskreatur
175230	Gestrandete Meereskreatur
175233	Gestrandete Meereskreatur
175320	GESUCHT: Gurgelbacke!
175524	Geheimnisvoller roter Kristall
175586	Jarons Wagen
175587	Beschädigte Kiste
175704	Angesengter Brief
175894	Janices Paket
175944	Hochheiliges Feuer des Lebens
176091	Kessel der Totenwaldfelle
176115	Steckbrief: Arnak Grimmtotem
176158	Kohlenpfanne des Schmerzes
176159	Kohlenpfanne der Bosheit
176160	Kohlenpfanne des Leidens
176161	Kohlenpfanne des Hasses
176190	Gestrandete Meeresschildkröte
176191	Gestrandete Meeresschildkröte
176192	Verzeichnis der Abtrünnigen
176196	Gestrandete Meeresschildkröte
176197	Gestrandete Meeresschildkröte
176198	Gestrandete Meeresschildkröte
176317	Der Argentumtresor
176361	Geißelkessel
176392	Geißelkessel
176393	Geißelkessel
177289	Geißelkessel
177491	Termitenfass
177667	Zerrissene Rolle
177675	Erdhaufen
177786	Rackmores Truhe
177787	Rackmores Logbuch
177904	Steckbrief: Besseleth
177929	Gaeaerdhügel
178090	Marlas Grab
179827	Gesucht/Vermisst/Verloren & Gefunden
179913	Zu den Waffen!
180448	Steckbrief: Totenstachel
406918	Kuriertasche
409289	Seltsame Kugel
409311	Speer von Mannoroth
409315	Zerschmetterte Kugel
410369	Toter Briefkasten
415106	Ausgebrannte Überreste
415107	Ausgebrannte Überreste
417072	Festgenagelte Planke
417353	Gelöschtes Lagerfeuer
418855	Illaris Beutetruhe
423703	Kaputter Kriegshammer
424005	Taschenmüll
424006	Hastig eingerollter Beutel
424007	Geschnitzte Figure
424010	Planke mit Nagel
424012	Erdhaufen
441061	Verwitterte Gravur
456682	Halbvergrabener Mech
456685	Zugangsluke
457056	Rote Tasche
459259	Mecharm
462236	Mysteriöse Truhe
506307	Kessel der Legashi
527828	Sarias Wandererknappsack
556628	Dokumente des Syndikats
556669	Gefährlich!
556670	GESUCHT
556683	Flaches Grab
563442	Koboldspuren
566037	Verkohlte Überreste
577959	Pylon der Shen'dralar
581820	Staubige Deckenrolle
581822	Blutbefleckter Beutel
581918	GESUCHT!
610954	Kopfgeld verfügbar: Vulgara der Unersättliche!
613848	Kampfvorrat
619896	Vergessener Schrein
625582	Fuzzles Schatz
628948	GESUCHT!
629761	Bemalter Balg
630696	Katapult der Dragonmaw
630887	Geschäftsbuch der Venture Co.
645153	Opfergabenstein
645164	GESUCHT!
645166	GESUCHT!
649051	Gesucht: Verbrenner Gar'im
650234	Lockeres Zahnrad
651262	Nicht gekennzeichnetes Grab
651409	Verderbter Auswuchs
652438	Schnitzerei
652449	Knochenhaufen
654121	Geschmückte Waffenscheide
654126	Verwitterter Anker
654846	Verschollenes Tagebuch
654925	Verschollenes Tagebuch
656157	Schließkiste des Syndikats
656786	Trollüberreste
656789	Verlorene Transportkiste
656815	Alter Kleiderschrank
658115	Verlorene Transportkiste
658116	Verlorene Transportkiste
658117	Verlorene Transportkiste
660739	Ritualfeuer
660964	Verlegte Pakete
661516	Gründlich geplünderte Vorräte
661778	Statue von Malorne
665289	Weggeworfene Kiste mit Angelzubehör
668183	Argentumwegfinderin
669176	Leuchtender Mondsichelanhänger
671518	Zerfleddertes Zauberbuch
672330	Waffen der Dragonmaw
673378	Orakelbaumrinde
697118	Windsteinformation
707249	Gesucht
710894	Bücherregal
]]
