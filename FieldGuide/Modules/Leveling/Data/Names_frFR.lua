-- Names of quests, creatures and objects (frFR), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
if GetLocale() ~= "frFR" then return end
local ns = select(2, ...).Leveling.module
ns.NAMES.q_loc = [[
2	La griffe de Serres-tranchantes
5	L'estomac qui gargouille
6	La prime pour Garrick Padfoot
7	Nettoyer le camp des kobolds
8	Un marché de voleur
9	Les champs de mort
10	La rédemption de Scrimshank
11	Prime pour les gnolls Rivepatte
12	La milice du peuple
13	La milice du peuple
14	La milice du peuple
15	Enquête sur la crête aux échos
18	La confrérie des voleurs
20	La menace des Blackrock
21	La bataille de la Crête aux échos
22	La tourte au foie de Broche-tripes
23	La patte d'Ursangous
24	La tête de Shadumbra
25	Impasse aux Serres-Rocheuses
26	Une leçon à apprendre
27	Une leçon à apprendre
28	L'épreuve du lac
29	L'épreuve du lac
30	L'épreuve du lion de mer
31	Forme aquatique
32	L'ascension des silithides
33	Les loups derrière la frontière
34	Un indésirable
35	Inquiétudes supplémentaires
36	Le ragoût de la marche de l'Ouest
37	Trouver les gardes disparus
38	Le ragoût de la marche de l'Ouest
39	Remettre le rapport de Thomas
40	Péril en la rivière
45	La destinée de Rolf
46	Des primes pour les murlocs
47	L'échange de poussière d'or
48	Doux whisky
49	Doux whisky
52	Protéger la frontière
53	Doux whisky
54	Rapport pour Goldshire
55	Morbent Lagangrène
56	Les Veilleurs
57	Les Veilleurs
58	Les Veilleurs
59	Les armures de cuir et d'étoffe
60	Les bougies de kobolds
61	Une cargaison pour Stormwind
62	La mine de Fargodeep
63	L'appel de l'eau
64	Le cadeau oublié
65	La Confrérie défias
66	La légende de Stalvan
67	La légende de Stalvan
68	La légende de Stalvan
69	La légende de Stalvan
70	La légende de Stalvan
71	Faire son rapport au garde Thomas
72	La légende de Stalvan
74	La légende de Stalvan
75	La légende de Stalvan
76	La mine de Jasperlode
77	Une situation délicate
78	La légende de Stalvan
79	La légende de Stalvan
80	La légende de Stalvan
81	La livraison de Houle
82	Enquête au Repaire nuisible
83	Articles rouges en lin
84	Revenir voir Billy
85	Le collier perdu
86	Une tourte pour Billy
87	Dent-d'or
88	Princesse doit mourir !
89	Le pont sur le lac
90	Kébab de loup assaisonné
91	La loi de Solomon
92	Goulash des Carmines
93	Gâteaux au crabe brun
94	L'œil attentif
95	La vengeance de Sven
96	L'appel de l'eau
97	La légende de Stalvan
98	La légende de Stalvan
99	La folie d'Arugal
100	L'appel de l'eau
101	Le Totem d'affliction
102	Patrouilles dans la marche de l'Ouest
103	Le gardien de la flamme
104	Menace sur la côte
105	Hélas, Andorhal
106	Jeunes amoureux
107	Note pour William
109	Aller voir Gryan Stoutmantle
110	Analyse des morceaux d'insectes
111	Discuter avec Mamie
112	À la recherche du varech
113	Analyse des morceaux d'insectes
114	La fuite
115	Magie des Ténèbres
116	Régime sec
118	Le prix des fers
119	Le retour chez Verner
120	Un message pour Stormwind
121	Un message pour Stormwind
122	Les écailles de dragonnet
123	Le collecteur
124	Le hurlement des gnolls
125	Les outils perdus
126	Les collines aux hurlements
127	Criée aux poissons
128	La prime Blackrock
129	Un repas gratuit
130	Une visite chez l'herboriste
131	Bouquet de jonquilles
132	La Confrérie défias
133	L'épouvantail à goules
134	Les ogres voleurs
135	La Confrérie défias
136	Le trésor caché du capitaine Sanders
138	Le trésor caché du capitaine Sanders
139	Le trésor caché du capitaine Sanders
140	Le trésor caché du capitaine Sanders
141	La Confrérie défias
142	La Confrérie défias
143	Un message pour la marche de l'Ouest
144	Un message pour la marche de l'Ouest
145	Un message pour Darkshire
146	Un message pour Darkshire
147	Chasse à l'homme
148	Fournitures en provenance de Darkshire
149	Mèche de cheveux fantômes
150	Les braconniers murlocs
151	Pauvre Vieille Blanchy !
152	La côte n'est pas sûre
153	Les masques en cuir rouge
154	Rendre le peigne
155	La Confrérie défias
156	Cueillette de Racines pourries
157	Apporter la mèche
158	Suc de zombie
159	Livrer le Suc
160	Une lettre pour le Maire
161	Une sombre menace se dessine
162	L'ascension des silithides
163	Colline-aux-Corbeaux
164	Livraison à Sven
165	L'ermite
167	Adieu mon frère…
168	À la recherche de Cartes du Syndicat des Mineurs
169	On recherche : Gath'Ilzogg
170	Une nouvelle menace
173	Worgens dans les bois
174	Les yeux dans les étoiles
175	Les yeux dans les étoiles
176	On recherche : "Lardeur"
177	Les yeux dans les étoiles
178	Theocritus récupère son Pendentif
179	Tailleur chez les nains
180	On recherche : lieutenant Fangore
181	Les yeux dans les étoiles
182	La caverne des trolls
183	Chasseur de sangliers
184	Titre de propriété de Furlbrow
185	Maîtrise de la chasse au tigre
186	Maîtrise de la chasse au tigre
187	Maîtrise de la chasse au tigre
188	Maîtrise de la chasse au tigre
189	Oreilles de Bloodscalp
190	Maîtrise de la chasse à la panthère
191	Maîtrise de la chasse à la panthère
192	Maîtrise de la chasse à la panthère
193	Maîtrise de la chasse à la panthère
194	Contrôler la population des raptors
195	Contrôler la population des raptors
196	Contrôler la population des raptors
197	Contrôler la population des raptors
198	Les marchandises du soldat Thorsen
199	Une sombre menace se dessine
200	Herod la Paperasse
201	L'enquête au camp
202	Le colonel Kurzen
203	La seconde rébellion
204	Mauvaise médecine
205	Sorcellerie troll
207	Le mystère de Kurzen
208	La chasse au gros gibier
209	Les défenses Skullsplitter
210	La cuisine de Krazeck
211	Hélas, Andorhal
212	Un repas servi froid
213	Une ponction musclée
215	Les secrets de la jungle
216	Entre un roc et un Crin-de-Chardon
217	À la défense des terres du roi
218	Le journal volé
219	Porté disparu
220	L'appel de l'eau
221	Worgens dans les bois
222	Worgens dans les bois
223	Worgens dans les bois
224	À la défense des terres du roi
225	La tombe effritée
226	Des loups aux trousses
229	La fille qui survécut
230	Le camp de Sven
231	L'amour d'une fille
232	Course pour l'Apothicaire Zinge
233	La distribution du courrier de la Vallée des Frigères
234	La distribution du courrier de la Vallée des Frigères
235	La Chasse d'Ashenvale
237	À la défense des terres du roi
238	Course pour l'Apothicaire Zinge
239	Au secours de la garnison du ruisseau de l'ouest !
240	Retour vers la Tremblotte
243	Sur le terrain
244	Des gnolls encombrants
245	Les plaies à huit pattes
246	L'appréciation du danger
247	La chasse achevée
248	En regardant plus loin
249	Grand magus Doane
250	Une sombre menace se dessine
251	La traduction de la lettre d'Abercrombie
252	La traduction pour Ello
253	La fiancée de l'Embaumeur
255	Mercenaires
256	ON RECHERCHE : Chok'sul
257	La fanfaronnade d'un chasseur
258	Le défi d'un chasseur
261	Sur le chemin écarlate
262	L'obscure silhouette
263	À la défense des terres du roi
264	Jusqu'à ce que la mort nous sépare
265	L'obscure recherche se poursuit
266	Une enquête à l'auberge
267	La menace trogg
268	Retourner voir Sven
269	À la recherche de la sagesse
270	La Flotte perdue
271	La vengeance de Vyrin
272	L'épreuve du lion de mer
273	Approvisionnement du site de fouilles
274	Une sombre menace se dessine
275	Fièvre sur le pays
276	Piétinements de pattes
277	Feu interdit
278	Une sombre menace se dessine
279	Griffes des profondeurs
280	Une sombre menace se dessine
281	Récupération de marchandises
282	Les observations de Senir
283	Une sombre menace se dessine
284	La recherche continue
285	À la recherche d'autres taudis
286	Rapporter la statuette
287	Le repaire des Frostmane
288	La IIIe flotte
289	L'équipage maudit
290	Levée de la malédiction
291	Les rapports
292	L'Oeil de Paleth
293	Purifier l'Oeil
294	La vengeance d'Ormer
295	La vengeance d'Ormer
296	La vengeance d'Ormer
297	Réunir les idoles
298	Compte rendu d'avancement des fouilles
299	Découverte du passé
301	Rapport à Ironforge
302	De l'explosif pour Ironband
303	La guerre contre les Sombrefer
304	Une tâche sinistre
305	À la recherche de l'équipe de fouilles
306	À la recherche de l'équipe de fouilles
307	Bas les pattes !
309	Protection de la cargaison
310	Bières rivales
311	Retour chez Marleth
312	La réserve volée de Tundra MacGrann
313	L'antre Gris
314	Protection du troupeau
315	La bière parfaite
317	Ravitailler le Crache-vapeur
318	L’Evershine
319	Une faveur pour un tonneau d’Evershine
320	Retour vers Bellowfiz
321	Le fer de sancteforge
322	Béni soit ce bras
323	Prouver votre valeur
324	Les lingots perdus
325	En armes et prêt
328	La clé cachée
329	L'espion découvert !
330	Composition des patrouilles
331	Rapport au Lieutenant Doren
332	Publicité pour la cave à vins Gallina
333	Harlan a besoin d'être approvisionné
334	Un paquet pour Thurman
335	Un noble brassage
336	Un noble brassage
337	Un vieux livre d'histoire
338	« Les vertes collines de Strangleronce »
339	Chapitre I
340	Chapitre II
341	Chapitre III
342	Chapitre IV
343	En parlant de fermeté
344	Frère Paxton
345	Provisions d'encre
346	Retourner voir Frère Kristoff
347	Minerai de rethban
348	La fièvre de Strangleronce
350	Le point de vue d'un vieil ami
351	Trouver OOX-17/TN !
353	Livraison pour Stormpike
354	Morts dans la Famille
355	Parler à Sevren
356	Patrouille d'arrière-garde
357	Le Nom de la Liche
358	Les Profanateurs
359	Mission des Réprouvés
360	Retourner voir le Magistrat
361	Une lettre perdue
362	Les Moulins Hantés
363	Réveil brutal
364	Les Déchus
365	Les Champs du Chagrin
366	Ramener le livre
367	Une Peste nouvelle
368	Une Peste nouvelle
369	Une Peste nouvelle
370	En Guerre avec la Croisade écarlate
371	En Guerre avec la Croisade écarlate
372	En Guerre avec la Croisade écarlate
373	La lettre non envoyée
374	Preuves de la mort
375	Le Frisson de la mort
376	Les Maudits
379	Etancher cette soif
380	Les grottes des Tisse-nuit
381	La Croisade écarlate
382	Le messager rouge
383	Informations décisives
384	Côtes de sanglier à la bière
385	Chasse aux crocilisques
392	Un curieux visiteur
393	Les Ombres du Passé
394	La tête de la bête
395	La fin de la Confrérie
396	Une audience avec le roi
397	Vous nous avez bien servi
398	On recherche : Œil-de-ver
399	Débuts modestes
400	Des outils pour Steelgrill
401	Attendre la fin des travaux de Sirra
404	Une tâche putride
405	La Liche prodigue
407	Les Champs du Chagrin
408	La Crypte Familiale
409	Prouver l'allégeance
411	Le Retour de la Liche Prodigue
412	Opération Recombobulation
413	La bière Shimmer
414	Bière à Kadrell
415	La nouvelle cuvée de Rejold
416	Chasse au rat
417	La revanche du pilote
418	Les boudins de Thelsamar
419	Le pilote perdu
420	Les observations de Senir
421	Prouver votre valeur
422	La folie d'Arugal
423	La folie d'Arugal
424	La folie d'Arugal
425	Ivar l'Infect
426	La chute des moulins
427	En guerre avec la Croisade écarlate
428	Traqueurs noirs égarés
429	Cœurs sauvages
430	Retour vers Quinn
432	Ces satanés troggs !
433	Le serviteur public
434	L'attaque !
435	Une escorte pour Erland
436	Les fouilles d'Ironband
437	Le Champ des morts
438	Le bac délabré
439	Un indice vers les Poils-putrides
440	La bague ciselée
441	Raleigh et Undercity
442	L'attaque de l'île de Fenris
443	L'ichor de Poil-putride
444	L'origine des Poils-putrides
445	Livraison dans la forêt des Pins argentés
446	Thule Serres-de-corbeau
447	Une recette mortelle
448	Un rapport pour Hadrec
449	Le rapport des Traqueurs noirs
450	Une recette mortelle
451	Une recette mortelle
452	Embuscade à Bois-du-Bûcher
453	À la recherche de l'Obscure Silhouette
454	Après l'embuscade
455	Le défi d'Algaz
456	L'Equilibre de la nature
457	L'Equilibre de la nature
458	La Protectrice sylvestre
459	La Protectrice sylvestre
460	Reposer en… pièces
461	L’alcôve secrète
463	Le Gouverneur vert
464	Bannières de guerre
465	La manœuvre de Nek'rosh
466	À la recherche de l'incendicite
467	La quête de Stonegear
468	Un rapport pour le Montagnard Rockgar
469	Livraison quotidienne
470	En creusant dans la vase
471	Les devoirs de l'apprenti
472	La chute de Dun Modr
473	Un rapport au capitaine Stoutfist
474	Vaincre Nek'rosh
475	Une brise étrange
476	La corruption des Pins-tordus
477	Frontières
478	Des cartes et des runes
479	Enquête à Moulin-de-l'Ambre
480	Le Tisserand
481	L'analyse de Dalar
482	Les intentions de Dalaran
483	Les Reliques d'éveil
485	Trouver OOX-09/HL !
486	Ursal le Mutileur
487	La route de Darnassus
488	Les commandements de Zenn
489	En quête de rédemption !
490	Prime : Furbolgs pins-tordus
491	Une Baguette pour Bethor
492	Une Peste nouvelle
493	Voyage jusqu’aux contreforts d'Hillsbrad
494	Prêts à frapper
495	La Couronne de Volonté
496	L'élixir de souffrance
498	Sauvetage
499	L'élixir de souffrance
500	La prime Cassecrête
501	L'élixir de douleur
502	L'élixir de douleur
504	Les Combattants Cassecrête
505	Syndicat d'assassins
506	L'héritage de Blackmoore
507	Seigneur Aliden Perenolde
508	Le cadeau de Taretha
509	L'élixir d'agonie
510	Documents d'annonce d'attaque
511	Lettre codée
512	Nobles morts
513	L'élixir d'agonie
514	Le maître des lettres
516	Le Péril de Beren
517	L'élixir d'agonie
518	La Couronne de Volonté
519	La Couronne de Volonté
520	La Couronne de Volonté
521	La Couronne de Volonté
522	Contrat de l'assassin
523	La mort du baron Vardus
524	L'élixir d'agonie
525	D'autres mystères
526	Les lingots de sancteforge
527	La bataille d'Hillsbrad
528	La bataille d'Hillsbrad
529	La bataille d'Hillsbrad
530	La vengeance d'un mari
531	La vengeance de Vyrin
532	La bataille d'Hillsbrad
533	L'épée d'HumbertInfiltration
536	Le long de la côte
537	Le conseil noir
538	Austrivage
539	La bataille d'Hillsbrad
540	L'entretien des connaissances
541	La bataille d'Hillsbrad
542	Les livres de Milton
543	La tiare de Perenolde
544	L'invasion de la prison
545	Les patrouilles de Dalaran
546	Souvenirs de morts
547	Epée d'Humbert
549	ON RECHERCHE : Personnel du Syndicat
550	La bataille d'Hillsbrad
551	Le Parchemin ensorcelé
552	La vengeance d'Helcular
553	La vengeance d'Helcular
554	Stormpike décode
555	Bisque de tortue apaisante
556	Les Runes gravées
557	Les Bracelets de liaison
559	La preuve de Farren
560	La preuve de Farren
561	La preuve de Farren
562	Stormwind me voilà
563	Nouvelle affectation
564	Un problème très coûteux
566	ON RECHERCHE : baron Vardus
567	Dangereux !
568	La défense de Grom'gol
569	La défense de Grom'gol
570	Enchantement de Mok'thardin
571	Enchantement de Mok'thardin
572	Enchantement de Mok'thardin
573	Enchantement de Mok'thardin
574	Forces spéciales
575	L'offre et la demande
576	Gardez un œil dehors
577	Un peu d'assemblage est nécessaire
578	La Pierre des marées
580	La bibine perdue de Whiskey Slim
581	La chasse pour Yenniku
582	La chasse aux têtes
583	Bienvenue dans la jungle
584	Les têtes du clan Bloodscalp
585	En parlant avec Nezzliok
586	En parlant avec Gan'zulah
587	Faire un tabac
588	Le sort de Yenniku
589	Les Eclats vibrants
590	Un marché de voleur
591	La Vue de l'Esprit
592	Il faut sauver Yenniku
594	Message dans une bouteille
595	Les boucaniers de la Voile sanglante
596	Les Colliers d'os ensanglantés
597	Les boucaniers de la Voile sanglante
598	Collier d'os brisés
599	Les boucaniers de la Voile sanglante
600	La mauvaise mine de la KapitalRisk
601	Les élémentaires d'eau
602	Analyse magique
603	La Clé d'Ansirem
604	Les boucaniers de la Voile sanglante
605	Les éclats bleus chantants
606	Effrayer Philippe le Chancelant
607	De retour chez MacKinley
608	Les boucaniers de la Voile sanglante
609	Gages vaudou
610	Duncan "le Beau garçon"
611	La malédiction des marées
613	Le pied-bot de Maury
616	L'île hantée
617	De derrière les fagots
621	Le secret de Zanzil
622	La cocotte du caporal Kaleb
623	De derrière les fagots
624	Devinette de Cortello
625	Devinette de Cortello
626	Devinette de Cortello
627	Un service pour Krazek
628	L’Excelsior de chez Drizzlik
629	Le Récif infâme
630	Message dans une bouteille
631	Le viaduc de Thandol
632	Le viaduc de Thandol
633	Le viaduc de Thandol
634	L'appel à l'Alliance
635	Le cristal dans les montagnes
637	Lettre de Sully Balloo
638	Trollemort
639	Glyphe de Strom
640	Le Glyphe qui fut brisé
641	Glyphe de Thoradin
642	La Princesse emprisonnée
643	Glyphe d'Arathor
644	Glyphe de Trollbane
647	Le tord-boyaux de MacKreel
648	À la rescousse de OOX-17/TN !
649	La récupération de Houle
650	La récupération de Houle
651	Les pierres de lien
652	La Pierre cruciale
653	Les alliés de Myzrael
655	Trépas-d'Orgrim
656	L'invocation de la Princesse
657	Les indices d'une Peste nouvelle ?
658	Les indices d'une Peste nouvelle ?
659	Les indices d'une Peste nouvelle ?
660	Les indices d'une Peste nouvelle ?
661	Les indices d'une Peste nouvelle ?
662	Sauvetage en haute mer
663	Terre !
664	Chagrin noyé
665	Le trésor englouti
666	Le trésor englouti
667	La mort venue d'en-bas
668	Le trésor englouti
669	Le trésor englouti
670	Le trésor englouti
671	Magies immondes
672	L'éveil de l'esprit
673	Magies immondes
674	L'éveil de l'esprit
675	L'éveil de l'esprit
676	Menace sur le Trépas-d'Orgrim
677	L'appel du combat
678	L'appel du combat
679	L'appel du combat
680	La réelle menace
681	Le manoir de Nordclos
682	Les insignes de Stromgarde
683	Requête de Sara Balloo
684	On recherche : Marez Cowl
685	On recherche : Falconcrest et Otto
686	Hommage royal
687	Theldurin l’Egaré
688	Les alliés de Myzrael
689	Hommage royal
690	La demande de Malin
691	Valoir son poids en or
692	Les fragments perdus
693	La baguette au poing
694	Les défenses de Trelane
695	Enchantement d'Apprenti
696	Attaque sur la tour
697	La demande de Malin
698	Petit bonus du soir
699	Petit bonus du soir
700	Hommage royal
701	La ruse du raptor
702	La ruse du raptor
703	Ailes de busard grillées
705	Pêche aux perles
706	Enchantement flamboyant éclatant
707	Ironband a besoin de vous !
710	Étude des éléments : la roche
711	Étude des éléments : la roche
712	Étude des éléments : la roche
713	La tête froide l'emporte toujours
714	Un Gyro... quoi ?
717	Tremblement de terre
719	Un nain et ses outils
720	Un signe d'espoir
723	Espérance en la foi
724	Espérance en la foi
725	Avertir de la menace
726	Avertir de la menace
727	Aller à Ironforge chercher le « Sommaire de Yagyin »
728	Pour le « Sommaire de Yagyin »
729	Les absences du Prospecteur
730	Des problèmes à Sombrivage ?
731	Les absences du Prospecteur
732	Tremblement de terre
733	Demandes variées
734	Grandes difficultés
735	L'étoile, la main et le cœur
736	L'étoile, la main et le cœur
737	Le savoir perdu
738	Trouver Agmond
741	Les absences du Prospecteur
742	La Chasse d'Ashenvale
743	Le danger des Furies-des-vents
744	Préparation à la cérémonie
745	Partager la terre
746	Les fouilles des nains
747	La chasse commence
748	Eau empoisonnée
749	La Caravane dévastée
750	La chasse continue
751	La Caravane dévastée
752	Une humble contribution
753	Une humble contribution
754	Purification de Winterhoof
755	Les Rites de la Terre-mère
756	Le Totem de Thunderhorn
757	Le Rite de force
758	Purification de Thunderhorn
759	Le Totem de Wildmane
760	Purification de Wildmane
761	Chasse aux Rapaces
762	Un ambassadeur du mal
763	Les Rites de la Terre-mère
764	La KapitalRisk
765	Superviseur Fizsprocket
767	Le Rite de vision
769	Sac en peau de kodo
770	La Cape de démon balafrée
771	Le Rite de vision
772	Le Rite de vision
773	Le Rite de sagesse
775	Voyage à Thunder Bluff
776	Les Rites de la Terre-mère
777	Grandes difficultés
778	Ça promet d'être dur
780	Les sangliers de guerre apprivoisés
781	L'attaque du Camp Narache
782	Alliances rompues
783	Menace intérieure
784	Vaincre les traîtres
786	Déjouer l'agression des Kolkar
788	La dent tranchante
789	L'aiguillon du scorpide
791	Assumer ses responsabilités
792	Les vils quasits
793	Alliances rompues
794	Le médaillon de la Lame ardente
805	Faire un rapport au Village de Sen'jin
806	Noirs orages
808	Crâne de Minshina
812	Besoin d'un remède
815	Des oeufs pour l'omelette
816	L'égaré
817	Proie nécessaire
818	Un esprit parfaitement éduqué
819	Tonneau vide de Chen
821	Tonneau vide de Chen
823	Un rapport à Orgnil
824	Je'neu du Cercle terrestre
825	Des épaves
827	Rocher du crâne
829	Neeru Lamefeu
830	Les ordres de l'amiral
831	Les ordres de l'amiral
832	Ombres ardentes
833	Cimetière sacré
834	Des vents dans le désert
835	Des lignes sécurisées
836	À la rescousse de OOX-09/HL !
837	Empiètement
840	Sous les drapeaux de la Horde
842	Conscription à la Croisée
843	La réclamation de Gann
844	La menace des trotteurs des plaines
845	Les zhévras
846	La revanche de Gann
847	La ruse du raptor
848	Spores fongiques
849	La revanche de Gann
850	Les chefs des Kolkar
851	Verog le Derviche
852	Hezrul Marque-de-sang
853	Apothicaire Zamah
854	Un voyage à la Croisée
855	Les bracelets de centaures
857	La larme des lunes
858	Contact
860	Sergra Sombreronce
861	La voie du chasseur
863	La fuite
864	De retour vers l'Apothicaire Zinge
865	Les cornes de raptors
867	Les harpies pillardes
868	La chasse aux œufs
869	Les raptors voleurs
870	Les Bassins oubliés
871	Stopper les attaques des hurans
872	La perturbation cesse
874	Mahren Oeil-des-Cieux
875	Lieutenants harpies
876	Serena Plumesang
877	L'oasis stagnante
878	Tribus en guerre
879	Une trahison de l'intérieur
880	Source de vie
886	Les oasis des Tarides
887	Les flibustiers des Mers du sud
888	Course à la lentille
890	La livraison perdue
891	Sous le feu de l'ennemi
892	La livraison perdue
893	Des armes de choix
895	ON RECHERCHE : baron de Longrivage
896	La bonne fortune d'un mineur pauvre
897	Le Moissonneur
898	Hors du fort
899	Consumé par la haine
903	Les rôdeurs des Tarides
905	Les Faucheurs furieux
906	Une trahison de l'intérieur
907	Les lézards-tonnerre enragés
913	Le cri du faucon-tonnerre
916	Le venin des Tissebois
917	L'œuf d'araignée Tissebois
918	Les graines de sylvain
919	Les pousses de sylvain
920	Les appels de Tenaron
921	La couronne de la Terre
922	Rellian Vertecime
923	Tumeurs
924	La Graine démoniaque
927	Le cœur moussu
928	La couronne de la Terre
929	La couronne de la Terre
930	Le fruit luminescent
931	Les racines flamboyantes
932	Haine folle
933	La couronne de la Terre
935	La couronne de la Terre
936	L'aide à l'archidruide Runetotem
937	La clairière enchantée
938	Brume
939	Flûte de Xavaric
941	Une belle plante
942	Les absences du Prospecteur
943	Les absences du Prospecteur
944	Le Glaive du Maître
945	L'évasion de Therylune
947	La caverne aux champignons
949	Le camp du Marteau du crépuscule
950	La page qui rend fou
951	Les Reliques de Mathystra
952	Bosquet des Anciens
953	La chute d'Ameth'Aran
958	Les outils des Bien-nés
959	Fuite de porto aux docks
962	Fleur de serpent
963	Un amour éternel
964	Fragments de squelette
965	La Tour d'Althalaxx
966	La Tour d'Althalaxx
967	La Tour d'Althalaxx
968	Les puissances d'en-bas
969	Que la chance soit avec vous
970	La Tour d'Althalaxx
973	La Tour d'Althalaxx
974	À la recherche de la source
975	Cache de Mau'ari
976	De l’approvisionnement pour Auberdine
977	Yéti ? Y es-tu ?
978	Les Indomptables lunaires
979	Trouver Ranshalla
980	Les nouvelles sources
981	La Tour d'Althalaxx
982	Océan profond, mer immense
983	Bigobox 827
984	Quelle est l'ampleur de la menace ?
985	Quelle est l'ampleur de la menace ?
986	Un maître perdu
990	Voyage vers Ashenvale
991	Le nettoyage selon Raene
992	Étude des eaux de Gadgetzan
993	Un maître perdu
994	Évasion par la force
995	Évasion par la ruse
997	La terre de Denalan
1000	La nouvelle frontière
1001	Bigobox 411
1002	Bigobox 323
1003	Bigobox 525
1004	La nouvelle frontière
1007	L'ancienne statuette
1008	La grève de Zoram
1010	Les Cheveux de Bathran
1011	Les maladies des Réprouvés
1012	Les druides fous
1015	La nouvelle frontière
1017	Mage invocateur
1018	La nouvelle frontière
1019	La nouvelle frontière
1020	Jouvence d'Orendil
1021	Vil satyre ! dryades en danger !
1022	Le Val hurlant
1023	Le nettoyage selon Raene
1024	Le nettoyage selon Raene
1025	Une défense agressive
1026	Le nettoyage selon Raene
1027	Le nettoyage selon Raene
1028	Le nettoyage selon Raene
1029	Le nettoyage selon Raene
1030	Le nettoyage selon Raene
1031	La branche de Cénarius
1032	Mort aux satyres !
1033	Larme d'Elune
1034	Les ruines de Chimétoile
1035	Le lac Tombeciel
1037	Velinde Chantétoile
1038	Les effets personnels de Velinde
1039	Le port des Tarides
1040	Passage à Baie-du-Butin
1041	La route de la caravane
1042	La famille Carevin
1043	La Faux d'Elune
1044	Réponses aux questions
1045	Le nettoyage selon Raene
1046	Le nettoyage selon Raene
1047	La nouvelle frontière
1052	Sur le chemin écarlate
1054	Diminution de la menace
1055	Le nettoyage selon Raene
1056	Voyage au pic des Serres-Rocheuses
1057	À la reconquête du Val calciné
1058	Magie de la forêt de Jin'Zil
1059	À la reconquête du Val calciné
1060	Lettre à Jin'Zil
1061	Les esprits des Serres-Rocheuses
1062	Les invasions gobelines
1063	L'Ancienne
1064	L'aide des Réprouvés
1065	Un voyage vers Moulin-de-Tarren
1066	Le sang des innocents
1067	Le retour à Thunder Bluff
1068	Les machines à déchiqueter
1069	Omelette à la mousse profonde
1070	De garde dans les Serres-Rocheuses
1071	Du répit pour un gnome
1072	Un vieux collègue
1074	Inaptitude + Produits chimiques = Rigolo
1075	Un parchemin de Collin Mauren
1076	Des diables dans la marche de l'Ouest
1077	Livraison spéciale pour Gaxim
1078	Des retrouvailles pour Mauren
1079	Opérations secrètes – Plan A
1080	Opérations secrètes – Plan B
1081	Réception par Tyrande
1082	Une mise à jour pour la Sentinelle Thenysil
1083	Esprits enragés
1084	Les Anciens blessés
1085	De garde dans les Serres-Rocheuses
1086	L'aéroport de la machine volante
1087	L'héritage de Cénarius
1089	L'Antre
1090	Les ordres de Gerenzo
1091	Des nouvelles pour Kaela
1092	Les ordres de Gerenzo
1093	Super-Découpeur 6000
1094	D'autres instructions
1095	D'autres instructions
1096	Gerenzo Siffleclef
1097	La quête d'Elmore
1100	Journal de Lonebrow
1104	Le venin acide des salines
1105	Les carapaces durcies
1106	Martek l'Exilé
1107	Les nageoires incrustées
1110	Pièces de chariot explosif
1111	Maître des quais Dizzywig
1112	Les pièces détachées de Kravel
1113	Des cœurs zélés
1114	Une livraison pour les gnomes
1115	Le marchand de rumeurs
1116	De la Poussière de rêve dans les marécages
1117	Des rumeurs pour Kravel
1118	Retour à Baie-du-Butin
1119	La bière du sot
1120	Saoulez les gnomes
1121	Saoulez les gobelins
1122	Le compte rendu à Fizzlebub
1124	La dévastation
1125	Les esprits de Sudevent
1126	Une ruche dans la tour
1130	Melor envoie un message
1131	Broie-l'acier
1132	Fiora Grandes-oreilles
1133	Le voyage vers Astranaar
1134	Les Ailes-fières des Serres-Rocheuses
1135	Le venin de Haut-perchoir
1136	Gueule-glacée
1137	Des nouvelles pour Fizzle
1138	Fruit de la mer
1140	La tour d'Althalaxx
1141	La famille à la canne à pêche
1143	La tour d'Althalaxx
1145	L'essaim s'agrandit
1146	L'essaim s'agrandit
1147	L'essaim s'agrandit
1148	Des parties de l'essaim
1149	L'épreuve de la Foi
1150	L’épreuve de l’Endurance
1151	L'épreuve de la Force
1152	L'épreuve de la Connaissance
1153	Un nouveau minerai
1154	L'épreuve de la Connaissance
1159	L'épreuve de la Connaissance
1164	Le voleur volé
1166	Les soucis du Seigneur Mok'Morokk
1167	La tour d'Althalaxx
1168	L'armée des dragons noirs
1169	Identification de la portée
1170	La portée d'Onyxia
1171	La portée d'Onyxia
1172	La portée d'Onyxia
1173	Défier le Seigneur Mok'Morokk
1175	Les cahots de la piste
1176	Allégement de la structure
1177	Faim !
1178	Mécénat gobelin
1179	Les frères Brassbolts
1180	Mécénat gobelin
1181	Mécénat gobelin
1182	Mécénat gobelin
1183	Mécénat gobelin
1184	Des parties de l'Essaim
1185	Sous la chitine...
1186	Le dix-huitième pilote
1187	Les trucs de Razzeric
1188	La sécurité d'abord
1189	La sécurité d'abord
1190	Rester dans la course
1194	Les schémas de Rizzle
1195	La flamme sacrée
1196	La flamme sacrée
1197	La flamme sacrée
1201	Les espions de Theramore
1202	Les docks de Theramore
1204	Soupe de Rochefange aux insectes
1205	Mortebourbe
1206	Jarl a besoin d’yeux
1218	Epices apaisantes
1219	Le rapport orc
1220	Le capitaine Vimaire
1238	Le rapport perdu
1239	La tête coupée
1240	Le Sorcier-docteur troll
1241	Un diplomate a disparu
1242	Un diplomate a disparu
1243	Un diplomate a disparu
1244	Un diplomate a disparu
1245	Un diplomate a disparu
1246	Un diplomate a disparu
1247	Un diplomate a disparu
1248	Un diplomate a disparu
1249	Un diplomate a disparu
1250	Un diplomate a disparu
1251	Le bouclier noir
1252	Le lieutenant Paval Reethe
1253	Le Bouclier noir
1258	... Et des bestioles
1259	Le lieutenant Paval Reethe
1261	Marg parle
1262	Rapport à Zor
1264	Un diplomate a disparu
1265	Un diplomate a disparu
1266	Un diplomate a disparu
1267	Un diplomate a disparu
1268	Des empreintes de sabots suspectes
1269	Le lieutenant Paval Reethe
1271	Fête au Solitaire Bleu
1273	Questionner Reethe
1274	Un diplomate a disparu
1276	Le Bouclier noir
1282	Ils l'appellent Jim le Souriant
1284	Des empreintes de sabots suspectes
1285	Les hommes de Daelin
1286	Les déserteurs
1287	Les déserteurs
1319	Le Bouclier noir
1320	Le Bouclier noir
1321	Le Bouclier noir
1322	Le Bouclier noir
1323	Le Bouclier noir
1324	Un diplomate a disparu
1338	La mission de Stormpike
1339	La mission du Montagnard Stormpike
1358	Un échantillon pour Helbrim
1359	Une livraison pour Zinge
1361	Regthar Seuil-de-mort
1362	Les Kolkar de Désolace
1363	Les ordres de Mazen
1364	Les ordres de Mazen
1366	La prime aux centaures
1367	L'alliance avec les Magram
1368	L'alliance avec les Gelkis
1369	Larmes brisées
1370	Voleur de viande
1372	La vérité, rien que la vérité
1382	Une étrange alliance
1383	La vérité, rien que la vérité
1384	Raid sur les Kolkar
1385	Une violente politique
1386	Assaut sur les Kolkar
1387	La prime aux centaures
1388	La vérité, rien que la vérité
1389	Les cristaux de draenéthyste
1391	La vérité, rien que la vérité
1392	Noboru le Gourdin
1393	L'évasion de Galen
1394	Le dernier voyage
1395	Fournitures pour Rempart-du-Néant
1396	Des créatures sauvages rôdent
1398	Bois flotté
1418	Neeka Balafre-sanglante
1419	Les coyotes voleurs
1420	Le rapport à Helgrum
1421	Le chariot perdu
1422	Le danger venu des flots
1424	Le bassin des larmes
1425	La remise du chargement
1426	Le danger venu des flots
1427	Le danger venu des flots
1428	Le danger permanent
1429	L'Exilé atal'ai
1430	Viande fraîche
1431	Les relations de l'Alliance
1432	Les relations de l'Alliance
1433	Les relations de l'Alliance
1434	Souillé par les satyres
1435	Esprits consumés
1436	Les relations de l'Alliance
1437	La recherche de Vahlarriel
1438	La recherche de Vahlarriel
1439	À la recherche de Tyranis
1440	Le retour vers Vahlarriel
1444	De retour vers Fel’Zerul
1447	Un diplomate a disparu
1448	À la recherche du temple
1449	Vers les Hinterlands
1450	Le Maître des gryphons Talonaxe
1451	Rhapsody Croquejarret
1452	Le Kocktail Kalimdor de Rhapsody
1453	Les affaires de Récupérateurs SA en Désolace
1454	L'épave de Karnitol
1455	L'épave de Karnitol
1456	L'épave de Karnitol
1457	L'épave de Karnitol
1458	Des réactifs pour les Récupérateurs
1459	Des réactifs pour les Récupérateurs
1465	La recherche de Vahlarriel
1466	Des réactifs pour les Récupérateurs
1467	Des réactifs pour Récupérateurs SA
1469	L'histoire de Rhapsody
1470	Lever le voile
1471	Le lien
1472	La dévoreuse d'âmes
1473	La créature du Vide
1474	Le lien
1476	Des cœurs purs
1477	Fournitures vitales
1478	Les invocations de Halgar
1480	Le corrupteur
1481	Le corrupteur
1482	Le corrupteur
1483	Ziz Fizzik
1484	Le corrupteur
1485	Les vils quasits
1488	Le corrupteur
1489	Hamuul Totem-runique
1490	Nara Crin-Sauvage
1492	Maître des quais Dizzywig
1498	La voie de la défense
1499	Les vils quasits
1501	La créature du Vide
1502	Thun'grim Mirefeu
1503	Acier forgé
1504	Le lien
1505	Le vétéran Uzzek
1506	Les invocations de Gan'rul
1507	La dévoreuse d'âmes
1508	Cazul l'aveugle
1509	Des nouvelles de Dogran
1510	Des nouvelles de Dogran
1511	Breuvage de Ken'zigla
1512	Le cadeau de l'amour
1513	Le lien
1515	La captivité de Dogran
1516	L'appel de la terre
1517	L'appel de la terre
1518	L'appel de la terre
1519	L'appel de la terre
1520	L'appel de la terre
1521	L'appel de la terre
1523	L'appel du feu
1524	L'appel du feu
1525	L'appel du feu
1526	L'appel du feu
1527	L'appel du feu
1528	L'appel de l'eau
1529	L'appel de l'eau
1530	L'appel de l'eau
1531	L'appel de l'air
1532	L'appel de l'air
1534	L'appel de l'eau
1535	L'appel de l'eau
1536	L'appel de l'eau
1560	La quête de Tooga
1598	Le Tome dérobé
1599	Les débuts
1638	L'entraînement du guerrier
1639	Bartleby le poivrot
1640	Battre Bartleby
1642	Le Tome de divinité
1643	Le Tome de divinité
1644	Le Tome de divinité
1646	Le Tome de divinité
1647	Le Tome de divinité
1648	Le Tome de divinité
1649	Le Tome de la bravoure
1650	Le Tome de la bravoure
1651	Le Tome de la bravoure
1652	Le Tome de la bravoure
1656	Une tâche inachevée
1661	Le Tome de noblesse
1665	Tasse de Bartleby
1666	Le maréchal Haggard
1667	Jack Dent-Morte
1679	Muren Foudrepique
1680	Tormus Forge-profonde
1681	Base d'Ironband
1682	Armes en fer gris
1683	Vorlus Vilsabot
1685	Convocation de Gakin
1686	L'Ombre d'Elura
1689	Le lien
1690	Châtier les Bat-le-désert
1691	Continuer à châtier les Bat-le-désert
1692	Forgeron Mathiel
1698	Yorus Brasselorge
1699	Le défi de Rethban
1701	Une cotte de mailles en acier trempé
1702	Fabricant de bouclier
1705	Le sang ardent
1706	L'armure de Grimand
1707	Prime de la poche à eau
1708	Le corail de fer
1710	Coquilles desséchées au soleil
1712	Cyclonien
1713	L'invocation
1715	L'Agneau assassiné
1716	La dévoreuse d'âmes
1717	Convocation de Gakin
1718	L'île mortelle
1719	La Dispute
1738	Le cœur du bois
1739	Le lien
1758	Tome de la Cabale
1778	Le Tome de divinité
1779	Le Tome de divinité
1780	Le Tome de divinité
1781	Le Tome de divinité
1783	Le Tome de divinité
1784	Le Tome de divinité
1785	Le Tome de divinité
1786	Le Tome de divinité
1787	Le Tome de divinité
1788	Le Tome de divinité
1791	La Vigie des vents
1795	Le lien
1798	À la recherche de Strahad
1799	Fragments de l'Orbe d'Orahil
1801	Tome de la Cabale
1802	Tome de la Cabale
1803	Tome de la Cabale
1804	Tome de la Cabale
1805	Tome de la Cabale
1806	Le test de droiture
1818	Parler à Dillinger
1819	Ulag le Fendeur
1820	Parler à Coleman
1821	L'héritage des Agamand
1822	Une arme en héritage
1823	Parler à Ruga
1824	L'épreuve du Champ des géants
1825	Parler à Thun'grim
1839	Ula'elek et les Gantelets de brutalité
1840	Orm Stonehoof et le Camail de brutalité
1841	Velora Nitely et les Jambières de brutalité
1842	Les sabots de satyre
1844	La corne de chimère
1846	Les tibias de Dragonmaw
1858	La Main brisée
1860	Parler à Jennea
1861	Le lac Miroir
1879	Parler à Bink
1880	Le Bidulotron de youplala
1881	Parler à Anastasia
1882	La ferme des Balnir
1883	Parler à Un'thuwa
1884	Les Tas de Ju-Ju
1886	Les Traqueurs noirs
1898	Les Traqueurs noirs
1899	Les Traqueurs noirs
1918	Les éléments souillés
1919	Rendre compte à Jennea
1920	Trouver le Solitaire bleu
1921	Rassembler les matériaux
1938	Traité d'Ur sur la Magie des Ombres
1939	Grand sorcier Andromath
1940	Soie d'araignée en parfait état
1941	La robe de tisse-mana
1942	L'Habit du noeud astral
1943	Parler à Deino
1944	Les Eaux de Xavian
1945	Les sœurs rieuses
1946	L'Habit du néant
1947	Voyager vers le Marais
1948	Les Objets de Puissance
1949	Des secrets cachés
1950	Trouver le Scoop
1952	La baguette du mage
1953	Retourner dans le Marais
1954	L'orbe infernal
1955	L'Exorcisme
1957	Les éruptions de mana
1958	L'Energie céleste
1959	Rendre compte à Anastasia
1960	Enquêter dans le magasin de l'Alchimiste
1961	Rassembler les matériaux
1962	Robe du feu-sorcier
1963	La Main brisée
1978	Les Traqueurs noirs
1999	Les outils du métier
2038	Les fournitures perdues de Bingles
2039	Trouvez Bingles
2041	Allez voir Shoni
2078	La vengeance de Gyromast
2098	La recherche de Gyromast
2118	Terres malades
2138	Nettoyage de l'infection
2139	Espoir de Tharnariun
2158	Repos et détente
2159	Livraison à Dolanaar
2160	Des provisions pour Tannok
2161	Un Fardeau de Péon
2205	Chercher le SI:7
2206	Effraction
2218	La voie du salut
2238	Simple subterfuge
2239	Rapport d'Onin
2241	Pomme d'amour
2242	L'appel du destin
2258	Les réactifs des Terres ingrates
2259	Erion Murmombre
2260	L'ordre d'Erion
2281	Le Rendez-vous des Carmines
2282	La scierie d'Alther
2298	Extorsion royale
2299	Cap sur Hulfdan !
2359	La Tour de Klaven
2360	Mathias et les Défias
2378	Trouver la Main brisée
2380	Cap sur Orgrimmar !
2381	Piller les Pilleurs
2382	Wrenix de Ratchet
2383	Parchemin simple
2438	Le Capturêve d'émeraude
2439	Les Disques de platine
2440	Les Disques de platine
2458	Sous le couvert de la nuit
2459	Ferocitas le Mangeur de rêves
2460	Le Salut brisé
2478	Mission : possible mais non probable
2479	L'aide d'Hinott
2480	L'aide d'Hinott
2498	Retour vers Denalan
2499	Froncechêne
2500	Les réactifs des Terres ingrates
2518	Les larmes de la Lune
2519	Le Temple de la Lune
2520	Sacrifice de Sathrah
2541	Le druide dormant
2561	Le druide de la Griffe
2581	Joues de Raillecroc
2583	La vitalité du sanglier
2585	Le coup décisif
2601	La morsure du basilic
2603	La vigueur du vautour
2605	Le gobelin assoiffé
2606	De bon goût
2607	Le toucher de Zanzil
2608	Le toucher de Zanzil
2609	Le toucher de Zanzil
2621	Le déshonoré
2622	Les ordres disparus
2623	Le Parleur des marécages
2641	L'ingrédient secret de Sprinkle
2661	Livraison pour Marin
2662	Elixir Noggenfogger
2681	Les pierres qui nous lient
2701	Les héros des Anciens
2702	Les héros des Anciens
2742	Rin'ji est pris au piège !
2743	Le couvert de l'obscurité
2744	Le chasseur de démons
2745	En infiltrant le Château
2746	Des objets d’une certaine importance
2766	Trouvez OOX-22/FE !
2767	Sauvez OOX-22/FE !
2781	ON RECHERCHE : Caliph Dard-de-scorpide
2782	Secret de Rin'ji
2783	Querelles mesquines
2784	Perte d'honneur
2801	Une histoire de chagrin
2821	La marque de la qualité
2822	La marque de la qualité
2844	Le garde géant
2845	Shay l'égarée
2862	La guerre avec les Griffebois
2863	Frappe sur les Alphas
2866	Les ruines de Solarsal
2867	Retourner au bastion de Feathermoon
2869	Contre les Hainecrête
2870	Contre le Seigneur Shalzaru
2871	Livraison de la relique
2872	Les dettes de Stoley
2873	Chargement de Stoley
2874	Livraison à MacKinley
2875	ON RECHERCHE : André Barbe-en-feu
2876	Horaires des bateaux
2877	Nettoyer le rocher de l'Affût
2879	Le Bâton d'Equinex
2880	Chasse au collier troll
2902	Enquête chez les Griffebois
2903	Les plans de bataille
2933	Bouteilles de venin
2934	Glande à venin intacte
2935	Consulter Maître Gadrin
2937	L'invocation de Shadra
2938	Du venin pour Undercity
2939	En savoir plus
2940	Feralas : une histoire
2941	Le prêt
2942	La Pierre du matin
2943	Troyas
2944	Le Preneur d'images FX
2946	Questions sans réponses
2948	Amélioration gnomique
2950	Nogg améliore l'anneau
2954	Le Gardien des pierres
2963	Prodiges d'Uldum
2964	Travail imminent
2965	Prodiges d'Uldum
2966	Questions sans réponses
2967	Le retour à Thunder Bluff
2968	Travail imminent
2969	Liberté pour toutes les créatures
2970	Justice de châtiment
2972	Justice de châtiment
2973	Une nouvelle cape
2974	Une découverte sinistre
2975	Les ogres de Feralas
2976	Une découverte sinistre
2977	Retour à Ironforge
2978	Le parchemin Gordunni
2979	Sombre cérémonie
2980	Les ogres de Feralas
2981	Menace sur Feralas
2982	Les Plateaux sauvages
2983	L'appel du feu
2984	L'appel du feu
2987	Cobalt Gordunni
2988	Les cages Witherbark
2989	L'autel de Zul
2990	Thadius Sinissombre
2992	La Divination
2993	Retour dans les Hinterlands
2994	Sauver Bec-tranchant
2995	Lignes de communication
2996	À la recherche de Strahad
2997	Le Tome de divinité
2998	Le Tome de divinité
2999	Le Tome de divinité
3001	À la recherche de Strahad
3002	L'Orbe Gordunni
3022	À manipuler avec soin
3062	Coeur noir
3063	Se venger des Ruissenord
3065	Tablette simple
3082	Tablette gravée
3083	Tablette codée
3084	Tablette runique
3085	Tablette bénie
3086	Tablette glyphée
3087	Parchemin gravé
3088	Parchemin codé
3089	Parchemin runique
3090	Parchemin contaminé
3091	Note simple
3092	Note gravée
3093	Note runique
3094	Note verdoyante
3095	Parchemin simple
3096	Parchemin codé
3097	Parchemin béni
3098	Parchemin glyphé
3099	Rouleau contaminé
3100	Lettre simple
3101	Lettre consacrée
3102	Lettre codée
3103	Lettre bénie
3104	Lettre glyphée
3105	Lettre contaminée
3106	Rune simple
3107	Rune consacrée
3108	Rune gravée
3109	Rune codée
3110	Rune bénie
3112	Note de service simple
3113	Note de service codée
3114	Note de service glyphée
3115	Note de service contaminée
3116	Sceau simple
3117	Sceau gravé
3118	Sceau codé
3119	Sceau béni
3120	Sceau verdoyant
3121	Une Requête étrange
3122	Retourner voir le sorcier-docteur Uzer'i
3123	Test du récipient
3124	Hippogryphe miniaturisé
3125	Dragon féérique miniaturisé
3126	Tréant miniaturisé
3127	Géant des montagnes miniaturisé
3128	Matériaux Naturels
3129	Armes de l'Esprit
3130	Contre les Hainecrête
3161	Gahz'ridienne
3181	La corne de la bête
3182	Titre de propriété
3201	Enfin !
3221	Parler à Renferrel
3261	Jorn Oeil-des-Cieux
3281	Argent volé
3301	Mura Totem-Runique
3361	Les malheurs d'un réfugié
3362	La vallée des Chardonniers
3364	Une livraison de thé brûlant
3365	Rapporter la Tasse
3367	Les pierres de Suntara
3368	Les pierres de Suntara
3369	Au coeur des cauchemars
3370	Au coeur des cauchemars
3371	La justice des nains
3372	La libération
3374	L'Essence d'Eranikus
3376	La fin de Brochaigu !
3377	Prière à Elune
3378	Prière à Elune
3441	Châtiment divin
3442	La flamme parfaite
3443	Forger le manche
3444	Le Cercle de pierres
3445	Le Temple englouti
3448	La transmission du fardeau
3449	Les runes des arcanes
3450	Une collecte facile
3451	Signal de la récupération
3452	L'enveloppe de la flamme
3453	La Torche de vindicte
3454	La Torche de vindicte
3461	Le retour vers Tymor
3462	L'écuyer Maltrake
3463	Allumer le feu !
3481	Bibelots...
3501	Tout se compte en grandes quantités
3505	Trahison
3508	Briser l'Amulette
3509	Le nom de la bête
3510	Le nom de la bête
3511	Le nom de la bête
3512	Par les mots d'Eranikus
3513	Le Parchemin runique
3514	Présence de la Horde
3517	L'art du vol
3518	Livraison à Magatha
3519	Un ami dans le besoin
3520	Esprits de Hurleurs
3521	Antidote d'Iverron
3522	Antidote d'Iverron
3524	Echouage
3541	Livraison pour Jes'rimon
3542	Livraison à Andron Gant
3561	Livraison à l'archimage Xylem
3562	Le Paiement de Magatha à Jediga
3563	Le Paiement de Jes'rimon à Jediga
3564	Le Paiement d'Andron à Jediga
3565	Le Paiement de Xylem à Jediga
3566	Debout, Obsidion !
3568	Corruption Suintante
3569	Corruption Suintante
3601	Kim'jael évidemment !
3621	La Formation de Felbane
3625	Armes Fel en Azsharite enchantée
3626	Retour aux Terres foudroyées
3627	Réunir les morceaux de l'Amulette brisée.
3628	Vous êtes Rakh'likh, démon
3631	Invoquer un Palefroi corrompu
3661	Dans les faveurs d'Elune ?
3681	Le Tome de divinité
3701	Les ruines fumantes de Thaurissan
3702	Les ruines fumantes de Thaurissan
3721	Un OOX rien que pour vous
3741	Le collier d'Hilary
3761	La terre d'Un'Goro
3762	L'aide à l'archidruide Runetotem
3763	L'aide à l'archidruide Staghelm
3764	La terre d'Un'Goro
3765	La dépravation au loin
3781	La recherche sur la Fibre d'aurore
3782	La recherche sur la Fibre d'aurore
3783	Yéti ? Y es-tu ?
3784	L'aide à l'archidruide Runetotem
3787	La requête de Jonespyre
3788	La requête de Jonespyre
3789	Assister l'archidruide Staghelm
3790	Assister l'archidruide Staghelm
3821	Le Rocher des Cognepeurs
3823	Exterminer les Brûlentrailles
3824	Le seigneur-brute Gor'tesh
3825	Une tête d'ogre au bout d'une pique = une fête
3841	Un orphelin à la recherche d'un foyer
3843	Un tout nouveau membre dans la famille
3844	C'est un Secret pour tout le monde
3845	C'est un secret pour tout le monde
3881	Le sauvetage de l'expédition
3882	Faites rouler les os
3883	Ecologie étrangère
3884	Le journal de Williden
3901	Faites cliqueter les thorax !
3902	La chasse aux trésors
3904	Les vendanges de Milly
3905	Manifeste des vendanges
3908	C'est un Secret pour tout le monde
3909	L'élixir de Videre
3912	Rendez-vous à la tombe
3913	Une situation grave
3914	L'épée de Linken
3921	Wenikee Bakaboulon
3922	Les Petites pièces
3923	Rilli Grassougob
3941	Un gnome dans le besoin
3942	Les souvenirs de Linken
3961	L'aventure de Linken
3962	C'est dangereux d'y aller seul
4021	La contre-attaque !
4022	Un goût de flammes
4023	Un goût de flammes
4061	La révolte des machines
4062	La révolte des machines
4084	Coeur d'argent
4101	Purifie Gangrebois
4102	Purifie Gangrebois
4120	La force de la corruption
4124	Le messager disparu
4125	Le messager disparu
4127	Débris de bateau
4129	Le couteau révélé
4130	La lecture psychométrique
4131	Les gnolls Griffebois
4135	Le Gouffre grouillant
4141	Muigin et Larion
4142	Visite à Gregan
4145	Larion et Muigin
4146	Carburant de baguette
4147	Atelier de Marvon
4182	La menace des draconiens
4183	Les véritables maîtres
4184	Les véritables maîtres
4185	Les véritables maîtres
4186	Les véritables maîtres
4223	Les véritables maîtres
4224	Les véritables maîtres
4243	À la poursuite d'A-mi 01
4244	À la poursuite d'A-mi 01
4245	À la poursuite d'A-mi 01
4261	Esprit d'un ancien
4265	L'évasion de la ruche
4266	Accueil d'un héros
4267	L'ascension des silithides
4281	La livraison à Thalanaar
4283	CINQUANTE ! OUI !
4284	Cristaux de puissance
4285	Le Pylône nord
4287	Le Pylône est
4288	Le Pylône ouest
4289	Les gorilles d'Un'Goro
4290	La nourriture de Lar'korwi
4291	Un parfum pour Lar'korwi
4292	Un appât pour Lar'korwi
4293	Un échantillon de Limon...
4294	... et un échantillon de Limon
4296	Tablette des Sept
4297	Nourriture pour bébé
4298	L'amour d'un parent
4300	Les armes aux lames d'os
4301	Le puissant U'cha
4321	Ceci explique cela
4402	Surprise aux pommes de cactus de Galgar
4421	La corruption des Jadefeu
4441	Anciens corrompus
4442	Purifié !
4449	Piégé !
4450	Grand livre de Tanaris
4451	La Clé de la liberté
4485	Le Tome de noblesse
4486	Le Tome de noblesse
4487	Invoquer un Palefroi corrompu
4488	Invoquer un Palefroi corrompu
4489	Invoquer un Palefroi corrompu
4490	Invoquer un Palefroi corrompu
4493	La marche des silithides
4494	La marche des silithides
4495	Un bon ami
4496	Fiasco dans la jungle
4501	Attention aux pterreurdactyles
4502	Activité volcanique
4503	La machine volante de Shizzle
4504	Ultra collant
4505	Puits de la corruption
4506	Sabres corrompus
4507	Le pion prend la reine
4508	Le calme avant la tempête
4509	Le calme avant la tempête
4510	Le calme avant la tempête
4511	Le calme avant la tempête
4512	Un grand périple pour une petite gelée
4513	Un grand périple pour une petite Gelée
4521	Gardiens sauvages
4542	Un message pour le poste de Librevent
4581	Kayneth Mortebrise
4641	Votre place en ce monde
4642	Trafic d'influences
4681	Échouage
4721	Les gardiens sauvages
4722	La tortue de mer échouée
4723	La créature marine échouée
4725	La tortue de mer échouée
4726	L'essence de rejeton
4727	La tortue de mer échouée
4728	La créature marine échouée
4730	La créature marine échouée
4731	La tortue de mer échouée
4732	La tortue de mer échouée
4733	La créature marine échouée
4736	À la recherche de Menara Voidrender
4737	À la recherche de Menara Voidrender
4738	À la recherche de Menara Voidrender
4739	À la recherche de Menara Voidrender
4740	On recherche : Fondeboue !
4741	Les gardiens sauvages
4761	Thundris Tissevent
4762	La Bondissante
4763	La corruption des Noirbois
4765	La livraison à Ridgewell
4767	Le cavalier céleste
4770	Vers le pays natal
4781	Les composants de la robe sanglante dorée enchantée
4782	Les composants de la robe sanglante dorée enchantée
4783	Les composants de la robe sanglante dorée enchantée
4784	Les composants de la robe sanglante dorée enchantée
4786	La Robe terminée
4787	L'oeuf antique
4808	Felnok Ressordacier
4809	Cornes de Noroît
4810	Retourner voir Tinkee
4811	Le cristal rouge
4812	Comme l'eau tombe en cascade
4813	Les fragments à l'intérieur
4821	L'oeuf étrange
4841	Pacifier les centaures
4842	Sources étranges
4861	Les Indomptables enragés
4863	Les Indomptables enragés
4864	Les Indomptables enragés
4865	Serpent sauvage
4881	Complot d'assassinat
4882	Secrets gardés
4883	Secrets gardés
4901	Les gardiens de l'autel
4902	Les Indomptables d'Elune
4903	Ordre du chef de guerre
4904	Libre, enfin !
4906	Plus de corruption
4921	Disparition au combat
4941	Sagesse d'Eitrigg
4961	Purifie l'Orbe d'Orahil
4962	Un éclat de gangrechien
4963	Eclat d'Infernal
4964	L'Orbe complet de Dar'Orahil
4965	Connaissance de l'Orbe d'Orahil
4966	Protéger Kanati Greycloud
4967	Connaissance de l'Orbe d'Orahil
4968	Connaissance de l'Orbe d'Orahil
4969	Connaissance de l'Orbe d'Orahil
4971	Une question de temps
4972	Arrêt du temps
4974	Pour la Horde !
4975	L'Orbe complet de Noh'Orahil
4976	Rapporter l'Orbe purifié
4984	La faune et la flore souffrent aussi
4985	La faune et la flore en souffrent aussi
4986	La branche de chêne à glyphes
4987	La branche de chêne à glyphes
5021	Mieux vaut tard que jamais
5022	Mieux vaut tard que jamais
5023	Mieux vaut tard que jamais
5041	Ravitaillement pour la Croisée
5048	Emma la bonne pâte
5049	Le blues de Jeremiah
5050	Charme porte-bonheur
5052	Joyaux de sang d'Agammagan
5054	Ursius des Crocs acérés
5055	Brumeran des Noroît
5061	Forme aquatique
5062	Feu sacré
5064	Espionner le Totem sinistre
5065	Les tablettes perdues de Mosh'aru
5066	Un appel aux armes : les Maleterres
5082	La menace des Tombe-hiver
5083	L'eau de feu de Tombe-hiver
5084	Corrompu
5085	Gelée mystère
5086	Horreurs toxiques
5087	Les messagers des Tombe-hiver
5090	Un appel aux armes : les Maleterres
5091	Un appel aux armes : les Maleterres
5092	Nettoyer le passage
5093	Un appel aux armes : les Maleterres
5094	Un appel aux armes : les Maleterres
5095	Un appel aux armes : les Maleterres
5096	Diversions écarlates
5097	Tout au long des tours de guet
5098	Tout au long des tours de guet
5121	Le grand chef Tombe-hiver
5123	Le dernier morceau
5128	Paroles du Grand Chef
5142	La petite Pamela
5147	On recherche : Arnak Grimtotem
5151	Hypercapaciteur bidulotron
5152	Tante Marlene
5153	Un étrange historien
5154	Les annales de Darrowshire
5155	Les forces de Jaedenar
5156	Enquête sur la corruption
5157	Recueillir de l'eau souillée
5158	À la recherche de soutien spirituel
5159	L'eau purifiée retourne à Gangrebois
5161	La colère du vol bleu
5162	La colère du vol bleu
5163	Yéti ? Y es-tu ?
5164	Guide de l'Indocile
5165	En calmant les flammes de protection
5166	La cuirasse du vol chromatique
5167	Cuissardes des duellistes chromatiques
5168	Héros du Darrowshire
5181	Vilains de Darrowshire
5202	Une étrange clé rouge
5203	Sauvetage à Jaedenar
5204	Le châtiment de la Lumière
5206	Les maraudeurs du Darrowshire
5210	Frère Carlin
5211	Défenseurs de Darrowshire
5215	Les chaudrons du Fléau
5216	Cible : le Champ de Felstone
5217	Retour au camp du Noroît
5219	Cible : les Larmes de Dalson
5220	Retour au camp du Noroît
5222	Cible : le Repaire putride
5223	Retour au camp du Noroît
5225	Cible : la Flétrissure de Gahrron
5226	Retour au camp du Noroît
5228	Les chaudrons du Fléau
5229	Cible : le Champ de Felstone
5230	Retour à la Barricade
5231	Cible : les Larmes de Dalson
5232	Retour à la Barricade
5233	Cible : le Repaire putride
5234	Retour à la Barricade
5235	Cible : la Flétrissure de Gahrron
5236	Retour à la Barricade
5237	Mission accomplie !
5238	Mission accomplie !
5241	Oncle Carlin
5242	Un coup final
5244	Les ruines de Kel'Theril
5245	Les Esprits troublés de Kel'Theril
5246	Fragments du passé
5249	Au Berceau-de-l'Hiver
5250	Pluie-d'Etoiles
5261	Eagan le tanneur
5264	Seigneur Maxwell Tyrosus
5265	Siège de l’Aube d'argent
5321	Le dormeur s'est éveillé
5342	Le dernier Barov
5344	Le dernier Barov
5361	Arbre familial
5381	La Main d'Iruxos
5385	Les restes de Trey Lightforge
5386	La prise du jour
5401	Brevet de l'Aube d'argent
5405	Brevet de l'Aube d'argent
5441	Les péons paresseux
5461	L'humain, Ras Murmegivre
5462	Le moribond, Ras Murmegivre
5465	Souvenir lié
5481	La tâche de Gordo
5482	Herbe maléfique
5501	Collectionneur d'os
5503	Brevet de l'Aube d'argent
5505	La clé de Scholomance
5511	La clé de Scholomance
5514	Moisissure rime avec…
5527	Un reliquaire de pureté
5534	L'équipement "manquant" de Kim'jael
5535	Agitation spirituelle
5536	Un pays plein de haine
5537	Fragments de squelette
5538	Moisissure rime avec…
5541	Munitions pour Rumbleshot
5542	Chiens-démons
5543	Ciel couleur de sang
5544	Larve putride
5545	Un sac d'embrouilles
5561	Le rassemblement des kodos
5581	Les portails de la Légion
5601	Pamela, ma sœur
5621	Vêtements de la lune
5622	Au service d'Elune
5623	Au service de la Lumière
5624	Vêtements de la Lumière
5625	Vêtements de la Lumière
5626	Au service de la Lumière
5627	Etoiles d'Elune
5629	Retour à la maison
5637	Prière du désespoir
5642	Garde des ténèbres
5643	Garde des ténèbres
5644	Peste dévorante
5646	Peste dévorante
5648	Vêtements de la spiritualité
5649	Au service de la spiritualité
5650	Vêtements des ténèbres
5651	Au service des ténèbres
5652	Le maléfice de faiblesse
5654	Le maléfice de faiblesse
5658	Toucher de faiblesse
5660	Toucher de faiblesse
5662	Toucher de faiblesse
5673	Grâce d'Elune
5676	Retour d'information de l'Arcane
5677	Retour d'information de l'Arcane
5679	Peste dévorante
5680	Garde des ténèbres
5713	Un tir. Un tué
5726	Ennemis cachés
5727	Ennemis cachés
5729	Ennemis cachés
5730	Ennemis cachés
5741	Sceptre de lumière
5742	Rédemption
5762	Hemet Nesingwary Jr.
5763	Chasse à Strangleronce
5781	Aux mémoires perdues
5801	Forgée dans la Fournaise
5802	Forgée dans la Fournaise
5803	Le Scarabée d'Araj
5804	Le Scarabée d'Araj
5821	Garde du corps à recruter
5845	De l'honneur perdu
5846	L'amour et la famille
5861	Trouver Myranda
5862	Le subterfuge écarlate
5863	La base des Cognedunes
5881	Puiser dans les réserves
5882	Du baume en chassant
5901	Une Plaie sur la Croisade
5902	Une Plaie sur la Croisade
5903	Une Plaie sur la Croisade
5904	Une Plaie sur la Croisade
5921	Reflet-de-Lune
5922	Reflet-de-Lune
5923	Écouter l'appel
5924	Écouter l'appel
5925	Écouter l'appel
5926	Écouter l'appel
5928	Écouter l'appel
5929	L'esprit du Grand ours
5930	Esprit du Grand ours
5931	Retour à Darnassus
5932	Retour vers Thunder Bluff
5941	Retourner voir Chromie
5943	La caravane de Gizelton
5944	En rêves
5961	Le champion de la reine banshee
6001	Corps et cœur
6002	Corps et cœur
6004	Un travail inachevé
6021	Zaeldarr le Banni
6023	Un travail inachevé
6024	L'appel d'Hameya
6025	Un travail inachevé
6027	Le Livre des Anciens
6028	Le rapport de Long-guet
6029	Le rapport de Long-guet
6030	Le duc Nicholas Zverenhoff
6041	Quand Smokey chante, je deviens violent
6042	Les petits soucis de la non-vie
6061	Dompter la bête
6062	Dompter la bête
6063	Dompter la bête
6064	Dompter la bête
6066	La voie du chasseur
6069	La voie du chasseur
6071	La voie du chasseur
6072	La voie du chasseur
6073	La voie du chasseur
6075	La voie du chasseur
6081	Entraîner la bête
6082	Dompter la bête
6083	Dompter la bête
6084	Dompter la bête
6085	Dompter la bête
6086	Entraîner la bête
6087	Dompter la bête
6088	Dompter la bête
6089	Entraîner la bête
6101	Dompter la bête
6102	Dompter la bête
6103	Entraîner la bête
6121	Nouvelles leçons
6122	Le principe originel
6123	Rassembler les ingrédients du remède
6124	Soigner la maladie
6125	Pouvoir contre le poison
6126	Nouvelles leçons
6127	Le principe originel
6128	Rassembler les ingrédients du remède
6129	Soigner la maladie
6130	Pouvoir contre le poison
6132	Faites-moi sortir de là !
6133	L'ordre du seigneur forestier
6134	Chasse à l'ectoplasme
6135	Crépuscaile, oh comme je te hais !
6136	Le corpulent
6141	Frère Anton
6142	Des praires comme appât
6143	D'autres poissons à frire
6144	L'appel du commandement
6145	Le messager cramoisi
6146	La ruse de Nathanos
6147	Retourner voir Nathanos
6148	L'Oracle écarlate, Demetria
6161	Revendiquer le trésor de Rackmore !
6162	La dernière bataille d'un mari
6164	Le livre de compte d'Augustus
6181	Un message rapide
6182	Le premier et le dernier
6183	Honorer la mort
6184	Flint Ombrelongue
6185	Les Maleterres de l'Est
6186	La venue du Flétrisseur
6261	Dungar Grangodet
6281	Continuer vers Stormwind
6282	La menace des harpies
6283	La lignée Rougefurie
6284	Arachnophobie
6285	Aller voir Lewis
6301	Cycle de la renaissance
6321	Approvisionner le Sépulcre
6322	Michael Garret
6323	Voyage vers Undercity
6324	Retour vers Podrig
6341	Le don de Teldrassil
6342	Vol vers Auberdine
6343	Retourner à Nessa
6344	Nessa Chantelombre
6361	Un Tas de peaux
6362	Voyage vers Thunder Bluff
6363	Tal le Maître des Cavaliers célestes
6364	Retourner vers Jahan
6365	Viandes vers Orgrimmar
6381	Nouvelle vie
6382	La Chasse d'Ashenvale
6383	La Chasse d'Ashenvale
6384	Trajet vers Orgrimmar
6385	Doras le Maître des Cavaliers célestes
6386	Retour à la Croisée
6387	L'honneur des étudiants
6389	Une Plaie sur la Croisade
6390	Une Plaie sur la Croisade
6391	Voyage vers Ironforge
6392	Retourner vers Brock
6393	Guerre élémentaire
6394	La pioche de Thazz'ril
6395	La dernière volonté de Marla
6401	Kaya est en vie
6402	Le rendez-vous à Stormwind
6403	La grande mascarade
6421	Le ravin des Eboulis
6441	Cornes de satyre
6442	Des nagas sur la grève de Zoram
6461	Suceurs de sang
6462	Charme troll
6481	Un Terrestre se lève
6482	Liberté pour Ruul
6501	L'Œil de dragon
6502	Amulette drakefeu
6503	Les estafettes d'Ashenvale
6523	Protéger Kaya
6541	Rapport à Kadrak
6542	Rapport à Kadrak
6543	Les rapports Warsong
6544	L'assaut de Torek
6548	Vengez mon village !
6566	Ce que le vent apporte
6567	Le Champion de la Horde
6568	Le testament de Rexxar
6569	Illusions d'Occulus
6570	Brandeguerre
6571	Fournitures Warsong
6582	L'épreuve des crânes, Clairvoyant
6583	L'épreuve des crânes, Somnus
6584	L'épreuve des crânes, Chronalis
6585	L'épreuve des crânes, Axtroz
6602	Le sang du champion des dragons noirs
6603	Troubles au Berceau-de-l'Hiver
6604	Les Indomptables enragés
6605	Une étrange personne
6621	Le roi des Vile-sylve
6627	L'épreuve de la Connaissance
6628	L'épreuve de la Connaissance
6629	Tuer Grundig Darkcloud
6641	Vorsha la Flagellante
6681	Ravenholdt, le manoir
6721	La voie du chasseur
6761	La nouvelle frontière
6844	Umber, Archiviste
6845	Les secrets du passé
6981	L'Eclat luminescent
7003	Géants rétrécis
7383	La couronne de la Terre
7541	Un service pour la Horde
7562	Mor'zul Porte-sang
7563	Rage de sang
7564	Gorzeeki Wildeyes
7582	Les parois de la prison
7601	Les Commandements de Niby
7602	La gangressence parfaite
7603	Le noyau infernal de Kroshius
7623	Le seigneur Banehollow
7624	Ulathek le traître
7625	Poussière d'étoile xorothienne
7627	La Roue de la Marche noire
7628	La Chandelle de l'apocalypse
7637	L'accent sur le sacrifice
7638	Le seigneur Grayson Shadowbreaker
7639	Des preuves de jugement
7640	Exorciser Val-Terreur
7641	L'œuvre de Grimand Elmore
7645	Fourrage enrichi en manne
7646	Le Clairvoyant
7648	Le chef d'œuvre de Grimand
7667	Assistance matérielle
7670	Le seigneur Grayson Shadowbreaker
7701	ON RECHERCHE : Surveillant Maltorius
7721	Du carburant pour la zappette
7722	Le Flux embrasé
7723	Maudits gros doigts
7724	Une menace incandescente
7727	Incendosaures ? N'importosaures, plutôt
7728	OBJETS VOLES : Tuyère et longue-vue
7729	OFFRE D'EMPLOI : Réduire la concurrence
7730	Infestation de Zukk'ash
7731	Fouet-cuisant
7732	Le rapport sur les Zukk'ash
7733	Qualité améliorée
7734	Qualité améliorée
7790	L’embouchure de la rivière
7791	Un don de laine
7792	Un don de laine
7793	Un don de soie
7794	Un don de tisse-mage
7795	Un don d'étoffe runique
7798	Un don de soie
7799	Un don de tisse-mage
7800	Un don d'étoffe runique
7802	Un don de laine
7803	Un don de soie
7804	Un don de tisse-mage
7805	Un don d'étoffe runique
7807	Un don de laine
7808	Un don de soie
7809	Un don de tisse-mage
7811	Un don d'étoffe runique
7813	Un don de laine
7814	Un don de soie
7815	Les Gueules d'acier, l'ami !
7816	Gammerita, l'ami !
7817	Un don de tisse-mage
7818	Un don d'étoffe runique
7820	Un don de laine
7821	Un don de soie
7822	Un don de tisse-mage
7823	Un don d'étoffe runique
7824	Un don d'étoffe runique
7826	Un don de laine
7827	Un don de soie
7828	Traquer les traqueurs
7829	Chasser les sauvages
7830	Venger les victimes
7831	Un don de tisse-mage
7833	Un don de laine
7834	Un don de soie
7835	Un don de tisse-mage
7836	Un don d'étoffe runique
7839	Les voyous Vilebranch
7840	Lard a perdu son déjeuner !
7844	Les cousins cannibales
7845	L’Ancien Torntusk a été enlevé !
7846	Récupérez la clé !
7847	Retourner voir l’Aînée Torntusk
7849	L’angoisse de la séparation
7850	Les calices ténébreux
7861	On recherche : la vile prêtresse Maléficia et ses sbires
7862	Offre d’emploi : capitaine de la garde du village des Revantusk
7905	La foire de Sombrelune
7926	La foire de Sombrelune
8151	Le charme du chasseur
8153	La ramure de coursier
8231	Vandales des flots
8233	Une requête toute simple
8234	Sac azur scellé
8235	Les fragments codés
8250	L'art du mage
8251	La poussière magique
8252	Le corail des sirènes
8254	Aider le Cercle
8255	Courser les coursiers
8256	L'ichor de non-mort
8273	La gratitude d'Oran
8275	La reconquête de Silithus
8276	La reconquête de Silithus
8277	Venin mortel du désert
8278	Le dernier espoir de Noggle
8279	Le lexique du Crépuscule
8280	Sécuriser les lignes d'approvisionnement
8281	Améliorer la sécurité
8282	La sacoche perdue de Noggle
8283	On recherche : Poigne-de-mort, Terreur des sables
8284	Le mystère du Crépuscule
8285	Le déserteur
8287	Un terrible but
8304	Chère Natalia
8306	L'antre de la folie
8308	La lettre perdue de Brann Bronzebeard
8309	À la poursuite des glyphes
8310	Déchiffrer le code
8318	Communications secrètes
8320	Les géoseigneurs du crépuscule
8321	Vyral le Vil
8323	Les vrais croyants
8365	Ohé, des chapeaux de pirate !
8366	Le racket des Mers du sud
8410	La maîtrise des éléments
8411	Maîtriser les éléments
8412	Le totem des esprits
8414	La dissipation du mal
8415	La pointe du Noroît
8416	Pierres du Fléau inertes
8417	Un esprit troublé
8419	La demande d'un diablotin
8421	L'anti-étoffe des héros
8423	Fraternité entre guerriers
8424	La guerre contre les liges d'ombre
8460	Allié des Grumegueules
8461	Les Mort-bois du nord
8462	Parler à Nafien
8464	Les Tombe-hiver s'agitent
8465	Parler à Salfa
8470	Le totem rituel des Mort-bois
8471	Le totem rituel des Tombe-hiver
8551	Le coffre du capitaine
8552	L'écharpe à monogramme
8553	Le sabre du capitaine Smott
8554	Face à Negolash
8922	Un objet surnaturel
8923	Un objet surnaturel
8924	La chasse aux ectoplasmes
8925	Une source d’énergie portable
8928	Un marchand à éclipses
8929	À la recherche d'Anthion
8930	À la recherche d'Anthion
8960	Le triste destin de Bodley
8963	Des composants importants
8964	Des composants importants
8965	Des composants importants
8977	Retourner voir Deliana
8978	Retourner voir Mokvar
8986	D'autres composants importants
8988	D'autres composants importants
8997	Retour au commencement
9051	Test de toxicité
9052	Le poison de Pétale-de-sang
9063	Torwa le Guide
9364	Magie morcelée
65593	Les cœurs des amoureux
65597	Le lien
65601	Les affres de l’amour
65602	Qu’est-ce que l’amour ?
65603	Le lien
65604	Le lien
65610	Comme tu me manques
76156	La traque de la Terre-Mère
76160	La traque de la Terre-Mère
76240	La traque de la Terre-Mère
78088	Un artéfact étrange
78089	Les conseils de Hurlevent
78090	Seconde opinion
78091	Avec une pincée de sels
78092	Il faut le détruire
78093	Retourner voir Delgren
78124	Almanach de Nar’thalas
78127	Le compendium de Dalaran
78142	Envoûtements et glamours
78143	Secrets des Rêveurs
78145	Manuel des systèmes arcaniques
78146	Parchemins de Goaz
78147	Crimes contre l’anatomie
78148	Runes des rois-sorciers
78149	Fureur de la terre
78150	Ami de la bibliothèque
78261	La Corne de Xelthos
78270	Rossignols gobelins
78676	L’Œil de Bhossca
78823	Terreur des cieux désertiques
78830	Terreur des cieux désertiques
79007	… et cette note que vous avez trouvée
79008	… et cette note que vous avez trouvée
79092	Le journal de recherche de l’archimage Théocritus
79093	Rumi de Gnomeregan : Le recueil d’œuvres
79095	L’Abécédaire métaphysique de l’apothicaire
79096	Ataeric : À propos des curiosités des arcanes
79097	Baxtan : Sur les magies destructrices
79192	Tort-tue
79229	Crime de grand chemin
79235	En cavale
79236	Une cerise, et tu me dis tout ?
79242	Pas d’honneur chez les voleurs
79358	Tempête, terre et feu
79360	Soutien élémentaire
79362	Bouclier de Grant
79363	L’épée de Silvia
79364	Surveiller les cieux
79365	Le vent sous les ailes
79366	Entendez mon appel
79442	Les armes de la tempête
79535	Les basilics : faut-il avoir peur de se faire pétrifier ?
79536	Mécène de la bibliothèque
79624	N’importe qui peut cuisiner
79677	Une petite liste de courses
79678	Test de dégustation
79939	Le marteau brisé
79940	Un frère perdu
79947	Géomancie : une montagne de puissance
79948	Les bases de la magie défensive
79949	Un tissage de mensonges : mythes et légendes démystifiés
79950	Les démons et vous
79951	Les Momies : le guide des morts-vivants répugnants
79952	RwlRwlRwlRwl !
79974	Travail humide
79975	Le poing de l’aigle
79976	Ça doit être ici
79980	Décaniller
80411	Le talisman de Kazdor
80453	Meilleurs plans
80454	Une dernière livraison
80455	Attente insoutenable
80526	Dupe-moi deux fois
81762	Quelques bonnes nouvelles
81764	Le mystérieux marchand
81765	Elrick, paladin de la Main d’argent
81790	Des matériaux d’importance
81885	Le rituel
81900	La créature ardente
81917	Les chaînes du joug
81919	Au pied
81924	La sagesse des gardiens
81944	Une nouvelle raison d’être…
81947	Sorcellerie sanguine
81949	Légendes des Eaugures
81952	Étiquette quotidienne
81953	Plan de Formepierre
81954	Voyages venimeux
81955	Un esprit métallique
81956	Codex d’adjurateur
82084	Un cours d’écriture
82135	Le prix de l’espoir
82208	Mécène de la bibliothèque
83934	Montrez-moi l’argent !
84135	Le robot de la plage
84137	Romance mécanique
84138	Services en territoire glacial
84146	Le blues du sac rouge
84147	Une proposition sérieuse
84148	Une proposition sérieuse
84149	Une proposition sérieuse
84150	Une proposition sérieuse
84151	Une proposition sérieuse
84152	Une proposition sérieuse
84153	Une proposition sérieuse
84154	Une proposition sérieuse
84155	Une proposition sérieuse
84156	Une proposition sérieuse
84157	Une proposition sérieuse
84158	Une proposition sérieuse
84159	Une proposition sérieuse
84160	Une proposition sérieuse
84161	Une proposition sérieuse
84162	Une proposition sérieuse
84163	Une juste compensation
84165	Une juste compensation
84166	Une juste compensation
84167	Une juste compensation
84168	Une juste compensation
84169	Une juste compensation
84170	Une juste compensation
84171	Une juste compensation
84172	Une juste compensation
84173	Une juste compensation
84174	Une juste compensation
84175	Une juste compensation
84177	Une juste compensation
84179	Les adieux d’Anthion
84182	Les adieux d’Anthion
84187	Les adieux d’Anthion
84191	Les adieux d’Anthion
84193	Les adieux d’Anthion
84198	Garder le meilleur pour la fin
84211	Le repaire des braconniers
84212	Livraison du livre
84213	Faille sur demande
84318	Ohé !
84319	Oh non, que nenni !
84330	Un zeste de nécromancie
84332	La gratitude de Thane
84377	La fin de la Horde sombre
84394	Mécène de la bibliothèque
84395	Pommes de terre mortes-vivantes
84396	Magma ou lave ?
84397	Le guide complet du nord de Kalimdor
84398	Étude de la Lumière
84399	Badaboum !
84400	La Dame et le Chevalier
84401	Le Fléau : menace morte-vivante ou phénomène incompris ?
84402	La nécromancie pour les nuls
84414	Un aller simple vers l’au-delà
86574	Ravitaillement des Serres-Rocheuses
86576	Les babioles des Rougefuries
86577	Un échantillon de putrescence
86585	La bannière des trépassés
86611	Le colifichet du seigneur cerf
86612	Le colifichet du seigneur cerf
86613	Outils d’excavation
86614	L’argent des vagues
86615	Obligations diplomatiques
86616	Reconversion de totems
86620	À la rescousse des petits
86667	Enneigement
86746	La menace legashi
86752	Rapport à Hurlerage
86757	Ralentir les Orcs
86758	Remuer le couteau dans la plaie
86776	Ingrédients de forge
86777	Le maître Trouilleffroi
86784	Brindilles et ossements
86791	Des éclaireurs noiregueules manquent à l’appel
86792	Décimer leurs troupes
86796	Je me tire, Satyre
86797	Retour auprès de Hurlerage
86798	Renforts grumegueules
86799	Corruption envahissante
86804	Une source improbable
86812	Teinture transmutée
86813	Potentielle panacée
86814	Contre-offensive noiregueule
86925	Peine et trouble
86926	Gangrefeu, brûle et chaudron, bouillonne
86927	Course à l’eau-de-feu
87288	Fourrures soyeuses de sabre-de-nuit
87295	Surface réfléchissante
87346	Le chef de clan Saignegueule
87491	Étincelle de liberté
87492	Cristal insolite
87494	Contamination microcristalline
87760	Plongeur sacré
88756	Retour explosif
88807	Tuer les Nagas fouette-bile
88809	Pour la sauvegarde d’Eldarath
88812	Récupérer Crête-du-corbeau
88813	Couper la tête du serpent
88821	Prise de contact
88857	Sauvetage d’une sentinelle
88884	Tablettes de Bien-nés
88917	Pillards rampants
89001	Foyer en chantier
89013	En faire son miel
89015	Prise mortelle
89037	Voleurs murlocs
89038	Une tâche monumentale
89053	Votre récompense finale
89228	Pêche hivernale à la frontière
89470	Sinistres nouvelles
90487	Alliés anciens
90647	Le bâton de la montagne
90702	Sépulture profanée
90750	Du travail, encore du travail ?
90789	Barbe-d’écailles
90854	Tout de cuir vétuste
90865	Les ruines ont des yeux
90902	Redécouverte de la Lumière
91208	L’acceptation
91209	Poursuivre votre entraînement
91282	Un second foyer
91285	Des Murlocs à nos portes
91294	En patrouille
91316	Procéder aux réparations
91317	Les ternis
91488	Foyer en chantier
91497	Les sceaux des Sin’dorei
91500	Un stratagème explosif
91531	Vengeance accomplie
91538	Le tome d’invocation sin’dorei
91547	Le tome d’invocation sin’dorei
91548	Vek’zol
91564	Réparations improvisées
91568	Longues balades sur la plage
91569	L’or bleu
91608	En faire son miel
91610	Pêche hivernale à la frontière
91611	Prise mortelle
91685	Tâter le tellurisme
91688	Au sommet d’Éternité
91696	La saison est ouverte
91697	Rencontre avec les anciens
91698	L’évasion des Peau-d’écorce
91723	Des instruments délicats
91724	Des instruments délicats
91725	Les fournitures d’enchantement volées
91732	De l’acier de qualité
91733	En aval
91734	Contact éloigné
91735	Contact éloigné
91737	Contact éloigné
91740	La tête de Coassie
91741	Un livre grignoté
91743	Rongeurs retors
91745	Consultant en minage
91746	La tête d’Ormepatte
91751	Des peaux de loups rugueuses
91752	Un peu de recul
91753	Une leçon enchanteresse
91754	Pour une poignée de terre
91755	Massifs élagués
91758	Suivez ce Kobold !
91770	Érosion d’écorce
91772	Chut, on chasse le Kobold
91775	Restitution de livres
91777	Des livres rares
91794	Mémoires de nos patriarches
91858	Incident diplomatique
91859	Un curieux duo
91860	Un sort terrible
91861	Dans le donjon de Fenris
91862	Lumina Chantelevent
91877	La chasse aux chasseurs de démons
91881	Le poste ouest
91882	La Grande Alliance
91883	La lance du seigneur du ciel
91920	Yeux sauvages
91921	Retour vers Quinn (encore une fois)
91923	Celastrus l’Amer
91952	La corruption et sa source
92008	Pièces de premier choix
92009	Cargaison délicate
92011	Fouille de débris
92014	Renardière
92015	Barrage de mouffettes
92016	Examen radiculaire
92017	Vents purificateurs
92020	Le Grand Livre des gros lézard d’Hol’anyee
92064	Tombé de l’arbre
92065	Récupération de l’héritage des Noiregueules
92066	Les ours jumeaux
92069	Les griffes qui pourfendent, les défenses qui étripent
92070	Un souvenir perdu
92100	Ne restons pas ici
92101	L’élévation par l’héritage
92102	Éloge
92109	Mon premier kit d’alchimie
92110	Ma première vraie potion
92111	Des amis et des fourrures
92124	Inventaire des livres
92147	Requête hauteplume
92169	L’heure est à la vengeance
92171	Prendre de la hauteur
92189	Aie guise
92317	Vie volée
92328	Ingénierie de siège
92329	Tambour de guerre
92335	Les cendres de l’ascension de la Légion
92343	Remonter jusqu’aux racines
92344	Remonter jusqu’aux racines
92345	Sous Nordrassil
92346	Sous Nordrassil
92415	N’oublie pas que je t’aime
92432	Une requête alarmante
92433	Un menu digne de ce nom
92434	Du sang dans les rues
92446	Gratte-tête
92449	Le Fléau, c’est fini
92456	Un échantillon vert
92457	Arcanes affamées
92458	Cœur de la perturbation
92459	Amitié avec le Kirin Tor
92460	Il est temps de grandir
92461	Équilibre et harmonie
92462	Enquête sur l’infestation
92463	La reine mouche-cirrus
92464	Agitation élémentaire
92465	Des agitateurs, des provocateurs, des animaux
92466	L’appel de la terre
92467	L’appel de la terre
92468	L’appel de la terre
92469	Retour auprès de Rorian
92470	Matriarche ignoble
92471	Aetheen des Trombes
92472	La prochaine étape
92473	Intrusion agressive
92474	Tomber avec panache
92479	Une lettre écrite à la hâte
92481	Élève des arcanes
92482	La voie de la chasse
92483	Un foyer dans les ombres
92484	S’ouvrir aux éléments
92485	Élève de la nature
92489	Puissance accablante
92500	Un morceau de ciel
92514	Bienvenue à Shen’dar !
92515	Le problème avec les fièregriffes
92516	Harceleurs hippogriffes
92517	L’élément du crime
92519	Réapprovisionnement de l’infirmerie
92528	Parmi les fidèles
92529	Falaath
92532	La voie du guerrier
92533	Outils corrompus
92544	Voyous al’aketh
92550	Malheur dans les hautes-terres
92551	Fournitures volées
92553	Remplir les garde-manger
92579	Vers Valanaar
92591	Mort de chez mort
92592	Mort de chez mort
92593	Avalanche de corruption
92594	Bois d’allumage
92595	Les Sculpte-vents
92596	L’Ordre suprême
92597	Lecture des lignes telluriques
92598	Le don de vue céleste
92609	Vol de plumes
92612	De l’aide de Reflet-de-Lune
92640	Une situation désespérée
92642	Perturbation logistique
92643	Le transfuge
92644	Des nouvelles regrettables
92645	Briser la Briseuse
92646	La confrontation avec Lorthuna
92679	La dîme du sang
92682	Rendez-vous utile
92683	Poussière de voltemouche
92684	Trotteurs gloutons
92685	Les collines ont des yeux
92693	Tenir bon sans mollir
92698	Quelle est ma tâche ?
92699	Le magistère suprême
92700	La grande oracle des cieux
92701	Vers Valanaar
92702	Embranchement
92703	Apporter la nouvelle
92706	ON RECHERCHE : Bruuz
92707	Le Géant de la tanière
92708	Une grande aventure
92709	Une grande aventure
92727	L’érudit disparu
92741	Visiteuses indésirables
92742	Tester les puits
92743	La couronne d’un conquérant
92744	Des branchies de Murloc
92745	Quelles sales mines !
92747	Espionnage de Ruisselune
92748	Consultation explosive
92750	Détonation à distance
92751	Détonation à distance
92752	Consultation explosive
92753	Destruction dans les Mortemines
92754	Un nouveau besoin de protection contre l’ombre
92814	J’ai besoin d’un tailleur
92817	Technique du cuir
92818	De grosses, non, DE MASSIVES haches en fer
92819	Destruction dans les Mortemines
92833	La chute de Ve’han
92834	Rendre au centuple
92840	Au gré du vent
92841	Vallée des Ossements
92842	Un cousin à l’étranger
92844	Une montagne d’ossements
92846	Nécromanciens renégats
92847	Larmes de corruption
92849	L’érudit disparu
92850	L’érudit disparu
92858	ON RECHERCHE : Ohk’zi
92859	Le voile des étendues sauvages hivernales
92860	Au service de Zéphras
92867	Une position à tenir
92871	Au service de Zéphras
92872	Les pas du devoir
92873	Preuve de faisabilité
92878	Réduit au silence
92880	Retour à Valanaar
92881	La requête du grand ancien
92893	Pas de pitié pour les faibles
92894	Réanimation d’ossements
92909	La moisson des moissonneurs
92910	La moisson des moissonneurs
92911	La récolte des moissonneurs
92914	D’étranges pylônes
92947	Passage à l’action
92959	Les anciens mourants
92960	Essence éphémère siphonnée
93016	Une courte leçon d’histoire
93030	Le chevalier du deuil
93034	Vallée des Ossements
93035	Les ravageurs sachant ravager
93036	L’infiltration de la secte
93037	Révéler les renégats
93041	Affronter la vérité
93044	Un cri purificateur
93045	Tester votre théorie
93058	Sauver les siens
93062	Enfouissement d’ossements
93065	Préparation à la bataille
93066	Retraite des Dos-hirsute
93072	Solutions à long terme
93089	La suite des évènements
93090	La suite des évènements
93122	Vérification du terrain
93125	Retour à la maison
93127	Sentinelles du sommet
93128	Le khan Jehn
93129	Menace de famine
93159	L’étrange ermite
93160	Les richesses de la forêt
93165	La miséricorde tombe dans l’oreille d’un sourd
93172	Libérez les creux
93176	Mes petits amis
93188	Retour auprès d’Orgrul
93196	Le khan Jehn
93197	Rétablissement des communications
93224	Totems centaures sculptés
93225	Totems centaures sculptés
93226	Acheter leur amitié : les Magram
93227	Acheter leur amitié : les Gelkis
93269	Des lettres au sommet
93317	La saison des crabes
93318	AVIS DE RECHERCHE : Vulgara l’Insatiable
93319	Les pierres de vent chapardées
93320	Défense des tours
93341	Les jardins Lugubres
93362	Ce qu’ils ont fait à mes pivoines
93383	Contenu sous pression
93394	Rencontre avec le magistère
93404	Pourriture et regret
93406	Livraison décongelée
93407	Une épine dans la patte
93422	Obscurcissement noirépine
93429	Le sang de mon sang
93430	Récupération de l’appât
93443	Caisse perdue
93444	L’appât et la bête
93450	Problèmes fantasmatiques
93461	Bienvenue à Shen’dar !
93464	Un mage de passage
93465	Notes sur la draenéthyste
93510	Souvenirs éveillés
93521	Le provocateur des dieux
93546	Du minerai de fer spectral
93547	Une solution épineuse
93551	Éloge
93552	Collecte de pierres de vent
93567	La boucle est bouclée
93584	Dissolution du culte
93585	Ma Lumière à moi
93594	Des nouvelles du jardin
93601	Passer le blâme
93604	Le sang d’Agamaggan
93606	Un caractère de cochon
93615	Chatons filous et félins chafouins
93617	Proies et prédateurs
93663	Livraison perdue
93678	Résumé des notes sur la draenéthyste
93679	Les visions d’un autre
93680	Clé de la ville
93684	Le trouvé
93685	Au service de Kum’isha
93735	L’assemblage brisé
93736	Esprits indésirables
93737	L’assemblage brisé
93738	L’assemblage brisé
93739	À la découverte de la Horde
93740	Sang pour sang
93746	Une réponse ferme
93747	Que la violence s’efface dans la verdure
93759	Les trésors de la nature
93773	Le Pacte
93786	Message ensanglanté
93787	Un festin à portée de main
93788	Lames réclamées
93791	Parler à Belann
93797	La brise dans les branches
93825	Bénédictions liées par l’écorce
93826	Semer la mort au bois
93827	Protections balayées par le vent
93828	Les herbes du creux
93830	L’eau d’Hyjal
93831	Confiture patte-douce
93832	Briser les gardiens de pierre
93833	Sagesse corrompue
93834	Les hannetons fouisseurs
93835	La confrontation avec Lorthuna
93836	Le destin de Zéphras
93848	Un excellent travail
93862	Retour de caisse
93926	Le guet occidental
93927	Une dernière demande
93948	Livraison de chevalière
93949	Les insectes ont des oreilles
93951	Sa plus belle plume
93952	L’équilibre par la force
93958	Le sanctum intérieur
93963	À la découverte de l’Alliance
94003	Le Rempart de Briseciel
94006	Le grand esprit ursera
94007	Dompter la bête
94013	Dompter la bête
94050	Entraîner la bête
94369	Le destin de Zéphras
94373	L’appel de la terre
94374	L’appel de la terre
94375	L’appel de la terre
94399	Provisions de ravasaure
94411	Des mages perturbateurs
94413	Un affront magique
94414	Les ancres de Zéphras
94427	Une leçon de divinité
94434	Une leçon de divinité
94435	Une leçon de divinité
94436	Une leçon de divinité
94438	Une leçon de divinité
94440	Une leçon de divinité
94441	Une leçon de divinité
94449	L’appel du feu
94465	L’appel du feu
94466	L’appel du feu
94467	L’appel du feu
94468	L’appel du feu
94479	Ça peut toujours servir
94483	On va leur montrer
94484	Un silence angoissant
94485	Les larmes de la Dame
94486	Des plumes pour le bandage
94487	Indignes même dans la mort
94488	Ces liens qui nous entravent
94489	La douleur de la trahison
94490	Missive déchirée
94491	Le sort des druides
94493	Un sacrifice vain
94494	L’appel de l’eau
94495	L’appel de l’eau
94497	L’appel de l’eau
94499	L’appel de l’eau
94500	L’appel de l’eau
94501	L’appel de l’eau
94502	L’appel de l’eau
94503	L’appel de l’eau
94504	Débuts chez les Peau-d’écorce
94505	L’appel de l’eau
94568	Le véritable objectif de la secte
94614	Démons d’eau douce
94615	Sabot-age
94617	Vils coyotes
94618	Les montures en fuite de Charron
94638	Force et clémence
94773	Grâce divine
94774	Grâce divine
94782	Le poste ouest
94789	L’appel de l’air
94792	Dompter la bête
94793	Entraîner la bête
94817	Éclair déconcertant
94819	Plan d’urgence
94824	Éclair déconcertant
94829	Nos pertes
94832	L’anneau de Belle
94841	Caisse perdue
94842	Engrais douteux
94843	De la graine à la pousse
94857	Si un arbre tombe et que personne ne l’entend…
94858	Tout ce qu’il reste
94863	Dompter la bête
94864	Dompter la bête
94872	Acheter leur amitié : les Magram
94873	Acheter leur amitié : les Gelkis
94879	Chutes d’informations
94881	De curieux bijoux
94884	Une troublante découverte
94885	Registre du grand maréchal
94890	Ramenez-moi sa tête
94891	Des nouvelles pour Fort-Lointain
94894	La menace du Crépuscule
94895	Caisse perdue
94896	Un coup de main pour les réfugiés
94897	Le sort de l’être aimé
94911	Enfant de la nature
94912	Enfant de la nature
94913	Reflet-de-Lune
94914	Reflet-de-Lune
94926	Marteau funeste
94929	Livrer la deuxième cargaison
94930	Caisse perdue
94931	Scies volées
94946	La cité magique de Dalaran
94947	Bienvenue sur Azeroth
94963	Mordre la main
94968	L’œil de Mugg
94971	Les palefrois des paladins
94972	Tome du Crépuscule
94974	Ingrédients clés
94975	Un gage de vengeance
94978	Dompter la bête
94979	Dompter la bête
94980	Moulage krol’dok
94981	Ingrédients clés
94982	L’œil de Mugg
94983	Souvenirs du Crépuscule
94997	L’essence rémanente
94998	Curiosités intrigantes
95006	Puissance dérobée
95026	Le Fléau, c’est fini
95027	Vol de plumes
95034	La dette
95036	Une lame caressée par la lune
95041	Amasseurs de données
95059	La caisse de Faiblétincelle
95062	La caisse de Faiblétincelle
95065	L’heure de la pêche
95107	Cri-Puissant des profondeurs
95108	Mixture mystique
95111	Un talent sous-coté
95118	Sauvagerie en haute mer
95119	Concurrence déloyale
95121	Saveurs maritimes
95122	Croissance incontrôlée
95123	Et boum, chiens galeux !
95124	Amiral Lamora
95125	Le chef-d’œuvre d’Ott
95126	La lame de sélénargent
95140	Le vieil Œil-de-feu
95141	Rapport à Rog’mar
95143	À la recherche de Tan’jani
95144	Livraison transocéanique
95156	Empaillés et embrochés
95161	N’oublie pas que je t’aime
95165	À plus, olibrius !
95184	Des lames des plus affûtées
95189	Écu de Lordaeron
95194	Notre homme se trouve à Theramore
95196	Surveillez vos arrières
95198	Le retour du roi ?
95212	Il ne faut jamais s’asseoir sur la qualité
95213	Poudre explosive volée
95214	Poudre explosive volée
95217	Le forgeron de la carrière
95218	Toujours pareil
95219	Port de porto
95248	Au sommet d’Éternité
95254	AVIS DE RECHERCHE : Traquepince
95260	Terreurs enfouies
95264	Shaw doit savoir
95267	Le monstre émerge
95273	L’eau d’Hyjal
95283	Les Kor’krons disparus
95284	L’élite de l’élite
95285	Le bon endroit au mauvais moment
95288	Le paradis de la contrebande
95293	Contrebande surprise
95295	Je connais un type…
95296	Transport et manutention
95314	Cet élixir vert d’Ombreval
95315	Le rapport des rives Claires
95316	La méthode expérimentale
95317	Prise de notes
95318	Un goût de cendre
95319	Collection cristalline
95320	Une curieuse question
95322	Enlèvement de marchandise
95325	Au vol !
95326	Une belle revanche
95327	Tout est bien qui finit bien
95328	Résidu d’horreur murmurante
95330	Âme bienveillante
95349	Le Cercle terrestre
95350	Bienvenue sur Azeroth
95378	Les têtes de l’hydre
95379	Une si douce vengeance
95380	Une source prolifique
95428	Le décret de Poing-Serré
95494	Fierté meurtrie et peaux de lion
95495	L’ermite tanneur
95507	Le gibier de Vrang
95508	Des invités indésirables
95511	Première virée à dos de sabre
95534	Le mystère de Strahnbrande
95561	Pomme de reinette et pomme d’api
95562	Des têtes à couper
95568	Les graines d’une nouvelle saison
95569	Une lueur d’espoir pour les oisillons
95603	Des chauves-souris dans le beffroi
95611	Les rites du respect
95613	Lumière perpétuelle
95621	Des problèmes dans la vallée
95642	Abominables magies
95643	Purge indifférenciée
95646	Horreurs dans les hautes-terres
95663	Rumeurs sur les Gueules-de-Dragon
95682	Gueule-de-bois
95697	Goûts changeants
95737	À la recherche de Caitlin
95748	Les anciennes légendes des Gurubashi
95753	Le défi du loup du désert
95766	Une prodigieuse amie à plumes
95769	Filer un coup de main
95770	À la recherche de la cité perdue
95773	Des adversaires sous les flots
95774	Son nom est Olgra
95775	La cité Submergée
95776	Le seul bon Écaille-de-mer…
95786	Une connaissance d’Austrivage
95787	Cap sur les eaux troubles
95788	Les magies de la cité Submergée
95789	Sel-augures véreux
95791	Le capitaine sel-augure
95793	Juguler la vague de démons
95798	La toile de la magie
95799	Rapport à la Ligue des explorateurs
95803	Un gage de bonne volonté
95805	Grâce d’An’she et Mu’sha
95810	La relique égarée
95882	AVIS DE RECHERCHE : maître-éclaireur Vargas
95883	L’âme torturée
95884	La pierre à offrandes
95885	L’offrande de sang
95913	Digne d’une princesse
95924	Panique sur le site de fouilles
95925	La voie à suivre
95926	Le cristal ténébreux
95928	Éléments cristallins
95943	Calvaire de contremaître
95951	L’art de la lance
95955	Brochettes de crocilisque
95961	Peur parentale
95981	Routes sous surveillance
95982	Pas mes oignons
95991	AVIS DE RECHERCHE : Gueule-Fantôme
95992	AVIS DE RECHERCHE : Gueule-Fantôme
95998	Les grands espaces sauvages
95999	AVIS DE RECHERCHE : incinérateur Gar’im
96003	À bas la malveillance
96009	Enjeux de taille
96010	Des fragments de pylône
96016	Les armes de la tempête
96018	Alimenter les pylônes
96025	À vol d’oiseau
96031	Introduction au camping : le travail du cuir
96044	Introduction au camping : la forge
96045	Introduction au camping : l’alchimie
96046	Introduction au camping : le minage
96047	Introduction au camping : les premiers soins
96050	Introduction au camping : la pêche
96055	Introduction au camping : l’herboristerie
96056	Introduction au camping : le dépeçage
96057	Introduction au camping : la couture
96058	Introduction au camping : l’ingénierie
96059	Introduction au camping : l’enchantement
96060	Calmer les attentes
96075	Recherche : actes juridiques de Rochenoire
96077	L’anneau de Belle
96078	Une histoire au coin du feu
96081	Panser les plaies
96084	Quelque chose dans l’eau
96085	Contamination en amont
96088	Recherche : reliques des Titans
96101	Les grands espaces sauvages
96102	Introduction au camping : la couture
96107	Des plumes pour l’empennage
96108	Flèches empoisonnées
96125	Besoin de repos
96131	Vieux débris et vieil ami
96135	Entendez mon appel
96137	Dague d’Ira
96138	Arc de Merrick
96139	La famille Valor
96145	Par-delà ailes et griffes
96204	La colère de la Sculpte-vent
96209	Orokai l’ancien
96241	Causons toxines
96246	Bourses noiregueules
96252	Trésors ternis
96255	Amalgame de moelle
96259	Défendre les morts
96260	Plus fort que l’acier
96261	La mère des couvées
96262	Pommes de pin piquantes
96264	Soutien élémentaire
96296	Corruption fétide
96301	Expurgation et conséquences
96302	Absolution totale
96303	Brume du souvenir
96321	Le dieu mourant
96322	Une si amère vengeance
96332	La vengeance du noyé récalcitrant
96334	Foulards rouge sang
96339	Récompense d’héritage : réplique de carabine à air comprimé de Forgefer
96376	Secrets d’État
96379	Secrets d’État
96381	Une tâche un peu salissante
96390	Étouffer le mal dans l’œuf
96391	La carte souterraine
96392	Le guet de Farsen
96408	Une visite à Dun Morogh
96435	Une fin de circonstance
96438	La bataille du convent de Mannoroc
96449	Le refuge secret d’Aeonas
96476	À la recherche d’Aeonas
96494	Tempête en formation
96529	L’offre de Shaw
96550	Rappel du combat
96558	Un soldat apaisé
96559	Livraison de ravitaillement
96603	Magie instable
96604	Les grands espaces sauvages
96605	Les grands espaces sauvages
96606	Les grands espaces sauvages
96607	Les grands espaces sauvages
96608	Les grands espaces sauvages
96609	Le goût de la maison
96616	Des herbes pour traiter la douleur
96622	Un repos sans douleur
96626	Introduction au camping : la cuisine
96627	L’aventurier
96628	L’aventurier
96629	Introduction au camping : la cuisine
96630	L’aventurière
96634	Introduction au camping : la cuisine
96638	L’aventurier
96646	Introduction au camping : la cuisine
96652	L’aventurier
96655	Introduction au camping : la cuisine
96656	L’aventurière
96658	Introduction au camping : la cuisine
96659	L’aventurière
96661	Introduction au camping : la cuisine
96666	Amitié de terrier
96674	Moutons en vadrouille
96676	Desceller le Pacte noirépine
96770	La tête du féticheur
96771	La vengeance des Bien-nés
96772	Le journal du dragon
96773	L’œil du Porte-froid
96774	L’idole des anciens Gurubashi
96775	Tête de Zum’rah
96776	La radiance d’An’she
96779	Sabotage du Syndicat
96781	Qu’est-ce qu’ils manigancent ?
96782	Extraction clandestine
96783	Un moyen d’infiltration
96784	Maître du déguisement
96785	Motus
96786	La piqûre du Syndicat
96796	Atelier dans les bois
96797	L’orphelin
96798	Dans les ténèbres
96799	Une lourde responsabilité
96800	Retard de retour
96811	Fuir les ténèbres
96812	La voix du sang
96821	Toutes pattes dehors
96822	Pour l’honneur
96825	Ces fruits pourraient se défendre
96830	Don de long-voyance
96833	Mâchoires venimeuses
96873	Une douleur dans la nuque
96874	Spinal Hache
96876	Le sac perdu d’Ukor
96877	Le sabot d’Halikor
96895	L’émissaire de l’Aube d’argent
96896	Une juste cause
96897	Le Culte des damnés
96898	Les vestiges de la guerre
96899	La forteresse de Bandarion
96912	Champ d’honneur : semaine 1
96913	Champ d’honneur : semaine 2
96914	Champ d’honneur : semaine 3
96930	La corneille capricieuse
96931	En haut de la montagne
96939	L’équilibre entre la vie et la mort
96957	Reposer ses vieux os
96959	Les feux de joie des maîtres-lames
96964	Une créature intelligente
96971	Plus rusé qu’un démon
96978	Venaison violente
96979	Sacré rafraîchissement
96982	Première virée à dos de kodo de monte
96983	La marche du vent de Yashiro
96984	Cœur de la perturbation
96986	Le Chevalier de la tombe
96988	Source de pouvoir
96989	Première virée à dos de raptor de monte
96991	Assistance d’expédition
96992	Rapprovisionnement
96994	Première virée à dos de loup de monte
96996	Première virée à dos de trotteur des trombes
96997	Palefroi un jour, palefroi toujours
96998	Couleurs tribales
96999	Étui, es-tu là ?
97000	Le fil de la mémoire
97001	L’héritage des Sawyer
97003	Chol’aruk le Vorace
97005	Chol’aruk le Vorace
97006	Requête notariée
97007	Résidus de bois
97009	La détresse de Maerion
97010	Vengeance aveugle
97017	Première virée à dos de bélier
97018	Apprentissage de la monte
97022	Rendre compte à Danitha
97045	Première virée à cheval
97046	Première virée à dos de mécanotrotteur
97047	Un cuistot en cage
97048	Retour à bon port
97049	Essence de gelées suintantes
97074	Apprentissage de la monte
97119	Un menu digne de ce nom
97130	Les secrets des anciens Gurubashi
97168	Assistance matérielle
97169	La menace de Ravassombre
97170	Apprentissage de la monte
97171	Première virée à cheval
97173	Magie noiregueule
97174	Une noble entreprise
97175	Juste sacrifice
97176	Exorciser Val-Terreur
97177	Actes de miséricorde
97178	Ott de Moulin-de-Tarren
97179	Une ribambelle d’objets
97180	La plus belle création d’Ott
97184	Le Clairvoyant
97186	Un fourrage enrichi en manne
97188	Apprentissage de la monte
97194	Apprentissage de la monte
97196	L’Œil du Porte-froid
97197	Fragment des terres de Feu
97198	Magie noiregueule
97200	Apprentissage de la monte
97203	Apprentissage de la monte
97204	Apprentissage de la monte
97205	Apprentissage de la monte
97220	La faveur de Philmor
97222	Livraison au corps de garde
97223	La matriarche griffesang
97225	Idoles de Loa oubliées
97234	Salle de lecture
97236	Crochet de Githyiss
97237	Récupérés à la main
97242	Le mélange de Yelmak
97243	L’appel du feu
97244	L’appel du feu
97245	L’appel du feu
97246	En souffrance de pitance
97249	Son plat préféré
97250	Accusé à tort, corrigé à raison
97253	Foire à la ferraille
97257	L’appel du feu
97263	Votre paquet est arrivé
97264	Arrachage de crocs acérés
97265	Furie contre les Fielfuries
97275	Droit au Whuut
97277	Grund et Gozwin
97279	Armes égarées
97281	Une tempête en approche
97282	Un potentiel houleux
97284	La vengeance de Vahlarriel
97286	Accès aux recherches
97287	Négociations avisées
97289	Tourment interminable
97290	Tourment interminable
97291	Tourment interminable
97292	Tourment interminable
97319	Un cousin à l’étranger
97326	Ameublement rocheux
97327	Bourses noiregueules
97328	Tout ce qui vaut cher
97329	Où est la clé ?
97331	La grande évasion de Zimmix
97332	Une confiance deux fois mal placée
97378	Mirrécaille
97386	L’offensive de Grom’gol
97403	Ravageurs à deux têtes
97404	Les ourses ou la vie
97405	Plaintes pour tapage
97411	Une proposition sérieuse
97412	Une juste compensation
97413	Les adieux d’Anthion
97420	Réduire, réutiliser, réconcilier
97447	Une proposition sérieuse
97448	Une juste compensation
97453	Tonte des mauvaises herbes
97485	Traditions des pitons
97490	Gare à la grêle
97530	Collecte chez les Cognedunes
97534	Dans le cambouis
97536	Déchets gnomes
97538	Pigments pour peintures
97539	Sutures soyeuses
97540	L’oasis
97558	Des peaux pour les Réprouvés
97617	Contrôles de sécurité
97663	Fournitures et études
97883	La fin de la Horde noire
97891	Livraison de potion express
97894	Affaires à Auberdine
97899	Introduction au camping : l’alchimie
97900	Introduction au camping : la forge
97901	Introduction au camping : l’enchantement
97902	Introduction au camping : l’ingénierie
97903	Introduction au camping : les premiers soins
97904	Introduction au camping : la pêche
97905	Introduction au camping : l’herboristerie
97906	Introduction au camping : le travail du cuir
97907	Introduction au camping : le minage
97908	Introduction au camping : le dépeçage
97914	Vers de nouveaux horizons
97915	Introduction au camping : l’alchimie
97916	Introduction au camping : la forge
97917	Introduction au camping : l’enchantement
97918	Introduction au camping : l’ingénierie
97919	Introduction au camping : les premiers soins
97920	Introduction au camping : la pêche
97921	Introduction au camping : l’herboristerie
97922	Introduction au camping : le travail du cuir
97923	Introduction au camping : le minage
97924	Introduction au camping : le dépeçage
97925	Introduction au camping : la couture
97926	Faire avec les moyens du bord
97927	Introduction au camping : l’alchimie
97928	Introduction au camping : la forge
97929	Introduction au camping : l’enchantement
97931	Introduction au camping : les premiers soins
97932	Introduction au camping : la pêche
97933	Introduction au camping : l’herboristerie
97934	Introduction au camping : le travail du cuir
97935	Introduction au camping : le minage
97936	Introduction au camping : le dépeçage
97938	Introduction au camping : l’alchimie
97939	Introduction au camping : la forge
97940	Introduction au camping : l’enchantement
97941	Introduction au camping : l’ingénierie
97942	Introduction au camping : les premiers soins
97943	Introduction au camping : la pêche
97944	Introduction au camping : l’herboristerie
97946	Introduction au camping : le travail du cuir
97948	Introduction au camping : le minage
97949	Introduction au camping : le dépeçage
97950	Introduction au camping : la couture
97951	Introduction au camping : l’alchimie
97952	Introduction au camping : la forge
97953	Introduction au camping : l’enchantement
97954	Introduction au camping : l’ingénierie
97955	Introduction au camping : les premiers soins
97956	Introduction au camping : la pêche
97957	Introduction au camping : l’herboristerie
97958	Introduction au camping : le travail du cuir
97959	Introduction au camping : le minage
97960	Introduction au camping : le dépeçage
97961	Introduction au camping : la couture
97963	Introduction au camping : l’alchimie
97964	Introduction au camping : la forge
97965	Introduction au camping : les premiers soins
97967	Introduction au camping : la pêche
97968	Introduction au camping : l’herboristerie
97969	Introduction au camping : le travail du cuir
97970	Introduction au camping : le minage
97971	Introduction au camping : le dépeçage
97972	Introduction au camping : la couture
97973	Introduction au camping : la couture
97977	L’appel de la nature
97979	La déesse pourvoyeuse
97985	Cœurs tonnants
97987	L’Ordre suprême de Hurlevent
97988	Les Sculpte-vents d’Orgrimmar
98013	Forces croissantes
98021	En route pour la colline des Sentinelles
98024	Un voyage à la Croisée
98025	ON RECHERCHE : Jai’vhanel
98027	Le collier de lune resplendissante
98042	Rira bien qui rira le dernier
98046	La couronne de la Terre
98059	Les réserves de Hautebrande
98065	La couronne de la Terre
98067	Regard des Sentinelles
98069	Les fournitures de Librevent volées
98070	Interruption des hurlements
98071	Échanges brassicoles
98072	Crocos des cieux
98093	Un champ à nettoyer
98094	Soutien aux éclaireurs
98095	Positions stratégiques
98096	Sœurs dans le devoir
98155	Fourrures pestepoil immaculées
98156	Paquet de fourrures immaculées
98189	Rapporter la statuette
98190	Proche de la famille
98191	Proche de la famille
98192	Main prudente et lame affûtée
98197	Butin de guerre
98203	Féticheur Ti’ik
98205	Les dragonnets, c’est la plaie !
98208	Fleur des cieux
98209	Fleur des cieux
98215	Écailles de dragon, queues bien grillées
98216	Comprendre notre présent
98219	Le lieutenant déshonoré
98221	Tiré des cendres
98223	Vieilles habitudes
98230	Cette terre était la leur
98231	Principe actif
98233	L’épée dans la vase
98240	Livraison de caisse cramoisie
98245	Travail d’aiguille tranchegueule
98246	Période de disette
98251	Point de non-retour
98252	La voie du Vide
98282	Dangers alchimiques
98284	Introduction au camping : l’enchantement
98285	Introduction au camping : l’ingénierie
98286	Introduction au camping : l’enchantement
98291	Mort aux Gueules-de-Dragon
98293	Désarmement forcé
98297	Rompre le cycle
98298	La folie d’Arugal
98299	Endiguer la propagation
98300	Prévenir Forgefer
98310	Entrevoir notre avenir
98313	Études approfondies
98319	Sécuriser la montagne
98321	Cargaison de Flammesilex
98322	Sécuriser la montagne
98323	Sécuriser la montagne
98325	Sang et tonnerre
98326	Hurlegivre
98340	L’esprit du Grand félin
98341	L’esprit du Grand félin du vent
98342	L’esprit du Grand félin
98362	Vers les Pitons-du-Tonnerre
98386	La scierie d’Alther
98387	Barricade rochenoire
98389	Une lumière dans les ténèbres
98391	La Sororité d’Élune
98392	Les ténèbres dans la clairière
98393	L’esprit du Grand félin
98394	L’esprit du Grand félin
98396	L’esprit du Grand félin
98397	En route vers Darnassus
98398	L’arbre de l’Oracle
98403	Haine folle
98404	L’esprit du Grand félin du vent
98405	L’esprit du Grand félin
98407	Démonstration de force
98417	La piste de la vengeance
98418	Fureur partagée
98423	Le traité d’entente
98424	Les notes de Vibrouage
98427	Fin des opérations
98430	Les longues-marches
98435	Rapport de Corne-Tonnerre
98459	Un manque de vertu
98461	Amour non partagé
98462	Le voile des étendues sauvages hivernales
98463	Le sujet de toutes les conversations
98477	Magie instable
98512	Les assassins al’aketh
98545	La lettre de Leonid
98574	Note sanctifiée
98575	Tablette corrompue
98576	Parchemin glyphé
98581	La rune archaïque
98601	Un chemin tortueux
98731	Bénédiction de l’esprit du Grand félin
98738	Bénédiction de l’esprit du Grand félin du vent
98739	Bénédiction de l’esprit du Grand félin
98815	Cuir des hautes-terres
98824	Prisme préhistorique
98887	Conflit sur les îles des Sombrelances
98889	Conflit sur les îles des Sombrelances
98891	Conflit sur les îles des Sombrelances
98893	Conflit sur les îles des Sombrelances
98895	Affrontement sur les îles des Sombrelances
98897	Affrontement sur les îles des Sombrelances
98899	Affrontement sur les îles des Sombrelances
98901	Affrontement sur les îles des Sombrelances
98903	La bataille pour les îles des Sombrelances !
98904	La bataille pour les îles des Sombrelances !
98905	La bataille pour les îles des Sombrelances !
98906	La bataille pour les îles des Sombrelances !
98907	La bataille pour les îles des Sombrelances !
98908	La bataille pour les îles des Sombrelances !
99046	La messagère égarée
99047	Toujours en vie
99048	Une main en moins
99049	Une menace venue d’en bas
99050	La bonté du Grand arbre
99051	Une menace venue d’en bas
99052	Une menace venue d’en bas
99053	Évasion de Ban’ethil
99073	Soulager le mal
99079	Longue-marche Malah
99080	Qu’ils disparaissent
99081	De sombres nouvelles
99082	Le grand chef
99101	Un adversaire ancien
99108	Combat d’entraînement
99123	Perdue dans les ombres
99127	Filet sans arêtes
99128	Menace visqueuse
99129	Solution anti-Murloc
99130	Une proposition alléchante
99131	Appâter pour mieux tuer
99142	Herbes sépulcrales
99143	Appâts de pacotille
99144	Demande d’asile
99152	L’ombre sous le val
99153	Celui qui s’échappa
99156	Patrouille d’arrière-garde
99158	Aube sur les montagnes
99159	Un peu de chaleur
99160	La colère du givre
99161	La colère du givre
99162	Un froid dangereux
99187	Le reliquaire de Tyr
99193	Un don de tisse-mage
99194	Un don d’étoffe runique
99196	Un don de laine
99198	Un don de tisse-mage
99199	Un don d’étoffe runique
99202	Aussi vite que le vent
99203	Aussi vite que le vent
99204	Aussi vite que le vent
99205	Aussi vite que le vent
99208	Aussi vite que le vent
99209	Aussi vite que le vent
99210	Une chevauchée épique
99214	Une chevauchée épique
99215	Une chevauchée épique
99217	Une chevauchée épique
99257	Un cœur de cristal
99258	Le mana et ses manies
99260	L’érudit disparu
99411	Kyle a disparu !
99435	La grande mascarade
99670	Retournez voir Jereman
]]
ns.NAMES.n_loc = [[
3	Dévoreur
6	Vermine kobold
36	Golem des moissons
38	Nervi défias
40	Mineur kobold
46	Fourrageur murloc
48	Guerrier squelette
68	Guet de Stormwind
80	Travailleur kobold
92	Elémentaire de roche
94	Vide-gousset défias
95	Contrebandier défias
97	Rivepatte chétif
98	Sous-chef Rivepatte
114	Gardien des moissons
115	Moissonneur
117	Gnoll Rivepatte
118	Rôdeur
121	Eclaireur défias
122	Malandrin défias
124	Brute Rivepatte
126	Cours-la-côte murloc
127	Chasse-marée murloc
171	Guerrier murloc
197	Maréchal McBride
202	Squelette infernal
203	Mage squelette
205	Messager Plaie-de-nuit
206	Croc noir Plaie-de-nuit
210	Mâcheur d'os
212	Guerrier Brisepoing
213	Loup redoutable affamé
215	Cours-la-nuit défias
219	Paysagiste Lomar
232	Ray le fermier
233	Saldean le fermier
237	Furlbrow le fermier
240	Maréchal Dughan
241	Remy "Deux fois"
244	Maman Stonefield
246	"Tatie" Bernice Stonefield
248	Mamie Stonefield
257	Ouvrier kobold
261	Garde Thomas
263	Seigneur Ello Ebonlocke
264	Commandant Althea Ebonlocke
266	Wiley le noir
267	Greffier Daltry
273	Smitts l'aubergiste
288	La Tremblotte
294	Maréchal Haggard
295	Aubergiste Farley
297	Conservateur Folsom
302	Marie l'aveugle
332	Maître Mathias Shaw
341	Contremaître Oslow
344	Magistrat Solomon
346	Tavernier Daniels
349	Caporal Keeshan
375	Prêtresse Anetta
376	Grande prêtresse Laurena
377	Prêtresse Josetta
381	Chef des docks Baren
382	Maréchal Marris
392	Capitaine Grayson
422	Dévoreur murloc
423	Bâtard des Carmines
424	Braconnier des Carmines
426	Brute des Carmines
429	Tisseur d'ombre Sombrepoil
430	Mystique des Carmines
431	Pourfendeur Sombrepoil
432	Brute Sombrepoil
433	Gnoll Sombrepoil
434	Gnoll Sombrepoil enragé
435	Champion Blackrock
437	Renégat Blackrock
440	Grunt Blackrock
442	Tarentule
445	Alpha des Carmines
446	Cogneur des Carmines
449	Truand défias
452	Bandit Rivepatte
453	Mystique Rivepatte
456	Oracle mineur murloc
458	Chasseur murloc
464	Garde Parker
466	Général Marcus Jonathan
467	Le traître défias
474	Sorcier-voleur défias
475	Tunnelier kobold
476	Géomancien kobold
478	Estafette Rivepatte
480	Golem des moissons rouillé
485	Estafette Blackrock
491	Intendant Lewis
500	Eclaireur Rivepatte
501	Herboriste Rivepatte
504	Trappeur défias
505	Grande tarentule
513	Lanceur de filet murloc
514	Argus le forgeron
515	Ecumeur murloc
517	Oracle murloc
524	Sanglier Rochecuir
531	Démon squelette
533	Tisseur d'ombre Plaie-de-nuit
539	Araignée Tisse-venin pygmée
545	Maître des flots murloc
548	Maître des flots murloc mineur
565	Loup redoutable enragé
568	Guerrier Sombrepoil
570	Mangeur de cervelle
576	Gardienne Ladimore
578	Eclaireur murloc
580	Manouvrier des Carmines
588	Eclaireur Bloodscalp
589	Pilleur défias
590	Pillard défias
595	Chasseur Bloodscalp
597	Berserker Bloodscalp
604	Répandeur de peste
615	Pisteur Blackrock
628	Ravageur noir
645	Macaron
646	M. Smite
647	Capitaine Vertepeau
656	Wilder Crispechardon
660	Sorcier-docteur Bloodscalp
669	Chasseur Skullsplitter
670	Sorcier-docteur Skullsplitter
671	Chasseur de tête Bloodscalp
674	Carrier de la KapitalRisk
678	Mutileur Mosh'Ogg
679	Chaman Mosh'Ogg
681	Jeune tigre de Strangleronce
682	Tigre de Strangleronce
683	Jeune panthère
684	Panthère Ombregueule
685	Raptor de Strangleronce
686	Raptor flagellant
687	Traqueur de la jungle
689	Basilic de cristal
690	Basilic Oeil-de-glace
691	Elémentaire d'eau mineur
701	Mystique Bloodscalp
702	Charognard Bloodscalp
706	Jeune troll Frostmane
707	Trogg Mâcheroc
708	Petit sanglier des rochers
709	Combattant Mosh'Ogg
710	Magicien Mosh'Ogg
712	Vandale des Carmines
718	Sire S. J. Erlgadin
724	Trogg Mâcheroc forcené
732	Rôdeur murloc
733	Sergent Yohwa
735	Ruisselier murloc
736	Panthère
738	Soldat Thorsen
739	Frère Nimetz
740	Jeune dragonnet
744	Plaiedécaille vert
747	Murloc des marais
750	Cracheur des marais
751	Dévoreur des marais
752	Oracle des marais
755	Rôdeboue Perdu
759	Chasseur Perdu
760	Marche-boue Perdu
764	Maraistreur
767	Jaguar du marécage
769	Tarentule mortelle
770	Caporal Kaleb
781	Chasseur de têtes Skullsplitter
783	Berserker Skullsplitter
785	Gardien squelette
787	Soigneur squelette
819	Serviteur d’Ilgalar
821	Capitaine Danuvin
822	Jeune ours des forêts
823	Adjoint Willem
824	Terrassier défias
840	Gardien Backus
853	Montagnard des Frigères
858	Tisseuse des pleurs
878	Eclaireur Galiaan
888	Gardien Dodds
889	Ogre Brisepoing
892	Sous-chef Brisepoing
898	Worgen Plaie-de-nuit
900	Bailli Conacher
903	Garde Howe
909	Lame nocturne défias
910	Enchanteur défias
918	Osborne l'homme de la nuit
920	Contaminé Plaie-de-nuit
923	Jeune Ravageur noir
925	Frère Sammuel
927	Frère Wilhelm
928	Seigneur Grayson Shadowbreaker
937	Guerrier de la jungle de Kurzen
938	Commando de Kurzen
939	Troupe d'élite de Kurzen
940	Guérisseur de Kurzen
941	Réducteur de tête de Kurzen
946	Novice Frostmane
950	Parleur des marécages
951	Frère Paxton
952	Frère Neals
963	Adjoint Rainer
978	Lieutenant de Kurzen
1007	Gnoll Poil-moussu
1008	Bâtard Poil-moussu
1010	Paludier Poil-moussu
1011	Trappeur Poil-moussu
1012	Brute Poil-moussu
1015	Raptor des hautes-terres
1016	Flagellant des hautes-terres
1017	Faucheur des hautes-terres
1018	Tranchegueule des hautes-terres
1019	Ancien tranchegueule
1020	Raptor tacheté
1021	Hurleur tacheté
1022	Faucheur tacheté
1023	Tranchegueule tacheté
1024	Murloc Branchie-bleue
1025	Bondisseur Branchie-bleue
1028	Marche-boue Branchie-bleue
1031	Limon cramoisi
1033	Limon monstrueux
1034	Ecumeur Dragonmaw
1040	Rampant des tourbières
1043	Dragonnet égaré
1051	Nain Sombrefer
1052	Saboteur Sombrefer
1053	Tunnelier Sombrefer
1054	Démolisseur Sombrefer
1057	Gardien Dragonmaw
1064	Grunt de Grom'gol
1069	Dragonnet cramoisi
1070	Adjoint Feldon
1071	Longbraid le Macabre
1077	Prospecteur Whelgar
1082	Crocilisque Dents-de-scie
1083	Guerrier des rivages murloc
1084	Jeune crocilisque Dents-de-scie
1085	Ancien tigre de Strangleronce
1089	Montagnard Cobbleflint
1090	Montagnard Wallbang
1091	Montagnard Gravelgaw
1092	Capitaine Rugelfuss
1093	Ingénieur en chef Hinderweir VII
1094	Mineur de la KapitalRisk
1096	Géologue de la KapitalRisk
1108	Gorille de Valbrume
1110	Ecumeur squelette
1111	Traqueuse sanguine
1115	Brise-crâne Mâcheroc
1116	Embusqué Mâcheroc
1117	Briseur d’os Mâcheroc
1118	Brise-dos Mâcheroc
1120	Troll Frostmane
1122	Ecorcheur Frostmane
1123	Chasseur de têtes Frostmane
1126	Grand sanglier des rochers
1127	Ancien sanglier des rochers
1131	Loup blanc
1134	Jeune wendigo
1139	Magistrat Bluntnose
1142	Brute Mosh'Ogg
1144	Sorcier-docteur Mosh'Ogg
1151	Crocilisque marin
1157	Marin maudit
1158	Soldat de marine maudit
1161	Trogg Brisepierre
1162	Eclaireur Brisepierre
1163	Brise-crâne Brisepierre
1164	Briseur d’os Brisepierre
1165	Géomancien Brisepierre
1166	Prophète Brisepierre
1167	Terrassier Brisepierre
1169	Insurgé Sombrefer
1172	Vermine Rat des tunnels
1173	Eclaireur Rat des tunnels
1174	Géomancien Rat des tunnels
1175	Terrassier Rat des tunnels
1178	Ogre Mo'grosh
1179	Massacreur Mo'grosh
1180	Brute Mo'grosh
1182	Frère Anton
1185	Rôdeuse des bois
1187	Daryl le Jeune
1188	Vieil ours noir
1192	Ancien sanglier des montagnes
1193	Furie du loch
1194	Busard des montagnes
1196	Ours Griffeglace
1197	Chaman Brisepierre
1199	Jeune Léopard des neiges
1201	Léopard des neiges
1206	Grinceur
1207	Bagarreur
1211	Gnome lépreux
1212	Evêque Farthing
1215	Alchimiste Mallory
1218	Herboriste Pomeroy
1236	Terrassier kobold
1239	Premier officier Fitzsimmons
1244	Rethiel le Gouverneur vert
1247	Belm l'aubergiste
1251	Incendiaire Brisepoing
1253	Père Gavin
1254	Contremaître Stonebrow
1256	Responsable Thesten
1270	Cadavre fétide
1274	Sénateur Barin Redstone
1284	Archevêque Benedictus
1340	Montagnard Kadrell
1342	Montagnard Rockgar
1343	Montagnard Stormpike
1344	Prospecteur Ironband
1356	Prospecteur Stormpike
1377	Pilote Stonegear
1378	Pilote Bellowfiz
1397	Prophète Frostmane
1418	Ecumeur Branchie-bleue
1422	Caporal Sethman
1423	Garde de Stormwind
1426	Mineur Rivepatte
1434	Sentinelle de Menethil
1435	Zardeth de la Griffe noire
1439	Seigneur Baurles K. Wishock
1442	Helgrum l'Agile
1444	Frère Kristoff
1464	Helbrek l'aubergiste
1495	Garde noir Linnea
1496	Garde noir Dillinger
1499	Magistrat Sevren
1501	Zombie lunatique
1502	Zombie décharné
1504	Jeune Tisse-nuit
1505	Araignée Tisse-nuit
1506	Converti écarlate
1507	Initié écarlate
1515	Exécuteur Zygand
1518	Apothicaire Johaan
1519	Garde noir Simmer
1520	Soldat Cliquethorax
1523	Soldat Squelette
1525	Mort pourrissant
1526	Cadavre décomposé
1527	Mort affamé
1529	Horreur sanguinolente
1530	Ancêtre pourrissant
1532	Esprit vagabond
1534	Ancêtre gémissante
1535	Guerrier écarlate
1536	Missionnaire écarlate
1537	Zélote écarlate
1538	Frère écarlate
1540	Avant-garde écarlate
1543	Bondisseur Aileron noir
1548	Sombredogue maudit
1549	Sombredogue vorace
1550	Basilic flagelleur
1551	Basilic gueule de fer
1554	Chauve-souris du crépuscule vampirique
1555	Tisse-nuit vicieuse
1557	Ancien gorille de Valbrume
1558	Patriarche Dos argenté
1563	Bretteur de la Voile sanglante
1564	Démoniste de la Voile sanglante
1568	Fossoyeur Mordo
1569	Prêtre des ombres Sarvis
1570	Exécuteur Arren
1652	Garde noir Burgess
1660	Garde du corps écarlate
1662	Capitaine Perrine
1664	Capitaine Vachon
1665	Capitaine Melrache
1674	Gnoll Poil-Putride
1675	Bâtard Poil-Putride
1693	Crocilisque du loch
1696	Targorr le Terrifiant
1713	Ancienne panthère Ombregueule
1718	Ecumeur Mâcheroc
1719	Gardien Thelwater
1727	Ouvrier défias
1738	Garde noir Terrence
1740	Garde noir Saltain
1742	Garde noir Bartholomew
1746	Garde noir Cyrus
1748	Généralissime Bolvar Fordragon
1749	Dame Katrana Prestor
1754	Seigneur Gregor Lescovar
1755	Marzon Lame silencieuse
1767	Déchiqueteur Aileron noir
1768	Chasse-marée Aileron noir
1769	Poil-blanc Ragelune
1770	Coureur sombre Ragelune
1772	Coureur des champs Poil-Putride
1780	Rôdeuse des sous-bois
1781	Rampant des brumes
1782	Ténébreux Ragelune
1783	Ecorcheur Squelette
1784	Ensorceleur Squelette
1785	Terreur Squelette
1787	Bourreau Squelette
1791	Goule écumante
1793	Goule purulente
1796	Goule glaciale
1802	Ame en peine affamée
1804	Morte gémissante
1806	Gelée maléfique
1808	Limon dévorant
1812	Béhémoth pourrissant
1815	Ours noir malade
1816	Grizzly malade
1817	Loup malade
1822	Rôdeuse venimeuse des brumes
1826	Mage écarlate
1831	Chasseur écarlate
1833	Chevalier écarlate
1842	Généralissime Taelan Fordring
1854	Grand prêtre Thel'danis
1865	Ecumeur Ravenclaw
1866	Esclave Ravenclaw
1867	Apprenti de Dalaran
1868	Serviteur Ravenclaw
1869	Champion Ravenclaw
1883	Ouvrier écarlate
1884	Bûcheron écarlate
1888	Gardien de Dalaran
1889	Sorcier de Dalaran
1890	Squelette Cliquethorax
1907	Explorateur naga
1908	Oracle Aileron noir
1909	Rôdeur lacustre Aileron noir
1912	Protecteur de Dalaran
1913	Garde de Dalaran
1914	Mage de Dalaran
1915	Conjurateur de Dalaran
1922	Loup forestier gris
1923	Flaire-sang worg
1931	Zélote écarlate capturé
1934	Fermier de Tirisfal
1935	Journalier de Tirisfal
1937	Apothicaire Renferrel
1940	Pestilentiel Poil-Putride
1941	Profanateur Poil-Putride
1942	Sauvage Poil-Putride
1943	Furieux Poil-Putride
1949	Serviteur d’Azora
1952	Grand exécuteur Hadrec
1953	Furtif lacustre
1955	Rampant lacustre
1956	Ancien Rampant lacustre
1957	Rampeur des rives Aileron noir
1958	Maître des flots Aileron noir
1959	Montagnard Barleybrew
1960	Pilote Hammerfoot
1965	Montagnard Thalos
1973	Gardien Ravenclaw
1974	Manouvrier Ravenclaw
1977	Sénateur Mehr Stonehallow
1978	Traqueur noir Erland
1984	Jeune sanglier des chardons
1985	Sanglier des chardons
1986	Araignée Tissebois
1996	Hurleur Strigid
1998	Rôdeuse Tissebois
2002	Fée maudite
2003	Fée des ombres
2004	Fée sombre
2005	Grell vicieux
2008	Guerrier Pin-tordu
2009	Chaman Pin-tordu
2010	Défenseur Pin-tordu
2011	Augure Pin-tordu
2012	Guide Pin-tordu
2013	Vengeur Pin-tordu
2015	Harpie Plumesang
2017	Voleuse Plumesang
2021	Matriarche Plumesang
2022	Sylvain
2027	Piétineur sylvain
2029	Boueux sylvain
2030	Ancien sylvain
2031	Jeune sabre-de-nuit
2032	Sabre-de-nuit galeux
2039	Ursal le Mutileur
2043	Rôdeur sabre-de-nuit
2053	Réfugié hagard
2054	Réfugié malade
2055	Maître apothicaire Faranell
2058	Traqueur noir Faerleia
2060	Conseiller Smithers
2079	Conservateur Ilthalaine
2081	Sentinelle Kyra Starsong
2089	Crocilisque géant des Paluns
2092	Pilote Longbeard
2102	Grunt Dragonmaw
2103	Eclaireur Dragonmaw
2104	Capitaine Stoutfist
2111	Sidonie
2121	Prêtre des ombres Allister
2123	Sombre clerc Duesten
2129	Sombre clerc Beryl
2151	Prêtresse de la lune Amara
2152	Embusqué Pin-tordu
2155	Sentinelle Shayla Nightbreeze
2156	Golem lézardé
2164	Ours des chardons enragé
2165	Vieil ours des chardons
2167	Guide Noirbois
2168	Guerrier Noirbois
2169	Totémique Noirbois
2170	Ursa Noirbois
2176	Bien-née maudite
2177	Bien-né frémissant
2178	Bien-née gémissante
2179	Chevaucheur des vagues Tempécaille
2180	Sirène Tempécaille
2181	Myrmidon Tempécaille
2182	Ensorceleuse Tempécaille
2183	Guerrier Tempécaille
2187	Ancien Batteur de Sombrivage
2189	Fée vile
2190	Grell sauvage
2198	Crieur Goodman
2203	Prophète Grisebrume
2211	Montagnard capturé
2214	Traqueur noir Lesh
2215	Grande exécutrice Darthalia
2216	Apothicaire Lydon
2237	Géniteur traquelune
2240	Détrousseur du Syndicat
2241	Larron du Syndicat
2242	Espion du Syndicat
2243	Sentinelle du Syndicat
2244	Mage de l'ombre du Syndicat
2246	Assassin du Syndicat
2247	Massacreur du Syndicat
2248	Yéti des grottes
2249	Yéti féroce
2250	Yéti des montagnes
2251	Yéti géant
2252	Ogre Cassecrête
2253	Brute Cassecrête
2254	Mutileur Cassecrête
2260	Voleur du Syndicat
2261	Sentinelle du Syndicat
2263	Maréchal Redpath
2265	Apprenti forgeron d'Hillsbrad
2266	Fermier d'Hillsbrad
2267	Paysan d'Hillsbrad
2268	Fantassin d'Hillsbrad
2269	Mineur d'Hillsbrad
2270	Sentinelle d'Hillsbrad
2271	Défenseur de Dalaran
2276	Magistrat Henry Maleb
2277	Maître des traditions Dibbs
2285	Comte Remington Ridgewell
2287	Combattant Cassecrête
2304	Capitaine Ironhill
2305	Contremaître Bonds
2318	Mage de l'ombre d'Argus
2319	Sorcier du Syndicat
2324	Messager du Vent Noirbois
2333	Valik le malfrat
2335	Magistrat Burnside
2336	Fanatique de la Rive noire
2339	Nervi du crépuscule
2344	Montagnard de Dun Garok
2345	Fusilier de Dun Garok
2346	Prêtre de Dun Garok
2348	Ancienne Rampemousse
2349	Rampemousse géante
2350	Rampemousse forestière
2352	Anderson l'aubergiste
2358	Invocateur de Dalaran
2359	Elémentaire asservi
2360	Ouvrier agricole d'Hillsbrad
2366	Kelly le serveur
2368	Rôdeur du rivage Daguéchine
2369	Chasseur du rivage Daguéchine
2371	Sirène Daguéchine
2372	Gnoll Fangemufle
2373	Chaman Fangemufle
2374	Marche-boue Aileron déchiré
2375	Cours-la-côte Aileron déchiré
2376	Oracle Aileron déchiré
2377	Chasse-marée Aileron déchiré
2384	Lion des montagnes affamé
2386	Garde de Southshore
2387	Conseiller d'Hillsbrad
2388	Shay l'aubergiste
2403	Getz le fermier
2404	Forgeron Verringtan
2405	Garde noir de Moulin-de-Tarren
2406	Lion des montagnes
2407	Lion des montagnes massif
2418	Garde noir Samsa
2419	Garde noir Humbert
2423	Seigneur Aliden Perenolde
2431	Geôlier Borhuin
2437	Gardien Bel'varil
2448	Commis Horrace Whitesteed
2449	Citoyen Wilkes
2450	Mineur Hackett
2451	Kalaba la fermière
2464	Commandant Aggro'gosh
2465	Prophète Mok'thardin
2487	Amiral Seahorn
2490	Premier officier Crazz
2493	Dizzy le Borgne
2494	Corsaire Bloads
2500	Capitaine Hecklebury Smotts
2501	MacKinley "Loup des mers"
2502	Phillippe le Chancelant
2503	Contremaître d'Hillsbrad
2505	Gueule d'acier des mers
2521	Gorille Crins-de-ciel
2522	Traqueur jaguero
2542	Catelyn la Lame
2543	Archimage Ansirem Runeweaver
2546	Amiral Firallon
2548	Capitaine Keelhaul
2550	Capitaine Stillwater
2554	Lanceur de haches Witherbark
2555	Sorcier-docteur Witherbark
2556	Chasseur de têtes Witherbark
2557	Chasseur des ombres Witherbark
2558	Berserker Witherbark
2561	Charognard des hautes-terres
2562	Ogre Rochepoing
2564	Massacreur Rochepoing
2566	Brute Rochepoing
2567	Magus Rochepoing
2569	Marteleur Rochepoing
2570	Chaman Rochepoing
2571	Seigneur Rochepoing
2572	Kobold Sèche-moustache
2573	Géomètre Sèche-moustache
2574	Terrassier Sèche-moustache
2581	Milice des Dabyrie
2582	Travailleur des Dabyrie
2586	Malandrin du Syndicat
2587	Eclaireur du Syndicat
2588	Rôdeur du Syndicat
2589	Mercenaire du Syndicat
2590	Conjurateur du Syndicat
2592	Exilé grondant
2595	Ecumeur Daguéchine
2596	Sorcière Daguéchine
2616	Corsaire Groy
2618	Péon de Trépas-d'Orgrim
2619	Grunt de Trépas-d'Orgrim
2621	Gardien de Trépas-d'Orgrim
2634	Princesse Poobah
2640	Sorcier-docteur Vilebranch
2643	Berserker Vilebranch
2645	Chasseur des ombres Vilebranch
2646	Sanguinaire Vilebranch
2647	Mangeur d’âmes Vilebranch
2648	Garde Aman'zasi Vilebranch
2649	Scalpeur Witherbark
2650	Zélote Witherbark
2651	Ecorcheur Witherbark
2652	Venimeux Witherbark
2655	Limace verte
2656	Limon de jade
2686	Garde du clan Witherbark
2692	Eclaireur du Haut-val
2693	Tireur d'élite du Haut-val
2700	Capitaine Nials
2705	Brasseur Bilger
2708	Archimage Malin
2716	Chasseur Wyrm Crache-poussières
2717	Marteleur Crache-poussières
2719	Seigneur Crache-poussières
2720	Ogre-mage Crache-poussières
2723	Golem de pierre
2725	Dragonnet flamboyant
2727	Coyote des rochers
2728	Coyote farouche des rochers
2730	Coyote des rochers enragé
2731	Traqueur des crêtes
2734	Patriarche Traqueur des récifs
2735	Elémentaire de roche inférieur
2736	Elémentaire de roche supérieur
2739	Tunnelier Ombreforge
2740	Tisseur d’ombre Ombreforge
2742	Psalmodieur Ombreforge
2743	Guerrier Ombreforge
2760	Exilé ardent
2761	Exilé grimpeur
2762	Exilé foudroyant
2766	Lolo le Guetteur
2767	Second Nilzlix
2768	Professeur Phizzlethorpe
2769	Capitaine Steelgut
2774	Docteur Draxlegauge
2782	Conservateur Alaric
2784	Roi Magni Bronzebeard
2785	Theldurin l’Egaré
2788	Apprenti Kryten
2790	Maître-maçon Marblesten
2791	Elémentaire de roche enragé
2831	Busard géant
2893	Briseur d’os Cavepierre
2910	Prospecteur Ryedol
2911	Archéologue Flagongut
2912	Chef archéologue Greywhisker
2913	Archéologue Hollee
2916	Historien Karnik
2917	Prospecteur Remtravel
2918	Conseiller Belgrum
2923	Crins-d'argent galeux
2925	Hurleur Crins-d'argent
2926	Traqueur Crins-d'argent
2929	Chouettard sauvage
2930	Sentinelle Glynda Nal'Shea
2934	Gardien Bel'dugur
2949	Tanneur crin-pâle
2950	Ecorcheur crin-pâle
2951	Braconnier crin-pâle
2952	Huran Dos-hirsute
2953	Chaman Dos-hirsute
2954	Sanglier de guerre Dos-hirsute
2956	Trotteur des plaines adulte
2959	Traqueur des prairies
2962	Harpie Furie-des-vents
2963	Sorcière du vent Furie-des-vents
2964	Ensorceleuse Furie-des-vents
2965	Matriarche Furie-des-vents
2966	Sanglier de guerre
2967	Centaure galak
2968	Estafette galak
2970	Rapace
2975	Journalier de la KapitalRisk
2976	Travailleur de la KapitalRisk
2978	Ouvrier de la KapitalRisk
2979	Superviseur de la KapitalRisk
2981	Chef Hawkwind
2982	Prophète Graytongue
2984	Prophète Wiserunner
2986	Traqueur des plaines Dorn
2989	Terrassier de Bael'dun
2990	Expert de Bael'dun
2991	Grand-mère Hawkwind
2994	Esprit ancestral
3047	Archimage Shymm
3054	Zarlman Deux-Lunes
3084	Gardien des Hauts
3098	Sanglier tacheté
3099	Sanglier tacheté redoutable
3101	Vil quasit
3102	Traqueur corrompu
3107	Clampant de l'écume
3110	Crocilisque Gueule-d'effroi
3111	Huran Tranchecrin
3112	Eclaireur Tranchecrin
3113	Lève-poussière Tranchecrin
3114	Garde de guerre Tranchecrin
3115	Harpie Terrevent
3116	Pilleuse Terrevent
3117	Terrevent sauvage
3118	Sorcière des tempêtes Terrevent
3119	Manoeuvre kolkar
3120	Estafette kolkar
3121	Tigre de Durotar
3123	Tranche-gueule Griffesang
3126	Scorpide blindé
3128	Marin de Kul Tiras
3129	Soldat de marine de Kul Tiras
3130	Lézard-tonnerre
3131	Foudroyant
3188	Maître Gadrin
3191	Cuisinier Torka
3195	Nervi de la Lame ardente
3196	Néophyte de la Lame ardente
3197	Fanatique de la Lame ardente
3198	Apprenti de la Lame ardente
3199	Sectateur de la Lame ardente
3206	Troll vaudou
3207	Troll maléficié
3232	Intrus Dos-hirsute
3233	Gardien du savoir Raintotem
3238	Orageux
3252	Grouillant silithide
3260	Sourcier Dos-hirsute
3261	Tisseur d’épines Dos-hirsute
3263	Géomancienne Dos-hirsute
3265	Chasseur Tranchecrin
3266	Défenseur Tranchecrin
3267	Sourcier Tranchecrin
3268	Tisseuse d’épines Tranchecrin
3269	Géomancienne Tranchecrin
3276	Harpie Ensorçaile
3277	Volplume Ensorçaile
3278	Tueuse Ensorçaile
3280	Imploratrice céleste Ensorçaile
3282	Mercenaire de la KapitalRisk
3283	Massacreur de la KapitalRisk
3284	Manouvrier de la KapitalRisk
3285	Péon de la KapitalRisk
3286	Surveillant de la KapitalRisk
3292	Brasseur Drohn
3297	Protecteur de Sen'jin
3304	Maître Vornal
3336	Pisteur Takrin
3339	Capitaine Thalo'thas Brightsun
3374	Excavateur de Bael'dun
3375	Contremaître de Bael'dun
3376	Soldat de Bael'dun
3377	Fusilier de Bael'dun
3378	Officier de Bael'dun
3379	Cogneur de la Lame ardente
3380	Acolyte de la Lame ardente
3381	Brigand des Mers du sud
3382	Canonnier des Mers du sud
3383	Coupe-gorge des Mers du sud
3384	Corsaire des Mers du sud
3385	Soldat de marine de Theramore
3390	Apothicaire Helbrim
3393	Capitaine Fairmount
3416	Matriarche des savanes
3419	Apothicaire Zamah
3421	Feegly l’Exilé
3439	Déchiqueteur de Wizzlecrank
3453	Maître des quais Dizzywig
3454	Canonnier Smythe
3455	Canonnier Whessan
3456	Guide Tranchecrin
3457	Traqueur Tranchecrin
3458	Prophète Tranchecrin
3459	Frénétique Tranchecrin
3461	Gueule d'acier des oasis
3516	Archidruide Fandral Staghelm
3519	Sentinelle Arynia Cloudsbreak
3520	La vieille Emma
3566	Rôdeur des basses plaines
3568	Brume
3586	Mineur Johnson
3639	Sentinelle Tysha Moonblade
3657	Sentinelle Elissa Starbreeze
3663	Delgren le Purificateur
3665	Grutier Bigglefuzz
3669	Seigneur Cobrahn
3670	Seigneur Pythas
3673	Seigneur Serpentis
3694	Sentinelle Selarin
3711	Myrmidon Irequeue
3712	Rasoir Irequeue
3713	Chevaucheur des vagues Irequeue
3717	Ensorceleuse Irequeue
3725	Sectateur de la Rive noire
3732	Chercheur Réprouvé
3743	Guerrier Vile-sylve
3746	Protecteur Vile-sylve
3749	Ursa Vile-sylve
3750	Totémique Vile-sylve
3752	Voleur de Xavian
3754	Traître de Xavian
3755	Lige de la corruption de Xavian
3757	Implorateur de l’enfer de Xavian
3763	Traqueur des ténèbres Gangremusc
3767	Entourloupeur Mornecoeur
3770	Traqueur des ténèbres Mornecoeur
3772	Gangregarde inférieur
3774	Gangretueur
3780	Mange-mousse Sombretaillis
3783	Invocateur de pluie Sombretaillis
3789	Déchireur Frayeloup
3799	Druide austère
3806	Infiltrateur Réprouvé
3807	Assassin Réprouvé
3808	Traqueur noir Réprouvé
3809	Ours d’Ashenvale
3817	Cerf à corne noire
3836	Montagnarde Pebblebitty
3872	Capitaine Ligemort
3880	Sentinelle Melyria Frostshadow
3885	Sentinelle Velene Starstrike
3886	Tranchegriffe le Boucher
3887	Baron d'Argelaine
3891	Cadavre de Teronis
3917	Elémentaire d’eau souillé
3919	Ancien flétri
3921	Ursa Crin-de-Chardon
3922	Totémique Crin-de-Chardon
3923	Protecteur Crin-de-Chardon
3924	Chaman Crin-de-Chardon
3925	Vengeur Crin-de-Chardon
3927	Maître-loup Nandos
3932	Garde de Dent-rouge
3934	Boorand Plainswind l'aubergiste
3944	Prêtresse Irequeue
3945	Caravanier Ruzzgot
3974	Maître-chien Loksey
3977	Grand Inquisiteur Whitemane
3980	Raleigh le Dévot
3983	Interrogateur Vishas
3989	Déboiseur de la KapitalRisk
3991	Défricheur de la KapitalRisk
3994	Gardien Albagorm
3995	Sorcier-docteur Jin'Zil
3999	Terrassier des Cisailles
4003	Géomancien des Cisailles
4004	Seigneur des Cisailles
4005	Rampant des mousses profondes
4006	Tisseuse des mousses profondes
4007	Venimeux des mousses profondes
4008	Lézard-tempête des falaises
4013	Chasseresse céleste Aile-fière
4020	Bête de sève
4022	Harpie Rougefurie
4023	Volplume Rougefurie
4024	Tueuse Rougefurie
4025	Embusquée Rougefurie
4026	Imploratrice céleste Rougefurie
4027	Sorcière des tempêtes Rougefurie
4040	Traqueuse des grottes
4051	Botaniste cénarien
4053	Fille de Cénarius
4054	Soeur rieuse
4057	Fils de Cénarius
4067	Coureur crépusculaire
4079	Sentinelle Thenysil
4093	Querelleur galak
4094	Eclaireur galak
4095	Marteleur galak
4096	Chasse-vent galak
4097	Légion-tempête galak
4099	Maraudeur galak
4100	Harpie hurlante
4101	Volplume hurlante
4104	Imploratrice céleste hurlante
4107	Wyverne de Haut-perchoir
4119	Ancien serpent-nuage
4126	Traqueur des combes
4128	Traqueuse Jappecroc
4130	Chercheur silithide
4131	Envahisseur silithide
4133	Bourdon silithide
4147	Basilic du sel gemme
4150	Contemplateur du sel gemme
4151	Peau de cristal du sel gemme
4248	Hyène Pestepoil
4249	Grogneuse Pestepoil
4262	Sentinelle de Darnassus
4274	Fenrus le Dévoreur
4275	Archimage Arugal
4278	Commandant Springvale
4279	Odo l'Aveugle
4323	Jeune incendiaire
4324	Dragonnet incendiaire
4328	Plaiedécaille Crins-de-feu
4329	Eclaireur Crins-de-feu
4331	Queue-cendrée Crins-de-feu
4341	Crocilisque Sèchefange
4344	Crocilisque tacheté Sèchefange
4351	Raptor Rougefange
4352	Hurleur Rougefange
4356	Tranchegueule rougefange
4357	Flagellant Rougefange
4358	Bondisseur Aileron boueux
4359	Murloc Aileron boueux
4360	Guerrier Aileron boueux
4361	Marche-boue Aileron boueux
4362	Cours-la-côte Aileron boueux
4363	Oracle Aileron boueux
4376	Araignée de Sombrebrume
4377	Rôdeuse de Sombrebrume
4378	Solitaire de Sombrebrume
4379	Tisseuse de Sombrebrume
4393	Limon des marais acide
4402	Claque-pinces Bourbecoque
4403	Pinceur Bourbecoque
4405	Pince-tranchante Bourbecoque
4415	Araignée Sombrecroc géante
4420	Seigneur Brusquebroche
4421	Charlga Trancheflanc
4422	Agathelos l'Enragé
4424	Aggem Mantépine
4425	Chasseur aveugle
4428	Nécrorateur Jargba
4438	Lanceur de Tranchebauge
4455	Jack Flint le rouge
4461	Guerrier Branchie-bistre
4463	Invocateur Blackrock
4466	Scalpeur Vilebranch
4467	Devin Vilebranch
4472	Vision cauchemardesque
4474	Cadavre pourrissant
4475	Zombie corrompu
4495	Chef-mécanicien gnome
4496	Chef-mécanicien gobelin
4500	Seigneur Mok'Morokk
4503	Pilebou Piessale
4542	Grand Inquisiteur Fairbanks
4543	Mage de sang Thalnos
4607	Père Lankester
4618	Martek l'Exilé
4629	Maître pisteur Zherin
4631	Maître Lozgil
4632	Centaure kolkar
4633	Eclaireur kolkar
4634	Marteleur kolkar
4636	Seigneur de guerre kolkar
4649	Chasse-vent gelkis
4651	Implorateur de la terre gelkis
4652	Marteleur gelkis
4653	Maraudeur gelkis
4657	Chasse-vent maraudine
4661	Grondeur gelkis
4663	Augure de la Lame ardente
4664	Ravageur de la Lame ardente
4665	Adepte de la Lame ardente
4666	Lige de la corruption de la Lame ardente
4670	Voleur Fielfurie
4671	Entourloupeur Fielfurie
4672	Lige de la corruption Fielfurie
4673	Traître Fielfurie
4674	Traqueur des ténèbres Fielfurie
4675	Implorateur de l’enfer Fielfurie
4695	Horreur putride
4700	Vieux kodo
4711	Naga Ondulame
4712	Sorcière Ondulame
4714	Myrmidon Ondulame
4719	Sorcière des mers Ondulame
4792	Jarl "Oeil-des-marais"
4830	Vieux Serra'kis
4831	Dame Sarevess
4832	Seigneur du crépuscule Kelris
4834	Infiltrateur de Theramore
4842	Implorateur de la terre Halmgar
4921	Garde Byron
4944	Capitaine Garran Vimaire
4947	Lieutenant de Theramore
4948	Adjudant Tesoran
4960	Evêque DeLavey
4964	Commandant Samaul
4966	Soldat Hendel
4967	Archimage Tervosh
4968	Dame Jaina Proudmoore
4979	Garde de Theramore
5057	Déserteur de Theramore
5083	Greffier Lendry
5085	Garde de la halte de la Vigie
5111	Firebrew l'aubergiste
5172	Eglantine
5184	Sentinelle de Theramore
5204	Apothicaire Zinge
5229	Ogre Gordunni
5232	Brute Gordunni
5234	Marteleur Gordunni
5236	Chaman Gordunni
5237	Ogre-mage Gordunni
5238	Maître de guerre Gordunni
5240	Démoniste Gordunni
5245	Guêpe Zukk'ash
5246	Ouvrière Zukk'ash
5247	Tunnelière Zukk'ash
5249	Bâtard Griffebois
5251	Trappeur Griffebois
5253	Brute Griffebois
5254	Mystique Griffebois
5255	Ravageur Griffebois
5258	Alpha Griffebois
5260	Singe Groddoc
5272	Vieil ours Ferpoil
5292	Yéti Griffe farouche
5293	Griffe farouche massif
5295	Enragé Griffe farouche
5300	Hippogryphe Aigreplume
5304	Cerf ailé Aigreplume
5305	Tempêtueux Aigreplume
5333	Garde-serpent Hainecrête
5334	Myrmidon Hainecrête
5335	Hurleuse Hainecrête
5336	Ensorceleuse Hainecrête
5362	Harpie Ruissenord
5363	Volplume Ruissenord
5364	Pourfendeuse Ruissenord
5366	Imploratrice céleste Ruissenord
5385	Gardien Mahar Ba
5387	Grand Explorateur Magellas
5393	Intendant Lungertz
5396	Capitaine Pentigast
5397	Uthek la Sage
5414	Apothicaire Faustin
5416	Infiltrateur Marksen
5418	Traqueur noir Zraedus
5430	Roc incendiaire
5452	Ouvrier Hazzali
5454	Ravageur des sables Hazzali
5455	Guêpe Centipaar
5456	Dard Centipaar
5458	Ouvrier Centipaar
5464	Maître de guet Sorigal
5472	Massacreur Cognedune
5474	Brute Cognedune
5476	Gardien Biggs
5485	Chardonnier taille-racine
5489	Frère Joshua
5490	Chardonnier noueux
5492	Katherine la Pure
5594	Alchimiste Pestlezugg
5595	Garde d'Ironforge
5598	Exilé atal'ai
5615	Voleur Bat-le-désert
5616	Larron Bat-le-désert
5617	Mage de l'ombre Bat-le-désert
5618	Bandit Bat-le-désert
5623	Assassin Bat-le-désert
5624	Garde d’Undercity
5636	Maître des gryphons Talonaxe
5676	Marcheur du Vide invoqué
5677	Succube invoquée
5688	Renée l'aubergiste
5694	Grand sorcier Andromath
5709	Ombre d'Eranikus
5710	Jammal'an le prophète
5752	Caporal Melkins
5759	Infirmière Neela
5760	Seigneur Azrethoc
5766	Jeune lion des savanes
5769	Archidruide Hamuul Runetotem
5775	Verdan l'Immortel
5814	Aubergiste Thulbek
5839	Géologue Sombrefer
5844	Esclavagiste Sombrefer
5846	Sous-chef Sombrefer
5854	Golem de guerre lourd
5855	Elémentaire de magma
5857	Araignée de lave incendiaire
5858	Grande araignée de lave
5888	Prophétesse Ravenfeather
5891	Manifestation de terre mineure
5895	Manifestation d'eau mineure
5912	Dragon féérique déviant
5952	Grunt de la tanière
5953	Grunt de Tranchecolline
5974	Ogre Cognepeur
5976	Brute Cognepeur
5977	Marteleur Cognepeur
5978	Démoniste Cognepeur
5982	Pourfendeur noir
5984	Raillecroc affamée
5988	Aiguillonneur scorpok
5993	Sanglier infernal
5996	Mineur de Rempart-du-Néant
5997	Ingénieur de Rempart-du-Néant
5999	Soldat de Rempart-du-Néant
6004	Sectateur lige d'ombre
6005	Nervi lige d'ombre
6006	Adepte lige d'ombre
6020	Makrura à carapace gluante
6073	Infernal incendiaire
6087	Sentinelle d'Astranaar
6115	Gangregarde
6116	Apparition bien-née
6117	Jeune liche bien-née
6122	Gakin le Tisse-noir
6123	Espion Sombrefer
6125	Satyre Haldarr
6126	Entourloupeur Haldarr
6127	Lige de la corruption Haldarr
6134	Seigneur Arkkoroc
6135	Claqueur Arkkoran
6137	Pinceur Arkkoran
6138	Oracle Arkkoran
6176	Bath'rah la Vigie des vents
6185	Guerrier Grumegueule
6188	Chaman Grumegueule
6189	Ursa Grumegueule
6190	Guerrier Fouette-bile
6193	Hurleuse Fouette-bile
6198	Géomètre elfe de sang
6199	Vengeur elfe de sang
6200	Satyre Legashi
6201	Voleur Legashi
6202	Prêtre noir Legashi
6221	Lépreux perturbé
6228	Ambassadeur Sombrefer
6229	Faucheur de foule 9-60
6235	Electrocuteur 6000
6238	Grand Will
6244	Takar le Prophète
6268	Chasseur corrompu invoqué
6272	Janene l'aubergiste
6291	Ecorchepierre Balthus
6375	Hippogryphe Tête-tonnerre
6382	Jubahl Cherche-corps
6389	Garde noir Podrig
6390	Ulag le Fendeur
6487	Arcaniste Doan
6488	Champion mort
6489	Echine-de-fer
6490	Azshir le Sans-sommeil
6498	Diablosaure
6506	Ravasaure coureur
6507	Ravasaure chasseur
6508	Ravasaure peau-de-venin
6509	Flagellant Pétale-de-sang
6510	Ecorcheur Pétale-de-sang
6511	Batteur Pétale-de-sang
6512	Trappeur Pétale-de-sang
6513	Marteleur d'Un'Goro
6514	Gorille d'Un'Goro
6516	Foudroyeur d'Un'Goro
6518	Rôdeur du goudron
6521	Brasier vivant
6549	Démon de l'Orbe
6550	Eruption de mana
6553	Ravageur Gorishi
6555	Tunnelière Gorishi
6579	Shoni la Silencieuse
6626	Johnson "le Brave"
6669	Le Destructomembreur 4100
6670	Bûcheron de la marche de l'Ouest
6727	Brianna l'aubergiste
6734	Hearthstove l'aubergiste
6735	Saelienne l'aubergiste
6736	Keldamyr l'aubergiste
6737	Shaussiy l'aubergiste
6738	Kimlya l'aubergiste
6739	Aubergiste Bates
6740	Aubergiste Allison
6741	Norman l'aubergiste
6746	Pala l'aubergiste
6747	Kauth l'aubergiste
6768	Seigneur Jorach Ravenholdt
6788	Mère de la tanière
6790	Trelayne l'aubergiste
6791	Wiley l'aubergiste
6807	Skindle l'aubergiste
6928	Grosk l'aubergiste
6929	Gryshka l'aubergiste
6930	Karakul l'aubergiste
6946	Renzik "le kriss"
7023	Sentinelle d'obsidienne
7027	Pourfendeur Blackrock
7028	Démoniste Blackrock
7029	Maître de guerre Blackrock
7033	Ogre Brûlentrailles
7034	Ogre-mage Brûlentrailles
7035	Brute Brûlentrailles
7039	Ravageur de guerre
7040	Draconide noir
7041	Wyrmide noir
7044	Drake noir
7047	Rejeton noir
7079	Retombée visqueuse
7086	Limon maudit
7092	Limon corrompu
7093	Vil limon
7100	Ecorcheur Crochebois
7105	Satyre Jadefeu
7106	Voleur Jadefeu
7107	Entourloupeur Jadefeu
7108	Traître Jadefeu
7109	Lige de la corruption Jadefeu
7110	Traqueur des ombres Jadefeu
7111	Implorateur de l'enfer Jadefeu
7112	Sectateur de Jaedenar
7113	Gardien de Jaedenar
7115	Adepte de Jaedenar
7118	Tisseur d'ombre de Jaedenar
7125	Molosse de Jaedenar
7132	Horreur toxique
7139	Arbrefer marteleur
7153	Guerrier Mort-bois
7154	Jardinier Mort-bois
7155	Guide Mort-bois
7156	Protecteur Mort-bois
7157	Vengeur Mort-bois
7158	Chaman Mort-bois
7161	Wrenix le Misérable
7206	Ancien Gardien des pierres
7233	Sous-chef Fizzule
7235	Mystique Pin-tordu
7267	Chef Ukorz Scalpessable
7271	Sorcier-docteur Zum'rah
7272	Theka le Martyr
7307	Sentinelle de la KapitalRisk
7308	Patrouilleur de la KapitalRisk
7310	Pantin muté de la KapitalRisk
7313	Prêtresse A'moora
7316	Soeur Aquinne
7317	Oben Grifferage
7318	Grifferage
7354	Groinfendu
7357	Mordresh Oeil-de-feu
7358	Amnennar le Porte-froid
7363	Kum'isha le collecteur
7370	Ame errante
7371	Marteleur de Deuillevent
7407	Ingénieur en chef Bilgewhizzle
7408	Opérateur du robinet Luglunket
7431	Sabre-de-givre
7433	Chasseresse sabre-de-givre
7438	Ursa Tombe-hiver
7439	Chaman Tombe-hiver
7440	Protecteur Tombe-hiver
7441	Totémique Tombe-hiver
7442	Guide Tombe-hiver
7445	Ancien Croc acéré
7446	Croc acéré enragé
7449	Ravageur Noroît
7450	Chouettard éreinté
7451	Chouettard enragé
7453	Chouettard lunaire
7454	Chouettard berserk
7460	Patriarche Chardon de glace
7505	Mage de sang Drazial
7506	Mage de sang Lynnore
7523	Bien-né souffrant
7524	Bien-née angoissée
7572	Héros déchu de la Horde
7623	Commandant d'ordonnance Ruag
7668	Serviteur de Razelikh
7669	Serviteur de Grol
7670	Serviteur d'Allistarj
7671	Serviteur de Sevine
7714	Aubergiste Byula
7724	Grand Géomètre Fizzledowser
7725	Ecumeur du Totem sinistre
7726	Naturaliste du Totem sinistre
7727	Chaman du Totem sinistre
7729	Esprit de Kirith
7730	Grunt des Serres-Rocheuses
7731	Aubergiste Jayka
7733	Aubergiste Fizzgrimble
7736	Aubergiste Shyria
7737	Aubergiste Greul
7744	Aubergiste Thulfram
7750	Caporal Thund Splithoof
7765	Croque-roc
7784	Robot guidé OOX-17/TN
7795	Hydromancienne Velratha
7800	Mekgénieur Thermaplugg
7802	Galvan l'Ancien
7806	Robot guidé OOX-09/HL
7807	Robot guidé OOX-22/FE
7826	Ambassadeur Ardalan
7855	Pirate des Mers du sud
7856	Flibustier des Mers du sud
7857	Portefaix des Mers du sud
7858	Bretteur des Mers du sud
7865	Sentinelle Wildhammer
7882	Chef de la sécurité Bilgewhizzle
7885	Maître de guerre Fouette-bile
7886	Ensorceleuse Fouette-bile
7918	Gardien des pierres de Norgannon
7937	Grand Bricoleur Mekkatorque
7939	Sentinelle de Feathermoon
7975	Protecteur de Mulgore
7995	Vile prêtresse Maléficia
8016	Garde des Tarides
8115	Sorcier-docteur Uzer'i
8147	Brave du Camp Mojache
8151	Garde de la Combe de Nijel
8155	Grunt de Kargath
8256	Conservateur en chef Thorius
8379	Archimage Xylem
8390	Chimiste Cuely
8392	Pilote Xiggs Fuselighter
8396	Sentinelle Dalia Sunblade
8417	Archéologue mourant
8479	Velarok Lamevent
8509	Ecuyer Maltrake
8518	Rynthariel le Maître des clés
8520	Ravageur de la peste
8526	Magicien noir
8527	Garde du Fléau
8541	Hurleuse haineuse
8542	Chante-mort
8546	Adepte noir
8548	Vil tuteur
8550	Ombremage
8555	Démon des cryptes
8557	Horreur des cryptes
8558	Pourfendeur des cryptes
8560	Eclaireur Mossflayer
8561	Chasseur des ténèbres Mossflayer
8563	Bûcheron
8564	Forestier
8565	Eclaireur
8567	Glouton
8588	Umbranse l'Implorateur d'esprits
8596	Chien pestiféré chétif
8597	Chien pestiféré
8598	Chien pestiféré frénétique
8600	Chauve-souris pestiférée
8601	Chauve-souris pestiférée nuisible
8602	Chauve-souris pestiférée monstrueuse
8606	Pourriture vivante
8612	Esprit d'Hurleur
8837	Eclabousseur des marais
8879	Historienne royale Archesonus
8923	Panzor l'Invincible
8929	Princesse Moira Bronzebeard
8931	Aubergiste Heather
8957	Grizzly de la griffe colérique
8961	Ravageur Gangrepatte
8983	Seigneur golem Argelmach
9017	Seigneur Incendius
9018	Grand Interrogateur Gerstahn
9019	Empereur Dagran Thaurissan
9024	Pyromancien Loregrain
9025	Seigneur Roccor
9033	Général Forgehargne
9041	Gardien Stilgiss
9077	Chef de guerre Goretooth
9079	Hiérophante Theodora Mulvadania
9156	Ambassadeur Cinglefouet
9165	Petit pterreurdactyle
9166	Pterreurdactyle
9167	Pterreurdactyle frénétique
9196	Généralissime Omokk
9217	Seigneur magus Pierre-du-pic
9218	Seigneur de guerre Pierre-du-pic
9219	Boucher Pierre-du-pic
9236	Chasseresse des ombres Vosh'gajin
9237	Maître de guerre Voone
9318	Incendosaure
9319	Maître-chien Grebmar
9356	Aubergiste Shul'kar
9465	Golhine l'Encapuchonné
9501	Aubergiste Adegwa
9502	Phalange
9516	Seigneur Banehollow
9525	Brave de Librevent
9560	Maréchal Maxwell
9563	John le Loqueteux
9568	Seigneur Wyrmthalak
9623	A-mi 01
9736	Intendant Zigris
9778	Flammide incendiaire
9779	Flammide enragé
9816	Pyrogarde Prophète ardent
9878	Bête d'entropie
9879	Horreur d'entropie
10036	Massacreur de Mur-de-Fougères
10080	Sandarr Ravadune
10081	Ame en peine poudreuse
10136	Chimiste Fuely
10158	Sélénien
10160	Sélénien enragé
10181	Dame Sylvanas Windrunner
10307	Sorcier-docteur Mau'ari
10321	Brandeguerre
10323	Fondeboue
10363	Général Drakkisath
10376	Croc cristallin
10393	Krân
10430	La Bête
10433	Marduk Noirétang
10435	Magistrat Barthilas
10436	Baronne Anastari
10438	Maleki le Blafard
10460	Prospecteur Ironboot
10502	Dame Illucia Barov
10504	Seigneur Alexei Barov
10505	Instructeur Malicia
10507	Le Voracien
10508	Ras Murmegivre
10516	Le Condamné
10537	Garde-falaise Longhorn
10556	Péon fainéant
10596	Matriarche Couveuse
10605	Médecin écarlate
10616	Superviseur Raelen
10665	Apprenti apothicaire Holland
10668	Cadavre battu
10696	Défenseur du Refuge de l'Ornière
10717	Parasite temporel
10720	Assassin galak
10738	Grand chef Tombe-hiver
10757	Elémentaire bouillonnant
10759	Marteleur du Totem sinistre
10760	Géomancien du Totem sinistre
10761	Ravageur du Totem sinistre
10781	Surveillant royal Bauhaus
10782	Facteur royal Bathrilor
10801	Goule jacassante
10809	Echine-de-pierre
10811	Archiviste Galford
10837	Grand exécuteur Derrington
10838	Commandant Ashlam Valorfist
10839	Officier de l'Aube d'argent Garush
10840	Officier de l'Aube d'argent Pureheart
10877	Messager Hammerfall
10878	Héraut Moonstalker
10879	Messager Balthazad
10880	Gorlach le Hurleguerre
10881	Messager de Thunder Bluff Windstrider
10901	Gardien du savoir Polkelt
10902	Andorhal Tour un
10903	Andorhal Tour deux
10904	Andorhal Tour trois
10905	Andorhal Tour quatre
10997	Maître canonnier Willey
11016	Arko'narin capturée
11020	Cadavre de Trey Lightforge
11032	Malor le Zélé
11034	Seigneur Maxwell Tyrosus
11036	Leonid Barthalomew le Révéré
11038	Conservateur Alen
11039	Duc Nicholas Zverenhoff
11044	Docteur Martin Felben
11053	Grande prêtresse MacDonnell
11055	Prêtresse des ombres Vandis
11056	Alchimiste Arbington
11057	Apothicaire Dithers
11064	Esprit de Darrowshire
11103	Aubergiste Lyshaerya
11106	Aubergiste Sikewa
11116	Aubergiste Abeqwa
11118	Aubergiste Vizzie
11180	Brave du Poste de la Vénéneuse
11261	Docteur Theolen Krastinov
11286	Magistrat Marduke
11290	Zombie Mossflayer
11291	Non-vivant Mossflayer
11378	Contremaître Thazz'ril
11401	Prêtresse Alathea
11406	Grandprêtre Rohan
11487	Magistère Kalendris
11489	Tendris Crochebois
11492	Alzzin le Modeleur
11501	Roi Gordok
11516	Garde Grumegueule
11517	Lorgnesilex
11518	Jergosh l'Invocateur
11520	Taragaman l'Affameur
11554	Grifleur
11555	Gorn le Borgne
11559	Nécromancien renégat
11561	Ravageur mort-vivant
11562	Rampant Claquesec
11613	Veneur Radley
11622	Cliquettripes
11681	Défricheur de la Horde
11682	Grunt de la Horde
11683	Chaman de la Horde
11697	Flagellante de Mannoroc
11711	Sentinelle Aynasha
11740	Frappeur térébrant
11741	Ecraseur térébrant
11744	Tempétueux de poussière
11746	Grondeur du désert
11806	Sentinelle Onaeya
11872	Myranda la Mégère
11878	Nathanos le Flétrisseur
11881	Géoseigneur du crépuscule
11882	Invocateur des pierres du crépuscule
11896	Creusechair
11898	Grand maître Valdelmar
11910	Forban du Totem sinistre
11911	Mercenaire du Totem sinistre
11912	Brute du Totem sinistre
11913	Sorcier du Totem sinistre
11915	Gardien des rochers de Gogger
11917	Géomancien de Gogger
11918	Cassepierre de Gogger
11936	Artiste Renfray
11937	Gardien du Portail démoniaque
11957	Esprit du Grand félin
12046	Gor'marok le Ravageur
12126	Seigneur Tirion Fordring
12144	Esprit de Lunegriffe
12160	Sentinelle de Sombrevallon
12178	Druide torturé
12179	Sentinelle torturée
12196	Aubergiste Kaylisk
12201	Princesse Theradras
12203	Glissement de terrain
12225	Celebras le Maudit
12236	Seigneur Vylelangue
12237	Meshlok le Moissonneur
12247	Bâtiment du Fléau
12258	Tranchefouet
12296	Gazelle malade
12298	Daim malade
12336	Frère Crowley
12338	Gardien de Proie-de-l'Ombre
12352	Soldat écarlate
12377	Spectre gémissant
12378	Ame damnée
12380	Résident non vivant
12384	Augustus le Touché
12423	Garde Roberts
12427	Montagnard Dolf
12428	Garde noir Kel
12429	Sentinelle Shaya
12856	Estafette d'Ashenvale
12863	Messager Warsong
12896	Sentinelle d'Aile-argent
12897	Guerrier d'Aile-argent
12903	Garde de Bois-brisé
12920	Docteur Gregory Victor
12940	Vorsha la Flagellante
13076	Montagnard de Dun Morogh
13155	Agent Traqueur noir
13280	Hydrogénos
13596	Grippe-charogne
13601	Artisan Gizlock
14304	Kor'kron d'élite
14321	Garde Fengus
14322	Kreeg le Marteleur
14323	Garde Slip'kik
14324	Cho'Rush l'Observateur
14325	Capitaine Kromcrush
14326	Garde Mol'dar
14450	Directrice de l'orphelinat Nightingale
14463	Daio le Décrépit
14469	Niby le Tout-puissant
14470	Démonet
14564	Esprit de Val-Terreur
14624	Maître forgeron Burninate
14626	Sous-chef Scrange
14634	Capitaine de guet Lolo Longstriker
14640	Géant des falaises zappé
14730	Gardien Revantusk
14736	L'Aînée Torntusk
14737	Forgeron Slagtree
14739	Yayo'jin la Mystique
14740	Katoom le pêcheur
14741	Veneur Markhor
14757	L'Ancien Torntusk
14990	Emissaire des Profanateurs
15105	Emissaire Warsong
15106	Emissaire Frostwolf
15165	Modiste arrogante
15181	Commandant Mar'alith
15183	Géologue Larksbane
15187	Emissaire cénarienne Jademoon
15188	Emissaire cénarien Blackhoof
15191	Imploratrice céleste Proudhorn
15194	Ortell l'ermite
15201	Flamme ravageuse du crépuscule
15215	Dame Natalia Mar'alith
15350	Porteguerre de la Horde
15351	Général de brigade de l'Alliance
15466	Serviteur de Présage
15692	Kindnappeur Sombrefer
15991	Dame Dena Kennedy
16422	Soldat squelettique
16423	Apparition spectrale
16437	Esprit spectral
16438	Troupier squelettique
16458	Aubergiste Faralia
16479	Clone de métamorphose
17804	Ecuyer Rowe
20735	Archimage Lan'dalock
29049	Arille Mirazur
31439	Archimage Timear
34365	Directrice de l'orphelinat Aria
40833	Tiala Blanchetête
49808	Grenhild Sombreserre
185335	Incube invoqué
185336	Incube de Jezelle
205729	Boarton Ombre-Totem
212753	Ame torturée
214529	Brave Torchepierre
215655	Illari Plumenuit
217957	Croisé écarlate tué
218160	Aeonas le Justifié
218229	Capitaine Aransas
221269	Maseara Lune-d'Automne
221587	Aeonas le Justifié
222478	Sentinelle Keldara Lamesoleil
222856	Totem étrange
222857	Totem étrange
229018	Carcasse naine en putréfaction
235906	Ancienne Claqueronces
235909	Fourze
236573	Portier Hurlerage
236867	Voleur d'âmes legashi
236874	Agitateur legashi
236876	Canaille legashi
239822	Commandante Chantevrai
239831	Saria Lunepâle
240482	Berdun Brasse-Falaise
243855	Toron Sabot-de-roche
244425	Matriarche peau-d'écorce
244517	Sefira Semperéclat
244808	Aramis Mainmartel
246143	Paladine effrayée
246152	Shari Morpuits
246344	Alodan l'Optimiste
246389	Hilda la Briseuse
247126	Atrexis le Chevalier de la tombe
247226	Kelsey Fond
247264	Emissaire Jacques
247449	Tome d'invocation sin'dorei
247473	Izvi Buldor
248248	Blixie Fitznicte
248367	Hyacinthe
248395	Massif corrompu
248415	Tordrin Durelame
248709	Fracécorce
248755	Lumina Chantelevent
249052	Barbe-Flétrie
249228	Vorace écorcheur
249229	Gangregarde sentinelle
249234	Johun « Uppercut » Dillas
249235	Kaylaena Murmeprintemps
249237	Factionnaire éternel
249247	Soldat oublié
249363	Yala Veillevent
249549	Fenwick Changeressort
249551	Sectateur noirépine
249713	Enfant étrange
249853	Gardien du savoir Nok
249968	Hnaz Bourdeflame
250282	Oracle aileron noir
250283	Attaquant aileron noir
250539	Recrue paladin
250541	Recrue paladin
250873	Jeune vuldrène
250874	Alpha vuldrène
250926	Ursera famélique
250927	Ursera trombenoire
250929	Assemblage du cyclone défectueux
250937	Charognard ursera
251096	Esprit aigri
251143	Vents tourbillonnants
251145	Brute al'aketh
251160	Converti al'aketh
251166	Manifestation de terre mineure
251169	Mouche-cirrus agaçante
251261	Matriarche hippogriffe
251284	Protecteur hippogriffe
251291	Jeune hippogriffe
251320	Paysan
251361	Rorian le Cherchejour
251362	Ailee Cœur-Lointain
251363	Dalia la Collectionneuse
251366	Aetheen des Trombes
251368	Elatrell Frêleplume
251371	Falorne Tombevent
251373	Xyton Vent-argent
251374	Sculpte-vent Boro
251376	Tai'ree Doublevue
251379	Dorii Murméclat
251389	Akeri Lamebrune
251402	Soldat mouche-cirrus
251404	Reine mouche-cirrus
251448	Néophyte al'aketh
251451	Embusquée al'aketh
251487	Ventaari Vœu-Radieux
251493	Capitaine McManus
251507	Joséphine Carson
251523	Connétable Aonda
251662	Foudre vivante
251676	Creux du vent
251684	Ermite étrange
251707	Trotteur des trombes hargneux
251727	Sauteciel
251902	Illaya Ambrevent
251903	Rathiril Lance-Solaire
251904	Sania Flot-d'Argent
251905	Zerril Douce-Brise
251906	Teeri Bonvent
251913	Aedi Triple-Forgé
251918	Bandit des hautes-terres
251964	Maître-lame Ren
251968	Ayessa Chantelaube
251991	Taleen Fil-Luisant
251992	Fenn Beautemps
251993	Indari Tissesoleil
252063	Garde-tanière mort-bois
252068	Mande-foudre al'aketh
252085	Archimage Célindra
252095	Hanaa Ventenuit
252096	Soigne-gangrène mort-bois
252116	Totémique mort-bois
252155	Garde-paix Vaaniel
252172	Danarii Soufflevoile
252359	Lotheluum Brise-Stellaire
252373	Anathamaas Vent-d'éther
252377	Seena Briseciel
252378	Yorana Roseauvent
252382	Sessaria Marcheciel
252383	Valennia Poing-Tempête
252389	Quel'ana Vent-Vif
252448	Alvarion Champ-des-Vents
252457	Mazzotripe
252475	Elaadrin Trombecalme
252476	Talaanis Chantelombre
252664	Chasse-tempêtes al'aketh
252665	Fantassin al'aketh
252666	Commandante Belguilos
252762	Gardien al'aketh
252763	Mande-esprit al'aketh
252764	Prêtre céleste al'aketh
252765	Maître-lame al'aketh
252767	Garde d'honneur al'aketh
252800	Aamelia Champ-des-Vents
252802	Bandit affamé
252863	Ferauu la Matraque
252875	Bandit malfrat
253002	Fillion Flammebrise
253004	Iaadaria Vent-Amer
253092	Alba Lunepâle
253204	Dondallion Murmevent
253279	Alba Lunepâle
253282	Jeune criailleuse
253283	Matriarche criailleuse
253284	Fillion Flammebrise
253285	Fillion Flammebrise
253372	Sectateur mort
253395	Ozwin Pignondefer
253431	Captif gelkis
253446	Ossements exténués
253471	Mordent Ombrégale
253511	Pilleur al'aketh
253524	Nomade dos-hirsute
253525	Tisseur d'épines dos-hirsute
253526	Brise-têtes dos-hirsute
253527	Kog'thug le Brave
253576	Hyusaa Vivebrise
253590	Valennia Poing-Tempête
253782	Assaillant al'aketh
253844	Valennia Poing-Tempête
254078	Tom « mi-poisson » Wilson
254082	Aarnor Coup-de-Vent
254084	Elayaa Calmevent
254089	Coriella Calmebrise
254131	Seigneur du ciel Omnuron
254151	Vayn Mirelune
254283	Eclaireur renégat
254284	Maraudeur renégat
254294	Mage de l'Ordre suprême
254296	Chaman sculpte-vent
254344	Endaria Oeil-de-Brume
254345	Syriel Noctepluie
254411	Quel'dora Vent-Vif
254501	Branche d'arbre
254578	Mithéra
254588	Clampant chantevent
254596	Soigneur al'aketh
254626	Assassin al'aketh
254644	Kit de survie personnel
254656	Magistère Kirandis
254674	Astrebois
254915	Thisalee Corbeau
255009	Vétéran de la Troisième guerre
255038	Vétéran de la Troisième guerre
255151	Rhylin Pierrépine
255191	Vétéran de la Troisième guerre
255305	Vétéran de la Troisième guerre
255486	Historien Biraxas
255534	Bennic « Mauvais vent »
255597	Père Tuttle
255678	Quolga la Sage
255771	Murmepoil
255829	Poing-Serré
255830	Tempête malveillante
255894	Aubergiste Zizplink
255897	Friz Faiblétincelle
255898	Oracle murloc
255940	Donaal Bassebrise
256083	Riaani Ventenuit
256108	Hurleuse trombenoire
256247	Belathaan Voeu-Radieux
256250	Tempête vivante
256359	Sorcier de Dalaran
256383	Journalier de Ruissepré
256390	Marcy Fournier
256507	Belann Vif-Bois
256618	Chaman sculpte-vent
256619	Mage de l'Ordre suprême
256626	Fennar Crin-de-mousse
256627	Ancienne Patte-de-brume
256629	Dala Clairegueule
256646	Osi Patte-de-brume
256650	Ancien Parlepin
256657	Kreza Sombreronce
256660	Thobon Griffesève
256675	Aubergiste Toka
256801	Guerrier murloc
256809	Cerf d'Hyjal prédateur
256831	Apprentie Claire
256935	Malduko Fracasse-nuage
256966	Prêtre céleste Aanders
256996	Guerrier al'aketh
257006	Nyalah Feu-Ardent
257018	Naleeia Racommode
257019	Nyassa Prestepotion
257020	Nasalanna Chantelevent
257021	Halasse Fougebrise
257022	Messana Vent-de-Crête
257024	Mendalass Racommode
257065	Missionnaire Jasaan
257446	Teo Martel-tempête
257521	Apprenti de l'Ordre suprême
257532	Voyant novice des Sculpte-vents
257551	Valreaa Venduval
257554	Halaan Oeil-de-Faucon
257591	Ashe Ambrehall
257595	Maître de caserne Harlan
257597	Bruegs Flammené
257648	Tanis Aulnebois
257655	Nécrogarde Billmuth
257663	Nécrogarde Falgan
257753	Corbeau curieux
257808	Braldir Houppecendre
257861	Amiral Lamora
257901	Boucanier des mers de l'Est
257910	Mousquetaire des mers de l'Est
257915	Ecumeur des mers de l'Est
257916	Bombardier des mers de l'Est
257926	Jeune éclaireur de Fort-Lointain
257944	Elegael Piquepatte
258023	Sergent Faillan
258031	Neza Flaire-Sang
258098	Eldrun Brise-tempête
258130	Jorel Chantelevent
258134	Naaléos Murmefeuille
258317	Benjy Charron
258573	Oracle aileron-fangeux
258574	Guerrier aileron-fangeux
258697	Fermier Elbrim
258785	Grande prêtresse Mims
258935	Kurty
259012	Ealaane Foulenimbus
259023	Veyric Hametonne
259046	Crocilisque d'eau douce
259058	Chaman sculpte-vent
259060	Mage de l'Ordre suprême
259084	Denaaris Trombétoile
259118	Muln Rageterre
259119	Alaana Marchetempête
259254	Cheval perdu
259287	Mélanie Sable
259352	Guetteur Cornélius
259377	Nécrogarde blessé
259433	Zélote terni
259434	Manoeuvre terni
259611	Nécrogarde Baldren
259620	Lumina Chantelevent
259863	Cassandra Charron
259875	Chef Cri-Puissant
259897	Vieil Oeil-de-feu
259961	Maître des quais Sifflebruit
259962	Fimbo Lubrimitz
260070	Bertrand Front-de-fer
260080	Amber Murmelame
260101	Recrue paladin
260146	Sully McLeary
260231	Argo Sifflécume
260271	Sully McLeary
260383	Sergente Ulka
260390	Capitaine Courbepièce
260405	Maître des quais Pétivape
260422	Acolyte des cendres
260428	Titubeur d'Ombreval
260430	Mystique d'Ombreval
260431	Titubeur d'Ombreval
260432	Mystique d'Ombreval
260440	Brashann Mornesombre
260540	Jasper Engrechange
260661	Suma Crin-de-mousse
260825	Phoebe Hauteplume
261367	Terry Grangodet
261529	Sabre-de-givre rayé
261578	Sabre-de-nuit rayé
261579	Sabre-de-givre tacheté
261711	Brute surpuissante
262031	Soeur Rolande
262037	Chauve-souris de la pénombre nichée
262169	Ritualiste du Crépuscule
262560	Hana Sabot-Léger
263089	Tessa Aube-Radieuse
263113	Myriaal Sillebrume
263120	Gray Aube-Radieuse
263394	Bethra'zel l'Affaibli
263399	Sam Salsepareille
263406	Elaena Murmelune
263445	Mayena Chercheterre
263613	Frère Lowley
263615	Krek le Nuisible
263664	Raan Aile-sauvage
263757	Gangrechique
264072	Yorn Totem-sinistre
264078	Sutara Marche-plaines
264079	Jeune araignée de la cime du Chagrin
264082	Mère des couvées Valraxx
264083	Soldate de la cime du Chagrin
264287	Dresseur de trotteurs des trombes
264306	Gelée gangrecendre éveillée
264508	Messagère noirépine
264570	Adepte noirépine
264795	Marn Eucorne
264936	Terre-voyant Farsen
265375	Vétéran de la Troisième guerre
265472	Sabre-de-l'aube rayé
265675	Mage de l'Ordre suprême
265756	Genn Beautemps
265810	Kaga Sabot-sauvage
265811	Lyreena Lamebrune
265813	Eric Brillemartel
265862	Enho Rune-sabot
265866	Trigg Main-de-fer
266216	Seigneur Tomas
266508	Sergent Danneth
266524	Lieutenant Conner
266593	Sergent Danneth
266849	Rôdeuse noirecrête
266850	Rampante noirecrête
267006	Néophyte sombre
267008	Leonid Barthalomew le Révéré
267109	Galvinquam Feuilsyre
267182	Ve'han Poigneserre
267214	Va'xug Cendrerage
267216	Kodo de monte blanc
267226	Kodo de monte gris
267227	Kodo marron
267291	Raptor émeraude de monte
267297	Raptor turquoise de monte
267298	Raptor violet de monte
267299	Loup brun
267300	Loup redoutable de monte
267301	Loup forestier de monte
267302	Loup noir
267304	Trotteur des trombes empyréen
267305	Trotteur des trombes tempêtueux
267306	Trotteur des trombes ombreux
267354	Cheval squelette noir
267357	Cheval squelette rouge
267358	Cheval squelette bleu
267364	Cheval squelette bai
267439	Garde funeste Xarkul
267473	Bélier brun
267474	Bélier blanc
267475	Bélier gris
267525	Sifflote Pulvériz
267674	Cheval bai
267677	Jument alezane
267683	Mécanotrotteur rouge
267684	Mécanotrotteur vert
267687	Mécanotrotteur bleu
267688	Mécanotrotteur brut
268168	Lisbael Hauteplume
268313	Etalon noir
268314	Cheval bai
268316	Jument alezane
268425	Ranath Foulenuit
268511	Responsable des manifestes Philmor
268557	Olana Sabot-Brillant
268592	Olariaan Vivebrûle
268622	Soldat envahissant
268623	Pilleur indigné
268679	Brasero de la flamme éternelle
268762	Brasero d'offrande
268765	Totem de jet de lave
268925	Messagère elfe de la nuit
268992	Zimmix Krachétincelle
269068	Eylah Cornesol
269075	Léopard des neiges rôdeur
269127	Image de l'archimage Modera
269153	Montagnarde Ylva
269175	Herbe carnivore
269185	Fendeur de têtes
269730	Destrier ressuscité
270054	Tove Rougeroche
270191	Eolide morte
270201	Bagarreur al'aketh
270263	Long-voyante Maret Gardefeu
270438	Nécrotraqueur Masoj
270459	Alfina Noctemire
270637	Howin Genteplume
270667	Prêtre initié de Fort-Lointain
270723	Drazzit Suintevalve
270727	Gizzix Glougloutache
270844	Sylessa Murmesoir
271167	Garde Jameson
271346	Infitrateur gueule-de-dragon
271348	Lieur d'âme gueule-de-dragon
271351	Récupérateur gueule-de-dragon
271373	Draconide maîtrisé
271481	Elémentaire de feu captif
271546	Montagnarde Gretchen
271613	Abomination inachevée
271961	Réprouvé entoilé
271968	Aventurier réprouvé
272054	Avatar de Saeyleenan
272096	Tissebois souillée
272203	Périth Sabot-tempête
272633	Nuara Tremble-Sabot
273017	Fendaal Ventepierre
273127	Finaida Terreporte
273967	Messager de l'Ordre suprême
274734	Yiyo Marchenuit
274834	Toujours-Plus
274844	Culli Printavent
274845	Pallwick Suturos
274868	Gabbel Brisetempête
274873	Forgeguerre Vaelgrim
274912	Marniel Braiséclat
274916	Nécrogarde vigilant
274930	Lyvia Chante-l'Orage
275103	Nécrogarde vétéran
275276	Nizook Giclette
275437	Massacreur sombre
275657	Heglan Ombredoeil
275683	Sentinelle Eralya Feuillombre
275744	Sentinelle Lynessa Floraisombre
275767	Herak le Pilleur
275789	Malah Longuebrise
275954	Bareth Pierre-d'Aube
276003	Elémentaire de glace mineur
276110	Chevalier du deuil
276170	Belanaa Trombevoile
276171	Oura Filetempête
276215	Massacreur du Kirin Tor
276401	Protecteur de pylône naissant
276415	Gardien sculpte-vent
276416	Elémentaliste sculpte-vent
276730	Sabre-tempête rapide
276731	Sabre-de-brume rapide
276732	Sabre-de-givre rapide
276737	Bélier gris rapide
276779	Bélier brun rapide
276783	Bélier blanc rapide
276804	Dilio
276805	Loup gris rapide
276832	Loup des bois rapide
276833	Loup brun rapide
276876	Grand kodo brun
276877	Grand kodo gris
276879	Grand kodo blanc
277062	Ancélina
277154	Kyle le frénétique
277182	Ahab Sabot-de-Blé
277402	Xéphos Lehparsi
277723	Jaekal Ventireur
278116	Adem Chantecime
278305	Vélician
]]
ns.NAMES.o_loc = [[
31	Statue du vieux lion
33	Coffre verrouillé
34	Vieille cruche
35	Cantine du capitaine
36	Tonneau cassé
47	On recherche : lieutenant Fangore
55	Un corps à moitié dévoré
56	Cadavre de Rolf
59	Monticule de poussière
60	Recherché : Gath'Ilzogg
61	Un tombeau dégradé par les intempéries
68	Avis de recherche
76	Une jarre vide
256	ON RECHERCHE
257	Tonneau suspect
259	Tonneau à moitié enseveli
261	Caisse endommagée
269	Tonneau de Thunder Ale gardé
270	Tonneau de Thunder Ale non gardé
287	Archives d'Herod la Paperasse
288	Coffre-fort d'Herod la Paperasse
711	Recherché !
1561	Caisse scellée
1585	Charge explosive
1593	Bateau chargé de cadavres
1599	Tombe peu profonde
1609	Catapulte des Dragonmaw
1627	Caisse de Dalaran
1721	Boulet et chaîne verrouillés
1722	Boulet et chaîne verrouillés
1728	Carpette poussiéreuse
1738	Documents du Syndicat
1739	Documents du Syndicat
1740	Documents du Syndicat
1761	Proclamation d'Hillsbrad
1763	ON RECHERCHE
1767	Tombeau d'Helcular
1768	Flamme d'Azel
1769	Flamme de Veraz
1770	Flamme d'Uzel
2008	Dangereux !
2059	Un cadavre de nain
2076	Chaudron bouillonnant
2083	Correspondance de la Voile sanglante
2553	Un parchemin trempé
2555	Parchemin moisi
2556	Trésor de Cortello
2652	Cadavre d'Ebenezer Rustlocke
2688	Clé cruciale
2701	Fragments iridescents
2702	Pierre de Lien Intérieure
2703	Tombeau de Trollbane
2704	Cache d'explosifs
2713	Tableau des recherches
2734	Coffre détrempé
2868	Carte chiffonnée
2875	Squelette de nain décrépi
2908	Caisse de ravitaillements scellée
3189	Plan d'attaque : Vallée des épreuves
3190	Plan d'attaque : Village de Sen'jin
3192	Plan d'attaque : Orgrimmar
3525	L'Autel de feu
3643	Vieille Cantine
3644	Machine volante de Bael Modan
3737	Fissure bouillonnante
3972	ON RECHERCHE
4072	Valve de commande principale
4141	Console de contrôle
6751	Plante aux fruits étranges
6752	Plantes aux feuilles étranges
6906	Nid de raptor rouge
6907	Nid de raptor bleu
6908	Nid de raptor jaune
7923	Pot de Denalan
10076	Coupe de divination
12666	Tome du crépuscule
15885	Sanctuaire de Remulos
16393	Flamme antique
17182	Bigobox 827
17183	Bigobox 411
17184	Bigobox 323
17185	Bigobox 525
17188	Le Lai d'Ameth'Aran
17189	La Chute de Ameth'Aran
19024	Autel caché
19027	Tome de Mel'Thandris
19030	Monticule de poussière
19594	Plate-forme d'atterrissage de la KapitalRisk.
19599	Provision du corbeau
19901	Cercle d'emprisonnement
20352	Cercle d'emprisonnement
20359	Oeuf d'Onyxia
20805	Plans de Rizzle
20985	Poussière libre
20992	Bouclier noir
21015	Traces de sabot
21016	Traces de sabot
21042	Insigne de la garde de Theramore
24776	Tombe de Yuriv
32569	Coffre de Galen
35251	Coffre de Karnitol
50961	Coffre de Malem
61934	Brasero de la Flamme Dormante
61935	Valve de réglage
61936	Valve de contrôle du carburant
102986	Monceau Ju-Ju
112888	Etagère poussiéreuse
112948	Coffre verrouillé de l'Intrépide
113791	Brasero d'Everfount
138492	Fragments de Myzrael
138498	Fontaine du temple de la Lune
141980	Coffret spectral
142122	Avis de recherche
142127	Secret de Rin'ji
142151	Tonneau scellé
142179	Belvédère de Solarsal
142195	Plan de bataille des Griffebois
142343	Socle d'Uldum
142702	Bouteille de venin
142703	Bouteille de venin
142704	Bouteille de venin
142705	Bouteille de venin
142958	Feralas : une histoire
144063	Monolithe d'Equinex
144066	Première cage Witherbark
144067	Deuxième cage Witherbark
144068	Troisième cage Witherbark
144070	Cage de Bec-tranchant
144071	Registres du Haut-val
144072	Notes du Haut-val
144073	Rapport du Haut-val
148498	Autel de Suntara
148503	Point chaud de la crête de la Fournaise
148504	Une tombe ostentatoire
149025	Brasero de sentinelle
149030	Brasero de sentinelle
149031	Brasero de sentinelle
149032	Brasero de sentinelle
149047	Torche de vindicte
149502	Trésor du Vol noir
150075	Affiche de recherche
151286	Tome d'invocation kaldorei
153556	Relique de Thaurissan
156561	Avis de recherche
160840	Monticule de terre
161504	Un petit paquet
161505	Une épave de radeau
164909	Epave de barque
164953	Grands sacs à dos en cuir
164954	Alvéole de Zukk'ash
164955	Pylône de cristal nord
164956	Pylône de cristal ouest
164957	Pylône de cristal est
173265	Toilettes en bois
174682	Attention aux pterreurdactyles
175226	Créature marine échouée
175227	Créature marine échouée
175230	Créature marine échouée
175233	Créature marine échouée
175320	On recherche : Fondeboue !
175524	Mystérieux Cristal rouge
175586	Chariot de Jaron
175587	Caisse endommagée
175704	Lettre roussie
175894	Colis de Janice
175944	Feu de vie sacré
176091	Chaudron des Mort-bois
176115	Avis de recherche - Arnak Grimtotem
176158	Brasero de la Douleur
176159	Brasero de la Malice
176160	Brasero de la Souffrance
176161	Brasero de la Haine
176190	Tortue de mer échouée
176191	Tortue de mer échouée
176192	Catalogue de Wayward
176196	Tortue de mer échouée
176197	Tortue de mer échouée
176198	Tortue de mer échouée
176317	Siège de l'Aube d'argent
176361	Chaudron du Fléau
176392	Chaudron du Fléau
176393	Chaudron du Fléau
177289	Chaudron du Fléau
177491	Tonneau de termites
177667	Parchemin déchiré
177675	Monticule de poussière
177786	Coffre de Rackmore
177787	Journal de Rackmore
177904	Avis de recherche : Besseleth
177929	Monticule de poussière de Gaea
178090	Tombe de Marla
179827	On recherche/Disparu/Trouvé & Perdu
179913	Aux armes !
180448	Avis de recherche : Poigne-de-mort
406918	Sac de messager
409289	Orbe étrange
409311	Lance de Mannoroth
409315	Orbe fracassé
410369	Piquet boîte morte
415106	Restes brûlés
415107	Restes brûlés
417072	Planche à clous
417353	Feu de camp éteint
418855	Cache de butin d’Illari
423703	Marteau de guerre brisé
424005	Litière de poche
424006	Besace roulée à la hâte
424007	Figurine sculptée
424010	Planche clouée
424012	Monticule de terre
441061	Gravure dégradée par les intempéries
456682	Méca à moitié enterré
456685	Trappe d’accès
457056	Sac rouge
459259	Bras de méca
462236	Coffre mystérieux
506307	Chaudron legashi
527828	Sac à dos de Saria
556628	Documents du Syndicat
556669	Danger !
556670	AVIS DE RECHERCHE
556683	Tombe peu profonde
563442	Empreintes kobold
566037	Restes carbonisés
577959	Pylône shen’dralar
581820	Couchage poussiéreux
581822	Sacoche tachée de sang
581918	AVIS DE RECHERCHE
610954	Prime disponible : Vulgara l’Insatiable
613848	Cache de combat
619896	Sanctuaire oublié
625582	Trésor de Fuzzle
628948	AVIS DE RECHERCHE
629761	Peau peinte
630696	Catapulte gueule-de-dragon
630887	Livre de comptes de la KapitalRisk
645153	Pierre à offrandes
645164	AVIS DE RECHERCHE
645166	AVIS DE RECHERCHE
649051	Avis de recherche : incinérateur Gar’im
650234	Rouage détaché
651262	Tombe sans nom
651409	Excroissance corrompue
652438	Gravure
652449	Tas d’os
654121	Fourreau brodé
654126	Ancre érodée
654846	Journal perdu
654925	Journal perdu
656157	Cantine du Syndicat
656786	Cadavre de Troll
656789	Caisse perdue
656815	Vieille penderie
658115	Caisse perdue
658116	Caisse perdue
658117	Caisse perdue
660739	Feu rituel
660964	Paquets égarés
661516	Fournitures soigneusement récupérées
661778	Statue de Malorne
665289	Boîte de pêche abandonnée
668183	Pisteuse de l’Aube d’argent
669176	Pendentif de lune resplendissante
671518	Grimoire en lambeaux
672330	Armement gueule-de-dragon
673378	Écorce d’arbre oracle
697118	Formation de pierre des vents
707249	Avis de recherche
710894	Étagère de livres
]]
