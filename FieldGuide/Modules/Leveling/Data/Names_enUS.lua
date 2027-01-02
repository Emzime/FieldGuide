-- Names of quests, creatures and objects (enUS), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
local ns = select(2, ...).Leveling.module
ns.NAMES = {}
ns.NAMES.q = [[
2	Sharptalon's Claw
5	Jitters' Growling Gut
6	Bounty on Garrick Padfoot
7	Kobold Camp Cleanup
8	A Rogue's Deal
9	The Killing Fields
10	The Scrimshank Redemption
11	Riverpaw Gnoll Bounty
12	The People's Militia
13	The People's Militia
14	The People's Militia
15	Investigate Echo Ridge
18	Brotherhood of Thieves
19	Tharil'zun
20	Blackrock Menace
21	Skirmish at Echo Ridge
22	Goretusk Liver Pie
23	Ursangous's Paw
24	Shadumbra's Head
25	Stonetalon Standstill
26	A Lesson to Learn
27	A Lesson to Learn
28	Trial of the Lake
29	Trial of the Lake
30	Trial of the Sea Lion
31	Aquatic Form
32	Rise of the Silithid
33	Wolves Across the Border
34	An Unwelcome Guest
35	Further Concerns
36	Westfall Stew
37	Find the Lost Guards
38	Westfall Stew
39	Deliver Thomas' Report
40	A Fishy Peril
45	Discover Rolf's Fate
46	Bounty on Murlocs
47	Gold Dust Exchange
48	Sweet Amber
49	Sweet Amber
52	Protect the Frontier
53	Sweet Amber
54	Report to Goldshire
55	Morbent Fel
56	The Night Watch
57	The Night Watch
58	The Night Watch
59	Cloth and Leather Armor
60	Kobold Candles
61	Shipment to Stormwind
62	The Fargodeep Mine
63	Call of Water
64	The Forgotten Heirloom
65	The Defias Brotherhood
66	The Legend of Stalvan
67	The Legend of Stalvan
68	The Legend of Stalvan
69	The Legend of Stalvan
70	The Legend of Stalvan
71	Report to Thomas
72	The Legend of Stalvan
74	The Legend of Stalvan
75	The Legend of Stalvan
76	The Jasperlode Mine
77	A Sticky Situation
78	The Legend of Stalvan
79	The Legend of Stalvan
80	The Legend of Stalvan
81	Ripple Delivery
82	Noxious Lair Investigation
83	Red Linen Goods
84	Back to Billy
85	Lost Necklace
86	Pie for Billy
87	Goldtooth
88	Princess Must Die!
89	The Everstill Bridge
90	Seasoned Wolf Kabobs
91	Solomon's Law
92	Redridge Goulash
93	Dusky Crab Cakes
94	A Watchful Eye
95	Sven's Revenge
96	Call of Water
97	The Legend of Stalvan
98	The Legend of Stalvan
99	Arugal's Folly
100	Call of Water
101	The Totem of Infliction
102	Patrolling Westfall
103	Keeper of the Flame
104	The Coastal Menace
105	Alas, Andorhal
106	Young Lovers
107	Note to William
109	Report to Gryan Stoutmantle
110	Insect Part Analysis
111	Speak with Gramma
112	Collecting Kelp
113	Insect Part Analysis
114	The Escape
115	Shadow Magic
116	Dry Times
118	The Price of Shoes
119	Return to Verner
120	Messenger to Stormwind
121	Messenger to Stormwind
122	Underbelly Scales
123	The Collector
124	A Baying of Gnolls
125	The Lost Tools
126	Howling in the Hills
127	Selling Fish
128	Blackrock Bounty
129	A Free Lunch
130	Visit the Herbalist
131	Delivering Daffodils
132	The Defias Brotherhood
133	Ghoulish Effigy
134	Ogre Thieves
135	The Defias Brotherhood
136	Captain Sander's Hidden Treasure
138	Captain Sander's Hidden Treasure
139	Captain Sander's Hidden Treasure
140	Captain Sander's Hidden Treasure
141	The Defias Brotherhood
142	The Defias Brotherhood
143	Messenger to Westfall
144	Messenger to Westfall
145	Messenger to Darkshire
146	Messenger to Darkshire
147	Manhunt
148	Supplies from Darkshire
149	Ghost Hair Thread
150	Murloc Poachers
151	Poor Old Blanchy
152	The Coast Isn't Clear
153	Red Leather Bandanas
154	Return the Comb
155	The Defias Brotherhood
156	Gather Rot Blossoms
157	Deliver the Thread
158	Zombie Juice
159	Juice Delivery
160	Note to the Mayor
161	A Dark Threat Looms
162	Rise of the Silithid
163	Raven Hill
164	Deliveries to Sven
165	The Hermit
167	Oh Brother...
168	Collecting Memories
169	WANTED: Gath'Ilzogg
170	A New Threat
173	Worgen in the Woods
174	Look to the Stars
175	Look to the Stars
176	WANTED: "Hogger"
177	Look to the Stars
178	Theocritus' Retrieval
179	Dwarven Outfitters
180	WANTED: Lieutenant Fangore
181	Look to the Stars
182	The Troll Cave
183	The Boar Hunter
184	Furlbrow's Deed
185	Tiger Mastery
186	Tiger Mastery
187	Tiger Mastery
188	Tiger Mastery
189	Bloodscalp Ears
190	Panther Mastery
191	Panther Mastery
192	Panther Mastery
193	Panther Mastery
194	Raptor Mastery
195	Raptor Mastery
196	Raptor Mastery
197	Raptor Mastery
198	Supplies to Private Thorsen
199	A Dark Threat Looms
200	Bookie Herod
201	Investigate the Camp
202	Colonel Kurzen
203	The Second Rebellion
204	Bad Medicine
205	Troll Witchery
206	Mai'Zoth
207	Kurzen's Mystery
208	Big Game Hunter
209	Skullsplitter Tusks
210	Krazek's Cookery
211	Alas, Andorhal
212	A Meal Served Cold
213	Hostile Takeover
215	Jungle Secrets
216	Between a Rock and a Thistlefur
217	In Defense of the King's Lands
218	The Stolen Journal
219	Missing In Action
220	Call of Water
221	Worgen in the Woods
222	Worgen in the Woods
223	Worgen in the Woods
224	In Defense of the King's Lands
225	The Weathered Grave
226	Wolves at Our Heels
227	Morgan Ladimore
228	Mor'Ladim
229	The Daughter Who Lived
230	Sven's Camp
231	A Daughter's Love
232	Errand for Apothecary Zinge
233	Coldridge Valley Mail Delivery
234	Coldridge Valley Mail Delivery
235	The Ashenvale Hunt
237	In Defense of the King's Lands
238	Errand for Apothecary Zinge
239	Westbrook Garrison Needs Help!
240	Return to Jitters
243	Into the Field
244	Encroaching Gnolls
245	Eight-Legged Menaces
246	Assessing the Threat
247	The Hunt Completed
248	Looking Further
249	Morganth
250	A Dark Threat Looms
251	Translate Abercrombie's Note
252	Translation to Ello
253	Bride of the Embalmer
255	Mercenaries
256	WANTED: Chok'sul
257	A Hunter's Boast
258	A Hunter's Challenge
261	Down the Scarlet Path
262	The Shadowy Figure
263	In Defense of the King's Lands
264	Until Death Do Us Part
265	The Shadowy Search Continues
266	Inquire at the Inn
267	The Trogg Threat
268	Return to Sven
269	Seeking Wisdom
270	The Doomed Fleet
271	Vyrin's Revenge
272	Trial of the Sea Lion
273	Resupplying the Excavation
274	A Dark Threat Looms
275	Blisters on the Land
276	Tramping Paws
277	Fire Taboo
278	A Dark Threat Looms
279	Claws from the Deep
280	A Dark Threat Looms
281	Reclaiming Goods
282	Senir's Observations
283	A Dark Threat Looms
284	The Search Continues
285	Search More Hovels
286	Return the Statuette
287	Frostmane Hold
288	The Third Fleet
289	The Cursed Crew
290	Lifting the Curse
291	The Reports
292	The Eye of Paleth
293	Cleansing the Eye
294	Ormer's Revenge
295	Ormer's Revenge
296	Ormer's Revenge
297	Gathering Idols
298	Excavation Progress Report
299	Uncovering the Past
301	Report to Ironforge
302	Powder to Ironband
303	The Dark Iron War
304	A Grim Task
305	In Search of the Excavation Team
306	In Search of the Excavation Team
307	Filthy Paws
309	Protecting the Shipment
310	Bitter Rivals
311	Return to Marleth
312	Tundra MacGrann's Stolen Stash
313	The Grizzled Den
314	Protecting the Herd
315	The Perfect Stout
317	Stocking Jetsteam
318	Evershine
319	A Favor for Evershine
320	Return to Bellowfiz
321	Lightforge Iron
322	Blessed Arm
323	Proving Your Worth
324	The Lost Ingots
325	Armed and Ready
328	The Hidden Key
329	The Spy Revealed!
330	Patrol Schedules
331	Report to Doren
332	Wine Shop Advert
333	Harlan Needs a Resupply
334	Package for Thurman
335	A Noble Brew
336	A Noble Brew
337	An Old History Book
338	The Green Hills of Stranglethorn
339	Chapter I
340	Chapter II
341	Chapter III
342	Chapter IV
343	Speaking of Fortitude
344	Brother Paxton
345	Ink Supplies
346	Return to Kristoff
347	Rethban Ore
348	Stranglethorn Fever
350	Look to an Old Friend
351	Find OOX-17/TN!
353	Stormpike's Delivery
354	Deaths in the Family
355	Speak with Sevren
356	Rear Guard Patrol
357	The Lich's Identity
358	Graverobbers
359	Forsaken Duties
360	Return to the Magistrate
361	A Letter Undelivered
362	The Haunted Mills
363	Rude Awakening
364	The Mindless Ones
365	Fields of Grief
366	Return the Book
367	A New Plague
368	A New Plague
369	A New Plague
370	At War With The Scarlet Crusade
371	At War With The Scarlet Crusade
372	At War With The Scarlet Crusade
373	The Unsent Letter
374	Proof of Demise
375	The Chill of Death
376	The Damned
379	Slake That Thirst
380	Night Web's Hollow
381	The Scarlet Crusade
382	The Red Messenger
383	Vital Intelligence
384	Beer Basted Boar Ribs
385	Crocolisk Hunting
389	Bazil Thredd
392	The Curious Visitor
393	Shadow of the Past
394	The Head of the Beast
395	Brotherhood's End
396	An Audience with the King
397	You Have Served Us Well
398	WANTED: Maggot Eye
399	Humble Beginnings
400	Tools for Steelgrill
401	Wait for Sirra to Finish
404	A Putrid Task
405	The Prodigal Lich
407	Fields of Grief
408	The Family Crypt
409	Proving Allegiance
411	The Prodigal Lich Returns
412	Operation Recombobulation
413	Shimmer Stout
414	Stout to Kadrell
415	Rejold's New Brew
416	Rat Catching
417	A Pilot's Revenge
418	Thelsamar Blood Sausages
419	The Lost Pilot
420	Senir's Observations
421	Prove Your Worth
422	Arugal's Folly
423	Arugal's Folly
424	Arugal's Folly
425	Ivar the Foul
426	The Mills Overrun
427	At War With The Scarlet Crusade
428	Lost Deathstalkers
429	Wild Hearts
430	Return to Quinn
432	Those Blasted Troggs!
433	The Public Servant
434	The Attack!
435	Escorting Erland
436	Ironband's Excavation
437	The Dead Fields
438	The Decrepit Ferry
439	Rot Hide Clues
440	The Engraved Ring
441	Raleigh and the Undercity
442	Assault on Fenris Isle
443	Rot Hide Ichor
444	Rot Hide Origins
445	Delivery to Silverpine Forest
446	Thule Ravenclaw
447	A Recipe For Death
448	Report to Hadrec
449	The Deathstalkers' Report
450	A Recipe For Death
451	A Recipe For Death
452	Pyrewood Ambush
453	Finding the Shadowy Figure
454	After the Ambush
455	The Algaz Gauntlet
456	The Balance of Nature
457	The Balance of Nature
458	The Woodland Protector
459	The Woodland Protector
460	Resting in Pieces
461	The Hidden Niche
463	The Greenwarden
464	War Banners
465	Nek'rosh's Gambit
466	Search for Incendicite
467	Stonegear's Search
468	Report to Mountaineer Rockgar
469	Daily Delivery
470	Digging Through the Ooze
471	Apprentice's Duties
472	Fall of Dun Modr
473	Report to Captain Stoutfist
474	Defeat Nek'rosh
475	A Troubling Breeze
476	Gnarlpine Corruption
477	Border Crossings
478	Maps and Runes
479	Ambermill Investigations
480	The Weaver
481	Dalar's Analysis
482	Dalaran's Intentions
483	The Relics of Wakening
485	Find OOX-09/HL!
486	Ursal the Mauler
487	The Road to Darnassus
488	Zenn's Bidding
489	Seek Redemption!
490	Bounty: Gnarlpine Furbolg
491	Wand to Bethor
492	A New Plague
493	Journey to Hillsbrad Foothills
494	Time To Strike
495	The Crown of Will
496	Elixir of Suffering
498	The Rescue
499	Elixir of Suffering
500	Crushridge Bounty
501	Elixir of Pain
502	Elixir of Pain
503	Gol'dir
504	Crushridge Warmongers
505	Syndicate Assassins
506	Blackmoore's Legacy
507	Lord Aliden Perenolde
508	Taretha's Gift
509	Elixir of Agony
510	Foreboding Plans
511	Encrypted Letter
512	Noble Deaths
513	Elixir of Agony
514	Letter to Stormpike
516	Beren's Peril
517	Elixir of Agony
518	The Crown of Will
519	The Crown of Will
520	The Crown of Will
521	The Crown of Will
522	Assassin's Contract
523	Baron's Demise
524	Elixir of Agony
525	Further Mysteries
526	Lightforge Ingots
527	Battle of Hillsbrad
528	Battle of Hillsbrad
529	Battle of Hillsbrad
530	A Husband's Revenge
531	Vyrin's Revenge
532	Battle of Hillsbrad
533	Infiltration
535	Valik
536	Down the Coast
537	Dark Council
538	Southshore
539	Battle of Hillsbrad
540	Preserving Knowledge
541	Battle of Hillsbrad
542	Return to Milton
543	The Perenolde Tiara
544	Prison Break In
545	Dalaran Patrols
546	Souvenirs of Death
547	Humbert's Sword
549	WANTED: Syndicate Personnel
550	Battle of Hillsbrad
551	The Ensorcelled Parchment
552	Helcular's Revenge
553	Helcular's Revenge
554	Stormpike's Deciphering
555	Soothing Turtle Bisque
556	Stone Tokens
557	Bracers of Binding
559	Farren's Proof
560	Farren's Proof
561	Farren's Proof
562	Stormwind Ho!
563	Reassignment
564	Costly Menace
566	WANTED: Baron Vardus
567	Dangerous!
568	The Defense of Grom'gol
569	The Defense of Grom'gol
570	Mok'thardin's Enchantment
571	Mok'thardin's Enchantment
572	Mok'thardin's Enchantment
573	Mok'thardin's Enchantment
574	Special Forces
575	Supply and Demand
576	Keep An Eye Out
577	Some Assembly Required
578	The Stone of the Tides
580	Whiskey Slim's Lost Grog
581	Hunt for Yenniku
582	Headhunting
583	Welcome to the Jungle
584	Bloodscalp Clan Heads
585	Speaking with Nezzliok
586	Speaking with Gan'zulah
587	Up to Snuff
588	The Fate of Yenniku
589	The Singing Crystals
590	A Rogue's Deal
591	The Mind's Eye
592	Saving Yenniku
594	Message in a Bottle
595	The Bloodsail Buccaneers
596	Bloody Bone Necklaces
597	The Bloodsail Buccaneers
598	Split Bone Necklace
599	The Bloodsail Buccaneers
600	Venture Company Mining
601	Water Elementals
602	Magical Analysis
603	Ansirem's Key
604	The Bloodsail Buccaneers
605	Singing Blue Shards
606	Scaring Shaky
607	Return to MacKinley
608	The Bloodsail Buccaneers
609	Voodoo Dues
610	"Pretty Boy" Duncan
611	The Curse of the Tides
613	Cracking Maury's Foot
616	The Haunted Isle
617	Akiris by the Bundle
621	Zanzil's Secret
622	Return to Corporal Kaleb
623	Akiris by the Bundle
624	Cortello's Riddle
625	Cortello's Riddle
626	Cortello's Riddle
627	Favor for Krazek
628	Excelsior
629	The Vile Reef
630	Message in a Bottle
631	The Thandol Span
632	The Thandol Span
633	The Thandol Span
634	Plea to the Alliance
635	Crystal in the Mountains
637	Sully Balloo's Letter
638	Trollbane
639	Sigil of Strom
640	The Broken Sigil
641	Sigil of Thoradin
642	The Princess Trapped
643	Sigil of Arathor
644	Sigil of Trollbane
645	Trol'kalar
646	Trol'kalar
647	MacKreel's Moonshine
648	Rescue OOX-17/TN!
649	Ripple Recovery
650	Ripple Recovery
651	Stones of Binding
652	Breaking the Keystone
653	Myzrael's Allies
655	Hammerfall
656	Summoning the Princess
657	Hints of a New Plague?
658	Hints of a New Plague?
659	Hints of a New Plague?
660	Hints of a New Plague?
661	Hints of a New Plague?
662	Deep Sea Salvage
663	Land Ho!
664	Drowned Sorrows
665	Sunken Treasure
666	Sunken Treasure
667	Death From Below
668	Sunken Treasure
669	Sunken Treasure
670	Sunken Treasure
671	Foul Magics
672	Raising Spirits
673	Foul Magics
674	Raising Spirits
675	Raising Spirits
676	The Hammer May Fall
677	Call to Arms
678	Call to Arms
679	Call to Arms
680	The Real Threat
681	Northfold Manor
682	Stromgarde Badges
683	Sara Balloo's Plea
684	WANTED: Marez Cowl
685	WANTED: Otto and Falconcrest
686	A King's Tribute
687	Theldurin the Lost
688	Myzrael's Allies
689	A King's Tribute
690	Malin's Request
691	Worth Its Weight in Gold
692	The Lost Fragments
693	Wand over Fist
694	Trelane's Defenses
695	An Apprentice's Enchantment
696	Attack on the Tower
697	Malin's Request
698	Lack of Surplus
699	Lack of Surplus
700	A King's Tribute
701	Guile of the Raptor
702	Guile of the Raptor
703	Barbecued Buzzard Wings
705	Pearl Diving
706	Fiery Blaze Enchantments
707	Ironband Wants You!
710	Study of the Elements: Rock
711	Study of the Elements: Rock
712	Study of the Elements: Rock
713	Coolant Heads Prevail
714	Gyro... What?
717	Tremors of the Earth
718	Mirages
719	A Dwarf and His Tools
720	A Sign of Hope
723	Prospect of Faith
724	Prospect of Faith
725	Passing Word of a Threat
726	Passing Word of a Threat
727	To Ironforge for Yagyin's Digest
728	To the Undercity for Yagyin's Digest
729	The Absent Minded Prospector
730	Trouble In Darkshore?
731	The Absent Minded Prospector
732	Tremors of the Earth
733	Scrounging
734	This Is Going to Be Hard
735	The Star, the Hand and the Heart
736	The Star, the Hand and the Heart
737	Forbidden Knowledge
738	Find Agmond
739	Murdaloc
741	The Absent Minded Prospector
742	The Ashenvale Hunt
743	Dangers of the Windfury
744	Preparation for Ceremony
745	Sharing the Land
746	Dwarven Digging
747	The Hunt Begins
748	Poison Water
749	The Ravaged Caravan
750	The Hunt Continues
751	The Ravaged Caravan
752	A Humble Task
753	A Humble Task
754	Winterhoof Cleansing
755	Rites of the Earthmother
756	Thunderhorn Totem
757	Rite of Strength
758	Thunderhorn Cleansing
759	Wildmane Totem
760	Wildmane Cleansing
761	Swoop Hunting
762	An Ambassador of Evil
763	Rites of the Earthmother
764	The Venture Co.
765	Supervisor Fizsprocket
766	Mazzranache
767	Rite of Vision
769	Kodo Hide Bag
770	The Demon Scarred Cloak
771	Rite of Vision
772	Rite of Vision
773	Rite of Wisdom
775	Journey into Thunder Bluff
776	Rites of the Earthmother
777	This Is Going to Be Hard
778	This Is Going to Be Hard
780	The Battleboars
781	Attack on Camp Narache
782	Broken Alliances
783	A Threat Within
784	Vanquish the Betrayers
786	Thwarting Kolkar Aggression
788	Cutting Teeth
789	Sting of the Scorpid
790	Sarkoth
791	Carry Your Weight
792	Vile Familiars
793	Broken Alliances
794	Burning Blade Medallion
804	Sarkoth
805	Report to Sen'jin Village
806	Dark Storms
808	Minshina's Skull
809	Ak'Zeloth
812	Need for a Cure
815	Break a Few Eggs
816	Lost But Not Forgotten
817	Practical Prey
818	A Solvent Spirit
819	Chen's Empty Keg
821	Chen's Empty Keg
823	Report to Orgnil
824	Je'neu of the Earthen Ring
825	From The Wreckage....
826	Zalazane
827	Skull Rock
828	Margoz
829	Neeru Fireblade
830	The Admiral's Orders
831	The Admiral's Orders
832	Burning Shadows
833	A Sacred Burial
834	Winds in the Desert
835	Securing the Lines
836	Rescue OOX-09/HL!
837	Encroachment
838	Scholomance
840	Conscript of the Horde
842	Crossroads Conscription
843	Gann's Reclamation
844	Plainstrider Menace
845	The Zhevra
846	Revenge of Gann
847	Guile of the Raptor
848	Fungal Spores
849	Revenge of Gann
850	Kolkar Leaders
851	Verog the Dervish
852	Hezrul Bloodmark
853	Apothecary Zamah
854	Journey to the Crossroads
855	Centaur Bracers
857	The Tear of the Moons
858	Ignition
860	Sergra Darkthorn
861	The Hunter's Way
863	The Escape
864	Return to Apothecary Zinge
865	Raptor Horns
867	Harpy Raiders
868	Egg Hunt
869	Raptor Thieves
870	The Forgotten Pools
871	Disrupt the Attacks
872	The Disruption Ends
873	Isha Awak
874	Mahren Skyseer
875	Harpy Lieutenants
876	Serena Bloodfeather
877	The Stagnant Oasis
878	Tribes at War
879	Betrayal from Within
880	Altered Beings
881	Echeyakee
882	Ishamuhale
883	Lakota'mani
884	Owatanka
885	Washte Pawne
886	The Barrens Oases
887	Southsea Freebooters
888	Stolen Booty
890	The Missing Shipment
891	The Guns of Northwatch
892	The Missing Shipment
893	Weapons of Choice
894	Samophlange
895	WANTED: Baron Longshore
896	Miner's Fortune
897	The Harvester
898	Free From the Hold
899	Consumed by Hatred
900	Samophlange
901	Samophlange
902	Samophlange
903	Prowlers of the Barrens
905	The Angry Scytheclaws
906	Betrayal from Within
907	Enraged Thunder Lizards
913	Cry of the Thunderhawk
916	Webwood Venom
917	Webwood Egg
918	Timberling Seeds
919	Timberling Sprouts
920	Tenaron's Summons
921	Crown of the Earth
922	Rellian Greenspyre
923	Tumors
924	The Demon Seed
927	The Moss-twined Heart
928	Crown of the Earth
929	Crown of the Earth
930	The Glowing Fruit
931	The Shimmering Frond
932	Twisted Hatred
933	Crown of the Earth
935	Crown of the Earth
936	Assisting Arch Druid Runetotem
937	The Enchanted Glade
938	Mist
939	Flute of Xavaric
940	Teldrassil
941	Planting the Heart
942	The Absent Minded Prospector
943	The Absent Minded Prospector
944	The Master's Glaive
945	Therylune's Escape
947	Cave Mushrooms
948	Onu
949	The Twilight Camp
950	Return to Onu
951	Mathystra Relics
952	Grove of the Ancients
953	The Fall of Ameth'Aran
954	Bashal'Aran
955	Bashal'Aran
956	Bashal'Aran
957	Bashal'Aran
958	Tools of the Highborne
959	Trouble at the Docks
962	Serpentbloom
963	For Love Eternal
964	Skeletal Fragments
965	The Tower of Althalaxx
966	The Tower of Althalaxx
967	The Tower of Althalaxx
968	The Powers Below
969	Luck Be With You
970	The Tower of Althalaxx
973	The Tower of Althalaxx
974	Finding the Source
975	Cache of Mau'ari
976	Supplies to Auberdine
977	Are We There, Yeti?
978	Moontouched Wildkin
979	Find Ranshalla
980	The New Springs
981	The Tower of Althalaxx
982	Deep Ocean, Vast Sea
983	Buzzbox 827
984	How Big a Threat?
985	How Big a Threat?
986	A Lost Master
990	Trek to Ashenvale
991	Raene's Cleansing
992	Gadgetzan Water Survey
993	A Lost Master
994	Escape Through Force
995	Escape Through Stealth
997	Denalan's Earth
1000	The New Frontier
1001	Buzzbox 411
1002	Buzzbox 323
1003	Buzzbox 525
1004	The New Frontier
1007	The Ancient Statuette
1008	The Zoram Strand
1009	Ruuzel
1010	Bathran's Hair
1011	Forsaken Diseases
1012	Insane Druids
1015	The New Frontier
1017	Mage Summoner
1018	The New Frontier
1019	The New Frontier
1020	Orendil's Cure
1021	Vile Satyr! Dryads in Danger!
1022	The Howling Vale
1023	Raene's Cleansing
1024	Raene's Cleansing
1025	An Aggressive Defense
1026	Raene's Cleansing
1027	Raene's Cleansing
1028	Raene's Cleansing
1029	Raene's Cleansing
1030	Raene's Cleansing
1031	The Branch of Cenarius
1032	Satyr Slaying!
1033	Elune's Tear
1034	The Ruins of Stardust
1035	Fallen Sky Lake
1037	Velinde Starsong
1038	Velinde's Effects
1039	The Barrens Port
1040	Passage to Booty Bay
1041	The Caravan Road
1042	The Carevin Family
1043	The Scythe of Elune
1044	Answered Questions
1045	Raene's Cleansing
1046	Raene's Cleansing
1047	The New Frontier
1052	Down the Scarlet Path
1054	Culling the Threat
1055	Raene's Cleansing
1056	Journey to Stonetalon Peak
1057	Reclaiming the Charred Vale
1058	Jin'Zil's Forest Magic
1059	Reclaiming the Charred Vale
1060	Letter to Jin'Zil
1061	The Spirits of Stonetalon
1062	Goblin Invaders
1063	The Elder Crone
1064	Forsaken Aid
1065	Journey to Tarren Mill
1066	Blood of Innocents
1067	Return to Thunder Bluff
1068	Shredding Machines
1069	Deepmoss Spider Eggs
1070	On Guard in Stonetalon
1071	A Gnome's Respite
1072	An Old Colleague
1074	Ineptitude + Chemicals = Fun
1075	A Scroll from Mauren
1076	Devils in Westfall
1077	Special Delivery for Gaxim
1078	Retrieval for Mauren
1079	Covert Ops - Alpha
1080	Covert Ops - Beta
1081	Reception from Tyrande
1082	Update for Sentinel Thenysil
1083	Enraged Spirits
1084	Wounded Ancients
1085	On Guard in Stonetalon
1086	The Flying Machine Airport
1087	Cenarius' Legacy
1088	Ordanus
1089	The Den
1090	Gerenzo's Orders
1091	Kaela's Update
1092	Gerenzo's Orders
1093	Super Reaper 6000
1094	Further Instructions
1095	Further Instructions
1096	Gerenzo Wrenchwhistle
1097	Elmore's Task
1100	Lonebrow's Journal
1104	Salt Flat Venom
1105	Hardened Shells
1106	Martek the Exiled
1107	Encrusted Tail Fins
1108	Indurium
1110	Rocket Car Parts
1111	Wharfmaster Dizzywig
1112	Parts for Kravel
1113	Hearts of Zeal
1114	Delivery to the Gnomes
1115	The Rumormonger
1116	Dream Dust in the Swamp
1117	Rumors for Kravel
1118	Back to Booty Bay
1119	Zanzil's Mixture and a Fool's Stout
1120	Get the Gnomes Drunk
1121	Get the Goblins Drunk
1122	Report Back to Fizzlebub
1123	Rabine Saturna
1124	Wasteland
1125	The Spirits of Southwind
1126	Hive in the Tower
1130	Melor Sends Word
1131	Steelsnap
1132	Fiora Longears
1133	Journey to Astranaar
1134	Pridewings of Stonetalon
1135	Highperch Venom
1136	Frostmaw
1137	News for Fizzle
1138	Fruit of the Sea
1140	The Tower of Althalaxx
1141	The Family and the Fishing Pole
1143	The Tower of Althalaxx
1145	The Swarm Grows
1146	The Swarm Grows
1147	The Swarm Grows
1148	Parts of the Swarm
1149	Test of Faith
1150	Test of Endurance
1151	Test of Strength
1152	Test of Lore
1153	A New Ore Sample
1154	Test of Lore
1159	Test of Lore
1164	To Steal From Thieves
1166	Overlord Mok'Morokk's Concern
1167	The Tower of Althalaxx
1168	Army of the Black Dragon
1169	Identifying the Brood
1170	The Brood of Onyxia
1171	The Brood of Onyxia
1172	The Brood of Onyxia
1173	Challenge Overlord Mok'Morokk
1175	A Bump in the Road
1176	Load Lightening
1177	Hungry!
1178	Goblin Sponsorship
1179	The Brassbolts Brothers
1180	Goblin Sponsorship
1181	Goblin Sponsorship
1182	Goblin Sponsorship
1183	Goblin Sponsorship
1184	Parts of the Swarm
1185	Under the Chitin Was...
1186	The Eighteenth Pilot
1187	Razzeric's Tweaking
1188	Safety First
1189	Safety First
1190	Keeping Pace
1194	Rizzle's Schematics
1195	The Sacred Flame
1196	The Sacred Flame
1197	The Sacred Flame
1201	Theramore Spies
1202	The Theramore Docks
1204	Mudrock Soup and Bugs
1205	Deadmire
1206	Jarl Needs Eyes
1218	Soothing Spices
1219	The Orc Report
1220	Captain Vimes
1238	The Lost Report
1239	The Severed Head
1240	The Troll Witchdoctor
1241	The Missing Diplomat
1242	The Missing Diplomat
1243	The Missing Diplomat
1244	The Missing Diplomat
1245	The Missing Diplomat
1246	The Missing Diplomat
1247	The Missing Diplomat
1248	The Missing Diplomat
1249	The Missing Diplomat
1250	The Missing Diplomat
1251	The Black Shield
1252	Lieutenant Paval Reethe
1253	The Black Shield
1258	... and Bugs
1259	Lieutenant Paval Reethe
1260	Morgan Stern
1261	Marg Speaks
1262	Report to Zor
1264	The Missing Diplomat
1265	The Missing Diplomat
1266	The Missing Diplomat
1267	The Missing Diplomat
1268	Suspicious Hoofprints
1269	Lieutenant Paval Reethe
1271	Feast at the Blue Recluse
1273	Questioning Reethe
1274	The Missing Diplomat
1276	The Black Shield
1282	They Call Him Smiling Jim
1284	Suspicious Hoofprints
1285	Daelin's Men
1286	The Deserters
1287	The Deserters
1301	James Hyal
1302	James Hyal
1319	The Black Shield
1320	The Black Shield
1321	The Black Shield
1322	The Black Shield
1323	The Black Shield
1324	The Missing Diplomat
1338	Stormpike's Order
1339	Mountaineer Stormpike's Task
1358	Sample for Helbrim
1359	Zinge's Delivery
1361	Regthar Deathgate
1362	The Kolkar of Desolace
1363	Mazen's Behest
1364	Mazen's Behest
1365	Khan Dez'hepah
1366	Centaur Bounty
1367	Magram Alliance
1368	Gelkis Alliance
1369	Broken Tears
1370	Stealing Supplies
1372	Nothing But The Truth
1373	Ongeku
1382	Strange Alliance
1383	Nothing But The Truth
1384	Raid on the Kolkar
1385	Brutal Politics
1386	Assault on the Kolkar
1387	Centaur Bounty
1388	Nothing But The Truth
1389	Draenethyst Crystals
1391	Nothing But The Truth
1392	Noboru the Cudgel
1393	Galen's Escape
1394	Final Passage
1395	Supplies for Nethergarde
1396	Encroaching Wildlife
1398	Driftwood
1418	Neeka Bloodscar
1419	Coyote Thieves
1420	Report to Helgrum
1421	The Lost Caravan
1422	Threat From the Sea
1424	Pool of Tears
1425	Deliver the First Shipment
1426	Threat From the Sea
1427	Threat From the Sea
1428	Continued Threat
1429	The Atal'ai Exile
1430	Fresh Meat
1431	Alliance Relations
1432	Alliance Relations
1433	Alliance Relations
1434	Befouled by Satyr
1435	The Burning of Spirits
1436	Alliance Relations
1437	Vahlarriel's Search
1438	Vahlarriel's Search
1439	Search for Tyranis
1440	Return to Vahlarriel
1444	Return to Fel'Zerul
1447	The Missing Diplomat
1448	In Search of The Temple
1449	To The Hinterlands
1450	Gryphon Master Talonaxe
1451	Rhapsody Shindigger
1452	Rhapsody's Kalimdor Kocktail
1453	Reclaimers' Business in Desolace
1454	The Karnitol Shipwreck
1455	The Karnitol Shipwreck
1456	The Karnitol Shipwreck
1457	The Karnitol Shipwreck
1458	Reagents for Reclaimers Inc.
1459	Reagents for Reclaimers Inc.
1465	Vahlarriel's Search
1466	Reagents for Reclaimers Inc.
1467	Reagents for Reclaimers Inc.
1469	Rhapsody's Tale
1470	Piercing the Veil
1471	The Binding
1472	Devourer of Souls
1473	Creature of the Void
1474	The Binding
1476	Hearts of the Pure
1477	Vital Supplies
1478	Halgar's Summons
1480	The Corrupter
1481	The Corrupter
1482	The Corrupter
1483	Ziz Fizziks
1484	The Corrupter
1485	Vile Familiars
1488	The Corrupter
1489	Hamuul Runetotem
1490	Nara Wildmane
1492	Wharfmaster Dizzywig
1498	Path of Defense
1499	Vile Familiars
1501	Creature of the Void
1502	Thun'grim Firegaze
1503	Forged Steel
1504	The Binding
1505	Veteran Uzzek
1506	Gan'rul's Summons
1507	Devourer of Souls
1508	Blind Cazul
1509	News of Dogran
1510	News of Dogran
1511	Ken'zigla's Draught
1512	Love's Gift
1513	The Binding
1515	Dogran's Captivity
1516	Call of Earth
1517	Call of Earth
1518	Call of Earth
1519	Call of Earth
1520	Call of Earth
1521	Call of Earth
1523	Call of Fire
1524	Call of Fire
1525	Call of Fire
1526	Call of Fire
1527	Call of Fire
1528	Call of Water
1529	Call of Water
1530	Call of Water
1531	Call of Air
1532	Call of Air
1534	Call of Water
1535	Call of Water
1536	Call of Water
1560	Tooga's Quest
1598	The Stolen Tome
1599	Beginnings
1638	A Warrior's Training
1639	Bartleby the Drunk
1640	Beat Bartleby
1642	The Tome of Divinity
1643	The Tome of Divinity
1644	The Tome of Divinity
1646	The Tome of Divinity
1647	The Tome of Divinity
1648	The Tome of Divinity
1649	The Tome of Valor
1650	The Tome of Valor
1651	The Tome of Valor
1652	The Tome of Valor
1656	A Task Unfinished
1661	The Tome of Nobility
1665	Bartleby's Mug
1666	Marshal Haggard
1667	Dead-tooth Jack
1678	Vejrek
1679	Muren Stormpike
1680	Tormus Deepforge
1681	Ironband's Compound
1682	Grey Iron Weapons
1683	Vorlus Vilehoof
1684	Elanaria
1685	Gakin's Summons
1686	The Shade of Elura
1688	Surena Caledon
1689	The Binding
1690	Wastewander Justice
1691	More Wastewander Justice
1692	Smith Mathiel
1698	Yorus Barleybrew
1699	The Rethban Gauntlet
1700	Grimand Elmore
1701	Fire Hardened Mail
1702	The Shieldsmith
1703	Mathiel
1705	Burning Blood
1706	Grimand's Armor
1707	Water Pouch Bounty
1708	Iron Coral
1710	Sunscorched Shells
1712	Cyclonian
1713	The Summoning
1715	The Slaughtered Lamb
1716	Devourer of Souls
1717	Gakin's Summons
1718	The Islander
1719	The Affray
1738	Heartswood
1739	The Binding
1758	Tome of the Cabal
1778	The Tome of Divinity
1779	The Tome of Divinity
1780	The Tome of Divinity
1781	The Tome of Divinity
1783	The Tome of Divinity
1784	The Tome of Divinity
1785	The Tome of Divinity
1786	The Tome of Divinity
1787	The Tome of Divinity
1788	The Tome of Divinity
1791	The Windwatcher
1795	The Binding
1798	Seeking Strahad
1799	Fragments of the Orb of Orahil
1801	Tome of the Cabal
1802	Tome of the Cabal
1803	Tome of the Cabal
1804	Tome of the Cabal
1805	Tome of the Cabal
1806	The Test of Righteousness
1818	Speak with Dillinger
1819	Ulag the Cleaver
1820	Speak with Coleman
1821	Agamand Heirlooms
1822	Heirloom Weapon
1823	Speak with Ruga
1824	Trial at the Field of Giants
1825	Speak with Thun'grim
1839	Ula'elek and the Brutal Gauntlets
1840	Orm Stonehoof and the Brutal Helm
1841	Velora Nitely and the Brutal Legguards
1842	Satyr Hooves
1844	Chimaeric Horn
1846	Dragonmaw Shinbones
1858	The Shattered Hand
1859	Therzok
1860	Speak with Jennea
1861	Mirror Lake
1879	Speak with Bink
1880	Mage-tastic Gizmonitor
1881	Speak with Anastasia
1882	The Balnir Farmstead
1883	Speak with Un'thuwa
1884	Ju-Ju Heaps
1885	Mennet Carkad
1886	The Deathstalkers
1898	The Deathstalkers
1899	The Deathstalkers
1918	The Befouled Element
1919	Report to Jennea
1920	Investigate the Blue Recluse
1921	Gathering Materials
1938	Ur's Treatise on Shadow Magic
1939	High Sorcerer Andromath
1940	Pristine Spider Silk
1941	Manaweave Robe
1942	Astral Knot Garment
1943	Speak with Deino
1944	Waters of Xavian
1945	Laughing Sisters
1946	Nether-lace Garment
1947	Journey to the Marsh
1948	Items of Power
1949	Hidden Secrets
1950	Get the Scoop
1952	Mage's Wand
1953	Return to the Marsh
1954	The Infernal Orb
1955	The Exorcism
1957	Mana Surges
1958	Celestial Power
1959	Report to Anastasia
1960	Investigate the Alchemist Shop
1961	Gathering Materials
1962	Spellfire Robes
1963	The Shattered Hand
1978	The Deathstalkers
1998	Fenwick Thatros
1999	Tools of the Trade
2038	Bingles' Missing Supplies
2039	Find Bingles
2041	Speak with Shoni
2078	Gyromast's Revenge
2098	Gyromast's Retrieval
2118	Plagued Lands
2138	Cleansing of the Infected
2139	Tharnariun's Hope
2158	Rest and Relaxation
2159	Dolanaar Delivery
2160	Supplies to Tannok
2161	A Peon's Burden
2205	Seek out SI: 7
2206	Snatch and Grab
2218	Road to Salvation
2238	Simple Subterfugin'
2239	Onin's Report
2241	The Apple Falls
2242	Destiny Calls
2258	Badlands Reagent Run
2259	Erion Shadewhisper
2260	Erion's Behest
2281	Redridge Rendezvous
2282	Alther's Mill
2298	Kingly Shakedown
2299	To Hulfdan!
2300	SI:7
2359	Klaven's Tower
2360	Mathias and the Defias
2378	Find the Shattered Hand
2379	Zando'zan
2380	To Orgrimmar!
2381	Plundering the Plunderers
2382	Wrenix of Ratchet
2383	Simple Parchment
2438	The Emerald Dreamcatcher
2439	The Platinum Discs
2440	The Platinum Discs
2458	Deep Cover
2459	Ferocitas the Dream Eater
2460	The Shattered Salute
2478	Mission: Possible But Not Probable
2479	Hinott's Assistance
2480	Hinott's Assistance
2498	Return to Denalan
2499	Oakenscowl
2500	Badlands Reagent Run
2518	Tears of the Moon
2519	The Temple of the Moon
2520	Sathrah's Sacrifice
2541	The Sleeping Druid
2561	Druid of the Claw
2581	Snickerfang Jowls
2583	A Boar's Vitality
2585	The Decisive Striker
2601	The Basilisk's Bite
2603	Vulture's Vigor
2605	The Thirsty Goblin
2606	In Good Taste
2607	The Touch of Zanzil
2608	The Touch of Zanzil
2609	The Touch of Zanzil
2621	The Disgraced One
2622	The Missing Orders
2623	The Swamp Talker
2641	Sprinkle's Secret Ingredient
2661	Delivery for Marin
2662	Noggenfogger Elixir
2681	The Stones That Bind Us
2701	#2701
2702	#2702
2721	Kirith
2742	Rin'ji is Trapped!
2743	The Cover of Darkness
2744	The Demon Hunter
2745	Infiltrating the Castle
2746	Items of Some Consequence
2766	Find OOX-22/FE!
2767	Rescue OOX-22/FE!
2781	WANTED: Caliph Scorpidsting
2782	Rin'ji's Secret
2783	Petty Squabbles
2784	Fall From Grace
2801	A Tale of Sorrow
2821	The Mark of Quality
2822	The Mark of Quality
2844	The Giant Guardian
2845	Wandering Shay
2862	War on the Woodpaw
2863	Alpha Strike
2866	The Ruins of Solarsal
2867	Return to Feathermoon Stronghold
2869	Against the Hatecrest
2870	Against Lord Shalzaru
2871	Delivering the Relic
2872	Stoley's Debt
2873	Stoley's Shipment
2874	Deliver to MacKinley
2875	WANTED: Andre Firebeard
2876	Ship Schedules
2877	Skulk Rock Clean-up
2879	The Stave of Equinex
2880	Troll Necklace Bounty
2902	Woodpaw Investigation
2903	The Battle Plans
2933	Venom Bottles
2934	Undamaged Venom Sac
2935	Consult Master Gadrin
2937	Summoning Shadra
2938	Venom to the Undercity
2939	In Search of Knowledge
2940	Feralas: A History
2941	The Borrower
2942	The Morrow Stone
2943	Return to Troyas
2944	The Super Snapper FX
2946	Seeing What Happens
2948	Gnome Improvement
2950	Nogg's Ring Redo
2954	The Stone Watcher
2963	Portents of Uldum
2964	A Future Task
2965	Portents of Uldum
2966	Seeing What Happens
2967	Return to Thunder Bluff
2968	A Future Task
2969	Freedom for All Creatures
2970	Doling Justice
2972	Doling Justice
2973	A New Cloak's Sheen
2974	A Grim Discovery
2975	The Ogres of Feralas
2976	A Grim Discovery
2977	Return to Ironforge
2978	The Gordunni Scroll
2979	Dark Ceremony
2980	The Ogres of Feralas
2981	A Threat in Feralas
2982	The High Wilderness
2983	Call of Fire
2984	Call of Fire
2987	Gordunni Cobalt
2988	Witherbark Cages
2989	The Altar of Zul
2990	Thadius Grimshade
2992	The Divination
2993	Return to the Hinterlands
2994	Saving Sharpbeak
2995	Lines of Communication
2996	Seeking Strahad
2997	Tome of Divinity
2998	Tome of Divinity
2999	Tome of Divinity
3001	Seeking Strahad
3002	The Gordunni Orb
3022	Handle With Care
3062	Dark Heart
3063	Vengeance on the Northspring
3065	Simple Tablet
3082	Etched Tablet
3083	Encrypted Tablet
3084	Rune-Inscribed Tablet
3085	Hallowed Tablet
3086	Glyphic Tablet
3087	Etched Parchment
3088	Encrypted Parchment
3089	Rune-Inscribed Parchment
3090	Tainted Parchment
3091	Simple Note
3092	Etched Note
3093	Rune-Inscribed Note
3094	Verdant Note
3095	Simple Scroll
3096	Encrypted Scroll
3097	Hallowed Scroll
3098	Glyphic Scroll
3099	Tainted Scroll
3100	Simple Letter
3101	Consecrated Letter
3102	Encrypted Letter
3103	Hallowed Letter
3104	Glyphic Letter
3105	Tainted Letter
3106	Simple Rune
3107	Consecrated Rune
3108	Etched Rune
3109	Encrypted Rune
3110	Hallowed Rune
3112	Simple Memorandum
3113	Encrypted Memorandum
3114	Glyphic Memorandum
3115	Tainted Memorandum
3116	Simple Sigil
3117	Etched Sigil
3118	Encrypted Sigil
3119	Hallowed Sigil
3120	Verdant Sigil
3121	A Strange Request
3122	Return to Witch Doctor Uzer'i
3123	Testing the Vessel
3124	Hippogryph Muisek
3125	Faerie Dragon Muisek
3126	Treant Muisek
3127	Mountain Giant Muisek
3128	Natural Materials
3129	Weapons of Spirit
3130	Against the Hatecrest
3141	Loramus
3161	Gahz'ridian
3181	The Horn of the Beast
3182	Proof of Deed
3201	At Last!
3221	Speak with Renferrel
3261	Jorn Skyseer
3281	Stolen Silver
3301	Mura Runetotem
3361	A Refugee's Quandary
3362	Thistleshrub Valley
3364	Scalding Mornbrew Delivery
3365	Bring Back the Mug
3367	Suntara Stones
3368	Suntara Stones
3369	In Nightmares
3370	In Nightmares
3371	Dwarven Justice
3372	Release Them
3374	The Essence of Eranikus
3376	Break Sharptusk!
3377	Prayer to Elune
3378	Prayer to Elune
3441	Divine Retribution
3442	The Flawless Flame
3443	Forging the Shaft
3444	The Stone Circle
3445	The Sunken Temple
3448	Passing the Burden
3449	Arcane Runes
3450	An Easy Pickup
3451	Signal for Pickup
3452	The Flame's Casing
3453	The Torch of Retribution
3454	The Torch of Retribution
3461	Return to Tymor
3462	Squire Maltrake
3463	Set Them Ablaze!
3481	Trinkets...
3501	Everything Counts In Large Amounts
3505	Betrayed
3508	Breaking the Ward
3509	The Name of the Beast
3510	The Name of the Beast
3511	The Name of the Beast
3512	In Eranikus' Own Words
3513	The Runed Scroll
3514	Horde Presence
3517	Stealing Knowledge
3518	Delivery to Magatha Grimtotem
3519	A Friend in Need
3520	Screecher Spirits
3521	Iverron's Antidote
3522	Iverron's Antidote
3524	Washed Ashore
3541	Delivery to Jes'rimon
3542	Delivery to Andron Gant
3561	Delivery to Archmage Xylem
3562	Magatha's Payment to Jediga
3563	Jes'rimon's Payment to Jediga
3564	Andron's Payment to Jediga
3565	Xylem's Payment to Jediga
3566	Rise, Obsidion!
3568	Seeping Corruption
3569	Seeping Corruption
3601	Kim'jael Indeed!
3602	Azsharite
3621	The Formation of Felbane
3625	Enchanted Azsharite Fel Weaponry
3626	Return to the Blasted Lands
3627	Uniting the Shattered Amulet
3628	You Are Rakh'likh, Demon
3631	Summon Felsteed
3661	Favored of Elune?
3681	Tome of Divinity
3701	The Smoldering Ruins of Thaurissan
3702	The Smoldering Ruins of Thaurissan
3721	An OOX of Your Own
3741	Hilary's Necklace
3761	Un'Goro Soil
3762	Assisting Arch Druid Runetotem
3763	Assisting Arch Druid Staghelm
3764	Un'Goro Soil
3765	The Corruption Abroad
3781	Morrowgrain Research
3782	Morrowgrain Research
3783	Are We There, Yeti?
3784	Assisting Arch Druid Runetotem
3787	Jonespyre's Request
3788	Jonespyre's Request
3789	Assisting Arch Druid Staghelm
3790	Assisting Arch Druid Staghelm
3821	Dreadmaul Rock
3822	Krom'Grul
3823	Extinguish the Firegut
3824	Gor'tesh the Brute Lord
3825	Ogre Head On A Stick = Party
3841	An Orphan Looking For a Home
3843	The Newest Member of the Family
3844	It's a Secret to Everybody
3845	It's a Secret to Everybody
3881	Expedition Salvation
3882	Roll the Bones
3883	Alien Ecology
3884	Williden's Journal
3901	Rattling the Rattlecages
3902	Scavenging Deathknell
3903	Milly Osworth
3904	Milly's Harvest
3905	Grape Manifest
3908	It's a Secret to Everybody
3909	The Videre Elixir
3912	Meet at the Grave
3913	A Grave Situation
3914	Linken's Sword
3921	Wenikee Boltbucket
3922	Nugget Slugs
3923	Rilli Greasygob
3941	A Gnome's Assistance
3942	Linken's Memory
3961	Linken's Adventure
3962	It's Dangerous to Go Alone
4005	Aquementas
4021	Counterattack!
4022	A Taste of Flame
4023	A Taste of Flame
4061	The Rise of the Machines
4062	The Rise of the Machines
4084	Silver Heart
4101	Cleansing Felwood
4102	Cleansing Felwood
4120	The Strength of Corruption
4124	The Missing Courier
4125	The Missing Courier
4127	Boat Wreckage
4129	The Knife Revealed
4130	Psychometric Reading
4131	The Woodpaw Gnolls
4135	The Writhing Deep
4141	Muigin and Larion
4142	A Visit to Gregan
4145	Larion and Muigin
4146	Zapper Fuel
4147	Marvon's Workshop
4182	Dragonkin Menace
4183	The True Masters
4184	The True Masters
4185	The True Masters
4186	The True Masters
4223	The True Masters
4224	The True Masters
4243	Chasing A-Me 01
4244	Chasing A-Me 01
4245	Chasing A-Me 01
4261	Ancient Spirit
4265	Freed from the Hive
4266	A Hero's Welcome
4267	Rise of the Silithid
4281	Thalanaar Delivery
4283	FIFTY! YEP!
4284	Crystals of Power
4285	The Northern Pylon
4287	The Eastern Pylon
4288	The Western Pylon
4289	The Apes of Un'Goro
4290	The Fare of Lar'korwi
4291	The Scent of Lar'korwi
4292	The Bait for Lar'korwi
4293	A Sample of Slime...
4294	... and a Batch of Ooze
4296	Tablet of the Seven
4297	Food for Baby
4298	Becoming a Parent
4300	Bone-Bladed Weapons
4301	The Mighty U'cha
4321	Making Sense of It
4402	Galgar's Cactus Apple Surprise
4421	The Corruption of the Jadefire
4441	Felbound Ancients
4442	Purified!
4449	Caught!
4450	Ledger from Tanaris
4451	The Key to Freedom
4485	The Tome of Nobility
4486	The Tome of Nobility
4487	Summon Felsteed
4488	Summon Felsteed
4489	Summon Felsteed
4490	Summon Felsteed
4493	March of the Silithid
4494	March of the Silithid
4495	A Good Friend
4496	Bungle in the Jungle
4501	Beware of Pterrordax
4502	Volcanic Activity
4503	Shizzle's Flyer
4504	Super Sticky
4505	Well of Corruption
4506	Corrupted Sabers
4507	Pawn Captures Queen
4508	Calm Before the Storm
4509	Calm Before the Storm
4510	Calm Before the Storm
4511	Calm Before the Storm
4512	A Little Slime Goes a Long Way
4513	A Little Slime Goes a Long Way
4521	Wild Guardians
4542	Message to Freewind Post
4581	Kayneth Stillwind
4641	Your Place in the World
4642	Melding of Influences
4681	Washed Ashore
4721	Wild Guardians
4722	Beached Sea Turtle
4723	Beached Sea Creature
4725	Beached Sea Turtle
4726	Broodling Essence
4727	Beached Sea Turtle
4728	Beached Sea Creature
4730	Beached Sea Creature
4731	Beached Sea Turtle
4732	Beached Sea Turtle
4733	Beached Sea Creature
4736	In Search of Menara Voidrender
4737	In Search of Menara Voidrender
4738	In Search of Menara Voidrender
4739	In Search of Menara Voidrender
4740	WANTED: Murkdeep!
4741	Wild Guardians
4761	Thundris Windweaver
4762	The Cliffspring River
4763	The Blackwood Corrupted
4765	Delivery to Ridgewell
4767	Wind Rider
4770	Homeward Bound
4781	Components for the Enchanted Gold Bloodrobe
4782	Components for the Enchanted Gold Bloodrobe
4783	Components for the Enchanted Gold Bloodrobe
4784	Components for the Enchanted Gold Bloodrobe
4786	The Completed Robe
4787	The Ancient Egg
4808	Felnok Steelspring
4809	Chillwind Horns
4810	Return to Tinkee
4811	The Red Crystal
4812	As Water Cascades
4813	The Fragments Within
4821	Alien Egg
4841	Pacify the Centaur
4842	Strange Sources
4861	Enraged Wildkin
4863	Enraged Wildkin
4864	Enraged Wildkin
4865	Serpent Wild
4881	Assassination Plot
4882	Guarding Secrets
4883	Guarding Secrets
4901	Guardians of the Altar
4902	Wildkin of Elune
4903	Warlord's Command
4904	Free at Last
4906	Further Corruption
4921	Lost in Battle
4941	Eitrigg's Wisdom
4961	Cleansing of the Orb of Orahil
4962	Shard of a Felhound
4963	Shard of an Infernal
4964	The Completed Orb of Dar'Orahil
4965	Knowledge of the Orb of Orahil
4966	Protect Kanati Greycloud
4967	Knowledge of the Orb of Orahil
4968	Knowledge of the Orb of Orahil
4969	Knowledge of the Orb of Orahil
4971	A Matter of Time
4972	Counting Out Time
4974	For The Horde!
4975	The Completed Orb of Noh'Orahil
4976	Returning the Cleansed Orb
4984	The Wildlife Suffers Too
4985	The Wildlife Suffers Too
4986	Glyphed Oaken Branch
4987	Glyphed Oaken Branch
5021	Better Late Than Never
5022	Better Late Than Never
5023	Better Late Than Never
5041	Supplies for the Crossroads
5048	Good Natured Emma
5049	The Jeremiah Blues
5050	Good Luck Charm
5052	Blood Shards of Agamaggan
5054	Ursius of the Shardtooth
5055	Brumeran of the Chillwind
5056	Shy-Rotam
5061	Aquatic Form
5062	Sacred Fire
5064	Grimtotem Spying
5065	The Lost Tablets of Mosh'aru
5066	A Call to Arms: The Plaguelands!
5082	Threat of the Winterfall
5083	Winterfall Firewater
5084	Falling to Corruption
5085	Mystery Goo
5086	Toxic Horrors
5087	Winterfall Runners
5088	Arikara
5090	A Call to Arms: The Plaguelands!
5091	A Call to Arms: The Plaguelands!
5092	Clear the Way
5093	A Call to Arms: The Plaguelands!
5094	A Call to Arms: The Plaguelands!
5095	A Call to Arms: The Plaguelands!
5096	Scarlet Diversions
5097	All Along the Watchtowers
5098	All Along the Watchtowers
5121	High Chief Winterfall
5123	The Final Piece
5128	Words of the High Chief
5142	Little Pamela
5147	WANTED: Arnak Grimtotem
5151	Hypercapacitor Gizmo
5152	Auntie Marlene
5153	A Strange Historian
5154	The Annals of Darrowshire
5155	Forces of Jaedenar
5156	Verifying the Corruption
5157	Collection of the Corrupt Water
5158	Seeking Spiritual Aid
5159	Cleansed Water Returns to Felwood
5161	Wrath of the Blue Flight
5162	Wrath of the Blue Flight
5163	Are We There, Yeti?
5164	Catalogue of the Wayward
5165	Dousing the Flames of Protection
5166	Breastplate of the Chromatic Flight
5167	Legplates of the Chromatic Defier
5168	Heroes of Darrowshire
5181	Villains of Darrowshire
5202	A Strange Red Key
5203	Rescue From Jaedenar
5204	Retribution of the Light
5206	Marauders of Darrowshire
5210	Brother Carlin
5211	Defenders of Darrowshire
5215	The Scourge Cauldrons
5216	Target: Felstone Field
5217	Return to Chillwind Camp
5219	Target: Dalson's Tears
5220	Return to Chillwind Camp
5222	Target: Writhing Haunt
5223	Return to Chillwind Camp
5225	Target: Gahrron's Withering
5226	Return to Chillwind Camp
5228	The Scourge Cauldrons
5229	Target: Felstone Field
5230	Return to the Bulwark
5231	Target: Dalson's Tears
5232	Return to the Bulwark
5233	Target: Writhing Haunt
5234	Return to the Bulwark
5235	Target: Gahrron's Withering
5236	Return to the Bulwark
5237	Mission Accomplished!
5238	Mission Accomplished!
5241	Uncle Carlin
5242	A Final Blow
5244	The Ruins of Kel'Theril
5245	Troubled Spirits of Kel'Theril
5246	Fragments of the Past
5249	To Winterspring!
5250	Starfall
5261	Eagan Peltskinner
5264	Lord Maxwell Tyrosus
5265	The Argent Hold
5321	The Sleeper Has Awakened
5342	The Last Barov
5344	The Last Barov
5361	Family Tree
5381	Hand of Iruxos
5385	The Remains of Trey Lightforge
5386	Catch of the Day
5401	Argent Dawn Commission
5405	Argent Dawn Commission
5441	Lazy Peons
5461	The Human, Ras Frostwhisper
5462	The Dying, Ras Frostwhisper
5465	Soulbound Keepsake
5481	Gordo's Task
5482	Doom Weed
5501	Bone Collector
5503	Argent Dawn Commission
5505	The Key to Scholomance
5511	The Key to Scholomance
5514	Mold Rhymes With...
5527	A Reliquary of Purity
5533	Scholomance
5534	Kim'jael's "Missing" Equipment
5535	Spiritual Unrest
5536	A Land Filled with Hatred
5537	Skeletal Fragments
5538	Mold Rhymes With...
5541	Ammo for Rumbleshot
5542	Demon Dogs
5543	Blood Tinged Skies
5544	Carrion Grubbage
5545	A Bundle of Trouble
5561	Kodo Roundup
5581	Portals of the Legion
5601	Sister Pamela
5621	Garments of the Moon
5622	In Favor of Elune
5623	In Favor of the Light
5624	Garments of the Light
5625	Garments of the Light
5626	In Favor of the Light
5627	Stars of Elune
5629	Returning Home
5637	Desperate Prayer
5642	Shadowguard
5643	Shadowguard
5644	Dark Sacrifice
5646	Dark Sacrifice
5648	Garments of Spirituality
5649	In Favor of Spirituality
5650	Garments of Darkness
5651	In Favor of Darkness
5652	Hex of Weakness
5654	Hex of Weakness
5658	Touch of Weakness
5660	Touch of Weakness
5662	Touch of Weakness
5673	Elune's Grace
5676	Arcane Feedback
5677	Arcane Feedback
5679	Dark Sacrifice
5680	Shadowguard
5713	One Shot. One Kill.
5726	Hidden Enemies
5727	Hidden Enemies
5729	Hidden Enemies
5730	Hidden Enemies
5741	Sceptre of Light
5742	Redemption
5762	Hemet Nesingwary
5763	Hunting in Stranglethorn
5781	Of Forgotten Memories
5801	Fire Plume Forged
5802	Fire Plume Forged
5803	Araj's Scarab
5804	Araj's Scarab
5821	Bodyguard for Hire
5845	Of Lost Honor
5846	Of Love and Family
5861	Find Myranda
5862	Scarlet Subterfuge
5863	The Dunemaul Compound
5881	Calling in the Reserves
5882	Salve via Hunting
5901	A Plague Upon Thee
5902	A Plague Upon Thee
5903	A Plague Upon Thee
5904	A Plague Upon Thee
5921	Moonglade
5922	Moonglade
5923	Heeding the Call
5924	Heeding the Call
5925	Heeding the Call
5926	Heeding the Call
5928	Heeding the Call
5929	Great Bear Spirit
5930	Great Bear Spirit
5931	Back to Darnassus
5932	Back to Thunder Bluff
5941	Return to Chromie
5943	Gizelton Caravan
5944	In Dreams
5961	The Champion of the Banshee Queen
6001	Body and Heart
6002	Body and Heart
6004	Unfinished Business
6021	Zaeldarr the Outcast
6023	Unfinished Business
6024	Hameya's Plea
6025	Unfinished Business
6027	Book of the Ancients
6028	The Everlook Report
6029	The Everlook Report
6030	Duke Nicholas Zverenhoff
6041	When Smokey Sings, I Get Violent
6042	Un-Life's Little Annoyances
6061	Taming the Beast
6062	Taming the Beast
6063	Taming the Beast
6064	Taming the Beast
6066	The Hunter's Path
6069	The Hunter's Path
6071	The Hunter's Path
6072	The Hunter's Path
6073	The Hunter's Path
6075	The Hunter's Path
6081	Training the Beast
6082	Taming the Beast
6083	Taming the Beast
6084	Taming the Beast
6085	Taming the Beast
6086	Training the Beast
6087	Taming the Beast
6088	Taming the Beast
6089	Training the Beast
6101	Taming the Beast
6102	Taming the Beast
6103	Training the Beast
6121	Lessons Anew
6122	The Principal Source
6123	Gathering the Cure
6124	Curing the Sick
6125	Power over Poison
6126	Lessons Anew
6127	The Principal Source
6128	Gathering the Cure
6129	Curing the Sick
6130	Power over Poison
6132	Get Me Out of Here!
6133	The Ranger Lord's Behest
6134	Ghost-o-plasm Round Up
6135	Duskwing, Oh How I Hate Thee...
6136	The Corpulent One
6141	Brother Anton
6142	Clam Bait
6143	Other Fish to Fry
6144	The Call to Command
6145	The Crimson Courier
6146	Nathanos' Ruse
6147	Return to Nathanos
6148	The Scarlet Oracle, Demetria
6161	Claim Rackmore's Treasure!
6162	A Husband's Last Battle
6164	Augustus' Receipt Book
6181	A Swift Message
6182	The First and the Last
6183	Honor the Dead
6184	Flint Shadowmore
6185	The Eastern Plagues
6186	The Blightcaller Cometh
6261	Dungar Longdrink
6281	Continue to Stormwind
6282	Harpies Threaten
6283	Bloodfury Bloodline
6284	Arachnophobia
6285	Return to Lewis
6301	Cycle of Rebirth
6321	Supplying the Sepulcher
6322	Michael Garrett
6323	Ride to the Undercity
6324	Return to Podrig
6341	The Bounty of Teldrassil
6342	Flight to Auberdine
6343	Return to Nessa
6344	Nessa Shadowsong
6361	A Bundle of Hides
6362	Ride to Thunder Bluff
6363	Tal the Wind Rider Master
6364	Return to Jahan
6365	Meats to Orgrimmar
6381	New Life
6382	The Ashenvale Hunt
6383	The Ashenvale Hunt
6384	Ride to Orgrimmar
6385	Doras the Wind Rider Master
6386	Return to the Crossroads
6387	Honor Students
6388	Gryth Thurden
6389	A Plague Upon Thee
6390	A Plague Upon Thee
6391	Ride to Ironforge
6392	Return to Brock
6393	Elemental War
6394	Thazz'ril's Pick
6395	Marla's Last Wish
6401	Kaya's Alive
6402	Stormwind Rendezvous
6403	The Great Masquerade
6421	Boulderslide Ravine
6441	Satyr Horns
6442	Naga at the Zoram Strand
6461	Blood Feeders
6462	Troll Charm
6481	Earthen Arise
6482	Freedom to Ruul
6501	The Dragon's Eye
6502	Drakefire Amulet
6503	Ashenvale Outrunners
6523	Protect Kaya
6541	Report to Kadrak
6542	Report to Kadrak
6543	The Warsong Reports
6544	Torek's Assault
6548	Avenge My Village
6566	What the Wind Carries
6567	The Champion of the Horde
6568	The Testament of Rexxar
6569	Oculus Illusions
6570	Emberstrife
6571	Warsong Supplies
6582	The Test of Skulls, Scryer
6583	The Test of Skulls, Somnus
6584	The Test of Skulls, Chronalis
6585	The Test of Skulls, Axtroz
6601	Ascension...
6602	Blood of the Black Dragon Champion
6603	Trouble in Winterspring!
6604	Enraged Wildkin
6605	A Strange One
6621	King of the Foulweald
6627	Test of Lore
6628	Test of Lore
6629	Kill Grundig Darkcloud
6641	Vorsha the Lasher
6681	The Manor, Ravenholdt
6721	The Hunter's Path
6761	The New Frontier
6762	Rabine Saturna
6844	Umber, Archivist
6845	Uncovering Past Secrets
6981	The Glowing Shard
7003	Zapped Giants
7383	Crown of the Earth
7541	Service to the Horde
7562	Mor'zul Bloodbringer
7563	Rage of Blood
7564	Wildeyes
7582	The Prison's Casing
7601	What Niby Commands
7602	Flawless Fel Essence
7603	Kroshius' Infernal Core
7623	Lord Banehollow
7624	Ulathek the Traitor
7625	Xorothian Stardust
7627	Wheel of the Black March
7628	Doomsday Candle
7637	Emphasis on Sacrifice
7638	Lord Grayson Shadowbreaker
7639	To Show Due Judgment
7640	Exorcising Terrordale
7641	The Work of Grimand Elmore
7645	Manna-Enriched Horse Feed
7646	The Divination Scryer
7648	Grimand's Finest Work
7667	Material Assistance
7670	Lord Grayson Shadowbreaker
7701	WANTED: Overseer Maltorius
7721	Fuel for the Zapping
7722	What the Flux?
7723	Curse These Fat Fingers
7724	Fiery Menace!
7727	Incendosaurs? Whateverosaur is More Like It
7728	STOLEN: Smithing Tuyere and Lookout's Spyglass
7729	JOB OPPORTUNITY: Culling the Competition
7730	Zukk'ash Infestation
7731	Stinglasher
7732	Zukk'ash Report
7733	Improved Quality
7734	Improved Quality
7790	River Ends
7791	A Donation of Wool
7792	A Donation of Wool
7793	A Donation of Silk
7794	A Donation of Mageweave
7795	A Donation of Runecloth
7798	A Donation of Silk
7799	A Donation of Mageweave
7800	A Donation of Runecloth
7802	A Donation of Wool
7803	A Donation of Silk
7804	A Donation of Mageweave
7805	A Donation of Runecloth
7807	A Donation of Wool
7808	A Donation of Silk
7809	A Donation of Mageweave
7811	A Donation of Runecloth
7813	A Donation of Wool
7814	A Donation of Silk
7815	Snapjaws, Mon!
7816	Gammerita, Mon!
7817	A Donation of Mageweave
7818	A Donation of Runecloth
7820	A Donation of Wool
7821	A Donation of Silk
7822	A Donation of Mageweave
7823	A Donation of Runecloth
7824	A Donation of Runecloth
7826	A Donation of Wool
7827	A Donation of Silk
7828	Stalking the Stalkers
7829	Hunt the Savages
7830	Avenging the Fallen
7831	A Donation of Mageweave
7833	A Donation of Wool
7834	A Donation of Silk
7835	A Donation of Mageweave
7836	A Donation of Runecloth
7839	Vilebranch Hooligans
7840	Lard Lost His Lunch
7844	Cannibalistic Cousins
7845	Kidnapped Elder Torntusk!
7846	Recover the Key!
7847	Return to Primal Torntusk
7849	Separation Anxiety
7850	Dark Vessels
7861	WANTED: Vile Priestess Hexx and Her Minions
7862	Job Opening: Guard Captain of Revantusk Village
7905	The Darkmoon Faire
7926	The Darkmoon Faire
8151	The Hunter's Charm
8153	Courser Antlers
8231	Wavethrashing
8233	A Simple Request
8234	Sealed Azure Bag
8235	Encoded Fragments
8250	Magecraft
8251	Magic Dust
8252	The Siren's Coral
8254	Cenarion Aid
8255	Of Coursers We Know
8256	The Ichor of Undeath
8273	Oran's Gratitude
8275	Taking Back Silithus
8276	Taking Back Silithus
8277	Deadly Desert Venom
8278	Noggle's Last Hope
8279	The Twilight Lexicon
8280	Securing the Supply Lines
8281	Stepping Up Security
8282	Noggle's Lost Satchel
8283	WANTED: Deathclasp, Terror of the Sands
8284	The Twilight Mystery
8285	The Deserter
8287	A Terrible Purpose
8304	Dearest Natalia
8306	Into The Maw of Madness
8308	Brann Bronzebeard's Lost Letter
8309	Glyph Chasing
8310	Breaking the Code
8318	Secret Communication
8320	Twilight Geolords
8321	Vyral the Vile
8323	True Believers
8365	Pirate Hats Ahoy!
8366	Southsea Shakedown
8410	Elemental Mastery
8411	Mastering the Elements
8412	Spirit Totem
8414	Dispelling Evil
8415	Chillwind Point
8416	Inert Scourgestones
8417	A Troubled Spirit
8419	An Imp's Request
8421	The Wrong Stuff
8423	Warrior Kinship
8424	War on the Shadowsworn
8460	Timbermaw Ally
8461	Deadwood of the North
8462	Speak to Nafien
8464	Winterfall Activity
8465	Speak to Salfa
8470	Deadwood Ritual Totem
8471	Winterfall Ritual Totem
8551	The Captain's Chest
8552	The Monogrammed Sash
8553	The Captain's Cutlass
8554	Facing Negolash
8922	A Supernatural Device
8923	A Supernatural Device
8924	Hunting for Ectoplasm
8925	A Portable Power Source
8928	A Shifty Merchant
8929	In Search of Anthion
8930	In Search of Anthion
8960	Bodley's Unfortunate Fate
8963	Components of Importance
8964	Components of Importance
8965	Components of Importance
8977	Return to Deliana
8978	Return to Mokvar
8986	More Components of Importance
8988	More Components of Importance
8997	Back to the Beginning
9051	Toxic Test
9052	Bloodpetal Poison
9063	Torwa Pathfinder
9364	Fragmented Magic
65593	Hearts of the Lovers
65597	The Binding
65601	Love Hurts
65602	What Is Love?
65603	The Binding
65604	The Binding
65610	Wish You Were Here
76156	Stalk With The Earthmother
76160	Stalk With The Earthmother
76240	Stalk With The Earthmother
78088	A Strange Artifact
78089	Advice From Stormwind
78090	A Second Opinion
78091	Earning Your Salt
78092	It Must Be Destroyed
78093	Return to Delgren
78124	Nar'thalas Almanac
78127	The Dalaran Digest
78142	Bewitchments and Glamours
78143	Secrets of the Dreamers
78145	Arcanic Systems Manual
78146	Goaz Scrolls
78147	Crimes Against Anatomy
78148	Runes of the Sorcerer-Kings
78149	Fury of the Land
78150	Friend of the Library
78261	The Horn of Xelthos
78270	Goblin Lockpicks
78676	The Eye of Bhossca
78823	Terror of the Desert Skies
78830	Terror of the Desert Skies
79007	... and that note you found
79008	... and that note you found
79092	Archmage Theocritus' Research Journal
79093	Rumi of Gnomeregan: The Collected Works
79095	The Apothecary's Metaphysical Primer
79096	Ataeric: On Arcane Curiosities
79097	Baxtan: On Destructive Magics
79192	Stepping Stones
79229	Highway Robbery
79235	On the Lam
79236	Cherry for Your Thoughts?
79242	No Honor Among Thieves
79358	Storm, Earth, and Fire
79360	Elemental Aid
79362	Grant's Shield
79363	Silvia's Sword
79364	Eyes on the Sky
79365	With Wind Beneath Your Wings
79366	Heed My Call
79442	The Tempest's Weapons
79535	Basilisks: Should Petrification be Feared?
79536	Greater Friend of the Library
79624	Anyone Can Cook
79677	A Quick Grocery Run
79678	Taste Testing
79939	The Broken Hammer
79940	A Lost Brother
79947	Geomancy: The Stone-Cold Truth
79948	Defensive Magics 101
79949	A Web of Lies: Debunking Myths and Legends
79950	Demons and You
79951	Mummies: A Guide to the Unsavory Undead
79952	RwlRwlRwlRwl!
79974	Wet Job
79975	Eagle's Fist
79976	This Must Be The Place
79980	Scramble
80411	The Talisman of Kazdor
80453	Best Laid Plans
80454	One Last Drop
80455	Biding Our Time
80526	Fool Me Twice
81762	Some Good News
81764	The Mysterious Merchant
81765	Elrick, Paladin of the Silver Hand
81790	Materials of Significance
81885	The Ritual
81900	The Burning Beast
81917	Chains That Bind
81919	Brought to Heel
81924	Wisdom of the Guardians
81944	A Newly Discovered Purpose...
81947	Sanguine Sorcery
81949	Legends of the Tidesages
81952	Everyday Etiquette
81953	Stonewrought Design
81954	Venomous Journeys
81955	A Mind of Metal
81956	Conjurer's Codex
82084	A Lesson in Literacy
82135	The Price of Hope
82208	Greater Friend of the Library
83934	Show Me the Money!
84135	Beach Bot
84137	Mechanical Romance
84138	Frosty Favors
84146	Red Bag Blues
84147	An Earnest Proposition
84148	An Earnest Proposition
84149	An Earnest Proposition
84150	An Earnest Proposition
84151	An Earnest Proposition
84152	An Earnest Proposition
84153	An Earnest Proposition
84154	An Earnest Proposition
84155	An Earnest Proposition
84156	An Earnest Proposition
84157	An Earnest Proposition
84158	An Earnest Proposition
84159	An Earnest Proposition
84160	An Earnest Proposition
84161	An Earnest Proposition
84162	An Earnest Proposition
84163	Just Compensation
84165	Just Compensation
84166	Just Compensation
84167	Just Compensation
84168	Just Compensation
84169	Just Compensation
84170	Just Compensation
84171	Just Compensation
84172	Just Compensation
84173	Just Compensation
84174	Just Compensation
84175	Just Compensation
84177	Just Compensation
84179	Anthion's Parting Words
84182	Anthion's Parting Words
84186	Anthion's Parting Words
84187	Anthion's Parting Words
84191	Anthion's Parting Words
84193	Anthion's Parting Words
84198	Saving the Best for Last
84211	Poacher's Den
84212	Bookin' it Back
84213	Rift Away
84318	Oi!
84319	Oh No Ye Don't!
84330	A Wee Bit O' Necromancy
84332	A Thane's Gratitude
84377	End of the Dark Horde
84394	Greater Friend of the Library
84395	Undead Potatoes
84396	Magma or Lava?
84397	Northern Kalimdor - A Comprehensive Guide
84398	A Study of the Light
84399	Ka-Boom!
84400	The Knight and the Lady
84401	Scourge: Undead Menace or Misunderstood?
84402	Necromancy 101
84414	Send Me On Me Way
86574	Stonetalon Supply Run
86576	Bloodfury Trinkets
86577	A Sampling of Putrescence
86585	Banner of the Fallen
86611	Stag Lord's Bauble
86612	Stag Lord's Bauble
86613	Excavation Tools
86614	Silver of the Waves
86615	Treaty Obligations
86616	Repurposed Totems
86620	Fledgling Rescue
86667	Snowbound
86746	The Legashi Threat
86752	Report to Rageroar
86757	Slowing the Orc Advance
86758	Twisting the Knife
86776	Ingredients for the Forge
86777	Master Feardred
86784	Sticks and Bones
86791	Missing Blackmaw Scouts
86792	Thinning Their Forces
86796	Later, Satyr
86797	Return to Rageroar
86798	Timbermaw Reinforcements
86799	Encroaching Corruption
86804	An Unlikely Source
86812	Transmuted Tincture
86813	Potential Panacea
86814	Blackmaw Counter-Offensive
86925	Toil and Trouble
86926	Felfire Burn, Cauldron Bubble
86927	Running Firewater
87288	Soft Saber Pelts
87295	Deflective Surface
87346	Chieftain Bloodmaw
87491	Spark of Freedom
87492	Uncanny Crystal
87494	Microcrystal Contamination
87760	Holy Diver
88756	Bring Back a Bang
88807	Slay the Spitelash
88809	Preserving Eldarath
88812	Reclaiming Ravencrest
88813	The Head of the Serpent
88821	Making Contact
88857	Saving a Sentinel
88884	Highborne Tablets
88917	Slithering Looters
89001	Home on the Range
89013	Gettin' Buzzed
89015	Deadliest Catch
89037	Murloc Thieves
89038	A Monumental Task
89053	Your Final Reward
89228	Winter Frontier Fishery
89470	Ill Tidings
90487	Ancient Allies
90647	The Staff of the Mountain
90702	Disturbed Grave
90750	More Work?
90789	Scalebeard
90854	Leather for Inclement Weather
90865	Eyes of the Watchers
90902	Rediscovering the Light
91208	Coming to Terms
91209	Continue Your Training
91282	A Second Home
91285	Murlocs at the Gates
91294	Touring the Grounds
91316	Making Repairs
91317	The Tarnished
91488	Home on the Range
91497	Seals of the Sin'dorei
91500	An Explosive Gambit
91531	Revenge Exacted
91538	Sin'dorei Tome of Summoning
91547	Sin'dorei Tome of Summoning
91548	Vek'zol
91564	Itching for a Fixing
91568	Long Walks on the Beach
91569	Blue Gold
91608	Gettin' Buzzed
91610	Winter Frontier Fishery
91611	Deadliest Catch
91685	Ley of the Land
91688	To the Summit of Eternity
91696	Open Season
91697	Meet the Elders
91698	Barkskin Breakout
91723	Delicate Instruments
91724	Delicate Instruments
91725	Stolen Enchanting Supplies
91732	Good Steel
91733	Downstream
91734	Remote Contact
91735	Remote Contact
91737	Remote Contact
91740	Croaky's Head
91741	Nibbled-On Book
91743	Rascally Rodents
91745	Mining Consultant
91746	Elmpaw's Head
91751	Rough Wolf Pelts
91752	The Big Picture
91753	An Enchanting Lesson
91754	Rub Some Dirt In It
91755	Leaves to Ligatures
91758	Follow That Kobold!
91770	Bark Bite
91772	Shhh! We're Hunting Kobolds
91775	Book Return
91777	Rare Books
91794	Flags of Our Forebears
91858	Diplomatic Incident
91859	A Curious Pair
91860	A Grim Fate
91861	Into Fenris Keep
91862	Lumina Windsinger
91877	Demon Hunter's Hunter
91881	The Western Post
91882	The Grand Alliance
91883	Spear of the Skylord
91920	Wild Eyes
91921	Return to Quinn (Again)
91923	Celastrus the Bitter
91952	The Source of the Corruption
92008	Premiere Parts
92009	Crate Expectations
92011	Rubble Rummage
92014	Fox Hole
92015	Area Denial Skunks
92016	Rootwork
92017	Cleansing Winds
92020	Hol'anyee's Big Book of Big Lizards
92064	Tree Free
92065	Blackmaw Reclamation
92066	The Twin Bears
92069	Claws That Rend, Tusks that Gore
92070	A Lost Memento
92100	Anywhere But Here
92101	Lifted by Legacy
92102	Praise
92109	My First Alchemy Set
92110	My First Real Potion
92111	Of Friend and Fur
92124	Book Inventory
92147	Highfeather Helper
92169	Paying Back the Pact
92171	Taking to New Heights
92189	Back to the Grind
92317	Stolen Life
92328	Siegecraft
92329	Drum Up Trouble
92335	Ashes of the Legion Ascent
92343	Get to the Roots of It
92344	Get to the Roots of It
92345	Beneath Nordrassil
92346	Beneath Nordrassil
92415	Remember That I Love You
92432	An Alarming Request
92433	Now We're Cooking
92434	Blood in the Streets
92446	Head Scratcher
92449	Blight No More
92456	A Green Sample
92457	Starving Arcane
92458	Heart of Disruption
92459	Friend of the Kirin Tor
92460	Coming of Age
92461	Harmony in Balance
92462	Infestation Investigation
92463	The Cirrusfly Queen
92464	Elemental Unrest
92465	Agitators
92466	Call of Earth
92467	Call of Earth
92468	Call of Earth
92469	Return to Rorian
92470	Foul Matriarch
92471	Aetheen of the Gales
92472	The Next Step
92473	Aggressive Encroachment
92474	Falling With Style
92479	A Scribbled Letter
92481	A Student of the Arcane
92482	The Way of the Hunter
92483	At Home in the Shadows
92484	Embracing the Elements
92485	A Student of Nature
92489	Power Overwhelming
92500	A Bit of the Sky
92514	Welcome to Shen'dar Village
92515	The Problem With Prideclaws
92516	Hippogryph Harassment
92517	The Criminal Element
92519	Ward Restocking
92528	Among the Faithful
92529	Falaath Village
92532	The Warrior's Path
92533	Twisted Tools
92544	Al'Aketh Thugs
92550	Havoc in the Highlands
92551	Stolen Supplies
92553	Restocking the Larders
92579	To Valanaar
92591	Final Death
92592	Final Death
92593	Avalanche of Corruption
92594	Kindling, Kinda
92595	The Windshapers
92596	The High Order
92597	Reading the Leylines
92598	The Gift of Skysight
92609	Feathers in Flight
92612	Aid from Moonglade
92640	Desperate Times
92642	Disrupting Logistics
92643	The Turncoat
92644	Unfortunate News
92645	Breaking the Breaker
92646	Confront Lorthuna
92679	Blood Tithe
92682	Make Yourself Useful
92683	Flutterfly Dust
92684	Ornery Ornery Galestriders
92685	The Hills Have Eyes
92693	Standing Our Ground
92698	What Is My Purpose?
92699	The Supreme Magister
92700	The Grand Skyseer
92701	To Valanaar
92702	Branch Out
92703	Deliver the News
92706	WANTED: Bruuz
92707	The Giant in the Den
92708	A Grand Adventure
92709	A Grand Adventure
92727	The Missing Scholar
92741	Unwelcome Visitors
92742	Testing the Wells
92743	A Conqueror's Crown
92744	Murloc Gills
92745	The State of the Mines
92747	Moonbrook Espionage
92748	Explosive Consultation
92750	Detonation at a Distance
92751	Detonation at a Distance
92752	Explosive Consultation
92753	Destruction in Deadmines
92754	A New Need for Shadow Protection
92814	I Need a Tailor
92817	Leather Technique
92818	Big, No, MASSIVE Iron Axes
92819	Destruction in Deadmines
92833	Ve'han's Fall
92834	Avenged Tenfold
92840	Catching Wind
92841	Valley of Bones
92842	A Cousin Abroad
92844	Mountain of Bones
92846	Outcast Necromancers
92847	Corrupting Tears
92849	The Missing Scholar
92850	The Missing Scholar
92858	WANTED: Ohk'zi
92859	Shroud of the Winter Wilds
92860	In Service of Zephras
92867	Ground to Keep
92871	In Service of Zephras
92872	Dutiful Steps
92873	Proof of Concept
92878	Lost for Words
92880	Return to Valanaar
92881	The High Elder's Request
92893	No Mercy for the Weak
92894	Bone Raising
92909	Harvesting the Harvesters
92910	Harvesting the Harvesters
92911	Harvesting the Harvesters
92914	Strange Pylons
92947	Making Our Move
92959	The Dying Ancients
92960	Siphoned Ephemeral Essence
93016	A Brief History Lesson
93030	The Knight of Mourning
93034	Valley of Bones
93035	Ravaging Ravagers
93036	Infiltrating the Cult
93037	Outing Outcasts
93041	Facing the Truth
93044	A Cleansing Cry
93045	Test Your Theory
93058	Saving Our Own
93062	Bone Burying
93065	Prepare for Battle
93066	Bristleback Retreat
93072	Long-Term Solutions
93089	What Comes Next
93090	What Comes Next
93122	Checking Things Out
93125	Going Home
93127	Summit Sentries
93128	Khan Jehn
93129	Threat of Starvation
93159	The Strange Hermit
93160	The Forest's Bounty
93165	Mercy Falls on Deaf Ears
93172	Free the Hollows
93176	My Little Friends
93188	Return to Orgrul
93196	Khan Jehn
93197	Mending Communications
93224	Carved Centaur Totems
93225	Carved Centaur Totems
93226	Buying Friendship: Magram
93227	Buying Friendship: Gelkis
93269	Top of the Post
93317	Crab Season
93318	WANTED: Vulgara the Insatiable
93319	Pilfered Windstones
93320	Tower Defense
93341	Forlorn Gardens
93362	What They've Done to My Peonies
93383	Contents Under Pressure
93394	Meeting the Magister
93404	Rot and Regret
93406	Unfrozen Deliveries
93407	A Thorn in the Paw
93422	Blackthorne Blackout
93429	Blood of My Blood
93430	Taking the Bait Back
93443	Lost Shipping Crate
93444	Bait the Beast
93450	Phantasmal Problems
93461	Welcome to Shen'dar Village
93464	The Visiting Mage
93465	Notes on Draenethyst
93510	Wake Memories
93521	Challenger of the Gods
93546	Spectral Iron Ore
93547	A Thorny Solution
93551	Praise
93552	Harvesting Windstones
93567	Ends Meet
93584	Cult Closure
93585	This Light of Mine
93594	Word of the Woods
93601	Passing the Blame
93604	Agamaggan's Blood
93606	Not on Squealing Terms
93615	Kits and Cats
93617	Prey and Predator
93663	Lost in Transit
93678	Abridged Notes on Draenethyst
93679	Visions of Another
93680	Key to the City
93684	The Found One
93685	To Serve Kum'isha
93735	The Broken Construct
93736	Unwelcome Spirits
93737	The Broken Construct
93738	The Broken Construct
93739	Exploring the Horde
93740	Blood for Blood
93746	A Firm Response
93747	Violence Into Verdure
93759	The Bounty of Nature
93773	The Pact
93786	A Message in Blood
93787	Food for the Taking
93788	Borrowed Blades
93791	Speak with Belann
93797	Boughs in the Wind
93825	Barkbound Blessings
93826	Deal Dread to Deadwood
93827	Windswept Wards
93828	Herbs of the Hollow
93830	Water of Hyjal
93831	Sweetpaw Jam
93832	Shatter the Stonewatchers
93833	Wicked Wisdom
93834	Burrow Beetles
93835	Confront Lorthuna
93836	The Fate of Zephras
93848	Work Well Done
93862	Crate Return
93926	The Western Watch
93927	A Last Request
93948	Deliver the Signet
93949	Bugged
93951	A Little Beauty
93952	Balance Through Strength
93958	The Inner Sanctum
93963	Exploring the Alliance
94003	The Skybreaker Bulwark
94006	The Great Ursera Spirit
94007	Taming the Beast
94013	Taming the Beast
94050	Training the Beast
94369	The Fate of Zephras
94373	Call of Earth
94374	Call of Earth
94375	Call of Earth
94399	Ravasaur Provisions
94411	Meddlesome Mages
94413	A Magical Affront
94414	The Anchors of Zephras
94427	A Lesson in Divinity
94434	A Lesson in Divinity
94435	A Lesson in Divinity
94436	A Lesson in Divinity
94438	A Lesson in Divinity
94440	A Lesson in Divinity
94441	A Lesson in Divinity
94449	Call of Fire
94465	Call of Fire
94466	Call of Fire
94467	Call of Fire
94468	Call of Fire
94479	One Person's Trash
94483	Show Them How It's Done
94484	Unnerving Silence
94485	Tears of the Lady
94486	Feathers for Binding
94487	Unwanted and Unworthy
94488	The Ties That Bind
94489	The Wounds of Betrayal
94490	Ripped Missive
94491	The Fate of the Den
94493	A Sacrifice in Vain
94494	Call of Water
94495	Call of Water
94497	Call of Water
94499	Call of Water
94500	Call of Water
94501	Call of Water
94502	Call of Water
94503	Call of Water
94504	Barkskin Beginnings
94505	Call of Water
94568	The Cult's True Plans
94614	Freshwater Fiends
94615	Foal Play
94617	Coyote Huntin'
94618	Wheeler's Fleeing Steeds
94638	Strength and Mercy
94773	Divine Grace
94774	Divine Grace
94782	The Western Post
94789	Call of Air
94792	Taming the Beast
94793	Training the Beast
94817	Confounding Flash
94819	Contingency Plan
94824	Confounding Flash
94829	What We Lost
94832	Belle's Ring
94841	Lost Shipping Crate
94842	Unsavory Plant Food
94843	From Seed to Sprout
94857	If a Tree Falls, and No One Hears...
94858	All That's Left
94863	Taming the Beast
94864	Taming the Beast
94872	Buying Friendship: Magram
94873	Buying Friendship: Gelkis
94879	Scraps of Knowledge
94881	Curious Trinkets
94884	An Unsettling Discovery
94885	Field Marshal's Log
94890	Bring Me His Head
94891	News to Farholde
94894	The Twilight Threat
94895	Lost Shipping Crate
94896	Aid For The Refugees
94897	The Fate of a Loved One
94911	Child of Nature
94912	Child of Nature
94913	Moonglade
94914	Moonglade
94926	Drop the Hammer
94929	Deliver the Second Shipment
94930	Lost Shipping Crate
94931	Stolen Saws
94946	The Magical City of Dalaran
94947	Welcome to Azeroth
94963	Biting the Hand
94968	Eye of Mugg
94971	A Paladin's Steed
94972	Tome of Twilight
94974	Key Ingredients
94975	A Token of Vengeance
94978	Taming the Beast
94979	Taming the Beast
94980	Krol'dok Moulding
94981	Key Ingredients
94982	Eye of Mugg
94983	Twilight Mementos
94997	Lingering Essence
94998	Curios of Curiosity
95006	Stolen Power
95026	Blight No More
95027	Feathers in Flight
95034	The Debt
95036	A Moon-Kissed Blade
95041	Data Hoarders
95059	Frazzlespark's Crate
95062	Frazzlespark's Crate
95065	Fishin' Time
95107	Deeproar Down
95108	Mystic Mix
95111	An Underrated Talent
95118	Saltwater Savages
95119	Unfriendly Competition
95121	A Taste of the Sea
95122	Unchecked Expansion
95123	A Blast Ye Scurvy Dogs!
95124	Admiral Lamora
95125	Ott's Masterwork
95126	The Moonsilver Blade
95140	Old Fire-Eye
95141	Report to Rog'mar
95143	Finding Tan'jani
95144	Overseas Delivery
95156	Stuff 'Em and Stick 'Em
95161	Remember That I Love You
95165	See Ya, Scallywags!
95184	The Sharpest of Blades
95189	Crest of Lordaeron
95194	Our Man in Theramore
95196	Watch Yer Back
95198	The Return of the King?
95212	Never Saddle on Quality
95213	Stolen Blasting Powder
95214	Stolen Blasting Powder
95217	The Quarry's Smith
95218	More of the Same
95219	From Port to Port
95248	To the Summit of Eternity
95254	WANTED: Trapclaw
95260	Terrors From the Deep
95264	Shaw Needs To Know
95267	The Monster Surfaces
95273	Water of Hyjal
95283	The Missing Kor'kron
95284	The Elite of the Elite
95285	Right Place, Wrong Time
95288	Smuggler's Paradise
95293	Smuggler's Special
95295	I Know a Guy
95296	Shipping and Handling
95314	That Shadowvale Green Elixir
95315	The Riverglades Report
95316	The Experimental Method
95317	Notation, Notation, Notation
95318	Taste of Ash
95319	Crystalline Collection
95320	A Curious Question
95322	Get the Goods
95325	We've Been Robbed!
95326	The Big Payback
95327	All's Well That Ends Well
95328	Whispering Horror Residue
95330	Love Thy Neighbor
95349	The Earthen Ring
95350	Welcome to Azeroth
95378	The Hydra's Head
95379	A Revenge So Sweet
95380	A Prolific Source
95428	Clugfist's Decree
95494	Bruised Pride and Lion Hides
95495	The Hermit Tanner
95507	Vrang's Game
95508	Unwelcome Guests
95511	Your First Feline Friend
95534	Strahnbrad Mystery
95561	Apple of My Eye
95562	Cut Off the Heads
95568	Seeds for a New Season
95569	Hope for Hatchlings
95603	Bats in the Belfry
95611	Rites of Respect
95613	Keeping the Light On
95615	In Memoriam
95621	Trouble in the Valley
95642	Abominable Magics
95643	Indiscriminate Purge
95646	Horrors in the Highland
95663	Dragonmaw Rumors
95682	Open the Maw
95697	Changing Tastes
95737	Seeking Caitlin
95748	#95748
95753	Challenge of the Desert Wolf
95766	Fine Feathered Friend
95769	Threading a Solution
95770	Locating the Lost City
95773	Enemies in the Water
95774	Her Name Is Olgra
95775	The Drowned City
95776	The Only Good Brinescale...
95786	An Acquaintance in Southshore
95787	Take Two With Water
95788	Magics of the Drowned City
95789	Shady Saltseers
95791	The Saltseer Captain
95793	Stemming the Demon Tide
95798	The Web of Magic
95799	Findings for the Explorer's League
95803	A Token of Good Faith
95805	Grace of An'she and Mu'sha
95810	Lost Relic Carry
95882	WANTED: Scoutmaster Vargas
95883	The Tortured Soul
95884	The Offering Stone
95885	The Offering of Blood
95913	Fit for a Princess
95924	Panic at the Digsite
95925	Mapping the Way Forward
95926	The Dark Crystal
95928	Crystalline Elements
95943	Foreman's Plight
95951	Fetch 'n' Fletch
95955	Stick 'Em
95961	Stepped Out
95981	Watching the Roads
95982	Not My Circus
95991	WANTED: Ghostmaw
95992	WANTED: Ghostmaw
95998	The Great Outdoors
95999	WANTED: Incinerator Gar'im
96003	Drawing Down the Malevolent
96009	High Stakes
96010	Fragments of the Pylons
96016	The Tempest's Weapons
96018	Powering the Pylons
96025	As the Crow Flies
96031	Camping 101: Leatherworking
96044	Camping 101: Blacksmithing
96045	Camping 101: Alchemy
96046	Camping 101: Mining
96047	Camping 101: First Aid
96050	Camping 101: Fishing
96055	Camping 101: Herbalism
96056	Camping 101: Skinning
96057	Camping 101: Tailoring
96058	Camping 101: Engineering
96059	Camping 101: Enchanting
96060	Tempered Expectations
96075	In Demand - Blackrock Legal Records
96077	Belle's Ring
96078	A Tale Spun Around the Fire
96081	Wound Dressings
96084	Something's in the Water
96085	Upstream Contamination
96088	In Demand - Titan Relics
96101	The Great Outdoors
96102	Camping 101: Tailoring
96107	Feathers for Fletching
96108	Poison Tips
96125	In Need of Relief
96130	Chakuyak
96131	An Oldstone But An Old Friend
96135	Heed My Call
96136	Call of Air
96137	Ira's Dagger
96138	Merrick's Bow
96139	The Valor Family
96145	Past Wing and Claw
96204	The Windshaper's Wrath
96209	The Ancient, Orokai
96222	Khan Hratha
96241	Talkin' bout Toxins, Mon
96246	Blackmaw Pouches
96252	Tarnished Treasures
96255	Amalgamated Marrow
96259	Defending the Dead
96260	Stronger than Steel
96261	The Broodmother
96262	Prickly Pinecones
96264	Elemental Aid
96296	Fetid Corruption
96301	Power Wash
96302	Arch Absolution
96303	Memory Mist
96321	The Dying God
96322	A Revenge Now Bitter
96332	A Little Payback
96334	Blood Red Bandanas
96339	Legacy Reward: Replica Ironforge Air Rifle
96376	State Secrets
96379	State Secrets
96381	A Bit of Wet Work
96390	Nip 'Em in the Bud
96391	Underground Map
96392	Farsen's Watch
96408	A Visitor to Dun Morogh
96435	A Fitting End
96438	Battle at the Mannoroc Coven
96449	Aeonas's Secret Refuge
96476	In Search of Aeonas
96494	Gathering Storm
96529	A Shaw Deal
96550	Battle Recall
96558	Soldier's Solace
96559	Supply Drop
96603	Unstable Magic
96604	The Great Outdoors
96605	The Great Outdoors
96606	The Great Outdoors
96607	The Great Outdoors
96608	The Great Outdoors
96609	A Taste of Home
96616	Herbs for the Bruised and Weary
96622	A Rest Without Pain
96626	Camping 101: Cooking
96627	The Adventurer
96628	The Adventurer
96629	Camping 101: Cooking
96630	The Adventurer
96634	Camping 101: Cooking
96638	The Adventurer
96646	Camping 101: Cooking
96652	The Adventurer
96655	Camping 101: Cooking
96656	The Adventurer
96658	Camping 101: Cooking
96659	The Adventurer
96661	Camping 101: Cooking
96666	Burrow Bonding
96674	Ewe Wandered Off
96676	Unsealing Blackthorne Pact
96770	The Witch Doctor's Head
96771	Vengeance of the Highborne
96772	The Dragon's Journal
96773	The Coldbringer's Eye
96774	Ancient Gurubashi Idol
96775	Zum'rah's Head
96776	An'she's Radiance
96779	Syndicate Sabotage
96781	What's the Big Idea?
96782	Covert Extraction
96783	A Way In
96784	Master of Disguise
96785	Ain't No Telling
96786	The Syndicate Sting
96796	Woods Workshop
96797	The Orphan
96798	Into the Darkness
96799	A Heavy Responsibility
96800	Past Due
96811	Escaping the Shadows
96812	Thicker Than Water
96821	Legging It
96822	For Honor
96825	This Fruit Could Bite Back
96830	Farsight Guided
96833	Venom Maws
96873	A Pain in the Neck
96874	This Is Spinal Axe
96876	Ukor's Lost Pack
96877	Halikor's Hoof
96895	The Argent Emissary
96896	A Righteous Cause
96897	The Cult of the Damned
96898	Remnants of War
96899	Bandarion Keep
96912	Field of Honor: Week 1
96913	Field of Honor: Week 2
96914	Field of Honor: Week 3
96930	The Capricious Corvid
96931	Heading Up the Mountain
96939	The Balance of Life and Death
96957	Bone Sweet Bone
96959	Blademaster's Bonfires
96964	A Clever Creature
96971	To Outfox a Demon
96978	Violent Venison
96979	Sacred Refreshment
96982	Your First Riding Kodo
96983	Yashiro's Windwalk
96984	Heart of Disruption
96986	The Grave Knight
96988	Source of Power
96989	Your First Riding Raptor
96991	Trail Assist
96992	Resupply
96994	Your First Riding Wolf
96996	Your First Riding Galestrider
96997	A Steed in Death as They Were in Life
96998	Tribal Colors
96999	Wrap Return
97000	Grain of Memory
97001	Sawyer's Legacy
97003	Chol'aruk the Ravener
97005	Chol'aruk the Ravener
97006	Notarized Claim
97007	Wood Remains
97009	Maerion's Misery
97010	Blind Vengeance
97017	Your First Riding Ram
97018	Learning to Ride
97022	Report to Danitha
97045	Your First Horse
97046	Your First Mechanostrider
97047	The Cook in the Cage
97048	Returning to Port
97049	Essence of Seeping Slimes
97074	Learning to Ride
97119	Now We're Cooking
97130	Ancient Gurubashi Secrets
97168	Material Assistance
97169	The Darkreaver Menace
97170	Learning to Ride
97171	Your First Horse
97173	Blackmaw Magic
97174	A Worthy Endeavor
97175	Due Sacrifice
97176	Exorcising Terrordale
97177	Acts of Mercy
97178	Ott of Tarren Mill
97179	Collection of Goods
97180	Ott's Finest Work
97184	The Divination Scryer
97186	Manna-Enriched Horse Feed
97188	Learning to Ride
97194	Learning to Ride
97196	The Coldbringer's Eye
97197	Fragment of the Firelands
97198	Blackmaw Magic
97200	Learning to Ride
97203	Learning to Ride
97204	Learning to Ride
97205	Learning to Ride
97220	Philmor's Favor
97222	Gatehouse Goods
97223	Bloodtalon Matriarch
97225	Forgotten Loa Idols
97234	Reading Room
97236	Fang of Githyiss
97237	Shelf Picked
97242	Yelmak's Medley
97243	Call of Fire
97244	Call of Fire
97245	Call of Fire
97246	Meal Appeal
97249	Favorite Food
97250	Wrongly Blamed, Justly Corrected
97253	Parts and Pieces
97257	Call of Fire
97263	Your Package Has Arrived
97264	Shardtooth Pulling
97265	Hate the Hatefury
97275	Whuut's the Rush
97277	Grund and Gozwin
97279	Wayward Weapons
97281	A Simmering Storm
97282	Stormy Potential
97284	Vahlarriel's Vengeance
97286	Research Access
97287	Shrewd Negotiations
97289	Unending Torment
97290	Unending Torment
97291	Unending Torment
97292	Unending Torment
97319	A Cousin Abroad
97326	Rocks to Rests
97327	Blackmaw Pouches
97328	Anything of Value
97329	Where's the Key?
97331	Zimmix's Great Escape
97332	Twice Misplaced Trust
97378	Mirrorscale
97386	The Offense of Grom'gol
97403	Two-Headed Ravagers
97404	Too Bad to Bear
97405	Noise Complaints
97411	An Earnest Proposition
97412	Just Compensation
97413	Anthion's Parting Words
97420	Reduce, Reuse, Reconcile
97447	An Earnest Proposition
97448	Just Compensation
97453	Weed Whacked
97485	Traditions of the Bluff
97490	Halt the Hail
97530	Dunemaul Dues
97534	Gritty Business
97536	Gnomish Garbage
97538	Pigments for Paints
97539	Silky Sutures
97540	Oasis
97558	Hides for the Forsaken
97617	Safety Checks
97663	Supplies and Studies
97883	End of the Dark Horde
97891	Prompt Potion Runner
97894	Business in Auberdine
97899	Camping 101: Alchemy
97900	Camping 101: Blacksmithing
97901	Camping 101: Enchanting
97902	Camping 101: Engineering
97903	Camping 101: First Aid
97904	Camping 101: Fishing
97905	Camping 101: Herbalism
97906	Camping 101: Leatherworking
97907	Camping 101: Mining
97908	Camping 101: Skinning
97914	Expanding Horizons
97915	Camping 101: Alchemy
97916	Camping 101: Blacksmithing
97917	Camping 101: Enchanting
97918	Camping 101: Engineering
97919	Camping 101: First Aid
97920	Camping 101: Fishing
97921	Camping 101: Herbalism
97922	Camping 101: Leatherworking
97923	Camping 101: Mining
97924	Camping 101: Skinning
97925	Camping 101: Tailoring
97926	Making Do
97927	Camping 101: Alchemy
97928	Camping 101: Blacksmithing
97929	Camping 101: Enchanting
97931	Camping 101: First Aid
97932	Camping 101: Fishing
97933	Camping 101: Herbalism
97934	Camping 101: Leatherworking
97935	Camping 101: Mining
97936	Camping 101: Skinning
97938	Camping 101: Alchemy
97939	Camping 101: Blacksmithing
97940	Camping 101: Enchanting
97941	Camping 101: Engineering
97942	Camping 101: First Aid
97943	Camping 101: Fishing
97944	Camping 101: Herbalism
97946	Camping 101: Leatherworking
97948	Camping 101: Mining
97949	Camping 101: Skinning
97950	Camping 101: Tailoring
97951	Camping 101: Alchemy
97952	Camping 101: Blacksmithing
97953	Camping 101: Enchanting
97954	Camping 101: Engineering
97955	Camping 101: First Aid
97956	Camping 101: Fishing
97957	Camping 101: Herbalism
97958	Camping 101: Leatherworking
97959	Camping 101: Mining
97960	Camping 101: Skinning
97961	Camping 101: Tailoring
97963	Camping 101: Alchemy
97964	Camping 101: Blacksmithing
97965	Camping 101: First Aid
97967	Camping 101: Fishing
97968	Camping 101: Herbalism
97969	Camping 101: Leatherworking
97970	Camping 101: Mining
97971	Camping 101: Skinning
97972	Camping 101: Tailoring
97973	Camping 101: Tailoring
97977	Nature's Call
97979	The Goddess Provides
97985	Thundering Hearts
97987	Stormwind's High Order
97988	Orgrimmar's Windshapers
98013	Swelling Forces
98021	Journey to Sentinel Hill
98024	Journey to the Crossroads
98025	WANTED: Jai'vhanel
98027	Gleaming Crescent Necklace
98028	Baron Marinous
98042	It's All Fun and Games Until...
98046	Crown of the Earth
98059	Hillsbrad's Hoard
98065	Crown of the Earth
98067	Eyes of the Sentinels
98069	Stolen Freewind Supplies
98070	Stop the Screeching
98071	Brewer's Trade
98072	Crocs of the Sky
98093	Field to Clear
98094	Scout Support
98095	Valuable Vantages
98096	Sisters In Duty
98155	Pristine Pesterhide Pelts
98156	Packaged Pristine Pelts
98189	Return the Statuette
98190	A Friend of the Family
98191	A Friend of the Family
98192	Skin Careful, Skin Sharp
98197	Spoils of War
98203	Witch Doctor Ti'ik
98205	Whelps are the Worst!
98208	Bloom of the Heavens
98209	Bloom of the Heavens
98215	Dragon Scales, Post Burnt Tails
98216	Understanding Our Present
98219	The Shamed Lieutenant
98221	From the Ashes
98223	Old Habits
98230	This Land Was Their Land
98231	Active Ingredient
98233	Sword in the Slime
98240	Crimson Crate Delivery
98245	Razormaw Needling
98246	Trying Times
98251	Never Coming Back
98252	A Void Path
98282	Alchemical Hazards
98283	Carnage
98284	Camping 101: Enchanting
98285	Camping 101: Engineering
98286	Camping 101: Enchanting
98291	Death to the Dragonmaw
98293	Forced Disarmament
98297	Stopping the Cycle
98298	Arugal's Folly
98299	Stop the Spread
98300	Word to Ironforge
98310	Gleaning Our Future
98313	For Further Study
98319	Secure the Mountain
98321	Flintfire's Shipment
98322	Secure the Mountain
98323	Secure the Mountain
98325	Blood and Thunder
98326	Frosthowl
98340	The Great Cat Spirit
98341	The Great Windborne Cat Spirit
98342	The Great Cat Spirit
98362	To Thunder Bluff
98386	Alther's Mill
98387	Blackrock Blockade
98389	A Light in the Darkness
98391	The Sisterhood of Elune
98392	Darkness in the Glade
98393	The Great Cat Spirit
98394	The Great Cat Spirit
98396	The Great Cat Spirit
98397	To Darnassus
98398	The Oracle Tree
98403	Twisted Hatred
98404	The Great Windborne Cat Spirit
98405	The Great Cat Spirit
98407	Show of Force
98417	Vengeful Trail
98418	Shared Fury
98423	The Treaty of Understanding
98424	Fizsprocket's Notes
98427	Ceasing Operations
98430	The Longwalkers
98435	Thunderhorn's Report
98459	A Lack of Virtue
98461	Unrequited Love
98462	Shroud of the Winter Wilds
98463	Talk of the Town
98477	Unstable Magic
98512	Al'Aketh Assassins
98545	Leonid's Letter
98574	Hallowed Memorandum
98575	Tainted Tablet
98576	Glyphic Parchment
98581	Archaic Rune
98601	A Difficult Path
98731	Blessings of the Great Cat Spirit
98738	Blessings of the Great Windborne Cat Spirit
98739	Blessings of the Great Cat Spirit
98815	Highland Hides
98824	Prehistoric Prism
98887	Conflict at Darkspear Islands
98889	Conflict at Darkspear Islands
98891	Conflict at Darkspear Islands
98893	Conflict at Darkspear Islands
98895	Darkspear Islands Clash
98897	Darkspear Islands Clash
98899	Darkspear Islands Clash
98901	Darkspear Islands Clash
98903	The Battle for Darkspear Islands!
98904	The Battle for Darkspear Islands!
98905	The Battle for Darkspear Islands!
98906	The Battle for Darkspear Islands!
98907	The Battle for Darkspear Islands!
98908	The Battle for Darkspear Islands!
99046	The Lost Runner
99047	Not Dead Yet
99048	A Missing Hand
99049	Threat from Below
99050	The Great Tree Provides
99051	Threat from Below
99052	Threat from Below
99053	Escaping Ban'ethil
99073	Easing Suffering
99079	Longwalker Malah
99080	Drive Them Out
99081	Grim Tidings
99082	The High Chieftain
99101	Our Ancient Enemy
99108	Sparring Match
99123	Lost in the Shadows
99127	A Net Disaster
99128	Slimy Menace
99129	A Man About a Murloc
99130	An Enticing Offer
99131	Baited for Success
99134	Discipline
99141	Patience
99142	Tomb Weed
99143	Bottles and Baubles
99144	Seeking Refuge
99152	As Above, So Below
99153	The One That Got Away
99156	Rear Guard Patrol
99158	Dawn in the Mountains
99159	Finding Warmth
99160	Rime's Wrath
99161	Rime's Wrath
99162	Treacherous Cold
99187	The Reliquary of Tyr
99193	A Donation of Mageweave
99194	A Donation of Runecloth
99196	A Donation of Wool
99198	A Donation of Mageweave
99199	A Donation of Runecloth
99202	Swift as the Wind
99203	Swift as the Wind
99204	Swift as the Wind
99205	Swift as the Wind
99208	Swift as the Wind
99209	Swift as the Wind
99210	An Epic Ride
99214	An Epic Ride
99215	An Epic Ride
99217	An Epic Ride
99257	A Heart of Crystal
99258	Mana Mania
99260	Fillion's Mission
99411	Kyle's Gone Missing!
99435	The Great Masquerade
99670	Return to Jereman
]]
ns.NAMES.n = [[
3	Flesh Eater
6	Kobold Vermin
36	Harvest Golem
38	Defias Thug
40	Kobold Miner
46	Murloc Forager
48	Skeletal Warrior
68	Stormwind City Guard
80	Kobold Laborer
92	Rock Elemental
93	Centaur
94	Defias Cutpurse
95	Defias Smuggler
97	Riverpaw Runt
98	Riverpaw Taskmaster
114	Harvest Watcher
115	Harvest Reaper
117	Riverpaw Gnoll
118	Prowler
121	Defias Pathstalker
122	Defias Highwayman
124	Riverpaw Brute
126	Murloc Coastrunner
127	Murloc Tidehunter
167	Morhan Coppertongue
171	Murloc Warrior
196	Eagan Peltskinner
197	Marshal McBride
198	Khelden Bremen
202	Skeletal Horror
203	Skeletal Mage
205	Nightbane Dark Runner
206	Nightbane Vile Fang
210	Bone Chewer
212	Splinter Fist Warrior
213	Starving Dire Wolf
215	Defias Night Runner
219	Groundskeeper Lomar
228	Avette Fellwood
232	Farmer Ray
233	Farmer Saldean
234	Gryan Stoutmantle
235	Salma Saldean
237	Farmer Furlbrow
238	Verna Furlbrow
239	Grimbooze Thunderbrew
240	Marshal Dughan
241	Remy "Two Times"
244	Ma Stonefield
246	"Auntie" Bernice Stonefield
247	Billy Maclure
248	Gramma Stonefield
251	Maybell Maclure
252	Tommy Joe Stonefield
253	William Pestle
257	Kobold Worker
261	Guard Thomas
263	Lord Ello Ebonlocke
264	Commander Althea Ebonlocke
265	Madame Eva
266	Wiley the Black
267	Clerk Daltry
268	Sirra Von'Indi
272	Chef Grual
273	Tavernkeep Smitts
276	Viktori Prism'Antras
278	Sara Timberlain
279	Morgan Pestle
285	Murloc
288	Jitters
289	Abercrombie
294	Marshal Haggard
295	Innkeeper Farley
297	Caretaker Folsom
302	Blind Mary
311	Sven Yorgen
313	Theocritus
328	Zaldimar Wefhellt
331	Maginor Dumas
332	Master Mathias Shaw
338	Mazen Mac'Nadir
341	Foreman Oslow
342	Martie Jainrose
343	Chef Breanna
344	Magistrate Solomon
346	Barkeep Daniels
349	Corporal Keeshan
352	Dungar Longdrink
375	Priestess Anetta
376	High Priestess Laurena
377	Priestess Josetta
379	Darcy
381	Dockmaster Baren
382	Marshal Marris
383	Jason Mathers
384	Katie Hunter
392	Captain Grayson
415	Verner Osgood
422	Murloc Flesheater
423	Redridge Mongrel
424	Redridge Poacher
426	Redridge Brute
429	Shadowhide Darkweaver
430	Redridge Mystic
431	Shadowhide Slayer
432	Shadowhide Brute
433	Shadowhide Gnoll
434	Rabid Shadowhide Gnoll
435	Blackrock Champion
437	Blackrock Renegade
440	Blackrock Grunt
442	Tarantula
445	Redridge Alpha
446	Redridge Basher
449	Defias Knuckleduster
452	Riverpaw Bandit
453	Riverpaw Mystic
456	Murloc Minor Oracle
458	Murloc Hunter
459	Drusilla La Salle
460	Alamar Grimm
461	Demisette Cloyce
464	Guard Parker
466	General Marcus Jonathan
467	The Defias Traitor
469	Lieutenant Doren
474	Defias Rogue Wizard
475	Kobold Tunneler
476	Kobold Geomancer
478	Riverpaw Outrunner
480	Rusty Harvest Golem
482	Elling Trias
483	Elaine Trias
485	Blackrock Outrunner
491	Quartermaster Lewis
500	Riverpaw Scout
501	Riverpaw Herbalist
504	Defias Trapper
505	Greater Tarantula
513	Murloc Netter
514	Smith Argus
515	Murloc Raider
517	Murloc Oracle
523	Thor
524	Rockhide Boar
531	Skeletal Fiend
533	Nightbane Shadow Weaver
539	Pygmy Venom Web Spider
545	Murloc Tidecaller
548	Murloc Minor Tidecaller
565	Rabid Dire Wolf
568	Shadowhide Warrior
570	Brain Eater
576	Watcher Ladimore
578	Murloc Scout
580	Redridge Drudger
588	Bloodscalp Scout
589	Defias Pillager
590	Defias Looter
595	Bloodscalp Hunter
597	Bloodscalp Berserker
604	Plague Spreader
615	Blackrock Tracker
628	Black Ravager
633	Elaine Carevin
639	Edwin VanCleef
644	Rhahk'Zor
645	Cookie
646	Mr. Smite
647	Captain Greenskin
656	Wilder Thistlenettle
658	Sten Stoutarm
660	Bloodscalp Witch Doctor
661	Jonathan Carevin
663	Calor
669	Skullsplitter Hunter
670	Skullsplitter Witch Doctor
671	Bloodscalp Headhunter
674	Venture Co. Strip Miner
678	Mosh'Ogg Mauler
679	Mosh'Ogg Shaman
681	Young Stranglethorn Tiger
682	Stranglethorn Tiger
683	Young Panther
684	Shadowmaw Panther
685	Stranglethorn Raptor
686	Lashtail Raptor
687	Jungle Stalker
689	Crystal Spine Basilisk
690	Cold Eye Basilisk
691	Lesser Water Elemental
701	Bloodscalp Mystic
702	Bloodscalp Scavenger
706	Frostmane Troll Whelp
707	Rockjaw Trogg
708	Small Crag Boar
709	Mosh'Ogg Warmonger
710	Mosh'Ogg Spellcrafter
712	Redridge Thrasher
713	Balir Frosthammer
714	Talin Keeneye
715	Hemet Nesingwary
716	Barnil Stonepot
717	Ajeck Rouack
718	Sir S. J. Erlgadin
724	Burly Rockjaw Trogg
732	Murloc Lurker
733	Sergeant Yohwa
735	Murloc Streamrunner
736	Panther
737	Kebok
738	Private Thorsen
739	Brother Nimetz
740	Adolescent Whelp
744	Green Scalebane
747	Marsh Murloc
750	Marsh Inkspewer
751	Marsh Flesheater
752	Marsh Oracle
755	Lost One Mudlurker
759	Lost One Hunter
760	Lost One Muckdweller
764	Swampwalker
767	Swamp Jaguar
769	Deathstrike Tarantula
770	Corporal Kaleb
773	Krazek
781	Skullsplitter Headhunter
783	Skullsplitter Berserker
785	Skeletal Warder
786	Grelin Whitebeard
787	Skeletal Healer
819	Servant of Ilgalar
821	Captain Danuvin
822	Young Forest Bear
823	Deputy Willem
824	Defias Digger
836	Durnan Furcutter
837	Branstock Khalder
840	Watcher Backus
853	Coldridge Mountaineer
858	Sorrow Spinner
878	Scout Galiaan
888	Watcher Dodds
889	Splinter Fist Ogre
892	Splinter Fist Taskmaster
893	Lars
895	Thorgas Grimson
898	Nightbane Worgen
900	Bailiff Conacher
903	Guard Howe
909	Defias Night Blade
910	Defias Enchanter
911	Llane Beshere
912	Thran Khorman
913	Lyria Du Lac
915	Jorik Kerridan
916	Solm Hargrin
917	Keryn Sylvius
918	Osborne the Night Man
920	Nightbane Tainted One
923	Young Black Ravager
925	Brother Sammuel
926	Bromos Grummner
927	Brother Wilhelm
928	Lord Grayson Shadowbreaker
937	Kurzen Jungle Fighter
938	Kurzen Commando
939	Kurzen Elite
940	Kurzen Medicine Man
941	Kurzen Headshrinker
944	Marryk Nurribit
946	Frostmane Novice
950	Swamp Talker
951	Brother Paxton
952	Brother Neals
963	Deputy Rainer
978	Kurzen Subchief
1007	Mosshide Gnoll
1008	Mosshide Mongrel
1010	Mosshide Fenrunner
1011	Mosshide Trapper
1012	Mosshide Brute
1015	Highland Raptor
1016	Highland Lashtail
1017	Highland Scytheclaw
1018	Highland Razormaw
1019	Elder Razormaw
1020	Mottled Raptor
1021	Mottled Screecher
1022	Mottled Scytheclaw
1023	Mottled Razormaw
1024	Bluegill Murloc
1025	Bluegill Puddlejumper
1028	Bluegill Muckdweller
1031	Crimson Ooze
1033	Monstrous Ooze
1034	Dragonmaw Raider
1040	Fen Creeper
1043	Lost Whelp
1051	Dark Iron Dwarf
1052	Dark Iron Saboteur
1053	Dark Iron Tunneler
1054	Dark Iron Demolitionist
1057	Dragonmaw Bonewarder
1064	Grom'gol Grunt
1068	Gorn
1069	Crimson Whelp
1070	Deputy Feldon
1071	Longbraid the Grim
1072	Roggo Harlbarrow
1073	Ashlan Stonesmirk
1074	Motley Garmason
1075	Rhag Garmason
1076	Merrin Rockweaver
1077	Prospector Whelgar
1078	Ormer Ironbraid
1082	Sawtooth Crocolisk
1083	Murloc Shorestriker
1084	Young Sawtooth Crocolisk
1085	Elder Stranglethorn Tiger
1089	Mountaineer Cobbleflint
1090	Mountaineer Wallbang
1091	Mountaineer Gravelgaw
1092	Captain Rugelfuss
1093	Chief Engineer Hinderweir VII
1094	Venture Co. Miner
1096	Venture Co. Geologist
1103	Eldrin
1105	Jern Hornhelm
1108	Mistvale Gorilla
1110	Skeletal Raider
1111	Leech Stalker
1115	Rockjaw Skullthumper
1116	Rockjaw Ambusher
1117	Rockjaw Bonesnapper
1118	Rockjaw Backbreaker
1120	Frostmane Troll
1122	Frostmane Hideskinner
1123	Frostmane Headhunter
1126	Large Crag Boar
1127	Elder Crag Boar
1131	Winter Wolf
1134	Young Wendigo
1135	Wendigo
1139	Magistrate Bluntnose
1141	Angus Stern
1142	Mosh'Ogg Brute
1144	Mosh'Ogg Witch Doctor
1148	Nerrist
1151	Saltwater Crocolisk
1154	Marek Ironheart
1156	Vyrin Swiftwind
1157	Cursed Sailor
1158	Cursed Marine
1161	Stonesplinter Trogg
1162	Stonesplinter Scout
1163	Stonesplinter Skullthumper
1164	Stonesplinter Bonesnapper
1165	Stonesplinter Geomancer
1166	Stonesplinter Seer
1167	Stonesplinter Digger
1169	Dark Iron Insurgent
1172	Tunnel Rat Vermin
1173	Tunnel Rat Scout
1174	Tunnel Rat Geomancer
1175	Tunnel Rat Digger
1178	Mo'grosh Ogre
1179	Mo'grosh Enforcer
1180	Mo'grosh Brute
1182	Brother Anton
1185	Wood Lurker
1187	Daryl the Youngling
1188	Grizzled Black Bear
1192	Elder Mountain Boar
1193	Loch Frenzy
1194	Mountain Buzzard
1196	Ice Claw Bear
1197	Stonesplinter Shaman
1199	Juvenile Snow Leopard
1200	Morbent Fel
1201	Snow Leopard
1205	Grawmug
1206	Gnasher
1207	Brawler
1211	Leper Gnome
1212	Bishop Farthing
1215	Alchemist Mallory
1217	Glorin Steelbrow
1218	Herbalist Pomeroy
1226	Maxan Anvol
1228	Magis Sparkmantle
1229	Granis Swiftaxe
1231	Grif Wildheart
1232	Azar Stronghammer
1234	Hogral Bakkan
1236	Kobold Digger
1239	First Mate Fitzsimmons
1241	Tognus Flintfire
1242	Karl Boran
1243	Hegnar Rumbleshot
1244	Rethiel the Greenwarden
1246	Vosur Brakthel
1247	Innkeeper Belm
1251	Splinter Fist Firemonger
1252	Senir Whitebeard
1253	Father Gavin
1254	Foreman Stonebrow
1256	Quarrymaster Thesten
1261	Veron Amberstill
1265	Rudra Amberstill
1266	Tundra MacGrann
1267	Ragnar Thunderbrew
1269	Razzle Sprysprocket
1270	Fetid Corpse
1274	Senator Barin Redstone
1284	Archbishop Benedictus
1309	Wynne Larson
1323	Osric Strang
1325	Jasper Fel
1340	Mountaineer Kadrell
1342	Mountaineer Rockgar
1343	Mountaineer Stormpike
1344	Prospector Ironband
1345	Magmar Fellhew
1356	Prospector Stormpike
1374	Rejold Barleybrew
1375	Marleth Barleybrew
1376	Beldin Steelgrill
1377	Pilot Stonegear
1378	Pilot Bellowfiz
1379	Miran
1397	Frostmane Seer
1416	Grimand Elmore
1418	Bluegill Raider
1422	Corporal Sethman
1423	Stormwind Guard
1426	Riverpaw Miner
1427	Harlan Bagley
1428	Rema Schneider
1429	Thurman Schneider
1430	Tomas
1431	Suzetta Gallina
1432	Renato Gallina
1434	Menethil Sentry
1435	Zardeth of the Black Claw
1439	Lord Baurles K. Wishock
1440	Milton Sheaf
1442	Helgrum the Swift
1443	Fel'zerul
1444	Brother Kristoff
1460	Unger Statforth
1464	Innkeeper Helbrek
1466	Gretta Finespindle
1470	Ghak Healtouch
1480	Caitlin Grassman
1481	Bart Tidewater
1495	Deathguard Linnea
1496	Deathguard Dillinger
1497	Gunther Arcanus
1498	Bethor Iceshard
1499	Magistrate Sevren
1500	Coleman Farthing
1501	Mindless Zombie
1502	Wretched Zombie
1504	Young Night Web Spider
1505	Night Web Spider
1506	Scarlet Convert
1507	Scarlet Initiate
1515	Executor Zygand
1518	Apothecary Johaan
1519	Deathguard Simmer
1520	Rattlecage Soldier
1521	Gretchen Dedmar
1523	Cracked Skull Soldier
1525	Rotting Dead
1526	Ravaged Corpse
1527	Hungering Dead
1529	Bleeding Horror
1530	Rotting Ancestor
1532	Wandering Spirit
1534	Wailing Ancestor
1535	Scarlet Warrior
1536	Scarlet Missionary
1537	Scarlet Zealot
1538	Scarlet Friar
1540	Scarlet Vanguard
1543	Vile Fin Puddlejumper
1548	Cursed Darkhound
1549	Ravenous Darkhound
1550	Thrashtail Basilisk
1551	Ironjaw Basilisk
1554	Vampiric Duskbat
1555	Vicious Night Web Spider
1557	Elder Mistvale Gorilla
1558	Silverback Patriarch
1560	Yvette Farthing
1563	Bloodsail Swashbuckler
1564	Bloodsail Warlock
1568	Undertaker Mordo
1569	Shadow Priest Sarvis
1570	Executor Arren
1572	Thorgrum Borrelson
1573	Gryth Thurden
1632	Adele Fielder
1646	Baros Alexston
1651	Lee Brown
1652	Deathguard Burgess
1660	Scarlet Bodyguard
1661	Novice Elreth
1662	Captain Perrine
1663	Dextren Ward
1664	Captain Vachon
1665	Captain Melrache
1666	Kam Deepfury
1674	Rot Hide Gnoll
1675	Rot Hide Mongrel
1681	Brock Stoneseeker
1684	Khara Deepwater
1693	Loch Crocolisk
1694	Loslor Rudge
1696	Targorr the Dread
1698	Frast Dokner
1699	Gremlock Pilsnor
1700	Paxton Ganter
1702	Bronk Guzzlegear
1703	Uthrar Threx
1713	Elder Shadowmaw Panther
1716	Bazil Thredd
1717	Hamhock
1718	Rockjaw Raider
1719	Warden Thelwater
1720	Bruegal Ironknuckle
1727	Defias Worker
1733	Zggi
1738	Deathguard Terrence
1740	Deathguard Saltain
1742	Deathguard Bartholomew
1746	Deathguard Cyrus
1748	Highlord Bolvar Fordragon
1749	Lady Katrana Prestor
1754	Lord Gregor Lescovar
1755	Marzon the Silent Blade
1763	Gilnid
1765	Worg
1767	Vile Fin Shredder
1768	Vile Fin Tidehunter
1769	Moonrage Whitescalp
1770	Moonrage Darkrunner
1772	Rot Hide Gladerunner
1776	Magtoor
1780	Moss Stalker
1781	Mist Creeper
1782	Moonrage Darksoul
1783	Skeletal Flayer
1784	Skeletal Sorcerer
1785	Skeletal Terror
1787	Skeletal Executioner
1791	Slavering Ghoul
1793	Rotting Ghoul
1796	Freezing Ghoul
1802	Hungering Wraith
1804	Wailing Death
1806	Vile Slime
1808	Devouring Ooze
1812	Rotting Behemoth
1815	Diseased Black Bear
1816	Diseased Grizzly
1817	Diseased Wolf
1822	Venom Mist Lurker
1826	Scarlet Mage
1831	Scarlet Hunter
1833	Scarlet Knight
1842	Highlord Taelan Fordring
1854	High Priest Thel'danis
1855	Tirion Fordring
1865	Ravenclaw Raider
1866	Ravenclaw Slave
1867	Dalaran Apprentice
1868	Ravenclaw Servant
1869	Ravenclaw Champion
1872	Tharek Blackstone
1883	Scarlet Worker
1884	Scarlet Lumberjack
1888	Dalaran Watcher
1889	Dalaran Wizard
1890	Rattlecage Skeleton
1907	Naga Explorer
1908	Vile Fin Oracle
1909	Vile Fin Lakestalker
1912	Dalaran Protector
1913	Dalaran Warder
1914	Dalaran Mage
1915	Dalaran Conjuror
1922	Gray Forest Wolf
1923	Bloodsnout Worg
1931	Captured Scarlet Zealot
1934	Tirisfal Farmer
1935	Tirisfal Farmhand
1937	Apothecary Renferrel
1938	Dalar Dawnweaver
1940	Rot Hide Plague Weaver
1941	Rot Hide Graverobber
1942	Rot Hide Savage
1943	Raging Rot Hide
1946	Lillith Nefara
1949	Servant of Azora
1950	Rane Yorick
1951	Quinn Yorick
1952	High Executor Hadrec
1953	Lake Skulker
1955	Lake Creeper
1956	Elder Lake Creeper
1957	Vile Fin Shorecreeper
1958	Vile Fin Tidecaller
1959	Mountaineer Barleybrew
1960	Pilot Hammerfoot
1963	Vidra Hearthstove
1965	Mountaineer Thalos
1973	Ravenclaw Guardian
1974	Ravenclaw Drudger
1977	Senator Mehr Stonehallow
1978	Deathstalker Erland
1984	Young Thistle Boar
1985	Thistle Boar
1986	Webwood Spider
1992	Tarindrella
1996	Strigid Screecher
1998	Webwood Lurker
2002	Rascal Sprite
2003	Shadow Sprite
2004	Dark Sprite
2005	Vicious Grell
2008	Gnarlpine Warrior
2009	Gnarlpine Shaman
2010	Gnarlpine Defender
2011	Gnarlpine Augur
2012	Gnarlpine Pathfinder
2013	Gnarlpine Avenger
2015	Bloodfeather Harpy
2017	Bloodfeather Rogue
2021	Bloodfeather Matriarch
2022	Timberling
2027	Timberling Trampler
2029	Timberling Mire Beast
2030	Elder Timberling
2031	Young Nightsaber
2032	Mangy Nightsaber
2039	Ursal the Mauler
2043	Nightsaber Stalker
2050	Raleigh Andrean
2053	Haggard Refugee
2054	Sickly Refugee
2055	Master Apothecary Faranell
2057	Huldar
2058	Deathstalker Faerleia
2060	Councilman Smithers
2077	Melithar Staghelm
2078	Athridas Bearmantle
2079	Conservator Ilthalaine
2080	Denalan
2081	Sentinel Kyra Starsong
2082	Gilshalan Windwalker
2083	Syral Bladeleaf
2086	Valstag Ironjaw
2089	Giant Wetlands Crocolisk
2092	Pilot Longbeard
2093	Einar Stonegrip
2094	James Halloran
2096	Tarrel Rockweaver
2097	Harlo Barnaby
2102	Dragonmaw Grunt
2103	Dragonmaw Scout
2104	Captain Stoutfist
2107	Gaerolas Talvethren
2111	Sida
2114	Faruza
2119	Dannal Stern
2121	Shadow Priest Allister
2122	David Trias
2123	Dark Cleric Duesten
2124	Isabella
2126	Maximillion
2128	Cain Firesong
2129	Dark Cleric Beryl
2130	Marion Call
2131	Austil de Mon
2132	Carolai Anise
2150	Zenn Foulhoof
2151	Moon Priestess Amara
2152	Gnarlpine Ambusher
2155	Sentinel Shayla Nightbreeze
2156	Cracked Golem
2164	Rabid Thistle Bear
2165	Grizzled Thistle Bear
2167	Blackwood Pathfinder
2168	Blackwood Warrior
2169	Blackwood Totemic
2170	Blackwood Ursa
2176	Cursed Highborne
2177	Writhing Highborne
2178	Wailing Highborne
2179	Stormscale Wave Rider
2180	Stormscale Siren
2181	Stormscale Myrmidon
2182	Stormscale Sorceress
2183	Stormscale Warrior
2187	Elder Darkshore Thresher
2189	Vile Sprite
2190	Wild Grell
2198	Crier Goodman
2203	Greymist Seer
2211	Captured Mountaineer
2214	Deathstalker Lesh
2215	High Executor Darthalia
2216	Apothecary Lydon
2226	Karos Razok
2227	Sharlindra
2228	Lieutenant Farren Orinelle
2229	Krusk
2230	Umpi
2237	Moonstalker Sire
2240	Syndicate Footpad
2241	Syndicate Thief
2242	Syndicate Spy
2243	Syndicate Sentry
2244	Syndicate Shadow Mage
2246	Syndicate Assassin
2247	Syndicate Enforcer
2248	Cave Yeti
2249	Ferocious Yeti
2250	Mountain Yeti
2251	Giant Yeti
2252	Crushridge Ogre
2253	Crushridge Brute
2254	Crushridge Mauler
2260	Syndicate Rogue
2261	Syndicate Watchman
2263	Marshal Redpath
2265	Hillsbrad Apprentice Blacksmith
2266	Hillsbrad Farmer
2267	Hillsbrad Peasant
2268	Hillsbrad Footman
2269	Hillsbrad Miner
2270	Hillsbrad Sentry
2271	Dalaran Shield Guard
2274	Stanley
2276	Magistrate Henry Maleb
2277	Loremaster Dibbs
2278	Melisara
2285	Count Remington Ridgewell
2287	Crushridge Warmonger
2304	Captain Ironhill
2305	Foreman Bonds
2316	Gol'dir
2317	Elysa
2318	Argus Shadow Mage
2319	Syndicate Wizard
2324	Blackwood Windtalker
2326	Thamner Pol
2329	Michelle Belle
2333	Henchman Valik
2335	Magistrate Burnside
2336	Dark Strand Fanatic
2339	Twilight Thug
2344	Dun Garok Mountaineer
2345	Dun Garok Rifleman
2346	Dun Garok Priest
2348	Elder Moss Creeper
2349	Giant Moss Creeper
2350	Forest Moss Creeper
2352	Innkeeper Anderson
2357	Merideth Carlson
2358	Dalaran Summoner
2359	Elemental Slave
2360	Hillsbrad Farmhand
2366	Barkeep Kelly
2368	Daggerspine Shorestalker
2369	Daggerspine Shorehunter
2371	Daggerspine Siren
2372	Mudsnout Gnoll
2373	Mudsnout Shaman
2374	Torn Fin Muckdweller
2375	Torn Fin Coastrunner
2376	Torn Fin Oracle
2377	Torn Fin Tidehunter
2378	Kundric Zanden
2382	Darren Malvew
2384	Starving Mountain Lion
2386	Southshore Guard
2387	Hillsbrad Councilman
2388	Innkeeper Shay
2391	Serge Hinott
2402	Shara Blazen
2403	Farmer Getz
2404	Blacksmith Verringtan
2405	Tarren Mill Deathguard
2406	Mountain Lion
2407	Hulking Mountain Lion
2410	Magus Wordeen Voidglare
2418	Deathguard Samsa
2419	Deathguard Humbert
2423	Lord Aliden Perenolde
2425	Varimathras
2429	Novice Thaivand
2430	Chef Jessen
2431	Jailor Borhuin
2437	Keeper Bel'varil
2439	Major Samuelson
2448	Clerk Horrace Whitesteed
2449	Citizen Wilkes
2450	Miner Hackett
2451	Farmer Kalaba
2464	Commander Aggro'gosh
2465	Far Seer Mok'thardin
2486	Fin Fizracket
2487	Fleet Master Seahorn
2488	Deeg
2490	First Mate Crazz
2491	Whiskey Slim
2493	Dizzy One-Eye
2494	Privateer Bloads
2495	Drizzlik
2496	Baron Revilgaz
2497	Nimboya
2498	Crank Fizzlebub
2500	Captain Hecklebury Smotts
2501	"Sea Wolf" MacKinley
2502	"Shaky" Phillipe
2503	Hillsbrad Foreman
2504	Donyal Tovald
2505	Saltwater Snapjaw
2519	Kin'weelay
2521	Skymane Gorilla
2522	Jaguero Stalker
2542	Catelyn the Blade
2543	Archmage Ansirem Runeweaver
2546	Fleet Master Firallon
2548	Captain Keelhaul
2550	Captain Stillwater
2554	Witherbark Axe Thrower
2555	Witherbark Witch Doctor
2556	Witherbark Headhunter
2557	Witherbark Shadow Hunter
2558	Witherbark Berserker
2561	Highland Fleshstalker
2562	Boulderfist Ogre
2564	Boulderfist Enforcer
2566	Boulderfist Brute
2567	Boulderfist Magus
2569	Boulderfist Mauler
2570	Boulderfist Shaman
2571	Boulderfist Lord
2572	Drywhisker Kobold
2573	Drywhisker Surveyor
2574	Drywhisker Digger
2581	Dabyrie Militia
2582	Dabyrie Laborer
2586	Syndicate Highwayman
2587	Syndicate Pathstalker
2588	Syndicate Prowler
2589	Syndicate Mercenary
2590	Syndicate Conjuror
2592	Rumbling Exile
2594	Sprogger
2595	Daggerspine Raider
2596	Daggerspine Sorceress
2610	Shakes O'Breen
2616	Privateer Groy
2618	Hammerfall Peon
2619	Hammerfall Grunt
2621	Hammerfall Guardian
2634	Princess Poobah
2640	Vilebranch Witch Doctor
2643	Vilebranch Berserker
2645	Vilebranch Shadow Hunter
2646	Vilebranch Blood Drinker
2647	Vilebranch Soul Eater
2648	Vilebranch Aman'zasi Guard
2649	Witherbark Scalper
2650	Witherbark Zealot
2651	Witherbark Hideskinner
2652	Witherbark Venomblood
2655	Green Sludge
2656	Jade Ooze
2670	Xizk Goodstitch
2686	Witherbark Broodguard
2687	Gnaz Blunderflame
2692	Highvale Scout
2693	Highvale Marksman
2695	Sara Balloo
2696	Foggy MacKreel
2700	Captain Nials
2703	Zengu
2705	Brewmeister Bilger
2706	Tor'gan
2708	Archmage Malin
2711	Phin Odelic
2712	Quae
2713	Kinelory
2716	Dustbelcher Wyrmhunter
2717	Dustbelcher Mauler
2719	Dustbelcher Lord
2720	Dustbelcher Ogre Mage
2723	Stone Golem
2725	Scalding Whelp
2727	Crag Coyote
2728	Feral Crag Coyote
2730	Rabid Crag Coyote
2731	Ridge Stalker
2734	Ridge Stalker Patriarch
2735	Lesser Rock Elemental
2736	Greater Rock Elemental
2739	Shadowforge Tunneler
2740	Shadowforge Darkweaver
2742	Shadowforge Chanter
2743	Shadowforge Warrior
2748	Archaedas
2760	Burning Exile
2761	Cresting Exile
2762	Thundering Exile
2766	Lolo the Lookout
2767	First Mate Nilzlix
2768	Professor Phizzlethorpe
2769	Captain Steelgut
2770	Tallow
2771	Drum Fel
2772	Korin Fel
2774	Doctor Draxlegauge
2782	Caretaker Alaric
2784	King Magni Bronzebeard
2785	Theldurin the Lost
2786	Gerrig Bonegrip
2787	Zaruk
2788	Apprentice Kryten
2789	Skuerto
2790	Grand Mason Marblesten
2791	Enraged Rock Elemental
2792	Gor'mul
2817	Rigglefuzz
2831	Giant Buzzard
2832	Nixxrax Fillamug
2855	Snang
2860	Sigrun Ironhew
2888	Garek
2893	Stonevault Bonesnapper
2909	Hammertoe Grez
2910	Prospector Ryedol
2911	Archaeologist Flagongut
2912	Chief Archaeologist Greywhisker
2913	Archaeologist Hollee
2916	Historian Karnik
2917	Prospector Remtravel
2918	Advisor Belgrum
2920	Lucien Tosselwrench
2921	Lotwil Veriatus
2923	Mangy Silvermane
2925	Silvermane Howler
2926	Silvermane Stalker
2929	Savage Owlbeast
2930	Sentinel Glynda Nal'Shea
2934	Keeper Bel'dugur
2945	Murdaloc
2947	Harken Windtotem
2948	Mull Thunderhorn
2949	Palemane Tanner
2950	Palemane Skinner
2951	Palemane Poacher
2952	Bristleback Quilboar
2953	Bristleback Shaman
2954	Bristleback Battleboar
2956	Adult Plainstrider
2959	Prairie Stalker
2962	Windfury Harpy
2963	Windfury Wind Witch
2964	Windfury Sorceress
2965	Windfury Matriarch
2966	Battleboar
2967	Galak Centaur
2968	Galak Outrunner
2970	Swoop
2975	Venture Co. Hireling
2976	Venture Co. Laborer
2978	Venture Co. Worker
2979	Venture Co. Supervisor
2980	Grull Hawkwind
2981	Chief Hawkwind
2982	Seer Graytongue
2984	Seer Wiserunner
2985	Ruul Eagletalon
2986	Dorn Plainstalker
2987	Eyahn Eagletalon
2988	Morin Cloudstalker
2989	Bael'dun Digger
2990	Bael'dun Appraiser
2991	Greatmother Hawkwind
2993	Baine Bloodhoof
2994	Ancestral Spirit
2995	Tal
3001	Brek Stonehoof
3009	Bena Winterhoof
3013	Komin Winterhoof
3024	Tah Winterhoof
3032	Beram Skychaser
3033	Turak Runetotem
3039	Holt Thunderhorn
3041	Torm Ragetotem
3044	Miles Welsh
3047	Archmage Shymm
3048	Ursyn Ghull
3050	Veren Tallstrider
3052	Skorn Whitecloud
3054	Zarlman Two-Moons
3055	Maur Raincaller
3057	Cairne Bloodhoof
3059	Harutt Thunderhorn
3060	Gart Mistrunner
3061	Lanka Farshot
3062	Meela Dawnstrider
3063	Krang Stonehoof
3064	Gennia Runetotem
3065	Yaw Sharpmane
3066	Narm Skychaser
3067	Pyall Silentstride
3069	Chaw Stronghide
3084	Bluffwatcher
3098	Mottled Boar
3099	Dire Mottled Boar
3101	Vile Familiar
3102	Felstalker
3107	Surf Crawler
3110	Dreadmaw Crocolisk
3111	Razormane Quilboar
3112	Razormane Scout
3113	Razormane Dustrunner
3114	Razormane Battleguard
3115	Dustwind Harpy
3116	Dustwind Pillager
3117	Dustwind Savage
3118	Dustwind Storm Witch
3119	Kolkar Drudge
3120	Kolkar Outrunner
3121	Durotar Tiger
3123	Bloodtalon Scythemaw
3126	Armored Scorpid
3128	Kul Tiras Sailor
3129	Kul Tiras Marine
3130	Thunder Lizard
3131	Lightning Hide
3139	Gar'Thok
3140	Lar Prowltusk
3142	Orgnil Soulscar
3143	Gornek
3144	Eitrigg
3145	Zureetha Fargaze
3147	Furl Scornbrow
3153	Frang
3154	Jen'shan
3155	Rwag
3156	Nartok
3157	Shikrik
3159	Kzan Thornslash
3169	Tarshaw Jaggedscar
3170	Kaplak
3171	Thotar
3173	Swart
3174	Dwukk
3175	Krunn
3179	Harold Riggs
3187	Tai'tasi
3188	Master Gadrin
3190	Rhinag
3191	Cook Torka
3192	Lieutenant Benedict
3193	Misha Tor'kren
3194	Vel'rin Fang
3195	Burning Blade Thug
3196	Burning Blade Neophyte
3197	Burning Blade Fanatic
3198	Burning Blade Apprentice
3199	Burning Blade Cultist
3206	Voodoo Troll
3207	Hexed Troll
3208	Margoz
3209	Brave Windfeather
3216	Neeru Fireblade
3222	Brave Wildrunner
3230	Nazgrel
3232	Bristleback Interloper
3233	Lorekeeper Raintotem
3238	Stormhide
3252	Silithid Swarmer
3260	Bristleback Water Seeker
3261	Bristleback Thornweaver
3263	Bristleback Geomancer
3265	Razormane Hunter
3266	Razormane Defender
3267	Razormane Water Seeker
3268	Razormane Thornweaver
3269	Razormane Geomancer
3276	Witchwing Harpy
3277	Witchwing Roguefeather
3278	Witchwing Slayer
3280	Witchwing Windcaller
3282	Venture Co. Mercenary
3283	Venture Co. Enforcer
3284	Venture Co. Drudger
3285	Venture Co. Peon
3286	Venture Co. Overseer
3287	Hana'zua
3292	Brewmaster Drohn
3293	Rezlak
3294	Ophek
3297	Sen'jin Watcher
3304	Master Vornal
3309	Karus
3310	Doras
3326	Zevrost
3328	Ormok
3336	Takrin Pathseeker
3337	Kargal Battlescar
3338	Sergra Darkthorn
3339	Captain Thalo'thas Brightsun
3341	Gann Stonespire
3347	Yelmak
3348	Kor'geld
3352	Ormak Grimshot
3354	Sorek
3362	Ogunaro Wolfrunner
3363	Magar
3365	Karolek
3368	Borstan
3374	Bael'dun Excavator
3375	Bael'dun Foreman
3376	Bael'dun Soldier
3377	Bael'dun Rifleman
3378	Bael'dun Officer
3379	Burning Blade Bruiser
3380	Burning Blade Acolyte
3381	Southsea Brigand
3382	Southsea Cannoneer
3383	Southsea Cutthroat
3384	Southsea Privateer
3385	Theramore Marine
3387	Jorn Skyseer
3388	Mahren Skyseer
3389	Regthar Deathgate
3390	Apothecary Helbrim
3391	Gazlowe
3393	Captain Fairmount
3401	Shenthul
3402	Zando'zan
3404	Jandi
3407	Sian'dur
3412	Nogg
3416	Savannah Matriarch
3418	Kirge Sternhorn
3419	Apothecary Zamah
3421	Feegly the Exiled
3428	Korran
3429	Thork
3430	Mangletooth
3432	Mankrik
3433	Tatternack Steelforge
3439	Wizzlecrank's Shredder
3441	Melor Stonehoof
3442	Sputtervalve
3446	Mebok Mizzyrix
3448	Tonga Runetotem
3449	Darsok Swiftdagger
3453	Wharfmaster Dizzywig
3454	Cannoneer Smythe
3455	Cannoneer Whessan
3456	Razormane Pathfinder
3457	Razormane Stalker
3458	Razormane Seer
3459	Razormane Warfrenzy
3461	Oasis Snapjaw
3464	Gazrog
3465	Gilthares Firebough
3483	Jahan Hawkwing
3484	Kil'hala
3489	Zargh
3514	Tenaron Stormgrip
3515	Corithras Moonrage
3516	Arch Druid Fandral Staghelm
3517	Rellian Greenspyre
3519	Sentinel Arynia Cloudsbreak
3520	Ol' Emma
3521	Ak'Zeloth
3523	Bowen Brisboise
3539	Ott
3546	Bernie Heisten
3549	Shelene Rhobart
3566	Flatland Prowler
3567	Tallonkai Swiftroot
3568	Mist
3583	Barithras Moonshade
3584	Therylune
3585	Therysil
3586	Miner Johnson
3593	Alyissia
3594	Frahun Shadewhisper
3595	Shanda
3596	Ayanna Everstride
3597	Mardant Strongoak
3598	Kyra Windblade
3599	Jannok Breezesong
3600	Laurna Morninglight
3601	Dazalar
3602	Kal
3603	Cyndra Kindwhisper
3604	Malorne Bladeleaf
3605	Nadyia Maneweaver
3606	Alanna Raveneye
3608	Aldia
3615	Devrak
3616	Onu
3621	Kurll
3639	Sentinel Tysha Moonblade
3644	Cerellean Whiteclaw
3649	Thundris Windweaver
3650	Asterion
3653	Kresh
3657	Sentinel Elissa Starbreeze
3661	Balthule Shadowstrike
3663	Delgren the Purifier
3665	Crane Operator Bigglefuzz
3666	Wizbang Cranktoggle
3669	Lord Cobrahn
3670	Lord Pythas
3673	Lord Serpentis
3674	Skum
3682	Vrang Wildgore
3685	Harb Clawhoof
3690	Kar Stormsinger
3691	Raene Wolfrunner
3692	Volcor
3693	Terenthis
3694	Sentinel Selarin
3701	Tharnariun Treetender
3702	Alanndarian Nightsong
3706	Tai'jin
3707	Ken'jai
3711	Wrathtail Myrmidon
3712	Wrathtail Razortail
3713	Wrathtail Wave Rider
3717	Wrathtail Sorceress
3725	Dark Strand Cultist
3732	Forsaken Seeker
3743	Foulweald Warrior
3746	Foulweald Den Watcher
3749	Foulweald Ursa
3750	Foulweald Totemic
3752	Xavian Rogue
3754	Xavian Betrayer
3755	Xavian Felsworn
3757	Xavian Hellcaller
3763	Felmusk Shadowstalker
3767	Bleakheart Trickster
3770	Bleakheart Shadowstalker
3772	Lesser Felguard
3774	Felslayer
3780	Shadethicket Moss Eater
3783	Shadethicket Raincaller
3789	Terrowulf Fleshripper
3799	Severed Druid
3806	Forsaken Infiltrator
3807	Forsaken Assassin
3808	Forsaken Dark Stalker
3809	Ashenvale Bear
3817	Shadowhorn Stag
3836	Mountaineer Pebblebitty
3838	Vesprystus
3845	Shindrell Swiftfire
3846	Talen
3847	Orendil Broadleaf
3848	Kayneth Stillwind
3872	Deathsworn Captain
3880	Sentinel Melyria Frostshadow
3885	Sentinel Velene Starstrike
3886	Razorclaw the Butcher
3887	Baron Silverlaine
3891	Teronis' Corpse
3894	Pelturas Whitemoon
3897	Krolg
3901	Illiyana
3914	Rethilgore
3916	Shael'dryn
3917	Befouled Water Elemental
3919	Withered Ancient
3920	Anilia
3921	Thistlefur Ursa
3922	Thistlefur Totemic
3923	Thistlefur Den Watcher
3924	Thistlefur Shaman
3925	Thistlefur Avenger
3927	Wolf Master Nandos
3932	Bloodtooth Guard
3934	Innkeeper Boorand Plainswind
3936	Shandris Feathermoon
3940	Taneel Darkwood
3941	Uthil Mooncall
3942	Mavoris Cloudsbreak
3944	Wrathtail Priestess
3945	Caravaneer Ruzzgot
3955	Shandrina
3961	Maliynn
3970	Llana
3974	Houndmaster Loksey
3975	Herod
3977	High Inquisitor Whitemane
3978	Sage Truthseeker
3980	Raleigh the Devout
3983	Interrogator Vishas
3989	Venture Co. Logger
3991	Venture Co. Deforester
3994	Keeper Albagorm
3995	Witch Doctor Jin'Zil
3996	Faldreas Goeth'Shael
3999	Windshear Digger
4003	Windshear Geomancer
4004	Windshear Overlord
4005	Deepmoss Creeper
4006	Deepmoss Webspinner
4007	Deepmoss Venomspitter
4008	Cliff Stormer
4013	Pridewing Skyhunter
4020	Sap Beast
4022	Bloodfury Harpy
4023	Bloodfury Roguefeather
4024	Bloodfury Slayer
4025	Bloodfury Ambusher
4026	Bloodfury Windcaller
4027	Bloodfury Storm Witch
4040	Cave Stalker
4046	Magatha Grimtotem
4047	Zor Lonetree
4048	Falfindel Waywarder
4049	Seereth Stonebreak
4051	Cenarion Botanist
4053	Daughter of Cenarius
4054	Laughing Sister
4057	Son of Cenarius
4067	Twilight Runner
4073	XT:4
4074	XT:9
4077	Gaxim Rustfizzle
4078	Collin Mauren
4079	Sentinel Thenysil
4080	Kaela Shadowspear
4081	Lomac Gearstrip
4086	Veenix
4088	Elanaria
4090	Astarii Starseeker
4092	Lariia
4093	Galak Wrangler
4094	Galak Scout
4095	Galak Mauler
4096	Galak Windchaser
4097	Galak Stormer
4099	Galak Marauder
4100	Screeching Harpy
4101	Screeching Roguefeather
4104	Screeching Windcaller
4107	Highperch Wyvern
4119	Elder Cloud Serpent
4126	Crag Stalker
4128	Hecklefang Stalker
4130	Silithid Searcher
4131	Silithid Invader
4133	Silithid Hive Drone
4146	Jocaste
4147	Saltstone Basilisk
4150	Saltstone Gazer
4151	Saltstone Crystalhide
4155	Idriana
4156	Astaia
4163	Syurna
4197	Ken'zigla
4198	Braelyn Firehand
4200	Laird
4201	Ziz Fizziks
4205	Dorion
4214	Erion Shadewhisper
4217	Mathrengyl Bearwalker
4218	Denatharion
4241	Mydrannul
4248	Pesterhide Hyena
4249	Pesterhide Snarler
4256	Golnir Bouldertoe
4262	Darnassus Sentinel
4274	Fenrus the Devourer
4275	Archmage Arugal
4276	Piznik
4278	Commander Springvale
4279	Odo the Blindwatcher
4323	Searing Hatchling
4324	Searing Whelp
4328	Firemane Scalebane
4329	Firemane Scout
4331	Firemane Ash Tail
4341	Drywallow Crocolisk
4344	Mottled Drywallow Crocolisk
4351	Bloodfen Raptor
4352	Bloodfen Screecher
4356	Bloodfen Razormaw
4357	Bloodfen Lashtail
4358	Mirefin Puddlejumper
4359	Mirefin Murloc
4360	Mirefin Warrior
4361	Mirefin Muckdweller
4362	Mirefin Coastrunner
4363	Mirefin Oracle
4376	Darkmist Spider
4377	Darkmist Lurker
4378	Darkmist Recluse
4379	Darkmist Silkspinner
4393	Acidic Swamp Ooze
4402	Muckshell Snapclaw
4403	Muckshell Pincer
4405	Muckshell Razorclaw
4415	Giant Darkfang Spider
4420	Overlord Ramtusk
4421	Charlga Razorflank
4422	Agathelos the Raging
4424	Aggem Thorncurse
4425	Blind Hunter
4428	Death Speaker Jargba
4438	Razorfen Spearhide
4452	Kravel Koalbeard
4453	Wizzle Brassbolts
4454	Fizzle Brassbolts
4455	Red Jack Flint
4456	Fiora Longears
4461	Murkgill Warrior
4463	Blackrock Summoner
4466	Vilebranch Scalper
4467	Vilebranch Soothsayer
4472	Haunting Vision
4474	Rotting Cadaver
4475	Blighted Zombie
4483	Moktar Krin
4484	Feero Ironhand
4485	Belgrom Rockmaul
4486	Genavie Callow
4488	Parqual Fintallas
4489	Braug Dimspirit
4495	Gnome Pit Boss
4496	Goblin Pit Boss
4498	Maurin Bonesplitter
4500	Overlord Mok'Morokk
4501	Draz'Zilb
4502	Tharg
4503	Mudcrush Durtfeet
4542	High Inquisitor Fairbanks
4543	Bloodmage Thalnos
4544	Krueg Skullsplitter
4551	Michael Garrett
4556	Gordon Wendham
4563	Kaal Soulreaper
4567	Pierce Shackleton
4568	Anastasia Hartwell
4576	Josef Gregorian
4583	Miles Dexter
4586	Graham Van Talen
4595	Baltus Fowler
4598	Brom Killian
4604	Abigail Sawyer
4605	Basil Frye
4606	Aelthalyste
4607	Father Lankester
4618	Martek the Exiled
4629	Trackmaster Zherin
4630	Pozzik
4631	Wharfmaster Lozgil
4632	Kolkar Centaur
4633	Kolkar Scout
4634	Kolkar Mauler
4636	Kolkar Battle Lord
4649	Gelkis Windchaser
4651	Gelkis Earthcaller
4652	Gelkis Mauler
4653	Gelkis Marauder
4657	Maraudine Windchaser
4661	Gelkis Rumbler
4663	Burning Blade Augur
4664	Burning Blade Reaver
4665	Burning Blade Adept
4666	Burning Blade Felsworn
4670	Hatefury Rogue
4671	Hatefury Trickster
4672	Hatefury Felsworn
4673	Hatefury Betrayer
4674	Hatefury Shadowstalker
4675	Hatefury Hellcaller
4695	Carrion Horror
4700	Aged Kodo
4706	Razzeric
4708	Shreev
4711	Slitherblade Naga
4712	Slitherblade Sorceress
4714	Slitherblade Myrmidon
4719	Slitherblade Sea Witch
4721	Zangen Stonehoof
4722	Rau Cliffrunner
4730	Lelanai
4731	Zachariah Post
4732	Randal Hunter
4752	Kildar
4753	Jartsam
4772	Ultham Ironhorn
4773	Velma Warnam
4791	Nazeer Bloodpike
4792	"Swamp Eye" Jarl
4794	Morgan Stern
4829	Aku'mai
4830	Old Serra'kis
4831	Lady Sarevess
4832	Twilight Lord Kelris
4834	Theramore Infiltrator
4842	Earthcaller Halmgar
4854	Grimlok
4877	Jandia
4883	Krak
4887	Ghamoo-ra
4921	Guard Byron
4926	Krog
4941	Caz Twosprocket
4943	Mosarn
4944	Captain Garran Vimes
4947	Theramore Lieutenant
4948	Adjutant Tesoran
4949	Thrall
4959	Jorgen
4960	Bishop DeLavey
4961	Dashel Stonefist
4962	Tapoke "Slim" Jahn
4963	Mikhail
4964	Commander Samaul
4966	Private Hendel
4967	Archmage Tervosh
4968	Lady Jaina Proudmoore
4979	Theramore Guard
4982	Thomas
4983	Ogron
4984	Argos Nightwhisper
5057	Theramore Deserter
5081	Connor Rivers
5082	Vincent Hyal
5083	Clerk Lendry
5085	Sentry Point Guard
5087	Do'gol
5089	Balos Jacken
5111	Innkeeper Firebrew
5113	Kelv Sternhammer
5116	Olmin Burningbeard
5137	Reyna Stonebranch
5144	Bink
5149	Brandur Ironhammer
5165	Hulfdan Blackbeard
5172	Briarthorn
5184	Theramore Sentry
5204	Apothecary Zinge
5229	Gordunni Ogre
5232	Gordunni Brute
5234	Gordunni Mauler
5236	Gordunni Shaman
5237	Gordunni Ogre Mage
5238	Gordunni Battlemaster
5240	Gordunni Warlock
5245	Zukk'ash Wasp
5246	Zukk'ash Worker
5247	Zukk'ash Tunneler
5249	Woodpaw Mongrel
5251	Woodpaw Trapper
5253	Woodpaw Brute
5254	Woodpaw Mystic
5255	Woodpaw Reaver
5258	Woodpaw Alpha
5260	Groddoc Ape
5272	Grizzled Ironfur Bear
5292	Feral Scar Yeti
5293	Hulking Feral Scar
5295	Enraged Feral Scar
5300	Frayfeather Hippogryph
5304	Frayfeather Stagwing
5305	Frayfeather Skystormer
5333	Hatecrest Serpent Guard
5334	Hatecrest Myrmidon
5335	Hatecrest Screamer
5336	Hatecrest Sorceress
5353	Itharius
5362	Northspring Harpy
5363	Northspring Roguefeather
5364	Northspring Slayer
5366	Northspring Windcaller
5384	Brohann Caskbelly
5385	Watcher Mahar Ba
5386	Acolyte Dellis
5387	High Explorer Magellas
5391	Galen Goodward
5392	Yarr Hammerstone
5393	Quartermaster Lungertz
5394	Neeka Bloodscar
5395	Felgur Twocuts
5396	Captain Pentigast
5397	Uthek the Wise
5398	Warug
5411	Krinkle Goodsteel
5412	Gurda Wildmane
5413	Furen Longbeard
5414	Apothecary Faustin
5416	Infiltrator Marksen
5418	Deathstalker Zraedus
5428	Roc
5430	Searing Roc
5452	Hazzali Worker
5454	Hazzali Sandreaver
5455	Centipaar Wasp
5456	Centipaar Stinger
5458	Centipaar Worker
5464	Watchmaster Sorigal
5472	Dunemaul Enforcer
5474	Dunemaul Brute
5476	Watcher Biggs
5479	Wu Shen
5480	Ilsa Corbin
5485	Thistleshrub Rootshaper
5489	Brother Joshua
5490	Gnarled Thistleshrub
5492	Katherine the Pure
5495	Ursula Deline
5497	Jennea Cannon
5502	Shylamiir
5504	Sheldras Moontree
5505	Theridran
5513	Gelman Stonehand
5515	Einris Brightspear
5520	Spackle Thornberry
5543	Clarice Foster
5566	Tannysa
5591	Dar
5592	Tok'Kar
5593	Katar
5594	Alchemist Pestlezugg
5595	Ironforge Guard
5598	Atal'ai Exile
5601	Khan Jehn
5615	Wastewander Rogue
5616	Wastewander Thief
5617	Wastewander Shadow Mage
5618	Wastewander Bandit
5623	Wastewander Assassin
5624	Undercity Guardian
5634	Rhapsody Shindigger
5635	Falstad Wildhammer
5636	Gryphon Master Talonaxe
5637	Roetten Stonehammer
5638	Kreldig Ungor
5639	Craven Drok
5640	Keldran
5641	Takata Steelblade
5642	Vahlarriel Demonslayer
5644	Dalinda Malem
5667	Venya Marthand
5675	Carendin Halgar
5676	Summoned Voidwalker
5677	Summoned Succubus
5688	Innkeeper Renee
5690	Clyde Kellen
5693	Godrick Farsan
5694	High Sorcerer Andromath
5695	Vance Undergloom
5709	Shade of Eranikus
5710	Jammal'an the Prophet
5724	Ageron Kargal
5752	Corporal Melkins
5753	Martha Strain
5759	Nurse Neela
5760	Lord Azrethoc
5765	Ruzan
5766	Savannah Cub
5769	Arch Druid Hamuul Runetotem
5770	Nara Wildmane
5771	Jugkar Grim'rod
5775	Verdan the Everliving
5810	Uzzek
5811	Kamari
5814	Innkeeper Thulbek
5815	Kurgul
5839	Dark Iron Geologist
5844	Dark Iron Slaver
5846	Dark Iron Taskmaster
5854	Heavy War Golem
5855	Magma Elemental
5857	Searing Lava Spider
5858	Searing Lava Spider
5875	Gan'rul Bloodeye
5878	Thun'grim Firegaze
5880	Un'Thuwa
5884	Mai'ah
5885	Deino
5887	Canaga Earthcaller
5888	Seer Ravenfeather
5891	Minor Manifestation of Earth
5892	Searn Firewarder
5895	Minor Manifestation of Water
5899	Brine
5900	Telf Joolam
5901	Islen Waterseer
5905	Prate Cloudseer
5906	Xanis Flameweaver
5907	Kranal Fiss
5908	Grunt Dogran
5909	Cazul
5910	Zankaja
5911	Grunt Logmar
5912	Deviate Faerie Dragon
5938	Uthan Stillwater
5939	Vira Younghoof
5941	Lau'Tiki
5943	Rawrk
5952	Den Grunt
5953	Razor Hill Grunt
5955	Tooga
5974	Dreadmaul Ogre
5976	Dreadmaul Brute
5977	Dreadmaul Mauler
5978	Dreadmaul Warlock
5982	Black Slayer
5984	Starving Snickerfang
5988	Scorpok Stinger
5993	Helboar
5994	Zayus
5996	Nethergarde Miner
5997	Nethergarde Engineer
5999	Nethergarde Soldier
6004	Shadowsworn Cultist
6005	Shadowsworn Thug
6006	Shadowsworn Adept
6015	Torta
6018	Ur'kyo
6019	Hornizz Brimbuzzle
6020	Slimeshell Makrura
6031	Tormus Deepforge
6073	Searing Infernal
6087	Astranaar Sentinel
6089	Harry Burlguard
6090	Bartleby
6094	Byancie
6114	Muren Stormpike
6115	Felguard
6116	Highborne Apparition
6117	Highborne Lichling
6120	Lago Blackwrench
6121	Remen Marcot
6122	Gakin the Darkbinder
6123	Dark Iron Spy
6125	Haldarr Satyr
6126	Haldarr Trickster
6127	Haldarr Felsworn
6134	Lord Arkkoroc
6135	Arkkoran Clacker
6137	Arkkoran Pincer
6138	Arkkoran Oracle
6142	Mathiel
6166	Yorus Barleybrew
6168	Roogug
6169	Klockmort Spannerspan
6171	Duthorian Rall
6172	Henze Faulk
6173	Gazin Tenorm
6174	Stephanie Turner
6175	John Turner
6176	Bath'rah the Windwatcher
6177	Narm Faulk
6178	Muiredon Battleforge
6179	Tiza Battleforge
6181	Jordan Stilwell
6182	Daphne Stilwell
6185	Timbermaw Warrior
6188	Timbermaw Shaman
6189	Timbermaw Ursa
6190	Spitelash Warrior
6193	Spitelash Screamer
6198	Blood Elf Surveyor
6199	Blood Elf Reclaimer
6200	Legashi Satyr
6201	Legashi Rogue
6202	Legashi Hellcaller
6221	Addled Leper
6228	Dark Iron Ambassador
6229	Crowd Pummeler 9-60
6235	Electrocutioner 6000
6236	Klannoc Macleod
6238	Big Will
6243	Gelihast
6244	Takar the Seer
6251	Strahad Farsan
6252	Acolyte Magaz
6254	Acolyte Wytula
6266	Menara Voidrender
6268	Summoned Felhunter
6272	Innkeeper Janene
6286	Zarrin
6287	Radnaal Maneweaver
6289	Rand Rhobart
6290	Yonn Deepcut
6291	Balthus Stoneflayer
6293	Jorah Annison
6294	Krom Stoutarm
6297	Kurdram Stonehammer
6300	Elisa Steelhand
6301	Gorbold Steelhand
6306	Helene Peltskinner
6375	Thunderhead Hippogryph
6382	Jubahl Corpseseeker
6389	Deathguard Podrig
6390	Ulag the Cleaver
6394	Ruga Ragetotem
6408	Ula'elek
6410	Orm Stonehoof
6411	Velora Nitely
6446	Therzok
6467	Mennet Carkad
6487	Arcanist Doan
6488	Fallen Champion
6489	Ironspine
6490	Azshir the Sleepless
6498	Devilsaur
6506	Ravasaur Runner
6507	Ravasaur Hunter
6508	Venomhide Ravasaur
6509	Bloodpetal Lasher
6510	Bloodpetal Flayer
6511	Bloodpetal Thresher
6512	Bloodpetal Trapper
6513	Un'Goro Stomper
6514	Un'Goro Gorilla
6516	Un'Goro Thunderer
6518	Tar Lurker
6521	Living Blaze
6522	Andron Gant
6546	Tabetha
6548	Magus Tirth
6549	Demon of the Orb
6550	Mana Surge
6553	Gorishi Reaver
6555	Gorishi Tunneler
6569	Gnoarn
6577	Bingles Blastenheimer
6579	Shoni the Shilent
6626	"Plucky" Johnson
6667	Gelkak Gyromast
6669	The Threshwackonator 4100
6670	Westfall Woodworker
6707	Fahrad
6727	Innkeeper Brianna
6734	Innkeeper Hearthstove
6735	Innkeeper Saelienne
6736	Innkeeper Keldamyr
6737	Innkeeper Shaussiy
6738	Innkeeper Kimlya
6739	Innkeeper Bates
6740	Innkeeper Allison
6741	Innkeeper Norman
6746	Innkeeper Pala
6747	Innkeeper Kauth
6768	Lord Jorach Ravenholdt
6774	Falkhaan Isenstrider
6775	Antur Fallow
6777	Zan Shivsproket
6780	Porthannius
6782	Hands Springsprocket
6784	Calvin Montague
6786	Ukor
6788	Den Mother
6790	Innkeeper Trelayne
6791	Innkeeper Wiley
6806	Tannok Frosthammer
6807	Innkeeper Skindle
6826	Talvash del Kissel
6868	Jarkal Mossmeld
6886	Onin MacHammar
6910	Revelosh
6928	Innkeeper Grosk
6929	Innkeeper Gryshka
6930	Innkeeper Karakul
6946	Renzik "The Shiv"
6966	Lucius
6986	Dran Droffers
6987	Malton Droffers
7010	Zilzibin Drumlore
7023	Obsidian Sentinel
7024	Agent Kearnen
7027	Blackrock Slayer
7028	Blackrock Warlock
7029	Blackrock Battlemaster
7033	Firegut Ogre
7034	Firegut Ogre Mage
7035	Firegut Brute
7039	War Reaver
7040	Black Dragonspawn
7041	Black Wyrmkin
7044	Black Drake
7047	Black Broodling
7079	Viscous Fallout
7086	Cursed Ooze
7088	Thuwd
7092	Tainted Ooze
7093	Vile Ooze
7100	Warpwood Moss Flayer
7105	Jadefire Satyr
7106	Jadefire Rogue
7107	Jadefire Trickster
7108	Jadefire Betrayer
7109	Jadefire Felsworn
7110	Jadefire Shadowstalker
7111	Jadefire Hellcaller
7112	Jaedenar Cultist
7113	Jaedenar Guardian
7115	Jaedenar Adept
7118	Jaedenar Darkweaver
7125	Jaedenar Hound
7132	Toxic Horror
7139	Irontree Stomper
7153	Deadwood Warrior
7154	Deadwood Gardener
7155	Deadwood Pathfinder
7156	Deadwood Den Watcher
7157	Deadwood Avenger
7158	Deadwood Shaman
7161	Wrenix the Wretched
7206	Ancient Stone Keeper
7207	Doc Mixilpixil
7232	Borgus Steelhand
7233	Taskmaster Fizzule
7235	Gnarlpine Mystic
7267	Chief Ukorz Sandscalp
7271	Witch Doctor Zum'rah
7272	Theka the Martyr
7291	Galgann Firehammer
7292	Dinita Stonemantle
7307	Venture Co. Lookout
7308	Venture Co. Patroller
7310	Mutated Venture Co. Drone
7311	Uthel'nay
7312	Dink
7313	Priestess A'moora
7315	Darnath Bladesinger
7316	Sister Aquinne
7317	Oben Rageclaw
7318	Rageclaw
7354	Ragglesnout
7357	Mordresh Fire Eye
7358	Amnennar the Coldbringer
7363	Kum'isha the Collector
7370	Restless Shade
7371	Deadwind Mauler
7406	Oglethorpe Obnoticus
7407	Chief Engineer Bilgewhizzle
7408	Spigot Operator Luglunket
7431	Frostsaber
7433	Frostsaber Huntress
7438	Winterfall Ursa
7439	Winterfall Shaman
7440	Winterfall Den Watcher
7441	Winterfall Totemic
7442	Winterfall Pathfinder
7445	Elder Shardtooth
7446	Rabid Shardtooth
7449	Chillwind Ravager
7450	Ragged Owlbeast
7451	Raging Owlbeast
7453	Moontouched Owlbeast
7454	Berserk Owlbeast
7460	Ice Thistle Patriarch
7505	Bloodmage Drazial
7506	Bloodmage Lynnore
7523	Suffering Highborne
7524	Anguished Highborne
7564	Marin Noggenfogger
7572	Fallen Hero of the Horde
7583	Sprinkle
7623	Dispatch Commander Ruag
7643	Bengor
7668	Servant of Razelikh
7669	Servant of Grol
7670	Servant of Allistarj
7671	Servant of Sevine
7683	Alessandro Luca
7714	Innkeeper Byula
7724	Senior Surveyor Fizzledowser
7725	Grimtotem Raider
7726	Grimtotem Naturalist
7727	Grimtotem Shaman
7729	Spirit of Kirith
7730	Stonetalon Grunt
7731	Innkeeper Jayka
7733	Innkeeper Fizzgrimble
7736	Innkeeper Shyria
7737	Innkeeper Greul
7740	Gracina Spiritmight
7744	Innkeeper Thulfram
7750	Corporal Thund Splithoof
7763	Curgle Cranklehop
7764	Troyas Moonbreeze
7765	Rockbiter
7766	Tyrion
7771	Marvon Rivetseeker
7774	Shay Leafrunner
7775	Gregan Brewspewer
7776	Talo Thornhoof
7777	Rok Orhan
7780	Rin'ji
7783	Loramus Thalipedes
7784	Homing Robot OOX-17/TN
7795	Hydromancer Velratha
7800	Mekgineer Thermaplugg
7801	Gilveradin Sunchaser
7802	Galvan the Ancient
7806	Homing Robot OOX-09/HL
7807	Homing Robot OOX-22/FE
7825	Oran Snakewrithe
7826	Ambassador Ardalan
7852	Pratt McGrubben
7854	Jangdor Swiftstrider
7855	Southsea Pirate
7856	Southsea Freebooter
7857	Southsea Dock Worker
7858	Southsea Swashbuckler
7865	Wildhammer Sentry
7875	Hadoken Swiftstrider
7876	Tran'rek
7877	Latronicus Moonspear
7878	Vestia Moonspear
7879	Quintis Jonespyre
7880	Ginro Hearthkindle
7881	Stoley
7882	Security Chief Bilgewhizzle
7884	Fraggar Thundermantle
7885	Spitelash Battlemaster
7886	Spitelash Enchantress
7900	Angelas Moonbreeze
7907	Daryn Lightwind
7916	Erelas Ambersky
7918	Stone Watcher of Norgannon
7937	High Tinker Mekkatorque
7939	Feathermoon Sentinel
7941	Mardrack Greenwell
7952	Zjolnir
7953	Xar'Ti
7954	Binjy Featherwhistle
7955	Milli Featherwhistle
7956	Kindal Moonweaver
7957	Jer'kai Moonweaver
7975	Mulgore Protector
7995	Vile Priestess Hexx
7999	Tyrande Whisperwind
8016	Barrens Guard
8021	Orwin Gizzmick
8022	Thadius Grimshade
8026	Thyn'tel Bladeweaver
8115	Witch Doctor Uzer'i
8127	Antu'sul
8147	Camp Mojache Brave
8151	Nijel's Point Guard
8155	Kargath Grunt
8256	Curator Thorius
8284	Dorius Stonetender
8359	Ahanu
8379	Archmage Xylem
8385	Mura Runetotem
8390	Chemist Cuely
8392	Pilot Xiggs Fuselighter
8393	Thersa Windsong
8395	Sanath Lim-yo
8396	Sentinel Dalia Sunblade
8403	Jeremiah Payson
8405	Ogtinc
8416	Felix Whindlebolt
8417	Dying Archaeologist
8418	Falla Sagewind
8420	Kim'jael
8436	Zamael Lunthistle
8479	Velarok Windblade
8496	Liv Rizzlefix
8507	Tymor
8508	Gretta Ganter
8509	Squire Maltrake
8517	Xiggs Fuselighter
8518	Rynthariel the Keymaster
8520	Plague Ravager
8526	Dark Caster
8527	Scourge Guard
8541	Hate Shrieker
8542	Death Singer
8546	Dark Adept
8548	Vile Tutor
8550	Shadowmage
8555	Crypt Fiend
8557	Crypt Horror
8558	Crypt Slayer
8560	Mossflayer Scout
8561	Mossflayer Shadowhunter
8563	Woodsman
8564	Ranger
8565	Pathstrider
8567	Glutton
8576	Ag'tor Bloodfist
8579	Yeh'kinya
8582	Kadrak
8583	Dirania Silvershine
8584	Iverron
8587	Jediga
8588	Umbranse the Spiritspeaker
8596	Plaguehound Runt
8597	Plaguehound
8598	Frenzied Plaguehound
8600	Plaguebat
8601	Noxious Plaguebat
8602	Monstrous Plaguebat
8606	Living Decay
8612	Screecher Spirit
8659	Jes'rimon
8679	Knaz Blunderflame
8737	Linken
8837	Muck Splash
8879	Royal Historian Archesonus
8923	Panzor the Invincible
8929	Princess Moira Bronzebeard
8931	Innkeeper Heather
8957	Angerclaw Grizzly
8961	Felpaw Ravager
8962	Hilary
8965	Shawn
8983	Golem Lord Argelmach
8997	Gershala Nightwhisper
9016	Bael'Gar
9017	Lord Incendius
9018	High Interrogator Gerstahn
9019	Emperor Dagran Thaurissan
9024	Pyromancer Loregrain
9025	Lord Roccor
9033	General Angerforge
9041	Warder Stilgiss
9042	Verek
9047	Jenal
9056	Fineous Darkvire
9076	Ghede
9077	Warlord Goretooth
9079	Hierophant Theodora Mulvadania
9082	Thal'trak Proudtusk
9087	Bashana Runetotem
9116	Eridan Bluewind
9117	J.D. Collie
9118	Larion
9119	Muigin
9136	Sha'ni Proudtusk
9156	Ambassador Flamelash
9165	Fledgling Pterrordax
9166	Pterrordax
9167	Frenzied Pterrordax
9177	Oralius
9196	Highlord Omokk
9217	Spirestone Lord Magus
9218	Spirestone Battle Lord
9219	Spirestone Butcher
9236	Shadow Hunter Vosh'gajin
9237	War Master Voone
9238	Quentin
9270	Williden Marshal
9271	Hol'anyee Marshal
9272	Spark Nilminer
9296	Milly Osworth
9298	Donova Snowden
9299	Gaeriyan
9316	Wenikee Boltbucket
9317	Rilli Greasygob
9318	Incendosaur
9319	Houndmaster Grebmar
9356	Innkeeper Shul'kar
9376	Blazerunner
9454	Xavathras
9459	Cyrus Therepentous
9465	Golhine the Hooded
9499	Plugger Spazzring
9501	Innkeeper Adegwa
9502	Phalanx
9516	Lord Banehollow
9518	Rakaiah
9525	Freewind Brave
9528	Arathandris Silversky
9529	Maybess Riverbreeze
9536	Maxwort Uberglint
9543	Ribbly Screwspigot
9560	Marshal Maxwell
9562	Helendis Riverhorn
9563	Ragged John
9565	Mayara Brightwing
9568	Overlord Wyrmthalak
9596	Bannok Grimaxe
9598	Arei
9616	Laris Geardawdle
9618	Karna Remtravel
9619	Torwa Pathfinder
9620	Dreka'Sur
9623	A-Me 01
9660	Agnar Beastamer
9718	Ghok Bashguud
9736	Quartermaster Zigris
9778	Flamekin Torcher
9779	Flamekin Rager
9796	Galgar
9816	Pyroguard Emberseer
9860	Salia
9861	Moora
9878	Entropic Beast
9879	Entropic Horror
9916	Jarquia
9938	Magmus
9996	Winna Hazzard
9997	Spraggle Frock
9998	Shizzle
10036	Brackenwall Enforcer
10079	Brave Moonhorn
10080	Sandarr Dunereaver
10081	Dustwraith
10082	Zerillis
10090	Belia Thundergranite
10118	Nessa Shadowsong
10136	Chemist Fuely
10158	Moonkin
10160	Raging Moonkin
10176	Kaltunk
10181	Lady Sylvanas Windrunner
10182	Rexxar
10184	Onyxia
10216	Gubber Blump
10219	Gwennyth Bly'Leggonde
10220	Halycon
10266	Ug'thok
10267	Tinkee Steamboil
10278	Thrag Stonehoof
10300	Ranshalla
10301	Jaron Stoneshaper
10302	Krakle
10303	Storm Shadowhoof
10304	Aurora Skycaller
10305	Umi Rumplesnicker
10306	Trull Failbane
10307	Witch Doctor Mau'ari
10321	Emberstrife
10323	Murkdeep
10363	General Drakkisath
10376	Crystal Fang
10377	Elu
10393	Skul
10427	Pao'ka Swiftmountain
10428	Motega Firemane
10430	The Beast
10431	Gregor Greystone
10432	Vectus
10433	Marduk Blackpool
10435	Magistrate Barthilas
10436	Baroness Anastari
10437	Nerub'enkan
10438	Maleki the Pallid
10440	Baron Rivendare
10460	Prospector Ironboot
10468	Felnok Steelspring
10502	Lady Illucia Barov
10503	Jandice Barov
10504	Lord Alexei Barov
10505	Instructor Malicia
10507	The Ravenian
10508	Ras Frostwhisper
10509	Jed Runewatcher
10516	The Unforgiven
10537	Cliffwatcher Longhorn
10539	Hagar Lightninghoof
10540	Vol'jin
10556	Lazy Peon
10558	Hearthsinger Forresten
10596	Mother Smolderweb
10605	Scarlet Medic
10616	Supervisor Raelen
10638	Kanati Greycloud
10645	Thalia Amberhide
10646	Lakota Windsong
10648	Xavaric
10665	Junior Apothecary Holland
10666	Gordo
10667	Chromie
10668	Beaten Corpse
10696	Refuge Pointe Defender
10717	Temporal Parasite
10720	Galak Assassin
10737	Shy-Rotam
10738	High Chief Winterfall
10739	Mulgris Deepriver
10757	Boiling Elemental
10759	Grimtotem Stomper
10760	Grimtotem Geomancer
10761	Grimtotem Reaver
10778	Janice Felstone
10781	Royal Overseer Bauhaus
10782	Royal Factor Bathrilor
10801	Jabbering Ghoul
10806	Ursius
10807	Brumeran
10809	Stonespine
10811	Archivist Galford
10837	High Executor Derrington
10838	Commander Ashlam Valorfist
10839	Argent Officer Garush
10840	Argent Officer Pureheart
10877	Courier Hammerfall
10878	Herald Moonstalker
10879	Harbinger Balthazad
10880	Warcaller Gorlach
10881	Bluff Runner Windstrider
10901	Lorekeeper Polkelt
10902	Andorhal Tower One
10903	Andorhal Tower Two
10904	Andorhal Tower Three
10905	Andorhal Tower Four
10920	Kelek Skykeeper
10921	Taronn Redfeather
10922	Greta Mosshoof
10924	Ivy Leafrunner
10926	Pamela Redpath
10927	Marlene Redpath
10929	Haleh
10941	Wizlo Bearingshiner
10976	Jeziba
10977	Quixxil
10978	Legacki
10997	Cannon Master Willey
11016	Captured Arko'narin
11019	Jessir Moonbow
11020	Remains of Trey Lightforge
11022	Alexi Barov
11023	Weldon Barov
11025	Mukdrak
11026	Sprite Jumpsprocket
11028	Jemma Quikswitch
11032	Malor the Zealous
11033	Smokey LaRue
11034	Lord Maxwell Tyrosus
11036	Leonid Barthalomew the Revered
11037	Jenna Lemkenilli
11038	Caretaker Alen
11039	Duke Nicholas Zverenhoff
11044	Doctor Martin Felben
11046	Whuut
11047	Kray
11048	Victor Ward
11049	Rhiannon Davis
11050	Trianna
11053	High Priestess MacDonnell
11055	Shadow Priestess Vandis
11056	Alchemist Arbington
11057	Apothecary Dithers
11063	Carlin Redpath
11064	Darrowshire Spirit
11065	Thonys Pillarstone
11066	Jhag
11068	Betty Quin
11071	Mot Dawnstrider
11072	Kitta Firewind
11079	Wynd Nightchaser
11103	Innkeeper Lyshaerya
11106	Innkeeper Sikewa
11116	Innkeeper Abeqwa
11118	Innkeeper Vizzie
11180	Bloodvenom Post Brave
11188	Evie Whirlbrew
11218	Kerlonian Evershade
11219	Liladris Moonriver
11259	Nataka Longhorn
11261	Doctor Theolen Krastinov
11286	Magistrate Marduke
11290	Mossflayer Zombie
11291	Unliving Mossflayer
11378	Foreman Thazz'ril
11401	Priestess Alathea
11406	High Priest Rohan
11438	Bibbly F'utzbuckle
11467	Tsu'zee
11486	Prince Tortheldrin
11487	Magister Kalendris
11488	Illyanna Ravenoak
11489	Tendris Warpwood
11490	Zevrim Thornhoof
11492	Alzzin the Wildshaper
11496	Immol'thar
11501	King Gordok
11516	Timbermaw Warder
11517	Oggleflint
11518	Jergosh the Invoker
11519	Bazzalan
11520	Taragaman the Hungerer
11548	Loh'atu
11554	Grazle
11555	Gorn One Eye
11556	Salfa
11558	Kernda
11559	Outcast Necromancer
11561	Undead Ravager
11562	Drysnap Crawler
11596	Smeed Scrabblescrew
11610	Kirsta Deepshadow
11611	Cavalier Durgen
11613	Huntsman Radley
11615	Mickey Levine
11616	Nathaniel Dumah
11622	Rattlegore
11624	Taiga Wisemane
11625	Cork Gizelton
11626	Rigger Gizelton
11629	Jessica Redpath
11681	Horde Deforester
11682	Horde Grunt
11683	Horde Shaman
11697	Mannoroc Lasher
11701	Mor'vek
11706	Adon
11711	Sentinel Aynasha
11718	Sar Browneye
11740	Dredge Striker
11741	Dredge Crusher
11744	Dust Stormer
11746	Desert Rumbler
11751	Rilan Howard
11752	Blaise Montgomery
11754	Meggi Peppinrocker
11755	Harlo Wigglesworth
11756	Quinn
11757	Umaron Stragarelm
11758	Andi Lynn
11799	Tajarri
11801	Rabine Saturna
11802	Dendrite Starblaze
11806	Sentinel Onaeya
11807	Tristane Shadowstone
11814	Kali Remik
11820	Locke Okarr
11821	Darn Talongrip
11826	Kristy Grant
11827	Kimberly Grant
11856	Kaya Flathoof
11857	Makaba Flathoof
11858	Grundig Darkcloud
11860	Maggran Earthbinder
11861	Mor'rogal
11862	Tsunaman
11863	Azore Aldamort
11864	Tammra Windfield
11872	Myranda the Hag
11877	Roon Wildmane
11878	Nathanos Blightcaller
11881	Twilight Geolord
11882	Twilight Stonecaller
11896	Borelgore
11898	Crusader Lord Valdelmar
11910	Grimtotem Ruffian
11911	Grimtotem Mercenary
11912	Grimtotem Brute
11913	Grimtotem Sorcerer
11915	Gogger Rock Keeper
11917	Gogger Geomancer
11918	Gogger Stonepounder
11920	Goggeroc
11936	Artist Renfray
11937	Demon Portal Guardian
11939	Umber
11957	Great Cat Spirit
12031	Mai'Lahii
12042	Loganaar
12046	Gor'marok the Ravager
12126	Lord Tirion Fordring
12144	Lunaclaw Spirit
12160	Shadowglen Sentinel
12178	Tortured Druid
12179	Tortured Sentinel
12196	Innkeeper Kaylisk
12201	Princess Theradras
12203	Landslide
12225	Celebras the Cursed
12236	Lord Vyletongue
12237	Meshlok the Harvester
12247	Scourge Structure
12258	Razorlash
12277	Melizza Brimbuzzle
12296	Sickly Gazelle
12298	Sickly Deer
12336	Brother Crowley
12338	Shadowprey Guardian
12339	Demetria
12340	Drulzegar Skraghook
12352	Scarlet Trooper
12377	Wailing Spectre
12378	Damned Soul
12380	Unliving Resident
12384	Augustus the Touched
12423	Guard Roberts
12425	Flint Shadowmore
12427	Mountaineer Dolf
12428	Deathguard Kel
12429	Sentinel Shaya
12430	Grunt Kor'ja
12576	Grish Longrunner
12580	Reginald Windsor
12696	Senani Thunderheart
12717	Muglash
12719	Marukai
12721	Mitsuwa
12724	Pixel
12736	Je'neu Sancrea
12737	Mastok Wrilehiss
12738	Nori Pridedrift
12757	Karang Amakkar
12816	Xen'Zilla
12818	Ruul Snowhoof
12837	Yama Snowhoof
12856	Ashenvale Outrunner
12858	Torek
12863	Warsong Runner
12867	Kuray'bin
12877	Ertog Ragetusk
12896	Silverwing Sentinel
12897	Silverwing Warrior
12902	Lorgus Jett
12903	Splintertree Guard
12920	Doctor Gregory Victor
12940	Vorsha the Lasher
13076	Dun Morogh Mountaineer
13085	Myrokos Silentform
13155	Deathstalker Agent
13220	Layo Starstrike
13280	Hydrospawn
13282	Noxxion
13417	Sagorne Creststrider
13596	Rotgrip
13601	Tinkerer Gizlock
13936	Ravenholdt
14242	Sulhasa
14304	Kor'kron Elite
14321	Guard Fengus
14322	Stomper Kreeg
14323	Guard Slip'kik
14324	Cho'Rush the Observer
14325	Captain Kromcrush
14326	Guard Mol'dar
14327	Lethtendris
14354	Pusillin
14394	Major Mattingly
14436	Mor'zul Bloodbringer
14437	Gorzeeki Wildeyes
14450	Orphan Matron Nightingale
14463	Daio the Decrepit
14467	Kroshius
14469	Niby the Almighty
14470	Impsy
14564	Terrordale Spirit
14624	Master Smith Burninate
14626	Taskmaster Scrange
14627	Hansel Heavyhands
14634	Lookout Captain Lolo Longstriker
14637	Zorbin Fandazzle
14640	Zapped Cliff Giant
14722	Clavicus Knavingham
14723	Mistina Steelshield
14724	Bubulo Acerbus
14725	Raedon Duskstriker
14726	Rashona Straglash
14727	Vehena
14728	Rumstag Proudstrider
14729	Ralston Farnsley
14730	Revantusk Watcher
14731	Lard
14736	Primal Torntusk
14737	Smith Slagtree
14739	Mystic Yayo'jin
14740	Katoom the Angler
14741	Huntsman Markhor
14743	Jhordy Lapforge
14757	Elder Torntusk
14828	Gelvas Grimegate
14842	Melnan Darkstone
14843	Kruban Darkblade
14990	Defilers Emissary
15105	Warsong Emissary
15106	Frostwolf Emissary
15165	Haughty Modiste
15170	Rutgar Glyphshaper
15171	Frankal Stonebridge
15174	Calandrath
15181	Commander Mar'alith
15182	Vish Kozus
15183	Geologist Larksbane
15187	Cenarion Emissary Jademoon
15188	Cenarion Emissary Blackhoof
15189	Beetix Ficklespragg
15190	Noggle Ficklespragg
15191	Windcaller Proudhorn
15194	Hermit Ortell
15201	Twilight Flamereaver
15215	Mistress Natalia Mar'alith
15270	Huum Wildmane
15306	Bor Wildmane
15350	Horde Warbringer
15351	Alliance Brigadier General
15395	Nafien
15466	Minion of Omen
15692	Dark Iron Kidnapper
15991	Lady Dena Kennedy
16012	Mokvar
16013	Deliana
16014	Mux Manascrambler
16016	Anthion Harmon
16033	Bodley
16256	Jessica Chambers
16422	Skeletal Soldier
16423	Spectral Apparition
16437	Spectral Spirit
16438	Skeletal Trooper
16458	Innkeeper Faralia
16479	Polymorph Clone
17804	Squire Rowe
20735	Archmage Lan'dalock
29049	Arille Azuregaze
31439	Archmage Timear
34365	Orphan Matron Aria
40833	Tiala Whitemane
41861	Fayran Elthas
49808	Grenhild Darktalon
185335	Summoned Incubus
185336	Jezelle's Incubus
205729	Boarton Shadetotem
211022	Owen Thadd
211033	Garion Wendell
212753	Tortured Soul
214529	Brave Stonetorch
214954	Rix Xizzix
215643	Tokal
215655	Illari Duskfeather
216289	Orokai
217300	Skonk
217412	Amaryllis Webb
217957	Slain Scarlet Crusader
218160	Aeonas the Vindicated
218229	Captain Aransas
218230	Wendel Mathers
218236	Red Bag
221269	Maseara Autumnmoon
221575	Elrick
221587	Aeonas the Vindicated
221636	Gregory
221985	Tyrisius
222478	Sentinel Keldara Sunblade
222856	Odd Totem
222857	Odd Totem
227853	Pix Xizzix
228216	Nami
228619	Orthas
228956	Sebastian Jurgens
229018	Rotting Dwarf Corpse
230317	Mokvar
230319	Deliana
235903	Ekkal
235906	Elder Bramblesnap
235909	Furze
236573	Gatekeeper Rageroar
236770	Korsa
236867	Legashi Soulstealer
236874	Legashi Hellraiser
236876	Legashi Blackguard
237007	Graal
239822	Commander Truesong
239831	Saria Fairmoon
240482	Berdun Cliffbrew
243815	Sebelia
243855	Toron Rockhoof
244425	Barkskin Matriarch
244511	Zet'gan
244512	Ortak Lomgok
244517	Sefira Everbright
244808	Aramis Hammerhand
246016	Arcanic Enigma
246143	Frightened Paladin
246152	Shari Stilwell
246344	Alodan the Hopeful
246349	Breton Samuels
246378	Danitha Morr
246389	Hilda the Breaker
246393	Jorin Croge
246394	Ander Solliden
246600	Mana Echo
247001	Saturated Remnant
247003	Seeking Remnant
247126	Atrexis the Grave Knight
247226	Kelsey Fargo
247229	Daniel
247264	Emissary Jacques
247449	Sin'dorei Tome of Summoning
247473	Izvi Gildfizz
248242	Hamish Bergwort
248248	Blixie Fitzwink
248265	Ormin Pelford
248266	Hagar Lowe
248277	Merell Ross
248366	Fraxinus
248367	Hyacinth
248395	Tainted Shrubbery
248415	Tordrin Sternblade
248419	Mirt
248709	Sunderbark
248755	Lumina Windsinger
248840	Trevan Rol
249052	Witherbeard
249228	Fleshflay Ravener
249229	Felguard Sentinel
249234	Johun "Punchy" Dillas
249235	Kaylaena Springwhisper
249237	Eternal Sentry
249247	Forgotten Soldier
249363	Yala Windwatcher
249549	Fenwick Togglespring
249551	Blackthorne Cultist
249713	Odd Child
249853	Lorekeeper Nok
249855	Unele
249968	Hnaz Blunderflame
250282	Vile Fin Seer
250283	Vile Fin Attacker
250539	Paladin Trainee
250541	Paladin Trainee
250873	Juvenile Vuldren
250874	Vuldren Alpha
250926	Scrawny Ursera
250927	Shadowgale Ursera
250929	Malfunctioning Cyclone Construct
250937	Ursera Scavenger
251096	Bitter Spirit
251143	Roiling Winds
251145	Al'Aketh Brute
251160	Al'Aketh Convert
251166	Minor Manifestation of Earth
251169	Pesky Cirrusfly
251261	Hippogryph Matriarch
251284	Hippogryph Protector
251291	Hippogryph Youth
251320	Peasant
251361	Rorian the Dayseeker
251362	Ailee Farheart
251363	Dalia the Collector
251366	Aetheen of the Gales
251368	Elatrell Featherlight
251371	Falorne Fallwind
251373	Xyton Silverwind
251374	Windshaper Boro
251376	Tai'ree Farsight
251379	Dorii Brightwhisper
251389	Akeri Duskblade
251402	Cirrusfly Soldier
251404	Cirrusfly Queen
251448	Al'Aketh Neophyte
251451	Al'Aketh Ambusher
251487	Ventaari Brightwish
251493	Captain McManus
251507	Josephine Carson
251523	Constable Aonda
251662	Living Lightning
251676	Wind Hollow
251684	Strange Hermit
251707	Ornery Galestrider
251727	Skyhopper
251902	Illaya Amberwind
251903	Rathiril Sunlance
251904	Sania Silverstream
251905	Zerril Softbreeze
251906	Teeri Wellwind
251913	Aedi Thriceforged
251918	Highlands Bandit
251964	Blademaster Ren
251968	Ayessa Dawnsinger
251991	Taleen Shimmerthread
251992	Fenn Fairweather
251993	Indari Sunseam
252019	Abra Cadabra
252063	Deadwood Den Guardian
252068	Al'Aketh Stormcaller
252078	KC Creature
252085	Archmage Celindra
252095	Hanaa Nightwind
252096	Deadwood Fel-Tender
252116	Deadwood Totemic
252155	Peacekeeper Vaaniel
252172	Danarii Bellowveil
252359	Lotheluum Starbreeze
252373	Anathamaas Aetherwind
252377	Seena Skybreaker
252378	Yorana Windyreed
252382	Sessaria Skystride
252383	Valennia Stormfist
252389	Quel'ana Quickgale
252448	Alvarion Windfield
252457	Mazzogore
252475	Elaadrin Evengale
252476	Talaanis Shadowsong
252664	Al'Aketh Stormchaser
252665	Al'Aketh Footsoldier
252666	Commander Belguilos
252762	Al'Aketh Guardian
252763	Al'Aketh Spiritcaller
252764	Al'Aketh Skypriest
252765	Al'Aketh Blademaster
252767	Al'Aketh Honor Guard
252800	Aamelia Windfield
252802	Hungry Bandit
252863	Ferauu the Bludgeon
252875	Bandit Henchman
253002	Fillion Flamebreeze
253004	Iaadaria Bitterwind
253066	Umarak
253092	Alba Fairmoon
253097	Mirda
253136	Orgrul
253139	Gorhak
253140	Molkar
253163	Grolkar
253166	Talra
253177	Nerlokh
253204	Dondallion Whisperwind
253215	Ravasaur Matriarch
253279	Alba Fairmoon
253282	Shriekling Fledgling
253283	Shriekling Matriarch
253284	Fillion Flamebreeze
253285	Fillion Flamebreeze
253372	Dead Cultist
253395	Ozwin Ironsprocket
253431	Gelkis Captive
253446	Haggard Bones
253471	Mordent Evenshade
253511	Al'Aketh Pillager
253524	Bristleback Nomad
253525	Bristleback Thornweaver
253526	Bristleback Skullcrusher
253527	Kog'thug the Brave
253576	Hyusaa Quickbreeze
253590	Valennia Stormfist
253754	[DNT] Kill Credit: Dispel the Accursed Skull
253782	Al'Aketh Attacker
253844	Valennia Stormfist
253851	Hagiak
254040	Rokren
254078	Tom "Half-fish" Wilson
254082	Aarnor Galestrike
254084	Elayaa Easewind
254089	Coriella Calmbreeze
254131	Skylord Omnuron
254151	Vayn Moongaze
254283	Outcast Scout
254284	Outcast Marauder
254294	High Order Mage
254296	Windshaper Shaman
254344	Endaria Mistgaze
254345	Syriel Nightrain
254357	Khan Jehn
254362	[DNT] Kill Credit: Khan Jehn Resurrected
254411	Quel'dora Quickgale
254501	Tree Branch
254578	Mithera
254588	Windsong Crawler
254596	Al'Aketh Healer
254626	Al'Aketh Assassin
254644	Personal Survival Pack
254656	Magister Kirandis
254674	Woodwyrd
254717	Vindael
254770	Pelluk
254775	Karana
254915	Thisalee Crow
254930	[DNT] Kill Credit: Mulara spoken with
255009	Veteran of the Third War
255038	Veteran of the Third War
255151	Rhylin Stonethorn
255191	Veteran of the Third War
255305	Veteran of the Third War
255373	Strashaz Enchantress
255486	Historian Biraxas
255534	"Badwind" Bennic
255597	Father Tuttle
255678	Quolga the Wise
255679	Corswyn Aseril
255683	Shalla'kal
255685	Solstice
255693	Kala'th
255771	Whisperfur
255773	Brie
255829	Clugfist
255830	Malevolent Storm
255853	Urs'endris
255894	Innkeeper Zizplink
255897	Friz Frazzlespark
255898	Murloc Oracle
255940	Donaal Downbreeze
255995	Strashaz Soldier
256083	Riaani Nightwind
256108	Shadowgale Shrieker
256222	Ketharas
256247	Belathaan Brightwish
256250	Living Storm
256359	Dalaran Wizard
256383	Meadowsbrook Farmhand
256386	Dokimi
256390	Marcy Baker
256418	Krom'rosh
256438	Halligan Turner
256507	Belann Windwood
256618	Windshaper Shaman
256619	High Order Mage
256626	Fennar Mossmane
256627	Elder Mistpaw
256629	Dala Fairmaw
256646	Osi Mistpaw
256650	Elder Pinespeaker
256657	Kreza Darkthorn
256660	Thobon Sapclaw
256675	Innkeeper Toka
256710	Tran'gul
256801	Murloc Warrior
256809	Predatory Hyjal Stag
256831	Apprentice Claire
256935	Malduko Cloudcrush
256966	Skypriest Aanders
256978	Brerufa
256996	Al'Aketh Warrior
257006	Nyalah Brightfire
257018	Naleeia Tattermend
257019	Nyassa Swiftdraught
257020	Nasalanna Windsinger
257021	Halassa Fernbreeze
257022	Messana Crestwind
257024	Mendalass Tattermend
257065	Missionary Jasaan
257446	Teo Hammerstorm
257521	High Order Apprentice
257532	Windshaper Novice Seer
257551	Valreaa Valewind
257554	Halaan Hawk-Eye
257558	Demar Brant
257591	Ashe Amberhall
257595	Barracks Master Harlan
257597	Bruegs Kindleborn
257648	Tanis Alderwood
257655	Deathguard Billmuth
257663	Deathguard Falgan
257753	Curious Crow
257808	Braldir Ashmantle
257861	Admiral Lamora
257901	Eastsea Buccaneer
257910	Eastsea Musketeer
257915	Eastsea Raider
257916	Eastsea Bombardier
257926	Farholde Scout
257944	Elegael Thornpaw
258023	Sergeant Riftan
258031	Neza Bloodsnout
258043	Norric Lochthane
258098	Eldrun Stormbreaker
258113	Ingrid Dunwald
258130	Jorel Windsinger
258134	Naaleos Leafwhisper
258203	Hervdana Saegrund
258317	Benjy Wheeler
258443	Ur'endra
258570	Da'grosh
258573	Mudfin Oracle
258574	Mudfin Warrior
258697	Farmer Elbrim
258785	High Priestess Mims
258924	Var'Taka
258930	Isaac Chan
258935	Curly
258963	Hurley
259012	Ealaane Nimbuswalker
259023	Veyric Thunderhame
259046	Freshwater Crocolisk
259057	Dunston Willis
259058	Windshaper Shaman
259060	High Order Mage
259084	Denaaris Stargale
259118	Muln Earthfury
259119	Alaana Stormwalker
259158	Fuzzle
259190	Ephram Barbaro
259250	Alphonse Dumas
259254	Lost Horse
259287	Melanie Sable
259352	Watcher Cornelius
259377	Injured Deathguard
259433	Tarnished Zealot
259434	Tarnished Drudge
259611	Deathguard Baldren
259620	Lumina Windsinger
259695	Renalard
259859	Wheatley
259863	Cassandra Wheeler
259875	Chieftain Deeproar
259897	Old Fire-Eye
259961	Wharfmaster Whizzbuzz
259962	Fimbo Greasemitz
260042	Captain Dreadrise
260070	Bertrand Ironbrow
260080	Ember Bladewhisper
260093	Garen Largo
260101	Paladin Trainee
260146	Sully McCleary
260231	Argo Brinewhistle
260271	Sully McCleary
260353	Saltseer Coroner
260383	Sergeant Ulka
260390	Captain Bentcoin
260405	Wharfmaster Steamfizzle
260422	Ashen Acolyte
260428	Shadowvale Lurcher
260430	Shadowvale Mystic
260431	Shadowvale Lurcher
260432	Shadowvale Mystic
260440	Brashann Grimdark
260540	Jasper Geartoggle
260661	Suma Mossmane
260825	Phoebe Highfeather
261366	Walton
261367	Terry Longdrink
261529	Riding Striped Frostsaber
261578	Riding Striped Nightsaber
261579	Riding Spotted Frostsaber
261711	Empowered Brute
261786	Ironhide Ravasaur
261813	Venomridge
262006	Twilight Ritual Circle
262031	Sister Rowland
262037	Roosting Duskbat
262169	Twilight Ritualist
262560	Hana Lighthoof
263089	Tessa Dawnbright
263113	Myriaal Mistwake
263120	Gray Dawnbright
263190	Tan'jani
263394	Bethra'zel the Feeble
263399	Sam Sarsaparilla
263406	Elaena Moonwhisper
263445	Mayena Earthseeker
263613	Brother Lowley
263615	Krek the Noxious
263664	Raan Wildwind
263757	Felflick
264072	Yorn Grimtotem
264074	Mazu'kon
264078	Sutara Plainstalker
264079	Gloomrise Hatchling
264082	Broodmother Valraxx
264083	Gloomrise Soldier
264089	Eluneth
264265	Magus Olvek
264287	Galestrider Handler
264306	Awakened Fel Ash Slime
264508	Blackthorne Courier
264521	Daythor Brellan
264570	Blackthorne Adept
264795	Marn Euhorn
264936	Earthseer Farsen
265375	Veteran of the Third War
265472	Riding Striped Dawnsaber
265586	Thylaen
265675	High Order Mage
265756	Genn Fairweather
265788	Kal'tinzan
265809	Brakk
265810	Kaga Wildhoof
265811	Lyreena Duskblade
265812	Eleanor Shackleton
265813	Eric Brighthammer
265862	Enho Runehoof
265866	Trigg Ironhand
265895	Maruke
265944	William Pickman
266216	Lord Tomas
266508	Sergeant Danneth
266524	Lieutenant Connar
266593	Sergeant Danneth
266802	Thark Gorax
266803	Quintus Wainworth
266847	Anastasia Miller
266849	Ridgeshade Lurker
266850	Ridgeshade Creeper
266881	Pa'zula
266940	Turroc
267006	Dark Neophyte
267008	Leonid Barthalomew the Revered
267009	Hadric Harlson
267097	Maerion Thaelemaches
267109	Galvinquam Leafsyre
267113	Marrosis
267118	Gilbert Gray
267121	Yashiro
267158	Jereman
267182	Ve'han Talongrasp
267214	Va'xug Firefure
267216	White Riding Kodo
267226	Grey Riding Kodo
267227	Brown Riding Kodo
267291	Emerald Riding Raptor
267297	Turquoise Riding Raptor
267298	Violet Riding Raptor
267299	Brown Riding Wolf
267300	Dire Riding Wolf
267301	Timber Riding Wolf
267302	Black Riding Wolf
267304	Empyrean Galestrider
267305	Stormy Galestrider
267306	Umber Galestrider
267309	Bainham
267310	Gur'ak
267354	Black Skeletal Horse
267357	Red Skeletal Horse
267358	Blue Skeletal Horse
267364	Brown Skeletal Horse
267439	Doomguard Xarkul
267473	Brown Ram
267474	White Ram
267475	Gray Ram
267525	Wizzik Dustfizz
267674	Brown Horse
267677	Chestnut Mare
267678	Pinto
267683	Red Mechanostrider
267684	Green Mechanostrider
267687	Blue Mechanostrider
267688	Unpainted Mechanostrider
268168	Lisbael Highfeather
268313	Black Stallion
268314	Brown Horse
268316	Chestnut Mare
268318	Pinto
268423	Zalfan Moonshadow
268425	Ranath Nightstride
268511	Manifest Clerk Philmor
268557	Olana Brighthoof
268568	Roy Lewells
268571	Credit
268592	Olariaan Swiftburn
268622	Encroaching Soldier
268623	Outraged Pillager
268679	Brazier of Eternal Flame
268682	Migi
268684	Thra
268685	Mogra
268701	Thatog
268705	Aka'rai
268762	Brazier of Offering
268765	Lava Spout Totem
268925	Night Elf Courier
268992	Zimmix Sputterspark
269068	Eylah Sunhorn
269075	Snow Leopard Prowler
269127	Image of Archmage Modera
269153	Mountaineer Ylva
269166	Gemmil
269175	Carnivorous Weed
269185	Headsplitter
269255	[DNT] Kill Credit: Spread Incense
269577	Dorgaron
269647	Mus'hale
269730	Risen Charger
270038	Calder Gray
270054	Tove Redstone
270112	Saera Wirraway
270191	Fallen Skyborne
270201	Al'Aketh Brawler
270263	Farseer Maret Firetend
270269	Arbal
270438	Deathstalker Masoj
270459	Alfina Nightgaze
270637	Howin Kindfeather
270667	Farholde Priest
270723	Drazzit Dripvalve
270727	Gizzix Grimegurgle
270780	Qujo
270844	Sylessa Duskwhisper
271034	Gragtharr
271167	Guard Jameson
271181	Eye of Kilrogg
271346	Dragonmaw Infiltrator
271348	Dragonmaw Soulbinder
271351	Dragonmaw Reclaimer
271373	Subdued Dragonspawn
271481	Renegade Fire Elemental
271546	Mountaineer Gretchen
271613	Unfinished Abomination
271961	Webbed Forsaken
271968	Forsaken Adventurer
272054	Avatar of Saeyleenan
272096	Befouled Webwood
272203	Perith Stormhoof
272526	Glix Xizzix
272633	Nuara Tremorhoof
273017	Fendaal Windstone
273127	Finaida Earthbore
273967	High Order Messenger
274734	Yiyo Nightwalker
274833	An'drak
274834	Evermore
274844	Culli Springwind
274845	Pallwick Boneset
274868	Gabbel Shattergale
274873	Battlesmith Vaelgrim
274912	Relreo Emberlight
274916	Vigilant Deathguard
274930	Lyvia Stormsinger
274934	Amandriel
275044	Dragonmaw Warder
275045	Dragonmaw Saboteur
275103	Deathguard Veteran
275273	Brelinda McFarry
275276	Nizook Boof
275353	Merleaux
275437	Dark Enforcer
275491	Randal Emerson
275657	Heglan Shadeeye
275683	Sentinel Eralya Leafshadow
275744	Sentinel Lynessa Duskblossom
275767	Herak the Pillager
275789	Malah Longwind
275811	Pal'juh
275954	Bareth Dawnstone
276003	Minor Ice Elemental
276110	Knight of Mourning
276170	Belanaa Windveil
276171	Oura Stormspinner
276215	Kirin Tor Enforcer
276401	Nascent Pylon Protector
276415	Windshaper Guardian
276416	Windshaper Elementalist
276730	Swift Stormsaber
276731	Swift Mistsaber
276732	Swift Frostsaber
276737	Swift Gray Ram
276779	Swift Brown Ram
276783	Swift White Ram
276795	Anya Rince
276798	Malus
276804	Deelio
276805	Swift Gray Wolf
276832	Swift Timber Wolf
276833	Swift Brown Wolf
276876	Great Brown Kodo
276877	Great Gray Kodo
276879	Great White Kodo
277062	Ancelina
277067	Vela El'wyth
277154	Kyle the Frenzied
277182	Ahab Wheathoof
277402	Xephos Lehparsi
277723	Jaekal Galeshot
278116	Adem Spiresong
278305	Velician
]]
ns.NAMES.o = [[
31	Old Lion Statue
33	Locked Chest
34	Old Jug
35	Captain's Footlocker
36	Broken Barrel
47	Wanted: Lieutenant Fangore
55	A half-eaten body
56	Rolf's corpse
59	Mound of loose dirt
60	Wanted: Gath'Ilzogg
61	A Weathered Grave
68	Wanted Poster
76	An Empty Jar
256	WANTED
257	Suspicious Barrel
259	Half-buried Barrel
261	Damaged Crate
269	Guarded Thunder Ale Barrel
270	Unguarded Thunder Ale Barrel
287	Bookie Herod's Records
288	Bookie Herod's Strongbox
711	Wanted!
1561	Sealed Crate
1585	Explosive Charge
1593	Corpse Laden Boat
1599	Shallow Grave
1609	Dragonmaw Catapult
1627	Dalaran Crate
1721	Locked ball and chain
1722	Locked ball and chain
1728	Dusty Rug
1738	Syndicate Documents
1739	Syndicate Documents
1740	Syndicate Documents
1761	Hillsbrad Proclamation
1763	WANTED
1767	Helcular's Grave
1768	Flame of Azel
1769	Flame of Veraz
1770	Flame of Uzel
2008	Dangerous!
2059	A Dwarven Corpse
2076	Bubbling Cauldron
2083	Bloodsail Correspondence
2553	A Soggy Scroll
2555	Musty Scroll
2556	Cortello's Treasure
2652	Ebenezer Rustlocke's Corpse
2688	Keystone
2701	Iridescent Shards
2702	Stone of Inner Binding
2703	Trollbane's Tomb
2704	Cache of Explosives
2713	Wanted Board
2734	Waterlogged Chest
2868	Crumpled Map
2875	Battered Dwarven Skeleton
2908	Sealed Supply Crate
3189	Attack Plan: Valley of Trials
3190	Attack Plan: Sen'jin Village
3192	Attack Plan: Orgrimmar
3525	The Altar of Fire
3643	Old Footlocker
3644	Bael Modan Flying Machine
3737	Bubbling Fissure
3972	WANTED
4072	Main Control Valve
4141	Control Console
6751	Strange Fruited Plant
6752	Strange Fronded Plant
6906	Red Raptor Nest
6907	Blue Raptor Nest
6908	Yellow Raptor Nest
7923	Denalan's Planter
10076	Scrying Bowl
12666	Twilight Tome
15885	Shrine Of Remulos
16393	Ancient Flame
17182	Buzzbox 827
17183	Buzzbox 411
17184	Buzzbox 323
17185	Buzzbox 525
17188	The Lay of Ameth'Aran
17189	The Fall of Ameth'Aran
19024	Hidden Shrine
19027	Tome of Mel'Thandris
19030	Mound of Dirt
19594	Venture Co. Copter Pad
19599	Talon Den Hoard
19901	Circle of Imprisonment
20352	Circle of Imprisonment
20359	Egg of Onyxia
20805	Rizzle's Unguarded Plans
20985	Loose Dirt
20992	Black Shield
21015	Hoofprints
21016	Hoofprints
21042	Theramore Guard Badge
24776	Yuriv's Tombstone
32569	Galen's Strongbox
35251	Karnitol's Chest
50961	Malem Chest
61934	Brazier of the Dormant Flame
61935	Regulator Valve
61936	Fuel Control Valve
102986	Ju-Ju Heap
112888	Dusty Shelf
112948	Intrepid's Locked Strongbox
113791	Brazier of Everfount
138492	Shards of Myzrael
138498	Temple of the Moon Fountain
141980	Spectral Lockbox
142122	Wanted Poster
142127	Rin'ji's Secret
142151	Sealed Barrel
142179	Solarsal Gazebo
142195	Woodpaw Battle Map
142343	Uldum Pedestal
142702	Venom Bottle
142703	Venom Bottle
142704	Venom Bottle
142705	Venom Bottle
142958	Feralas: A History
144063	Equinex Monolith
144066	First Witherbark Cage
144067	Second Witherbark Cage
144068	Third Witherbark Cage
144070	Sharpbeak's Cage
144071	Highvale Records
144072	Highvale Notes
144073	Highvale Report
148498	Altar of Suntara
148503	Fire Plume Ridge Hot Spot
148504	A Conspicuous Gravestone
149025	Sentry Brazier
149030	Sentry Brazier
149031	Sentry Brazier
149032	Sentry Brazier
149047	Torch of Retribution
149502	Hoard of the Black Dragonflight
150075	Wanted Poster
151286	Kaldorei Tome of Summoning
153556	Thaurissan Relic
156561	Wanted Poster
160840	Soft Dirt Mound
161504	A Small Pack
161505	A Wrecked Raft
164909	Wrecked Row Boat
164953	Large Leather Backpacks
164954	Zukk'ash Pod
164955	Northern Crystal Pylon
164956	Western Crystal Pylon
164957	Eastern Crystal Pylon
173265	Wooden Outhouse
174682	Beware of Pterrordax
175226	Beached Sea Creature
175227	Beached Sea Creature
175230	Beached Sea Creature
175233	Beached Sea Creature
175320	WANTED: Murkdeep!
175524	Mysterious Red Crystal
175586	Jaron's Wagon
175587	Damaged Crate
175704	Singed Letter
175894	Janice's Parcel
175944	Sacred Fire of Life
176091	Deadwood Cauldron
176115	Wanted Poster - Arnak Grimtotem
176158	Brazier of Pain
176159	Brazier of Malice
176160	Brazier of Suffering
176161	Brazier of Hatred
176190	Beached Sea Turtle
176191	Beached Sea Turtle
176192	Catalogue of the Wayward
176196	Beached Sea Turtle
176197	Beached Sea Turtle
176198	Beached Sea Turtle
176317	The Argent Hold
176361	Scourge Cauldron
176392	Scourge Cauldron
176393	Scourge Cauldron
177289	Scourge Cauldron
177491	Termite Barrel
177667	Torn Scroll
177675	Mound of Dirt
177786	Rackmore's Chest
177787	Rackmore's Log
177904	Wanted Poster: Besseleth
177929	Gaea Dirt Mound
178090	Marla's Grave
179827	Wanted/Missing/Lost & Found
179913	Call to Arms!
180448	Wanted Poster: Deathclasp
406918	Messenger Bag
409289	Strange Orb
409311	Spear of Mannoroth
409315	Shattered Orb
410369	Dead Drop
415106	Burned-Out Remains
415107	Burned-Out Remains
417072	Nailed Plank
417353	Extinguished Campfire
418855	Illari's Loot Cache
423703	Broken Warhammer
424005	Pocket Litter
424006	Hastily Rolled-Up Satchel
424007	Carved Figurine
424010	Nailed Plank
424012	Mound of Dirt
441061	Weathered Etching
456682	Half-Buried Mech
456685	Access Hatch
457056	Red Bag
459259	Mech Arm
462236	Mysterious Chest
506307	Legashi Cauldron
527828	Saria's Knapsack
556628	Syndicate Documents
556669	Dangerous!
556670	WANTED
556683	Shallow Grave
563442	Kobold Tracks
566037	Charred Remains
577959	Shen'dralar Pylon
581792	Detonator
581820	Dusty Bedroll
581822	Bloodstained Satchel
581918	WANTED!
610954	Bounty Available: Vulgara the Insatiable!
613848	Battle Cache
619896	Forgotten Shrine
621813	Loose Soil
625582	Fuzzle's Treasure
628948	WANTED!
629761	Painted Hide
630696	Dragonmaw Catapult
630887	Venture Co. Ledger
645153	Offering Stone
645164	WANTED!
645166	WANTED!
649051	Wanted: Incinerator Gar'im
650234	Loose Cog
651262	Unmarked Grave
651409	Corrupted Growth
652438	Carving
652449	Bone Pile
654121	Embroidered Scabbard
654126	Weathered Anchor
654846	Lost Journal
654925	Lost Journal
656157	Syndicate Footlocker
656786	Troll Remains
656789	Lost Shipping Crate
656815	Old Wardrobe
658115	Lost Shipping Crate
658116	Lost Shipping Crate
658117	Lost Shipping Crate
660739	Ritual Fire
660964	Misplaced Packages
661516	Thoroughly Scavenged Supplies
661778	Statue of Malorne
665289	Discarded Fishing Toolbox
668183	Argent Wayfinder
669176	Gleaming Crescent Pendant
671518	Tattered Spellbook
672330	Dragonmaw Armaments
673101	Tarantula Egg
673378	Oracle Tree Bark
697118	Windstone Formation
707249	Wanted
710894	Bookshelf
]]
