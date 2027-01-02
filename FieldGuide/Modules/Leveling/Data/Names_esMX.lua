-- Names of quests, creatures and objects (esMX), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
if GetLocale() ~= "esMX" then return end
local ns = select(2, ...).Leveling.module
ns.NAMES.q_loc = [[
2	La garfa de Garrafilada
5	La hambruna de Alterio
6	La recompensa por Garrick Piesuaves
7	La limpieza del campamento kóbold
8	Un trato de pícaro
9	Campos de la muerte
10	La redención de Patagolpe
11	Recompensas por los gnolls Zarparrío
12	La Milicia Popular
13	La Milicia Popular
14	La Milicia Popular
15	Investiga la Mina del Eco
18	Hermandad de ladrones
20	La amenaza de los Roca Negra
21	Refriega en el Eco
22	Pastel de hígado de dentosangre
23	La pata de Ursangous
24	La cabeza de Shadumbra
25	Paralización en Espolón
26	Una lección que aprender
27	Una lección que aprender
28	La prueba del lago
29	La prueba del lago
30	La prueba del león marino
31	Forma acuática
32	La sublevación de los silítidos
33	Lobos en la frontera
34	Una visita poco grata
35	Más preocupaciones
36	Estofado de los Páramos de Poniente
37	Encuentra a los guardias perdidos
38	Estofado de los Páramos de Poniente
39	Entrega el informe de Thomas
40	Un peligro con olor a pescado
45	Descubre el destino de Rolf
46	Recompensas por los múrlocs
47	Intercambio de polvo de oro
48	Dulce ámbar
49	Dulce ámbar
52	Proteger la frontera
53	Dulce ámbar
54	Informa en Villadorada
55	Morbent Vil
56	La Guardia Nocturna
57	La Guardia Nocturna
58	La Guardia Nocturna
59	Armadura de paño y cuero
60	Las velas de los kóbolds
61	Un envío para Ventormenta
62	La Mina Abisal
63	La llamada del agua
64	La reliquia olvidada
65	La hermandad de los Defias
66	La leyenda de Stalvan
67	La leyenda de Stalvan
68	La leyenda de Stalvan
69	La leyenda de Stalvan
70	La leyenda de Stalvan
71	Informa a Thomas
72	La leyenda de Stalvan
74	La leyenda de Stalvan
75	La leyenda de Stalvan
76	La Cantera de Jaspe
77	Una situación peliaguda
78	La leyenda de Stalvan
79	La leyenda de Stalvan
80	La leyenda de Stalvan
81	Entrega el calimocho
82	Investigación en la Guarida Ponzoñosa
83	Artículos rojos de lino
84	Vuelve con Billy
85	El collar perdido
86	Un pastel para Billy
87	Dientes de Oro
88	¡Princesa debe morir!
89	El puente sempiterno
90	Kebab de lobo sazonado
91	Ley de Solomon
92	Estofado Crestagrana
93	Los pasteles de cangrejo oscuro
94	Un ojo vigilante
95	La venganza de Sven
96	La llamada del agua
97	La leyenda de Stalvan
98	La leyenda de Stalvan
99	La locura de Arugal
100	La llamada del agua
101	El Tótem de castigo
102	En patrulla por los Páramos de Poniente
103	Guardián de la Llama
104	La amenaza costera
105	Ah, Andorhal
106	Jóvenes enamorados
107	Una nota para William
109	Habla con Gryan Mantorrecio
110	Análisis de trozos de insecto
111	Habla con la abuelita
112	La recolección de algas
113	Análisis de trozos de insecto
114	La fuga
115	Magia de las Sombras
116	Tiempos de sequía
118	El precio de unas herraduras
119	Regresa junto a Verner
120	Mensajero a Ventormenta
121	Mensajero a Ventormenta
122	Escamas de barriga
123	El Coleccionista
124	El aullido de los gnolls
125	Las herramientas perdidas
126	El aullido de las colinas
127	Pescado a la venta
128	La recompensa de Roca Negra
129	Una comida gratis
130	Una visita al herborista
131	Un ramo de narcisos
132	La hermandad de los Defias
133	Un espantapájaros para necrófagos
134	Ladrones ogros
135	La hermandad de los Defias
136	El tesoro escondido del capitán Sanders
138	El tesoro escondido del capitán Sanders
139	El tesoro escondido del capitán Sanders
140	El tesoro escondido del capitán Sanders
141	La hermandad de los Defias
142	La hermandad de los Defias
143	Mensajero a los Páramos de Poniente
144	Mensajero a los Páramos de Poniente
145	Mensajero a Villa Oscura
146	Mensajero a Villa Oscura
147	La persecución
148	Suministros de Villa Oscura
149	Hilo de cabello de fantasma
150	Cazadores furtivos
151	La pobre y vieja Blanchy
152	Hay moros en la costa
153	Pañuelos rojos de cuero
154	Devuelve el peine
155	La hermandad de los Defias
156	Busca flores podridas
157	Devolver el pelo
158	Zumo de zombi
159	Entrega de zumo
160	Nota para el alcalde
161	Se aproxima una oscura amenaza
162	La sublevación de los silítidos
163	Cerro del Cuervo
164	Entrega a Sven
165	El ermitaño
167	Oh, hermano...
168	Recolección de recuerdos
169	Se busca: Gath'Ilzogg
170	Una nueva amenaza
173	Huargen en el bosque
174	Mira las estrellas
175	Mira las estrellas
176	SE BUSCA: "Hogger"
177	Mira las estrellas
178	Theocritus recupera el colgante
179	Los enanos modistos
180	Se busca: Teniente Fangore
181	Mira las estrellas
182	La cueva de los trols
183	Cazador de jabalíes
184	Las escrituras de Cejade
185	Domina el tigre
186	Maestría en tigres
187	Domina el tigre
188	Domina el tigre
189	Orejas de Sangrapellejo
190	Domina la pantera
191	Domina la pantera
192	Maestría en panteras
193	Domina la pantera
194	Domina el raptor
195	Domina el raptor
196	Domina el raptor
197	Domina el raptor
198	Suministros para el soldado Thorsen
199	Se aproxima una oscura amenaza
200	Corredor Herod
201	Investiga el campamento
202	Coronel Kurzen
203	La segunda rebelión
204	Mala medicina
205	Brujería trol
207	El misterio de Kurzen
208	Caza mayor
209	Colmillos Machacacráneos
210	La cocina de Krazek
211	Ah, Andorhal
212	Un plato bien frío
213	OPA hostil
215	Los secretos de la jungla
216	Entre una roca y un Piel de Cardo
217	En defensa de las tierras del rey
218	El diario robado
219	Desaparecido en combate
220	La llamada del agua
221	Huargen en el bosque
222	Huargen en el bosque
223	Huargen en el bosque
224	En defensa de las tierras del rey
225	La lápida desgastada
226	Con los lobos en los talones
227	Morgan Ladimor
229	La hija superviviente
230	El campamento de Sven
231	El amor de una hija
232	Un recado para la boticaria Zinge
233	Entrega de correo en el Valle de Crestanevada
234	Entrega de correo en el Valle de Crestanevada
235	La Caza de Vallefresno
237	En defensa de las tierras del rey
238	Un recado para la boticaria Zinge
239	El Cuartel de Arroyoeste necesita ayuda
240	Regresa junto a Alterio
243	In situ
244	Gnolls invasores
245	Las amenazas de ocho patas
246	Evaluar la amenaza
247	El fin de la Caza
248	Ver más allá
250	Se aproxima una oscura amenaza
251	Traduce la nota de Abercrombie
252	Una traducción para Ello
253	La novia del embalsamador
255	Mercenarios
256	SE BUSCA: Chok'sul
257	La fanfarronada de un cazador
258	El reto de un cazador
261	El sendero Escarlata
262	La figura en las sombras
263	En defensa de las tierras del rey
264	Hasta que la muerte nos separe
265	La búsqueda de la figura continúa
266	Preguntas en la posada
267	La amenaza trogg
268	Entrega para Sven
269	En busca de sabiduría
270	La flota maldita
271	La venganza de Vyrin
272	La prueba del león marino
273	Aprovisionar la excavación
274	Se aproxima una oscura amenaza
275	Ampollas en la tierra
276	Patas sucias
277	No al fuego
278	Se aproxima una oscura amenaza
279	Zarpas de las profundidades
280	Se aproxima una oscura amenaza
281	Recuperación de bienes
282	Las observaciones de Senir
283	Se aproxima una oscura amenaza
284	La búsqueda continúa
285	Inspecciona más casuchas
286	Devuelve la Estatuilla
287	Poblado Peloescarcha
288	La Tercera Flota
289	La tripulación maldita
290	Purga de la maldición
291	Los informes
292	El ojo de Paleth
293	Limpieza del ojo
294	La venganza de Ormer
295	La venganza de Ormer
296	La venganza de Ormer
297	Recoger ídolos
298	Un informe sobre el avance de la excavación
299	Desvelando el pasado
301	Informe a Forjaz
302	Pólvora para Vetaferro
303	La guerra contra los Hierro Negro
304	Una misión hedionda
305	La búsqueda del equipo de excavación
306	La búsqueda del equipo de excavación
307	Zarpas asquerosas
309	Proteger el envío
310	Rivales acérrimos
311	Regresa junto a Marleth
312	La reserva robada de Tundra MacGrann
313	El Cubil Pardo
314	La protección del rebaño
315	La cerveza perfecta
317	Los suministros del reactor a vapor
318	La tajada
319	Un favor a cambio de un barril de tajada
320	Regresa junto a Bramiz
321	Hierro Forjaluz
322	Brazo bendito
323	Pon a prueba tu valor
324	Los lingotes perdidos
325	Armado y listo
328	La llave oculta
329	¡Espía descubierto!
330	Horarios de patrulla
331	Informa a Doren
332	Publicidad de la bodega
333	Harlan necesita un nuevo suministro
334	Un paquete para Thurman
335	Una noble cerveza
336	Una noble cerveza
337	Un libro viejo de Historia
338	Las verdes colinas de Tuercespina
339	Capítulo I
340	Capítulo II
341	Capítulo III
342	Capítulo IV
343	Hablando de entereza
344	Hermano Paxton
345	Suministros de tinta
346	Regresa junto a Kristoff
347	La mena de Rethban
348	La fiebre de Tuercespina
350	Mira por un viejo amigo
351	¡Encontrar a OOX-17/TN!
353	Una entrega a Pico Tormenta
354	Muertes en la familia
355	Habla con Sevren
356	Patrulla de la retaguardia
357	La identidad del exánime
358	Profanadores
359	Las obligaciones de los Renegados
360	Regresa junto al magistrado
361	Una carta sin entregar
362	Los molinos fantasma
363	Desvelo brutal
364	Los autómatas
365	Campos de pena
366	Devuelve el libro
367	Una nueva Peste
368	Una nueva Peste
369	Una nueva Peste
370	En guerra con la Cruzada Escarlata
371	En guerra con la Cruzada Escarlata
372	En guerra con la Cruzada Escarlata
373	La carta sin enviar
374	Prueba de defunción
375	El frío de la muerte
376	Los Malditos
379	Aplacar esa sed
380	Hoya Nocturácnidas
381	La Cruzada Escarlata
382	El mensajero rojo
383	Información decisiva
384	Costillas de jabalí a la cerveza
385	La caza de crocoliscos
392	Extraño visitante
393	Sombras del pasado
394	La cabeza de la bestia
395	El fin de la Hermandad
396	Una audiencia con el Rey
397	Nos has hecho un gran servicio
398	Se busca: Ojo de cresa
399	Principios humildes
400	Herramientas para Brasacerada
401	Espera a que Sirra acabe
404	Una tarea pútrida
405	El exánime pródigo
407	Campos de pena
408	La Cripta de la Familia
409	Prueba de lealtad
411	El regreso del exánime pródigo
412	Operación Recombobulación
413	Cerveza negra Brillante
414	Cerveza negra para Kadrell
415	La nueva bebida de Rejold
416	Mata ratas
417	Vengar al piloto
418	Morcillas de Thelsamar
419	El piloto perdido
420	Las observaciones de Senir
421	Demuestra tu valía
422	La locura de Arugal
423	La locura de Arugal
424	La locura de Arugal
425	Ivar el Hediondo
426	La invasión de los molinos
427	En guerra con la Cruzada Escarlata
428	Los Mortacechadores desaparecidos
429	Corazones salvajes
430	Regresa junto a Quinn
432	¡Malditos troggs!
433	El servidor público
434	El ataque
435	Escolta a Erland
436	La excavación de Vetaferro
437	El Campo Muerto
438	El Viejo Embarcadero
439	Pistas de Putrepellejos
440	El anillo grabado
441	Raleigh y Entrañas
442	Asalto a la Isla de Fenris
443	Icor de Putrepellejo
444	El origen de los Putrepellejos
445	Entrega a Bosque de Argénteos
446	Thule Corvozarpa
447	Una fórmula mortal
448	Preséntate ante Hadrec
449	El informe de los Mortacechadores
450	Una fórmula mortal
451	Una fórmula mortal
452	La emboscada de Aldea Piroleña
453	Encuentra la figura misteriosa
454	Tras la emboscada
455	El asedio de Algaz
456	El equilibrio de la naturaleza
457	El equilibrio de la naturaleza
458	La protectora de los bosques
459	La protectora de los bosques
460	Descansar en piezas
461	El nicho oculto
463	El Guardaverde
464	Estandartes de batalla
465	La estrategia de Nek'rosh
466	Búsqueda de incendicita
467	La búsqueda de los Roscapiedra
468	Preséntate ante el montaraz Piedragar
469	Entrega cotidiana
470	Abriéndose paso entre los mocos
471	Deberes de aprendiz
472	La caída de Dun Modr
473	Preséntate ante el capitán Puñorrecio
474	Derrota a Nek'rosh
475	Una brisa problemática
476	Corrupción en Tuercepinos
477	Pasa la frontera
478	Mapas y runas
479	Las investigaciones de Molino Ámbar
480	El Tejedor
481	El análisis de Dalar
482	Las intenciones de los Dalaran
483	Las Reliquias del Despertar
485	¡Encuentra a OOX-09/TI!
486	Ursal el Violento
487	El camino a Darnassus
488	Las apuestas de Zenn
489	¡Búsqueda de redención!
490	Recompensa por: fúrbolgs Tuercepinos
491	Una varita para Bethor
492	Una nueva Peste
493	Viaja a Laderas de Trabalomas
494	El momento de atacar
495	Corona de Voluntad
496	Elixir de sufrimiento
498	El rescate
499	Elixir de sufrimiento
500	Recompensa Aplastacresta
501	Elixir de dolor
502	Elixir de dolor
504	Belicistas Aplastacresta
505	Asesinos de la Hermandad
506	El legado de Lodonegro
508	El obsequio de Taretha
509	Elixir de agonía
510	Documentos de planificación
511	Una carta cifrada
512	Muertes nobles
513	Elixir de agonía
514	Carta a Pico Tormenta
516	El Desafío de Beren
517	Elixir de agonía
518	Corona de Voluntad
519	Corona de Voluntad
520	Corona de Voluntad
521	Corona de Voluntad
522	Contrato de asesino
523	La muerte del barón
524	Elixir de agonía
525	Más misterios
526	Lingotes Forjaluz
527	La batalla de Trabalomas
528	La batalla de Trabalomas
529	La batalla de Trabalomas
530	La venganza de un esposo
531	La venganza de Vyrin
532	La batalla de Trabalomas
533	Infiltración
536	En la costa
537	Consejo oscuro
538	Costasur
539	La batalla de Trabalomas
540	Proteger el conocimiento
541	La batalla de Trabalomas
542	Regreso a Milton
543	La Tiara Perenolde
544	Colarse en la cárcel
545	Las patrullas de Dalaran
546	Recuerdos de muerte
547	La espada de Humbert
549	SE BUSCA: Personal de la Hermandad
550	La batalla de Trabalomas
551	El papiro encantado
552	La venganza de Helcular
553	La venganza de Helcular
554	La descodificación de Pico Tormenta
555	Sopa de tortuga reconfortante
556	Muestras de piedra
557	Brazales de vínculo
559	La prueba de Farren
560	La prueba de Farren
561	La prueba de Farren
562	Cambio de destino
563	Nueva asignación
564	Una amenaza costosa
566	SE BUSCA: Barón Vardus
567	¡Atención!
568	La defensa de Grom'gol
569	La defensa de Grom'gol
570	El encantamiento de Mok'thardin
571	El encantamiento de Mok'thardin
572	El encantamiento de Mok'thardin
573	El encantamiento de Mok'thardin
574	Fuerzas especiales
575	La oferta y la demanda
576	¡Ojo!
577	Hay que ensamblar
578	La piedra de las mareas
580	El grog de Whiskey el Delgado
581	Caza para Yenniku
582	Caza cabezas
583	Bienvenido a la jungla
584	Las cabezas de los Sangrapellejo
585	Hablando con Nezzliok
586	Hablando con Gan'zulah
587	Tabaco rapé
588	El destino de Yenniku
589	Los cristales canto
590	Un trato de pícaro
591	El Ojo de la mente
592	Salvar a Yenniku
594	Mensaje en una botella
595	Bucaneros Velasangre
596	Collares de huesos sangrientos
597	Bucaneros Velasangre
598	Collar de hueso partido
599	Bucaneros Velasangre
600	La minería de Ventura y Cía.
601	Elementales de agua
602	Análisis mágico
603	Llave de Ansirem
604	Bucaneros Velasangre
605	Fragmentos de cristales canto azules
606	Asusta al Trémulo
607	Regresa junto a MacKinley
608	Bucaneros Velasangre
609	El vudú debido
610	El Guapo" Duncan
611	La maldición de las mareas
613	Abrir la pata de Maury
616	La isla fantasma
617	Tallos de juncos akiris
621	El secreto de Zanzil
622	Regresa junto al cabo Kaleb
623	Tallos de juncos akiris
624	El enigma de Cortello
625	El enigma de Cortello
626	El enigma de Cortello
627	Un favor a Krazek
628	Borceguí
629	El Arrecife Mortal
630	Mensaje en una botella
631	El Puente Thandol
632	El Puente Thandol
633	El Puente Thandol
634	Petición a la Alianza
635	Cristal en las montañas
637	La carta de Sully Balloo
638	Aterratrols
639	El sigilo de Strom
640	El sigilo roto
641	El sigilo de Thoradin
642	La princesa encerrada
643	El sigilo de Arathor
644	El sigilo de Aterratrols
647	Licor de MacKreel
648	¡Rescatar a OOX-17/TN!
649	Recupera el calimocho
650	Recupera el calimocho
651	Piedras de Vínculo
652	Desbloquear la piedra angular
653	Aliados de Myzrael
655	Sentencia
656	Invocar a la princesa
657	Sospechas de una nueva Peste
658	Sospechas de una nueva Peste
659	Sospechas de una nueva Peste
660	Sospechas de una nueva Peste
661	Sospechas de una nueva Peste
662	Rescate en alta mar
663	¡Tierra a vista!
664	Ahogar las penas
665	El tesoro sumergido
666	El tesoro sumergido
667	Muerte desde abajo
668	El tesoro sumergido
669	El tesoro sumergido
670	El tesoro sumergido
671	Magia demoníaca
672	El despertar de los espíritus
673	Magia demoníaca
674	El despertar de los espíritus
675	El despertar de los espíritus
676	La Sentencia
677	Un llamamiento a las armas
678	Un llamamiento a las armas
679	Un llamamiento a las armas
680	Una auténtica amenaza
681	Mansión Redilnorte
682	Distintivos de Stromgarde
683	La petición de Sara Balloo
684	Se busca: Marez Cogulla
685	Se busca: Otto y Lord Falconcrest
686	Un homenaje real
687	Theldurin el Perdido
688	Aliados de Myzrael
689	Un homenaje real
690	Una petición de Malin
691	Valer su peso en oro
692	Los trozos perdidos
693	Empuñar la varita
694	Las defensas de Trelane
695	Un encantamiento de aprendiz
696	Ataque a la torre
697	Una petición de Malin
698	Falta de suministros
699	Falta de suministros
700	Un homenaje real
701	La astucia del raptor
702	La astucia del raptor
703	Alas de águila ratonera a la parrilla
705	La pesca de perlas
706	Encantamientos Llamarada ígnea
707	¡Vetaferro te necesita!
710	Estudio de los elementos: roca
711	Estudio de los elementos: roca
712	Estudio de los elementos: roca
713	Mantener la cabeza fría
714	Un giro... ¿Qué?
717	Terremotos
718	Espejismos
719	Un enano y sus herramientas
720	Un signo de esperanza
723	Tener fe en el porvenir
724	Tener fe en el porvenir
725	Advertir de la amenaza
726	Advertir de la amenaza
727	Ir a Forjaz a buscar el "Compendio" de Yagyin
728	Ir a Entrañas a buscar el "Compendio" de Yagyin
729	El prospector despistado
730	¿Problemas en Costa Oscura?
731	El prospector despistado
732	Terremotos
733	¡A gorronear!
734	Lo tienes crudo
735	La Estrella, la Mano y el Corazón
736	La Estrella, la Mano y el Corazón
737	El saber prohibido
738	Encontrar a Agmond
741	El prospector despistado
742	La Caza de Vallefresno
743	Las Viento Furioso son un peligro
744	Preparación para la ceremonia
745	Compartir la tierra
746	Una excavación de los enanos
747	Empieza la caza
748	Pozos envenenados
749	La Caravana Devastada
750	La caza sigue
751	La Caravana Devastada
752	Una humilde contribución
753	Una humilde contribución
754	La purificación de Pezuña Invernal
755	Los ritos de la Madre Tierra
756	El tótem de Tronacuerno
757	Rito de la fuerza
758	La purificación de Tronacuerno
759	El tótem Ferocrín
760	La purificación de Ferocrín
761	La caza de los aguilones
762	Un embajador del mal
763	Los ritos de la Madre Tierra
764	Los Ventura y Cía.
765	Supervisor Saltatuercas
767	Rito de la Visión
769	Bolsa de pellejo de kodo
770	La capa del demonio marcado
771	Rito de la Visión
772	Rito de la Visión
773	Rito de la Sabiduría
775	Viaje a Cima del Trueno
776	Los ritos de la Madre Tierra
777	Lo tienes crudo
778	Lo tienes crudo
780	Los jabaguerreros
781	Ataque al Campamento Narache
782	Alianzas rotas
783	Una amenaza interna
784	Vencer a los traidores
786	Frustrar los planes kolkar
788	Dientes afilados
789	Aguijón de escórpido
791	Asume tu responsabilidad
792	Familiares viles
793	Alianzas rotas
794	El medallón del Filo Ardiente
805	Preséntate en el Poblado Sen'jin
806	Oscuras tormentas
808	La calavera de Minshina
812	Se necesita un remedio
815	Romper huevos
816	Perdido, pero no olvidado
817	Presa práctica
818	Un espíritu responsable
819	El barril vacío de Chen
821	El barril vacío de Chen
823	Informa a Orgnil
824	Je'neu del Anillo de la Tierra
825	Los restos del naufragio...
827	Roca del Cráneo
829	Neeru Hojafuego
830	Las órdenes del almirante
831	Las órdenes del almirante
832	Sombras Ardientes
833	Cementerio sagrado
834	Las arpías Viento Seco
835	Asegurar las rutas
836	¡Rescata a OOX-09/TI!
837	Invasión
840	Nuevo recluta de la Horda
842	Servicio militar en El Cruce
843	La reclamación de Gann
844	La amenaza de los zancudos de llanura
845	La zhebra
846	La venganza de Gann
847	La astucia del raptor
848	Esporas de hongos
849	La venganza de Gann
850	Los jefes Kolkar
851	Verog el Derviche
852	Hezrul Marcasangre
853	Boticaria Zamah
854	Viaja a El Cruce
855	Los brazales centauro
857	La Lágrima de las Lunas
858	La llave de contacto
860	Sergra Espinoscura
861	Los hábitos del cazador
863	La fuga
864	Regresa junto a la boticaria Zinge
865	Cuernos de raptor
867	Arpías saqueadoras
868	¡A cazar huevos!
869	Raptores ladrones
870	Las Charcas del Olvido
871	Interrupción de los ataques
872	La perturbación termina
874	Mahren Vidente del Cielo
875	Las tenientes arpías
876	Serena Sangrepluma
877	El Oasis Estancado
878	Tribus en guerra
879	Traidores
880	Seres alterados
886	El oasis de Los Baldíos
887	Los filibusteros de los Mares del Sur
888	Botín robado
890	El envío perdido
891	Las armas del Fuerte del Norte
892	El envío perdido
893	Una selección de armas
894	El churumbele
895	SE BUSCA: Barón Longavera
896	La fortuna de un minero
897	El Cosechador
898	Escapar del fuerte
899	Consumido por el odio
900	El churumbele
901	El churumbele
902	El churumbele
903	Merodeadores en Los Baldíos
905	Los segadores furiosos
906	Traidores
907	Los truenagartos iracundos
913	El chillido del halcón trueno
916	Veneno de tejemadera
917	Huevo de Tejemadera
918	Semillas de Brezomadera
919	Brotes de Brezomadera
920	Las invocaciones de Tenaron
921	La corona de la Tierra
922	Rellian Verdeguja
923	Tumores
924	La Semilla del Demonio
927	El corazón musgoso
928	La corona de la Tierra
929	La corona de la Tierra
930	El fruto resplandeciente
931	Fronda fulgurante
932	Odio enraizado
933	La corona de la Tierra
935	La corona de la Tierra
936	Ayuda al archidruida Tótem de Runa
937	El claro encantado
938	Niebla
939	La Flauta de Xavaric
941	Plantar el corazón
942	El prospector despistado
943	El prospector despistado
944	La Espada del Maestro
945	La fuga de Therylune
947	La cueva de las setas
948	Onus
949	El campamento del Martillo Crepuscular
950	Regresa junto a Onus
951	Las reliquias de Mathystra
952	El Páramo de los Ancianos
953	La caída de Ameth'Aran
958	Las herramientas de los Altonato
959	¡A por la botella!
962	Reptilia
963	Un amor eterno
964	Trozos esqueléticos
965	La Torre de Althalaxx
966	La Torre de Althalaxx
967	La Torre de Althalaxx
968	Los Poderes Subyacentes
969	Que la suerte sea contigo
970	La Torre de Althalaxx
973	La Torre de Althalaxx
974	Busca la fuente
975	Alijo de Mau'ari
976	Suministros a Auberdine
977	Yeti... ¿ya hemos llegado?
978	Lechúcico Lunadón
979	Encuentra a Ranshalla
980	Nuevos manantiales
981	La Torre de Althalaxx
982	Profundo océano, mar inmenso
983	La caja mecánica 827
984	La extensión de la amenaza
985	La extensión de la amenaza
986	El maestro perdido
990	El camino de Vallefresno
991	La limpieza de Raene
992	Un estudio de agua de Gadgetzan
993	El maestro perdido
994	Escaparse por la fuerza
995	Escaparse furtivamente
997	Las tierras de Denalan
1000	La nueva frontera
1001	La caja mecánica 411
1002	La caja mecánica 323
1003	La caja mecánica 525
1004	La nueva frontera
1007	La estatuilla antigua
1008	La Ensenada de Zoram
1010	Cabello de Bathran
1011	Los males de los Renegados
1012	Druidas dementes
1015	La nueva frontera
1017	Mago invocador
1018	La nueva frontera
1019	La nueva frontera
1020	Cura de Orendil
1021	¡Vil sátiro! ¡Dríades en peligro!
1022	La Vega del Aullido
1023	La limpieza de Raene
1024	La limpieza de Raene
1025	Una defensa agresiva
1026	La limpieza de Raene
1027	La limpieza de Raene
1028	La limpieza de Raene
1029	La limpieza de Raene
1030	La limpieza de Raene
1031	La Rama de Cenarius
1032	¡Muerte a los sátiros!
1033	Lágrima de Elune
1034	Las Ruinas del Polvo Estelar
1035	Lago Cielo Estrellado
1037	Velinde Cantoestelar
1038	Las pertenencias de Velinde
1039	El puerto de Los Baldíos
1040	Pasaje a Bahía del Botín
1041	La ruta de la caravana
1042	La familia Carevin
1043	La Guadaña de Elune
1044	La respuesta a las preguntas
1045	La limpieza de Raene
1046	La limpieza de Raene
1047	La nueva frontera
1052	El sendero Escarlata
1054	Matanza selectiva
1055	La limpieza de Raene
1056	Viaje a Cima del Espolón
1057	La reconquista de La Vega Carbonizada
1058	Magia del bosque de Jin'Zil
1059	La reconquista de La Vega Carbonizada
1060	Carta para Jin'Zil
1061	Los espíritus del Espolón
1062	Los invasores goblin
1063	La bruja anciana
1064	Ayuda de los Renegados
1065	Viaje a Molino Tarren
1066	Sangre inocente
1067	Regreso a Cima del Trueno
1068	Las sierras XT:4 y XT:9
1069	Huevos de araña musgondo
1070	Estar de guardia en Espolón
1071	Una tregua para el gnomo
1072	Un viejo colega
1074	Ineptitud + Productos químicos = Diversión
1075	Un pergamino de Mauren
1076	Demonios en los Páramos de Poniente
1077	Entrega especial para Gaxim
1078	Escamas cristalizadas para Mauren
1079	Operaciones secretas: plan A
1080	Operaciones secretas: plan B
1081	El recibimiento de Tyrande
1082	Noticias para Centinela Thenysil
1083	Los espíritus iracundos
1084	Los antárboles corruptos
1085	Estar de guardia en Espolón
1086	El aeropuerto de máquinas voladoras
1087	El legado de Cenarius
1089	El Cubil
1090	Órdenes de Gerenzo
1091	Noticias para Kaela
1092	Órdenes de Gerenzo
1093	Súper Segadora 6000
1094	Más instrucciones
1095	Nuevas instrucciones
1096	Gerenzo Silbillave
1097	La tarea de Elmore
1100	El diario de Soliceja
1104	Veneno de El Desierto de Sal
1105	Caparazones endurecidos
1106	Martek el Exiliado
1107	Aletas dorsales taraceadas
1108	Indurio
1110	Las piezas de coche cohete
1111	Maestro de muelles Vertipeluca
1112	Las piezas de Kravel
1113	Corazones de fanatismo
1114	Un envío para los gnomos
1115	Rumores
1116	Polvo onírico en el pantano
1117	Rumores para Kravel
1118	De vuelta a Bahía del Botín
1119	La mezcla de Zanzil y la cerveza de tontos
1120	Emborrachar a los gnomos
1121	Emborrachar a los goblins
1122	Volver a informar a Pinchabujas
1124	Páramo
1125	Los espíritus de Viento del Sur
1126	Una colmena en la torre
1130	Melor manda saludos
1131	Metaleador
1132	Fiora Orejona
1133	Viaje a Astranaar
1134	Alaorgullo del Espolón
1135	Glándulas de veneno de Nido Alto
1136	Faucehielo
1137	Noticias para Fizzle
1138	Rico marisco
1140	La Torre de Althalaxx
1141	La familia y la caña de pescar
1143	La Torre de Althalaxx
1145	El enjambre crece
1146	El enjambre crece
1147	El enjambre crece
1148	Pedazos del enjambre
1149	Prueba de fe
1150	Prueba de resistencia
1151	Prueba de fuerza
1152	Prueba de conocimiento
1153	Una nueva muestra de mineral
1154	Prueba de conocimiento
1159	Prueba de conocimiento
1164	Robar a un ladrón...
1166	Las pertenencias del señor supremo Mok'Morokk
1167	La Torre de Althalaxx
1168	El ejército de los dragones negros
1169	Identificación de linaje
1170	El linaje de Onyxia
1171	El linaje de Onyxia
1172	El linaje de Onyxia
1173	Desafía al señor supremo Mok'Morokk
1175	Un bache en la carretera
1176	Menos peso
1177	¡Qué hambre!
1178	Patrocinio goblin
1179	Los hermanos Pernolatón
1180	Patrocinio goblin
1181	Patrocinio goblin
1182	Patrocinio goblin
1183	Patrocinio goblin
1184	Pedazos del enjambre
1185	Debajo de la quitina había...
1186	El piloto nº18
1187	Los ajustes de Razzeric
1188	La seguridad primero
1189	La seguridad primero
1190	Mantener la velocidad
1194	Los esquemas de Rizzle
1195	La llama sacra
1196	La llama sacra
1197	La llama sacra
1201	Los espías de Theramore
1202	El puerto de Theramore
1204	Sopa de Fangorroca con tropezones
1205	Lodomuerto
1206	Jarl necesita ojos
1218	Especias calmantes
1219	El informe orco
1220	Capitán Vimes
1238	El informe perdido
1239	La cabeza cercenada
1240	El trol médico brujo
1241	El diplomático desaparecido
1242	El diplomático desaparecido
1243	El diplomático desaparecido
1244	El diplomático desaparecido
1245	El diplomático desaparecido
1246	El diplomático desaparecido
1247	El diplomático desaparecido
1248	El diplomático desaparecido
1249	El diplomático desaparecido
1250	El diplomático desaparecido
1251	El escudo negro
1252	Teniente Paval Reethe
1253	El escudo negro
1258	...con tropezones
1259	Teniente Paval Reethe
1261	Las declaraciones de Marg
1262	Informa a Zor
1264	El diplomático desaparecido
1265	El diplomático desaparecido
1266	El diplomático desaparecido
1267	El diplomático desaparecido
1268	Huellas de pezuñas sospechosas
1269	Teniente Paval Reethe
1271	¡Una fiesta en tu honor!
1273	El interrogatorio de Reethe
1274	El diplomático desaparecido
1276	El escudo negro
1282	Le llaman Jim Sonrisas
1284	Huellas de pezuñas sospechosas
1285	Los hombres de Daelin
1286	Los desertores
1287	Los desertores
1319	El escudo negro
1320	El escudo negro
1321	El escudo negro
1322	El escudo negro
1323	El escudo negro
1324	El diplomático desaparecido
1338	Un pedido de Pico Tormenta
1339	La tarea del montaraz Pico Tormenta
1358	Muestra para Helbrim
1359	Una entrega de Zinge
1361	Regthar Portamorta
1362	Los Kolkar de Desolace
1363	La orden de Mazen
1364	La orden de Mazen
1366	Colección de orejas
1367	La alianza con los Magram
1368	La alianza con los Gelkis
1369	Lágrimas rotas
1370	¡A robar provisiones!
1372	El suero de la verdad
1382	Extraña alianza
1383	El suero de la verdad
1384	Asalta a los Kolkar
1385	Políticas brutales
1386	Ataca a los Kolkar
1387	Colección de orejas
1388	El suero de la verdad
1389	Cristales draenetistas
1391	El suero de la verdad
1392	Noboru el Garrote
1393	La huida de Galen
1394	La recta final
1395	Suministros para Nethergarde
1396	Naturaleza invasora
1398	Madera a la deriva
1418	Neeka Marca de Sangre
1419	Ladrones coyote
1420	Un informe para Helgrum
1421	La caravana perdida
1422	La amenaza marítima
1424	Charca de Lágrimas
1425	Entrega el cargamento
1426	La amenaza marítima
1427	La amenaza marítima
1428	Amenaza constante
1429	El exilio de los Atal'ai
1430	Carne fresca
1431	Las relaciones de la Alianza
1432	Las relaciones de la Alianza
1433	Las relaciones de la Alianza
1434	La contaminación del sátiro
1435	Los espíritus ardientes
1436	Las relaciones de la Alianza
1437	Buscando para Vahlarriel
1438	Buscando para Vahlarriel
1439	Buscando a Tyranis
1440	Regresa junto a Vahlarriel
1444	Regresa junto a Fel'Zerul
1447	El diplomático desaparecido
1448	En búsqueda del templo
1449	A las Tierras del Interior
1450	Maestro de grifos Garracha
1451	Rapsodio Machacacanillas
1452	El cubata de Kalimdor de Rapsodio
1453	Los negocios de los Recuperadores en Desolace
1454	El naufragio de Karnitol
1455	El naufragio de Karnitol
1456	El naufragio de Karnitol
1457	El naufragio de Karnitol
1458	Componentes para Recuperadores S.A.
1459	Componentes para Recuperadores S.A.
1465	Buscando para Vahlarriel
1466	Componentes para Recuperadores S.A.
1467	Componentes para Recuperadores S.A.
1469	El relato de Rapsodio
1470	Descubrir el misterio
1471	El vínculo
1472	Devoradora de almas
1473	Criatura Abisal
1474	El vínculo
1476	Corazones puros
1477	Suministros de vital importancia
1478	Las invocaciones de Halgar
1480	El corruptor
1481	El corruptor
1482	El corruptor
1484	El corruptor
1485	Familiares viles
1488	El corruptor
1489	Hamuul Tótem de Runa
1490	Nara Ferocrín
1492	Maestro de muelles Vertipeluca
1498	Camino de defensa
1499	Familiares viles
1501	Criatura Abisal
1502	Thun'grim Vistafuego
1503	Acero fundido
1504	El vínculo
1505	Uzzek, el veterano
1506	Las invocaciones de Gan'rul
1507	Devoradora de almas
1508	Cazul, el ciego
1509	Noticias de Dogran
1510	Noticias de Dogran
1511	Jarabe de Ken'zigla
1512	Un regalo de amor
1513	El vínculo
1515	El cautiverio de Dogran
1516	La llamada de la tierra
1517	La llamada de la tierra
1518	La llamada de la tierra
1519	La llamada de la tierra
1520	La llamada de la tierra
1521	La llamada de la tierra
1523	La llamada del fuego
1524	La llamada del fuego
1525	La llamada del fuego
1526	La llamada del fuego
1527	La llamada del fuego
1528	La llamada del agua
1529	La llamada del agua
1530	La llamada del agua
1531	La llamada del aire
1532	La llamada del aire
1534	La llamada del agua
1535	La llamada del agua
1536	La llamada del agua
1560	La misión de Tooga
1598	El libro robado
1599	Novato
1638	Instrucción de guerrero
1639	Bartleby, el borracho
1640	Vence a Bartleby
1642	Escrito sobre divinidad
1643	Escrito sobre divinidad
1644	Escrito sobre divinidad
1646	Escrito sobre divinidad
1647	Escrito sobre divinidad
1648	Escrito sobre divinidad
1649	Escrito sobre valor
1650	Escrito sobre valor
1651	Escrito sobre valor
1652	Escrito sobre valor
1656	Una tarea por terminar
1661	Escrito sobre nobleza
1665	La jarra de Bartleby
1666	El mariscal Haggard
1667	Jack Dentomuerto
1679	Muren Pico Tormenta
1680	Tormus Forjahonda
1681	Complejo Vetaferro
1682	Armas de hierro gris
1683	Vorlus Pezuñavil
1685	La invocación de Gakin
1686	La sombra de Elura
1689	El vínculo
1690	Justicia para los Vagayermos
1691	Más justicia para los Vagayermos
1692	Mathiel, el herrero
1698	Yorus Cebadiz
1699	El guantelete de Rethban
1701	Armadura de malla endurecida con fuego
1702	El forjador de escudos
1705	Sangre ardiente
1706	La armadura de Grimand
1707	Cazador de faltriqueras de agua
1708	Coral férreo
1710	Cáscaras asoladas
1712	Ciclonio
1713	La invocación
1715	El Cordero Degollado
1716	Devoradora de almas
1717	La invocación de Gakin
1718	El isleño
1719	La Reyerta
1738	Duramen
1739	El vínculo
1758	Libro del conciliábulo
1778	Escrito sobre divinidad
1779	Escrito sobre divinidad
1780	Escrito sobre divinidad
1781	Escrito sobre divinidad
1783	Escrito sobre divinidad
1784	Escrito sobre divinidad
1785	Escrito sobre divinidad
1786	Escrito sobre divinidad
1787	Escrito sobre divinidad
1788	Escrito sobre divinidad
1791	El Vigía del viento
1795	El vínculo
1798	Buscando a Strahad
1799	Los trozos del orbe de Orahil
1801	Libro del conciliábulo
1802	Libro del conciliábulo
1803	Libro del conciliábulo
1804	Libro del conciliábulo
1805	Libro del conciliábulo
1806	La prueba de rectitud
1818	Habla con Dillinger
1819	Ulag el Cuchilla
1820	Habla con Coleman
1821	Reliquias Agamand
1822	Arma reliquia
1823	Habla con Ruga
1824	Prueba en Tierra de Gigantes
1825	Habla con Thun'grim
1839	Ula'elek y los guanteletes brutales
1840	Orm Pezuña Pétrea y el yelmo brutal
1841	Velora Noctis y las musleras brutal
1842	Pezuñas de sátiro
1844	Cuerno de quimera
1846	Tibias de Faucedraco
1858	Mano Destrozada
1860	Habla con Jennea
1861	Lago Espejo
1879	Habla con Bink
1880	Trastónitor maguitronic
1881	Habla con Anastasia
1882	La Hacienda Balnir
1883	Habla con Un'thuwa
1884	Montones de Ju-Ju
1886	Los mortacechadores
1898	Los mortacechadores
1899	Los mortacechadores
1918	El elemento contaminado
1919	Preséntate ante Jennea
1920	Investiga lo que pasa en El Ermitaño Taciturno
1921	Recolección de materiales
1938	Tratado de Ur sobre la Magia de las Sombras
1939	Sumo Hechicero Andromath
1940	Seda prístina de araña
1941	Toga Tejemaná
1942	Prendas de nudo astral
1943	Habla con Deino
1944	Aguas de Xavian
1945	Hermanas sonrientes
1946	Prendas de encaje Abisal
1947	Viaje al pantano
1948	Objetos de poder
1949	Secretos escondidos
1950	Santo y seña
1952	Varitas de mago
1953	Regresa a la Marisma
1954	El orbe infernal
1955	El exorcismo
1957	Oleadas de maná
1958	Poder celestial
1959	Preséntate ante Anastasia
1960	Investiga la tienda de alquimia
1961	Recolección de materiales
1962	Togas del hechizo del fuego
1963	Mano Destrozada
1978	Los mortacechadores
1999	Herramientas de comercio
2038	Suministros de Bingles
2039	Encuentra a Bingles
2041	Habla con Shoni
2078	La venganza de Gyromast
2098	La búsqueda de Gyromast
2118	Tierras apestadas
2138	La limpieza de la infección
2139	La esperanza de Tharnariun
2158	Descanso y relajación
2159	Paquete de Dolanaar
2160	Suministros para Tannok
2161	Un cargamento de peón
2205	Busca el IV:7
2206	El robo
2218	El camino hacia la salvación
2238	Un simple subterfugio
2239	El informe de Onin
2241	Cuando cae la manzana
2242	La llamada del destino
2258	Componentes de Tierras Inhóspitas
2259	Erion Sombrusurro
2260	La orden de Erion
2281	Cita en Crestagrana
2282	Molino de Alther
2298	Una regia sacudida
2299	¡Ve a hablar con Hulfdan!
2300	IV:7
2359	La torre de Klaven
2360	Mathias y los Defias
2378	Encuentra a los Mano Destrozada
2380	Ve a Orgrimmar
2381	Saquear a los saqueadores
2382	Desdio de Trinquete
2383	Papiro simple
2438	El atrapasueños esmeralda
2439	Los discos de platino
2440	Los discos de platino
2458	Agente encubierto
2459	Ferocitas el Comesueños
2460	El saludo de los Mano Destrozada
2478	Misión: Posible, pero no probable
2479	La ayuda de Hinott
2480	La ayuda de Hinott
2498	Regresa junto a Denalan
2499	Roblegüello
2500	Componentes de Tierras Inhóspitas
2518	Las lágrimas de la Luna
2519	El templo de la Luna
2520	El Sacrificio de Sathrah
2541	El druida durmiente
2561	El druida de la Zarpa
2581	Papadas de hiena risitas
2583	La vitalidad del jabalí
2585	El golpe decisivo
2601	El bocado de basilisco
2603	El vigor del buitre
2605	El goblin sediento
2606	Un buen sabor
2607	Toque de Zanzil
2608	Toque de Zanzil
2609	Toque de Zanzil
2621	El deshonrado
2622	Las órdenes perdidas
2623	La voz del pantano
2641	El ingrediente secreto de Roxio
2661	Un envío para Marin
2662	El elixir de Tragonublo
2681	Las piedras que nos vinculan
2701	Los héroes de los antiguos
2702	Los héroes de los antiguos
2742	¡Capturaron a Rin'ji!
2743	La cubierta de la Oscuridad
2744	El cazademonios
2745	Infíltrate en el castillo
2746	Objetos importantes
2766	¡Encuentra a OOX-22/FE!
2767	¡Escolta a OOX-22/FE!
2781	SE BUSCA: Califa Escorpijón
2782	El secreto de Rin'ji
2783	Peleas mezquinas
2784	Pérdida de honor
2801	Una historia triste
2821	La marca de la calidad
2822	La marca de la calidad
2844	El guardián gigante
2845	Las andanzas de Shay
2862	En guerra con los Zarpaleña
2863	Ataca a los Alfas
2866	Las Ruinas de Solarsal
2867	Regresa al Bastión Plumaluna
2869	En contra de los Crestafuria
2870	En contra de Lord Shalzaru
2871	Entrega la reliquia
2872	La deuda de Stoley
2873	El envío de Stoley
2874	Un envío para MacKinley
2875	SE BUSCA: Andre Barbafuego
2876	El registro náutico
2877	La limpieza de Roca Oculta
2879	El báculo de Equinex
2880	Los collares de trols
2902	Investiga a los Zarpaleña
2903	Los planes de batalla
2933	Botellas de veneno
2934	Glándula de veneno intacta
2935	Consulta al maestro Gadrin
2937	Invocar a Shadra
2938	Veneno para Entrañas
2939	La búsqueda del conocimiento
2940	Feralas: una historia
2941	El préstamo
2942	La Piedra del mañana
2943	Regresa junto a Troyas
2944	La Superinstantánea FX
2946	A ver qué pasa
2948	Mejora gnómica
2950	Nogg mejora el anillo
2954	El vigía de piedra
2963	Presagios de Uldum
2964	Una tarea futura
2965	Presagios de Uldum
2966	A ver qué pasa
2967	Regresa a Cima del Trueno
2968	Una tarea futura
2969	Libertad para todas las criaturas
2970	La justicia del castigo
2972	La justicia del castigo
2973	El lustre de una nueva capa
2974	Un descubrimiento siniestro
2975	Los ogros de Feralas
2976	Un descubrimiento siniestro
2977	Regresa a Forjaz
2978	El pergamino Gordunni
2979	Una ceremonia oscura
2980	Los ogros de Feralas
2981	Una amenaza en Feralas
2982	Las Altas Tierras Salvajes
2983	La llamada del fuego
2984	La llamada del fuego
2987	El cobalto Gordunni
2988	Las jaulas de Secacorteza
2989	El Altar de Zul
2990	Thadius Sombramacabra
2992	El ritual de adivinación
2993	Regresa a las Tierras del Interior
2994	Salvar a Picoafilado
2995	Líneas de comunicación
2996	Buscando a Strahad
2997	Escrito sobre divinidad
2998	Escrito sobre divinidad
2999	Escrito sobre divinidad
3001	Buscando a Strahad
3002	El orbe Gordunni
3022	Un envío frágil
3062	Corazón oscuro
3063	Venganza contra Nortearroyo
3065	Tablilla simple
3082	Tablilla con grabados
3083	Tablilla encriptada
3084	La tablilla con runas grabadas
3085	Tablilla sacralizada
3086	Tablilla glífica
3087	Papiro con grabados
3088	Papiro encriptado
3089	El papiro con runas grabadas
3090	Papiro corrupto
3091	La nota simple
3092	La nota con grabados
3093	La nota con runas grabadas
3094	La nota verdeante
3095	Un pergamino simple
3096	Un pergamino codificado
3097	Un pergamino sacralizado
3098	Un pergamino glífico
3099	Un pergamino corrupto
3100	Una carta simple
3101	Una carta consagrada
3102	Una carta cifrada
3103	Una carta sacralizada
3104	Una carta glífica
3105	Una carta manchada
3106	Runa simple
3107	Runa consagrada
3108	Runa con grabados
3109	Runa codificada
3110	Runa sacralizada
3112	Memorándum simple
3113	Memorándum encriptado
3114	Memorándum glífico
3115	Memorándum corrupto
3116	El sigilo simple
3117	El sigilo con grabados
3118	El sigilo cifrado
3119	Sigilo sacralizado
3120	El sigilo verdeante
3121	Una extraña petición
3122	Regresa junto al médico brujo Uzer'i
3123	Probar la vasija
3124	Muisek de hipogrifo
3125	Muisek de dragón feérico
3126	Muisek de antárbol
3127	Muisek de gigante montés
3128	Materiales naturales
3129	Armas del espíritu
3130	En contra de los Crestafuria
3161	Gahz'rilo
3181	El cuerno de la bestia
3182	Certificado de autenticidad
3201	¡Al fin!
3221	Habla con Renferrel
3261	Jorn Vidente del Cielo
3281	Plata robada
3301	Mura Tótem de Runa
3361	Las penurias de un refugiado
3362	El Valle Cardizal
3364	Entrega una infusión de albaza hirviendo
3365	Devuelve la taza
3367	Piedras de Suntara
3368	Piedras de Suntara
3369	En las pesadillas
3370	En las pesadillas
3371	La justicia de los enanos
3372	Libéralos
3374	La esencia de Eranikus
3376	La cabeza de Cornapunta
3377	El rezo a Elune
3378	El rezo a Elune
3441	Castigo divino
3442	La llama pura
3443	Forjar el mango
3444	El círculo de piedra
3445	El Templo Sumergido
3448	Encargarse de la investigación
3449	Runas Arcanas
3450	Un simple envío
3451	Una señal para el envío
3452	El soporte para la llama
3453	La antorcha de reprensión
3454	La antorcha de reprensión
3461	Regresa junto a Tymor
3462	Escudero Maltrake
3463	¡Préndeles fuego!
3481	Abalorios...
3501	Todo cuenta en grandes cantidades
3505	Traición
3508	Romper el amuleto
3509	El nombre de la bestia
3510	El nombre de la bestia
3511	El nombre de la bestia
3512	Como diría Eranikus...
3513	El pergamino rúnico
3514	La presencia de la Horda
3517	El robo de conocimientos
3518	Entrega a Magatha
3519	Un amigo en apuros
3520	Los espíritus de los estridadores
3521	El antídoto de Iverron
3522	El antídoto de Iverron
3524	Varado
3541	Entrega a Jes'rimon
3542	Entrega a Andron Gant
3561	Entrega al archimago Xylem
3562	El pago de Magatha a Jediga
3563	El pago de Jes'rimon a Jediga
3564	El pago de Andron a Jediga
3565	El pago de Xylem a Jediga
3566	¡Arriba, Obsidion!
3568	La filtración de la corrupción
3569	La filtración de la corrupción
3601	¡Kim'jael, claro!
3602	Azsharita
3621	La formación de Aterravil
3625	Armas Fel en Azsharita encantada
3626	Regresa a Las Tierras Devastadas
3627	Juntar pedazos del amuleto
3628	Eres Rakh'likh, demonio
3631	Invoca un corcel vil
3661	¿Creados por Elune?
3681	Escrito sobre divinidad
3701	Las humeantes Ruinas de Thaurissan
3702	Las humeantes Ruinas de Thaurissan
3721	Tu propio OOX
3741	El collar de Hilary
3761	Tierra de Un'Goro
3762	Ayuda al archidruida Tótem de Runa
3763	Ayuda al archidruida Corzocelada
3764	Tierra de Un'Goro
3765	Lejana corrupción
3781	Investigar la mañagrana
3782	Investigar la mañagrana
3783	Yeti... ¿ya hemos llegado?
3784	Ayuda al archidruida Tótem de Runa
3787	La petición de Jonguja
3788	La petición de Jonguja
3789	Ayuda al archidruida Corzocelada
3790	Ayuda al archidruida Corzocelada
3821	Roca Machacamiedo
3823	El exterminio de los Pirontraña
3824	Gor'tesh, el Señor de los toscos
3825	Una cabeza ogro empalada = FIESTA
3841	Un huérfano que busca un hogar
3843	Un nuevo miembro en la familia
3844	Un secreto bien guardado
3845	Un secreto bien guardado
3881	Salvar a la expedición
3882	Choca esos huesos
3883	Ecología alienígena
3884	Diario de Williden
3901	Sacudir esqueletos
3902	Hurgar en Camposanto
3904	La cosecha de Milly
3905	Informe de la vendimia
3908	Un secreto bien guardado
3909	El Elixir de Videre
3912	Encuentro en la tumba
3913	Una situación mortal
3914	La Espada de Linken
3921	Wenikee Tuercasmil
3922	Engranajes
3923	Rilli Gapegajoso
3941	La ayuda de una gnoma
3942	Recuerdos de Linken
3961	La aventura de Linken
3962	Ir solo es peligroso
4005	Aquamentas
4021	¡Contraataca!
4022	Un sabor a llamarada
4023	Un sabor a llamarada
4061	La revuelta de las máquinas
4062	La revuelta de las máquinas
4084	Corazón de plata
4101	Purificación de Frondavil
4102	Purificación de Frondavil
4120	La fuerza de la corrupción
4124	El mensajero desaparecido
4125	El mensajero desaparecido
4127	Los restos del bote
4129	La revelación del cuchillo
4130	Lectura psicométrica
4131	Los gnolls Zarpaleña
4135	Las Galerías Retorcidas
4141	Muigin y Larion
4142	Visita a Gregan
4145	Larion y Muigin
4146	Combustible de irradior
4147	El taller de Marvon
4182	La amenaza de los dragonantes
4183	Los verdaderos maestros
4184	Los verdaderos maestros
4185	Los verdaderos maestros
4186	Los verdaderos maestros
4223	Los verdaderos maestros
4224	Los verdaderos maestros
4243	Buscando a Memo 01
4244	Buscando a Memo 01
4245	Buscando a Memo 01
4261	El espíritu de un Ancestro
4265	Liberado de la colmena
4266	La bienvenida de un héroe
4267	La sublevación de los silítidos
4281	Una entrega en Thalanaar
4283	¡CINCUENTA! ¡SÍ!
4284	Cristales de poder
4285	La Torre de cristal del Norte
4287	La Torre de cristal del Este
4288	La Torre de cristal del Oeste
4289	Los simios de Un'Goro
4290	La comida de Lar'korwi
4291	Un aroma irresistible para Lar'korwi
4292	El cebo para Lar'korwi
4293	Muestras de babosa...
4294	... y unos mocos
4296	La tablilla de los Siete
4297	Comida para el bebé
4298	El amor parental
4300	Armas con filo de hueso
4301	El poderoso U'cha
4321	Entender el significado
4402	Sorpresa de manzanas de cactus de Galgar
4421	La corrupción de los Fuego de Jade
4441	Los Ancestros corrompidos
4442	¡Purificada!
4449	Atrapado
4450	El libro de contabilidad de Tanaris
4451	La llave de la libertad
4485	Escrito sobre nobleza
4486	Escrito sobre nobleza
4487	Invoca un corcel vil
4488	Invoca un corcel vil
4489	Invoca un corcel vil
4490	Invoca un corcel vil
4493	La marcha de los silítidos
4494	La marcha de los silítidos
4495	Un buen amigo
4496	Que jungla tan chunga
4501	Cuidado con los pterrordáctilos
4502	Actividad volcánica
4503	El aparato volador de Shizzle
4504	Superpegajoso
4505	Pozo de corrupción
4506	Sables corruptos
4507	El señuelo atrapa a la reina
4508	La calma que precede a la tormenta
4509	La calma que precede a la tormenta
4510	La calma que precede a la tormenta
4511	La calma que precede a la tormenta
4512	Un largo camino para unas babosas
4513	Un largo camino para unas babosas
4521	Guardianes salvajes
4542	Mensaje para el Poblado Viento Libre
4581	Kayneth Ventoleve
4641	Tu lugar en el mundo
4642	Fusión de influencias
4681	Varado
4721	Guardianes salvajes
4722	Tortuga marina varada
4723	Criatura marina varada
4725	Tortuga marina varada
4726	Esencia de cría
4727	Tortuga marina varada
4728	Criatura marina varada
4730	Criatura marina varada
4731	Tortuga marina varada
4732	Tortuga marina varada
4733	Criatura marina varada
4736	Buscando a Menara Nadiz
4737	Buscando a Menara Nadiz
4738	Buscando a Menara Nadiz
4739	Buscando a Menara Nadiz
4740	SE BUSCA: ¡Viscoso!
4741	Guardianes salvajes
4761	Thundris Tejevientos
4762	El Río Fonroca
4763	La corrupción de los Bosque Negro
4765	Entrega a Bonacresta
4767	Jinete del viento
4770	De vuelta a casa
4781	Los componentes para la toga de sangre dorada encantada
4782	Los componentes para la toga de sangre dorada encantada
4783	Los componentes para la toga de sangre dorada encantada
4784	Los componentes para la toga de sangre dorada encantada
4786	Toga terminada
4787	El huevo antiguo
4808	Felnok Acerovera
4809	Cuernos de Orvallo
4810	Regresa junto a Tinkee
4811	El cristal rojo
4812	Agua en cascada
4813	Los trozos del interior
4821	Un huevo extraño
4841	Apaciguar al centauro
4842	Fuentes extrañas
4861	Lechúcico salvaje iracundo
4863	Lechúcico salvaje iracundo
4864	Lechúcico salvaje iracundo
4865	Venganza
4881	Complot de asesinato
4882	Guardar un secreto
4883	Guardar un secreto
4901	Guardianes del altar
4902	Lechúcico salvaje de Elune
4903	La orden del Señor de la Guerra
4904	Al fin libre
4906	Más corrupción
4921	Perdida en la batalla
4941	La sabiduría de Eitrigg
4961	La purificación del orbe de Orahil
4962	Fragmento de can manáfago
4963	Fragmento de infernal
4964	El orbe completo de Dar'Orahil
4965	El conocimiento del orbe de Orahil
4966	Defensa de Kanati Nube Gris
4967	El conocimiento del orbe de Orahil
4968	El conocimiento del orbe de Orahil
4969	El conocimiento del orbe de Orahil
4971	Una cuestión de tiempo
4972	Contar el tiempo
4974	¡Por la Horda!
4975	El orbe completo de Noh'Orahil
4976	Devolver el orbe purificado
4984	La naturaleza también sufre
4985	La naturaleza también sufre
4986	Rama de roble con inscripciones
4987	Rama de roble con inscripciones
5021	Más vale tarde que nunca
5022	Más vale tarde que nunca
5023	Más vale tarde que nunca
5041	Suministros para El Cruce
5048	El buen carácter de Emma
5049	La depre de Jeremiah
5050	Talismán de buena suerte
5052	Esquirlas de sangre de Agamaggan
5054	Ursius de los Dentoesquirla
5055	Brumerán de los Orvallo
5056	Shi-Rotam
5061	Forma acuática
5062	El fuego Sagrado
5064	Espiando a los Tótem Siniestro
5065	Las tablillas perdidas Mosh'aru
5066	Un llamamiento a las armas: las Tierras de la Peste
5082	La amenaza de los Nevada
5083	Aguardiente Nevada
5084	Sucumbir a la corrupción
5085	Baba misteriosa
5086	Horrores tóxicos
5087	Corredores Nevada
5090	Un llamamiento a las armas: las Tierras de la Peste
5091	Un llamamiento a las armas: las Tierras de la Peste
5092	Despejar el camino
5093	Un llamamiento a las armas: las Tierras de la Peste
5094	Un llamamiento a las armas: las Tierras de la Peste
5095	Un llamamiento a las armas: las Tierras de la Peste
5096	Distracción Escarlata
5097	Todas las atalayas
5098	Todas las atalayas
5121	Gran Jefe Nevada
5123	La pieza final
5128	Palabras del Gran Jefe
5142	La pequeña Pamela
5147	Se busca: Arnak Tótem Siniestro
5151	Hipercondensador
5152	Tía Marlene
5153	Una extraña historiadora
5154	Las Crónicas de Villa Darrow
5155	Las fuerzas de Jaedenar
5156	Verificación de la corrupción
5157	Recolección de agua corrupta
5158	En busca de ayuda espiritual
5159	El agua purificada regresa a Frondavil
5161	La cólera del Vuelo Azul
5162	La cólera del Vuelo Azul
5163	Yeti... ¿ya hemos llegado?
5164	Catálogo del Díscolo
5165	Sofocar las llamas de protección
5166	Coraza del Vuelo Cromático
5167	Quijotes del desafiante cromático
5168	Los héroes de Villa Darrow
5181	Los villanos de Villa Darrow
5202	Una extraña llave roja
5203	Rescate de Jaedenar
5204	Reprensión de la Luz
5206	Los merodeadores de Villa Darrow
5210	Carlin, el hermano de Joseph
5211	Los defensores de Villa Darrow
5215	Las calderas de la Plaga
5216	Objetivo: Campo de Piedramácula
5217	Regresa al Campamento del Orvallo
5219	Objetivo: Llanto de Dalson
5220	Regresa al Campamento del Orvallo
5222	Objetivo: El Tormento
5223	Regresa al Campamento del Orvallo
5225	Objetivo: Gangrena de Gahrron
5226	Regresa al Campamento del Orvallo
5228	Las calderas de la Plaga
5229	Objetivo: Campo de Piedramácula
5230	Regresa a El Baluarte
5231	Objetivo: Llanto de Dalson
5232	Regresa a El Baluarte
5233	Objetivo: El Tormento
5234	Regresa a El Baluarte
5235	Objetivo: Gangrena de Gahrron
5236	Regresa a El Baluarte
5237	¡Misión cumplida!
5238	¡Misión cumplida!
5241	Tío Carlin
5242	El golpe final
5244	Las Ruinas de Kel'Theril
5245	Espíritus condenados de Kel'Theril
5246	Trozos del pasado
5249	¡A la Cuna del Invierno!
5250	Estrella Fugaz
5261	Eagan Desollapelambres
5264	Lord Maxwell Neófitus
5265	El Bastión Argenta
5321	El despertar
5342	El último de los Barov
5344	El último de los Barov
5361	Árbol genealógico
5381	La Mano de Iruxos
5385	Los restos de Trey Forjaluz
5386	La pesca del día
5401	Comisión de El Alba Argenta
5405	Comisión de El Alba Argenta
5441	Peones vagos
5461	El humano, Ras Murmuhielo
5462	El moribundo, Ras Murmuhielo
5465	El Libro de Memorias del Alma
5481	La tarea de Gordo
5482	Apocalíseas
5501	Recolección de kodos
5503	Comisión de El Alba Argenta
5505	La llave de Scholomance
5511	La llave de Scholomance
5514	Molde rima con... ¿oro?
5527	Un relicario de Pureza
5534	El equipamiento "perdido" de Kim'jael
5535	Agitación espiritual
5536	Una tierra llena de odio
5537	Trozos esqueléticos
5538	Molde rima con... ¿oro?
5541	Municiones para Estruendo
5542	Perros demoníacos
5543	Cielos sangrientos
5544	Gusanos carroñeros
5545	El cumplimiento del plazo
5561	El rodeo kodo
5581	Los portales de la Legión
5601	Pamela, mi hermana
5621	Prendas de la luna
5622	Los caminos de Elune
5623	Al servicio de la Luz
5624	Las prendas de la Luz
5625	Las prendas de la Luz
5626	Al servicio de la Luz
5627	Estrellas de Elune
5629	La vuelta a casa
5637	Oración desesperada
5642	Guardia de las Sombras
5643	Guardia de las Sombras
5644	Peste devoradora
5646	Peste devoradora
5648	Prendas de espiritualidad
5649	Al servicio de la espiritualidad
5650	Las prendas de la Oscuridad
5651	Al servicio de la Oscuridad
5652	Maleficio de Debilidad
5654	Maleficio de Debilidad
5658	Toque de debilidad
5660	Toque de debilidad
5662	Toque de debilidad
5673	La Gracia de Elune
5676	La reacción Arcana
5677	La reacción Arcana
5679	Peste devoradora
5680	Guardia de las Sombras
5713	Un tiro, un muerto
5726	Enemigos ocultos
5727	Enemigos ocultos
5729	Enemigos ocultos
5730	Enemigos ocultos
5741	El Cetro de Luz
5742	Redención
5763	La caza en Tuercespina
5781	De recuerdos olvidados
5801	La forja del Penacho en Llamas
5802	La forja del Penacho en Llamas
5803	El escarabeo de Araj
5804	El escarabeo de Araj
5821	Guardaespaldas de alquiler
5845	Del honor perdido
5846	Del amor y la familia
5861	Encuentra a Myranda
5862	El subterfugio Escarlata
5863	La Base Machacaduna
5881	La sustitución
5882	Bálsamo por caza
5901	Una Peste en la Cruzada
5902	Una Peste en la Cruzada
5903	Una Peste en la Cruzada
5904	Una Peste en la Cruzada
5921	Claro de la Luna
5922	Claro de la Luna
5923	Escucha la llamada
5924	Escucha la llamada
5925	Escucha la llamada
5926	Escucha la llamada
5928	Escucha la llamada
5929	Espíritu del gran oso
5930	Espíritu del gran oso
5931	El regreso a Darnassus
5932	Vuelve a Cima del Trueno
5941	Regresa junto a Cromi
5943	La caravana Gizelton
5944	En sueños
5961	Campeón de la Reina alma en pena
6001	Cuerpo y corazón
6002	Cuerpo y corazón
6004	Negocios inconclusos
6021	Zaeldarr el Marginado
6023	Negocios inconclusos
6024	La súplica de Hameya
6025	Negocios inconclusos
6027	El Libro de los Ancestros
6028	El informe Vista Eterna
6029	El informe Vista Eterna
6030	El duque Nicolas Zverenhoff
6041	Cuando Smokey canta, me pongo violento
6042	Los pequeños problemas de la no-vida
6061	Domesticar la bestia
6062	Domesticar la bestia
6063	Domesticar la bestia
6064	Domesticar la bestia
6066	El camino del cazador
6069	El camino del cazador
6071	El camino del cazador
6072	El camino del cazador
6073	El camino del cazador
6075	El camino del cazador
6081	Domesticar la bestia
6082	Domesticar la bestia
6083	Domesticar la bestia
6084	Domesticar la bestia
6085	Domesticar la bestia
6086	Domesticar la bestia
6087	Domesticar la bestia
6088	Domesticar la bestia
6089	Domesticar la bestia
6101	Domesticar la bestia
6102	Domesticar la bestia
6103	Domesticar la bestia
6121	Nuevas lecciones
6122	La fuente del envenenamiento
6123	Reunir los ingredientes del remedio
6124	Curar la dolencia
6125	Poder contra el veneno
6126	Nuevas lecciones
6127	La fuente del envenenamiento
6128	Reunir los ingredientes del remedio
6129	Curar la dolencia
6130	Poder contra el veneno
6132	¡Sácame de aquí!
6133	La orden del Señor forestal
6134	La caza de ectoplasmas
6135	Alaocaso, cómo te odio...
6136	El corpulento
6141	Hermano Anton
6142	Almejas
6143	Otros pescados para freír
6144	La llamada del teniente
6145	El mensajero carmesí
6146	La estratagema de Nathanos
6147	Regresa junto a Nathanos
6148	El Oráculo Escarlata, Demetria
6161	La búsqueda del tesoro de Masatormento
6162	La última batalla de un esposo
6164	Libro de entradas de Augustus
6181	Mensajero a toda prisa
6182	El primero y el último
6183	Honra a los muertos
6184	Flint Sombramás
6185	Las pestes del este
6186	El regreso de Clamañublo
6261	Dungar Tragolargo
6281	Prosigue hasta Ventormenta
6282	La amenaza de las arpías
6283	El linaje Furia Sangrienta
6284	Aracnofobia
6285	Regresa junto a Lewis
6301	El ciclo del renacimiento
6321	Suministros para El Sepulcro
6323	Vuela a Entrañas
6324	Regresa con Podrig
6341	Las presas de Teldrassil
6342	Vuelo a Auberdine
6343	Regreso a Nessa
6344	Nessa Cantosombrío
6361	Un fardo de pellejos
6362	Un viaje a Cima del Trueno
6363	Tal, maestro de jinetes del viento
6364	Regresa con Jahan
6365	Entrega de carne a Orgrimmar
6381	Nueva vida
6382	La Caza de Vallefresno
6383	La Caza de Vallefresno
6384	Un viaje a Orgrimmar
6385	Doras, maestro de jinetes del viento
6386	Regreso a El Cruce
6387	Estudiantes de honor
6389	Una Peste en la Cruzada
6390	Una Peste en la Cruzada
6391	Vuela a Forjaz
6392	Regresa con Brock
6393	Guerra elemental
6394	Pico de Thazz'ril
6395	El último deseo de Marla
6401	Kaya está viva
6402	Tienes una cita en Ventormenta
6403	La gran farsa
6421	Barranco del Alud
6441	Los cuernos de sátiro
6442	Nagas en la Ensenada de Zoram
6461	Chupasangres
6462	El talismán trol
6481	El despertar del terráneo
6482	Liberar a Ruul
6501	El Ojo del Dragón
6502	Amuleto Pirodraco
6503	Avanzada de Vallefresno
6523	Protege a Kaya
6541	Preséntate ante Kadrak
6542	Preséntate ante Kadrak
6543	Los informes Grito de Guerra
6544	El asalto de Torek
6548	Venga mi aldea
6566	Lo que trae el viento
6567	El Campeón de la Horda
6568	El testimonio de Rexxar
6569	Ilusiones oculares
6570	Brasaliza
6571	Suministros Grito de Guerra
6582	La prueba de los cráneos, Arúspice
6583	La prueba de los cráneos, Somnus
6584	La prueba de los cráneos, Chronalis
6585	La prueba de los cráneos, Axtroz
6601	El ascenso
6602	La sangre de dragón Negro Campeón
6603	Problemas en Cuna del Invierno
6604	Lechúcico salvaje iracundo
6605	Algo extraño
6621	El rey de los Maderiza
6627	Prueba de conocimiento
6628	Prueba de conocimiento
6629	Mata a Grundig Nube Negra
6641	Vorsha la Azotadora
6681	Mansión Ravenholdt
6721	El camino del cazador
6761	La nueva frontera
6844	Umber, el archivista
6845	Desvelar los secretos del pasado
6981	El fragmento resplandeciente
7003	Gigantes reducidos
7383	La corona de la Tierra
7541	Un servicio para la Horda
7562	Mor'zul Sangredoble
7563	La ira de sangre
7564	Ojovago
7582	El revestimiento de la prisión
7601	La orden de Niby
7602	Esencia de energía vil pura
7603	El núcleo infernal de Kroshius
7623	Lord Pesadilla
7624	Ulathek el Traidor
7625	Polvo estelar xorothiano
7627	Rueda de la Marcha Negra
7628	La Vela del Apocalipsis
7637	Énfasis en el sacrificio
7638	Lord Grisillo Quiebrasombras
7639	Mostrarse juicioso
7640	Exorcismo en Valle del Terror
7641	El trabajo de Grimand Elmore
7645	Alimento para caballos enriquecido con maná
7646	El cristal de adivinación
7648	Un trabajo bien hecho
7667	Asistencia material
7670	Lord Grisillo Quiebrasombras
7701	SE BUSCA: Sobrestante Maltorius
7721	Combustible para el Ultra-reductor
7722	¿Qué pasa con el flujo?
7723	¡Malditos dedos gordos!
7724	Amenaza abrasadora
7727	¿Incendosaurio? Loqueseasaurio más bien
7728	OBJETOS ROBADOS: Tobera y catalejo
7729	OPORTUNIDAD LABORAL: Acabar con la competencia
7730	Infestación de Zukk'ash
7731	Latigador con aguijón
7732	El informe Zukk'ash
7733	Calidad mejorada
7734	Calidad mejorada
7790	REUSE
7791	Un donativo de lana
7792	Un donativo de lana
7793	Un donativo de seda
7794	Un donativo de tejido mágico
7795	Un donativo de paño rúnico
7798	Un donativo de seda
7799	Un donativo de tejido mágico
7800	Un donativo de paño rúnico
7802	Un donativo de lana
7803	Un donativo de seda
7804	Un donativo de tejido mágico
7805	Un donativo de paño rúnico
7807	Un donativo de lana
7808	Un donativo de seda
7809	Un donativo de tejido mágico
7811	Un donativo de paño rúnico
7813	Un donativo de lana
7814	Un donativo de seda
7815	¡Quijafortes, colega!
7816	¡Gammerita, colega!
7817	Un donativo de tejido mágico
7818	Un donativo de paño rúnico
7820	Un donativo de lana
7821	Un donativo de seda
7822	Un donativo de tejido mágico
7823	Un donativo de paño rúnico
7824	Un donativo de paño rúnico
7826	Un donativo de lana
7827	Un donativo de seda
7828	Acechar a los acechadores
7829	Cazar a los salvajes
7830	Vengar a los Caídos
7831	Un donativo de tejido mágico
7833	Un donativo de lana
7834	Un donativo de seda
7835	Un donativo de tejido mágico
7836	Un donativo de paño rúnico
7839	Los vándalos de Vilrama
7840	Lard perdió su almuerzo
7844	Unos primos caníbales
7845	El secuestro del anciano Colmillopartido
7846	¡Recupera la llave!
7847	Regresa junto a Primigenia Colmillopartido
7849	Una separación angustiosa
7850	Vasijas oscuras
7861	Se busca: sacerdotisa vil Hexx y sus esbirros
7862	Oferta de empleo: capitán de la guardia de Poblado Sañadiente
7905	La Feria de la Luna Negra
7926	La Feria de la Luna Negra
8151	El talismán del cazador
8153	Cornamenta de trotador
8231	Los vándalos marinos
8233	Un pedido sencillo
8234	Bolsa azur sellada
8235	Los trozos codificados
8250	Pura magia
8251	El polvo mágico
8252	El coral de las sirenas
8254	Ayuda a Cenarion
8255	Los trotadores Pezuñamusgo
8256	El icor de los no-muertos
8273	La gratitud Oran
8275	La reconquista de Silithus
8276	La reconquista de Silithus
8277	Veneno mortal del desierto
8278	La última esperanza de Noggle
8279	El Lexicón Crepuscular
8280	Asegurar las rutas de suministros
8281	Intensificar la seguridad
8282	La cartera perdida de Noggle
8283	Se busca: Pinzamorten el Terror de las arenas
8284	El misterio Crepuscular
8285	El desertor
8287	Un propósito terrible
8304	Queridísima Natalia
8306	En las fauces de la locura
8308	La carta perdida de Brann Barbabronce
8309	Los grabados de los glifos
8310	Descifrar el código
8318	Mensajes secretos
8320	Geoseñores Crepusculares
8321	Vyral el Vil
8323	El creyente verdadero
8365	¡Sombreros de pirata a babor!
8366	Mamporros en los Mares del Sur
8410	Maestría elemental
8411	Dominar los elementos
8412	Tótem de espíritu
8414	Expulsión de los demonios
8415	Alto del Orvallo
8416	Piedras de la Plaga inertes
8417	Un espíritu afligido
8419	Pedido de un diablillo
8421	La mercancía equivocada
8423	Parentesco guerrero
8424	La guerra contra los Sombra Jurada
8460	Aliado a los Fauces de Madera
8461	Los Muertobosque del Norte
8462	Habla con Nafien
8464	Actividad de los Nevada
8465	Habla con Salfa
8470	El tótem de ritual Muertobosque
8471	Tótem de ritual Nevada
8551	El cofre del Capitán
8552	La banda con monograma
8553	El alfanje del Capitán
8554	Enfréntate a Negolash
8922	Un artefacto sobrenatural
8923	Un artefacto sobrenatural
8924	Caza de ectoplasmas
8925	Fuente de energía portátil
8928	Un mercader sospechoso
8929	Buscando a Anthion
8930	Buscando a Anthion
8960	El triste destino de Bodley
8963	Componentes importantes
8964	Componentes importantes
8965	Componentes importantes
8977	Regresa junto a Deliana
8978	Regresa junto a Mokvar
8986	Más componentes importantes
8988	Más componentes importantes
8997	Regreso al principio
9051	Prueba de toxicidad
9052	Veneno Sangrepétalo
9063	Torwa Abrecaminos
9364	Magia fragmentada
65593	Corazón de los amantes
65597	El vínculo
65601	El amor duele
65602	¿Qué es el amor?
65603	El vínculo
65604	El vínculo
65610	Ojalá estuvieras aquí
76156	Acechanzas con la Madre Tierra
76160	Acechanzas con la Madre Tierra
76240	Acechanzas con la Madre Tierra
78088	Un artefacto extraño
78089	Consejo en Ventormenta
78090	Una segunda opinión
78091	Con un poquito de sal
78092	Camino a la destrucción
78093	Regresa con Delgren
78124	Almanaque de Nar'thalas
78127	El compendio de Dalaran
78142	Hechizos y encantamientos
78143	Secretos de los soñadores
78145	Manual de sistemas arcánicos
78146	Pergaminos Goaz
78147	Crímenes contra la anatomía
78148	Runa de los Reyes hechiceros
78149	Furia de la tierra
78150	Contribuyente de la biblioteca
78261	El cuerno de Xelthos
78270	Ganzúas de goblin
78676	El ojo de Bhossca
78823	El terror de los cielos desérticos
78830	El terror de los cielos desérticos
79007	... y la nota que encontraste
79008	... y la nota que encontraste
79092	Diario de investigación del archimago Theocritus
79093	Rumi de Gnomeregan: Obras completas
79095	El manual de la metafísica del boticario
79096	Ataeric: Tratado de curiosidades arcanas
79097	Baxtan: Tratado de magias destructivas
79192	Tesoros rocosos
79229	Saqueo sangriento
79235	Prófugos
79236	Secretos de cereza
79242	Sin honor entre ladrones
79358	Tormenta, Tierra y Fuego
79360	Ayuda elemental
79362	Escudo de Grant
79363	Espada de Silvia
79364	Vigilando los cielos
79365	Con el viento bajo tus alas
79366	Responde mi llamado
79442	Las armas de la Tempestad
79535	Los basiliscos y el infundado miedo a la petrificación
79536	Contribuyente mayor de la biblioteca
79624	Cualquiera puede cocinar
79677	Una compra veloz
79678	Prueba de sabores
79939	El martillo roto
79940	Un hermano perdido
79947	Geomancia: De rocas y verdades
79948	Magia defensiva I
79949	Una red de mentiras: Toda la verdad sobre los mitos y las leyendas
79950	Los demonios y tú
79951	Momias: Una guía de los no-muertos más espantosos
79952	¡RwlRwlRwlRwl!
79974	Trabajo encubierto
79975	El puño del águila
79976	Este debe ser el lugar
79980	A correr
80411	El talismán de Kazdor
80453	Plan infalible
80454	Una última entrega
80455	Hora de esperar
80526	Hora de resarcirse
81762	Buenas noticias
81764	El mercader misterioso
81765	Elrick, paladín de la Mano de Plata
81790	Materiales de importancia
81885	El ritual
81900	La bestia ardiente
81917	Cadenas que atan
81919	Derrotado y de rodillas
81924	Sabiduría de los guardianes
81944	Un nuevo propósito...
81947	Hechicería sanguina
81949	Leyendas de los maresabios
81952	Etiqueta para el día a día
81953	Diseño trabajado en piedra
81954	Travesías venenosas
81955	Mente metálica
81956	Códice del conjurador
82084	Una lección sobre lectoescritura
82135	El precio de la esperanza
82208	Contribuyente mayor de la biblioteca
83934	¡Quiero ver el dinero!
84135	Robot de playa
84137	Romance mecánico
84138	Fríos favores
84146	Bolsa roja extraviada
84147	Una propuesta seria
84148	Una propuesta seria
84149	Una propuesta seria
84150	Una propuesta seria
84151	Una propuesta seria
84155	Una propuesta seria
84156	Una propuesta seria
84157	Una propuesta seria
84158	Una propuesta seria
84160	Una propuesta seria
84161	Una propuesta seria
84163	Una compensación justa
84165	Una compensación justa
84166	Una compensación justa
84167	Una compensación justa
84171	Una compensación justa
84173	Una compensación justa
84179	La despedida de Anthion
84211	Guarida de cazadores furtivos
84212	¡Es MI libro!
84213	Que no falle la falla...
84318	¡Ey!
84319	¡Una cosa más!
84330	Un poquito de nigromancia
84332	La gratitud de un señor feudal
84377	El fin de la Horda oscura
84395	Papas no-muertas
84396	¿Magma o lava?
84397	Norte de Kalimdor: Una guía exhaustiva
84398	Un estudio de la Luz
84399	¡Ka-bum!
84400	El caballero y la dama
84401	La Plaga: ¿Amenaza de no-muertos o incomprendidos?
84402	Nigromancia básica
84414	Todo listo para partir
86574	Búsqueda de suministros del Espolón
86576	Abalorios Furia Sangrienta
86577	Una muestra de putrefacción
86585	Estandarte de los Caídos
86611	Baratija del Señor de los venados
86612	Baratija del Señor de los venados
86613	Herramientas de excavación
86614	Olas de plata
86615	Obligaciones diplomáticas
86616	Tótems modificados
86620	Al rescate de los polluelos
86667	Bajo nieve
86746	La amenaza Legashi
86752	Preséntate ante Gruñefuria
86757	Ralentizar el avance de los orcos
86758	Un cuchillo (y no por la espalda)
86776	Ingredientes para la forja
86777	Maestro Pavoria
86784	Leños y huesos
86791	Exploradores Faucenegra perdidos
86792	Reducir sus números
86796	El Graal escape
86797	Reencuentro con Gruñefuria
86798	Refuerzos Fauces de Madera
86799	Corrupción rampante
86804	Una fuente imprevista
86812	Tintura transmutada
86813	Panacea en potencia
86814	Contraofensiva Faucenegra
86925	Dobla, dobla la zozobra
86926	Arde fuego vil; hierve olla
86927	Con el aguardiente al cuello
87288	Pelambres de sable suave
87295	Superficie deflectora
87346	Cabecilla Sangrefauce
87491	Chispa de libertad
87492	Cristal insólito
87494	Contaminación microcristálica
87760	Buceador Sagrado
88756	Trae de vuelta la explosión
88807	Purga de los Látigo de Ira
88809	La conservación de Eldarath
88812	La recuperación de Cresta Cuervo
88813	La cabeza de la serpiente
88821	Estableciendo contacto
88857	Rescate de centinela
88884	Tablillas de Altonato
88917	Saqueadores serpenteantes
89001	Hogar forestal
89013	Un trago para avispar el espíritu
89015	La presa más mortífera
89037	Ladrones múrloc
89038	Una tarea monumental
89053	La recompensa final
89228	Pesca de playa invernal
89470	Noticias lúgubres
90487	Antiguos aliados
90647	El bastón de la montaña
90702	Tumba perturbada
90750	¿Más trabajo?
90789	Barbascamas
90854	Pieles para días crueles
90865	Los ojos de los vigías
90902	Redescubrimiento de la Luz
91208	Aceptar la realidad
91209	Continúa con tu entrenamiento
91282	Segundo hogar
91285	Múrlocs al acecho
91294	Recorrido por las tierras
91316	Haciendo arreglos
91317	El Deslustrado
91488	Hogar forestal
91497	Sellos de los sin'dorei
91500	Una maniobra explosiva
91531	Venganza consumada
91538	Tomo sobre invocación sin'dorei
91547	Tomo sobre invocación sin'dorei
91568	Largos paseos por la playa
91569	Oro azul
91608	Un trago para avispar el espíritu
91610	Pesca de playa invernal
91611	Pesca peligrosa
91685	En buena ley
91688	Hacia la Cima de la Eternidad
91696	Temporada de caza
91697	Reúnete con los ancianos
91698	Fuga de Piel de Corteza
91723	Instrumentos delicados
91724	Instrumentos delicados
91725	Suministros de encantamiento robados
91732	Buen acero
91733	Río abajo
91734	Contacto a distancia
91735	Contacto a distancia
91737	Contacto a distancia
91740	Cabeza de Croaky
91741	Libro mordisqueado
91743	Roedores traviesos
91745	Asesora de minería
91746	Cabeza de Patolmo
91751	Pieles de lobo toscas
91752	El panorama completo
91753	Una lección encantadora
91754	Ponle un poco de tierra
91755	Hojas medicinales
91758	¡Sigue a ese kóbold!
91770	Curación de corteza
91772	¡Shhh! Cazamos kóbolds
91775	Devolución de libros
91777	Libros poco comunes
91794	Las banderas de nuestros antepasados
91858	Incidente diplomático
91859	Un curioso par
91860	Un macabro destino
91861	Hacia el castillo de Fenris
91862	Lumina Vientocantor
91877	Cazar para el cazador de demonios
91881	El puesto oeste
91882	La Gran Alianza
91883	Lanza del Señor del Cielo
91920	Mirada salvaje
91921	Regresa junto a Quinn (otra vez)
91923	Celastrus, el Amargado
91952	El origen de la corrupción
92008	Piezas de primera calidad
92009	Suma suavidad
92011	El valor de la basura
92014	Madriguera de ladrones
92015	Mofetas bloqueadoras
92016	Trabajo de raíz
92017	Purificación eólica
92020	Gran libro de grandes lagartos de Hol'anyee
92064	Yugo arbóreo
92065	La reconquista de los Faucenegra
92066	Los osos gemelos
92069	Garras que desgarran
92070	Un recuerdo perdido
92100	En cualquier lugar menos aquí
92101	Elevado por el legado
92102	Alabanza
92109	Mi primer juego de alquimia
92110	Mi primera poción real
92111	Amigos peludos
92124	Inventario de libros
92147	Ayudante de Plumalta
92169	El Pacto debe pagar
92171	Conquistando nuevas alturas
92189	Manos a la forja
92317	Vida robada
92328	Máquinas de asedio
92329	Redobles repelentes
92335	Las cenizas del ascenso de la Legión
92343	Llega a la raíz del asunto
92344	Llega a la raíz del asunto
92345	Debajo de Nordrassil
92346	Debajo de Nordrassil
92415	Recuerda que te amo
92432	Un pedido alarmante
92433	Algo huele bien
92434	Calles sangrientas
92446	Rascador Craneal
92449	Basta de peste
92456	Una buena muestra
92457	Un arcano hambriento
92458	El corazón de la perturbación
92459	Amigo del Kirin Tor
92460	La edad adulta
92461	Armonía en equilibrio
92462	Investigación de la plaga
92463	La reina cirrovuelo
92464	Agitación elemental
92465	Agitadores
92466	Llamado de la tierra
92467	Llamado de la tierra
92468	La llamada de la tierra
92469	Vuelve con Rorian
92470	Matriarca demoníaca
92471	Aetheen de los Vendavales
92472	El próximo paso
92473	Invasión agresiva
92474	Caer con estilo
92479	Una carta garabateada
92481	Estudiante de lo arcano
92482	El camino del cazador
92483	En las sombras del hogar
92484	Conexión elemental
92485	Estudiante de la naturaleza
92489	Poder sobrecogedor
92500	Un poco del cielo
92514	Bienvenida a la Aldea Shen'dar
92515	El problema con los leozarpas
92516	Hipogrifos hostigadores
92517	El elemento criminal
92519	Reabastecimiento médico
92528	Entre los fieles
92529	Poblado Falaath
92532	El camino del guerrero
92533	Herramientas corrompidas
92544	Matones Al'Aketh
92550	Estragos en las Tierras Altas
92551	Suministros robados
92553	Reponer de alacenas
92579	A Valanaar
92591	Muerte definitiva
92592	Muerte definitiva
92593	Avalancha de corrupción
92594	Hasta las astillas
92595	Los Formavientos
92596	La Suma Orden
92597	Lectura de líneas ley
92598	El don de la vista celeste
92609	Plumas en pleno vuelo
92612	Ayuda en Claro de la Luna
92640	Tiempos desesperados
92642	Interrupción logística
92643	El traidor
92644	Noticias desafortunadas
92645	Exterminar a la Exterminadora
92646	Enfrenta a Lorthuna
92679	Diezmo de sangre
92682	Haz algo útil
92683	Polvo de alabatiente
92684	Zancavientos enfurruñados
92685	Las colinas tienen ojos
92693	Inquebrantables
92698	¿Cuál es mi propósito?
92699	El magíster supremo
92700	La Gran Vidente del Cielo
92701	A Valanaar
92702	Ramificación
92703	Entrega de noticias
92706	SE BUSCA: Bruuz
92707	El gigante en la guarida
92708	Una gran aventura
92709	Una gran aventura
92727	El erudito desaparecido
92741	Visitantes inoportunos
92742	Pruebas en los pozos
92743	La corona de conquistador
92744	Branquias de múrloc
92745	La cuestión de las minas
92747	Espionaje en Arroyo de la Luna
92748	Consulta explosiva
92750	Detonación a distancia
92751	Detonación a distancia
92752	Consulta explosiva
92753	Destrucción en las Minas de la Muerte
92754	Una nueva necesidad de protección contra las Sombras
92814	Necesito un sastre
92817	Técnica de cuero
92818	Hachas de hierro grandes... No, gigantes
92819	Destrucción en las Minas de la Muerte
92833	La caída de Ve'han
92834	La venganza será diez veces peor
92840	Vientos combativos
92841	Valle de los Huesos
92842	Un primo en el extranjero
92844	Montaña de huesos
92846	Nigromantes marginadas
92847	Lágrimas corruptas
92849	El erudito desaparecido
92850	El erudito desaparecido
92858	SE BUSCA: Ohk'zi
92859	Embozo de Invierno Salvaje
92860	Al servicio de Zephras
92867	Suelo para guardar
92871	Al servicio de Zephras
92872	Pasos diligentes
92873	Prueba de concepto
92878	Sin palabras
92880	Regreso a Valanaar
92881	El pedido del gran ancestro
92893	Sin piedad para los débiles
92894	Animación ósea
92909	Cosechar a los cosechadores
92910	Cosechar a los cosechadores
92911	Cosechar a los cosechadores
92914	Pilares Extraños
92947	Nuestro movimiento
92959	Los ancestros moribundos
92960	Esencia efímera absorbida
93016	Una breve lección de historia
93030	El Caballero del Luto
93034	Valle de los Huesos
93035	Devastadores devastando
93036	Infiltrarse en el culto
93037	Marginados al descubierto
93041	Cara a cara con la verdad
93044	Un llanto purificador
93045	Teoría a prueba
93058	A salvar a los nuestros
93062	Huesos bajo tierra
93065	Preparación para la batalla
93066	Retirada Erizapúas
93072	Soluciones a largo plazo
93089	Los próximos pasos
93090	Los próximos pasos
93122	Reconocimiento del terreno
93125	Vuelta a casa
93127	Centinelas en la cima
93129	Amenaza de inanición
93159	El ermitaño extraño
93160	La abundancia del bosque
93165	La piedad cae en oídos sordos
93172	Libera la hoyas
93176	Mis amigos pequeños
93188	Vuelve con Orgrul
93197	Problemas de comunicación
93224	Tótems tallados de los centauros
93225	Tótems tallados de los centauros
93226	La amistad tiene un precio: Magram
93227	La amistad tiene un precio: Gelkis
93269	Llegó el correo
93317	Temporada de cangrejos
93318	SE BUSCA: Vulgara, la Insaciable
93319	Piedras de viento saqueadas
93320	Defensa de la torre
93341	Jardines Desolados
93362	¿Qué les pasó a mis peonías?
93383	Contenido bajo presión
93394	Encuentro con el magíster
93404	Ruina y remordimiento
93406	Entregas descongeladas
93407	Una espina en la pata
93422	Bloqueo puanegra
93429	Sangre de mi sangre
93430	Devolver el cebo
93443	Cajón de embalaje perdido
93444	Atrae a la bestia
93450	Problemas fantasmales
93461	Bienvenida a la Aldea Shen'dar
93464	Un mago vino a verme
93465	Notas sobre draenetista
93510	La estela del recuerdo
93546	Mena de hierro espectral
93547	Una solución peliaguda
93551	Alabanza
93552	Recolectar piedras de viento
93567	Donde los caminos se cruzan
93584	Cierre del culto
93585	Bendita tu Luz
93594	El mensaje del bosque
93601	Pasar la culpa
93604	La sangre de Agamaggan
93606	En términos peliagudos
93615	Gatos y gatitos
93617	Cazador cazado
93663	Perdido en el camino
93678	Notas sobre draenetista resumidas
93679	Visiones de otro más
93680	Llave de la ciudad
93684	El encontrado
93685	Al servicio de Kum'isha
93735	El ensamblaje averiado
93736	Espíritus no deseados
93737	El ensamblaje averiado
93738	El ensamblaje averiado
93739	Explorar la Horda
93740	Sangre por sangre
93746	Una respuesta firme
93747	De la violencia al verdor
93759	La generosidad de la naturaleza
93773	El pacto
93786	Un mensaje sangriento
93787	Comida para llevar
93788	Hojas prestadas
93791	Habla con Belann.
93797	Ramas al viento
93825	Bendiciones de la corteza
93826	Mete miedo a los Muertobosque
93827	Resguardos barridos por el viento
93828	Hierbas de la cueva
93830	Agua de Hyjal
93831	Mermelada de patadulce
93832	Destroza a los vigías de piedra.
93833	Sabiduría retorcida
93834	Alfazaques excavadores
93835	Enfrenta a Lorthuna
93836	El destino de Zephras
93848	Un trabajo bien hecho
93862	Devolución de cajón
93926	La avanzada occidental
93927	Un último pedido
93948	Entrega el sello
93949	Insectos infiltrados
93951	Una pizca de belleza
93952	Equilibrio a través de la fuerza
93958	El Sagrario Interior
93963	Explorar la Alianza
94003	El Baluarte Rompecielos
94006	El gran espíritu ursera
94007	Domesticar la bestia
94013	Domesticar la bestia
94050	Domesticar la bestia
94369	El destino de Zephras
94373	La llamada de la tierra
94374	La llamada de la tierra
94375	La llamada de la tierra
94399	Provisiones de ravasaurio
94411	Magos metiches
94413	Un agravio mágico
94414	Las anclas de Zephras
94427	Una lección de divinidad
94434	Una lección de divinidad
94435	Una lección de divinidad
94436	Una lección de divinidad
94438	Una lección de divinidad
94440	Una lección de divinidad
94441	Una lección de divinidad
94449	La llamada del fuego
94465	La llamada del fuego
94466	La llamada del fuego
94467	La llamada del fuego
94468	La llamada del fuego
94479	La basura de uno...
94483	Muéstrales cómo se hace
94484	Silencio inquietante
94485	Lágrimas de la dama
94486	Plumas de unión
94487	Indigno e infame
94488	Los lazos que nos unen
94489	Las heridas de traición
94490	Misiva rasgada
94491	El destino de la guarida
94493	Sacrificio en vano
94494	La llamada del agua
94495	La llamada del agua
94497	La llamada del agua
94499	La llamada del agua
94500	La llamada del agua
94501	La llamada del agua
94502	La llamada del agua
94503	La llamada del agua
94504	Comienzos con Piel de Corteza
94505	La llamada del agua
94568	Los verdaderos planes del culto
94614	Malignos de agua dulce
94615	Enigma equino
94617	Temporada de coyotes
94618	Caballitos en fuga
94638	Fuerza y compasión
94773	Gracia divina
94774	Gracia divina
94782	El puesto oeste
94789	La llamada del aire
94792	Domesticar la bestia
94793	Domesticar la bestia
94817	Destello desconcertante
94819	Plan de contingencia
94824	Destello desconcertante
94829	Las cosas que perdimos
94832	El anillo de Belle
94841	Cajón de embalaje perdido
94842	Alimento vegetal repugnante
94843	De semilla a retoño
94857	Si un árbol cae y no hay nadie para escucharlo...
94858	Todo lo que queda
94863	Domesticar la bestia
94864	Domesticar la bestia
94872	La amistad tiene un precio: Magram
94873	La amistad tiene un precio: Gelkis
94879	Fragmentos de conocimiento
94881	Abalorios curiosos
94884	Un descubrimiento desconcertante
94885	Registro de mariscal de campo
94890	Tráeme su cabeza
94891	Noticias para Farholde
94894	La amenaza Crepuscular
94895	Cajón de embalaje perdido
94896	Ayuda para los refugiados
94897	El destino de un ser querido
94911	Hijos de la naturaleza
94912	Hijos de la naturaleza
94913	Claro de la Luna
94914	Claro de la Luna
94926	Que caiga el martillo
94929	Entrega el segundo envío
94930	Cajón de embalaje perdido
94931	Sierras robadas
94946	La ciudad mágica de Dalaran
94947	Bienvenido a Azeroth
94963	Morder la mano
94968	Ojo de Mugg
94971	El corcel de un paladín
94972	Tomo del Crepúsculo
94974	La llave del éxito
94975	Una muestra de venganza
94978	Domesticar la bestia
94979	Domesticar la bestia
94980	Moldeado de Krol'dok
94981	La llave del éxito
94982	Ojo de Mugg
94983	Recuerdos crepusculares
94997	Esencia persistente
94998	Curiosas curiosidades
95006	Poder robado
95026	Basta de peste
95027	Plumas en pleno vuelo
95034	La deuda
95036	Una espada tocada por la luna
95041	Acumuladores de datos
95059	El cajón de Chisporreante
95062	El cajón de Chisporreante
95065	Hora de la pesca
95107	Último bramido de Bramafauces
95108	Combinación mística
95111	Un talento subestimado
95118	Salvajes de agua salada
95119	Competencia poco amistosa
95121	Sabores de mar
95122	Expansión descontrolada
95123	¡A volar, perros despreciables!
95124	Almirante Lamora
95125	La obra maestra de Ott
95126	Filo de lunaplata
95140	Viejo Ojofuego
95141	Preséntate ante Rog'mar
95143	La búsqueda de Tan'jani
95144	Entrega ultramarina
95156	Rellenar y clavar
95161	Recuerda que te amo
95165	¡Nos vemos, rufianes!
95184	Las hojas más afiladas
95189	Blasón de Lordaeron
95194	Nuestro hombre en Theramore
95196	Ten cuidado
95198	¿El retorno del rey?
95212	Nunca escatimes en la calidad
95213	Pólvora explosiva robada
95214	Pólvora explosiva robada
95217	El herrero de la cantera
95218	Más de lo mismo
95219	De puerto a puerto
95248	Hacia la Cima de la Eternidad
95254	SE BUSCA: Pinzatrampa
95260	Terrores de lo profundo
95264	Shaw debe enterarse
95267	El monstruo aparece
95273	Agua de Hyjal
95283	Los Kor'kron desaparecidos
95284	La élite de la élite
95285	En el lugar correcto, a la hora equivocada
95288	Paraíso de contrabandistas
95293	Regalo especial de la contrabandista
95295	Conozco a alguien
95296	Envío y manipulación
95314	Aquel elixir verde de Vallesombra
95315	El informe de Claros del Río
95316	El método experimental
95317	¿Notas algo raro?
95318	Sabor a cenizas
95319	Colección cristalina
95320	Una cuestión curiosa
95322	Busca los bienes
95325	¡Nos han robado!
95326	La gran venganza
95327	Bien está lo que bien acaba
95328	Residuo de horror susurrante
95330	Por amor al prójimo
95349	El Anillo de la Tierra
95350	Bienvenido a Azeroth
95378	La cabeza de hidra
95379	Una dulce venganza
95380	Una fuente prolífica
95428	El decreto de Puñoklug
95494	El orgullo herido y la piel del león
95495	El peletero ermitaño
95507	Las presas de Vrang
95508	Huéspedes no deseados
95511	Tu primera amistad felina
95534	El misterio de Strahnbrad
95561	La niña de mis ojos
95562	Que rueden las cabezas
95568	Semillas para la nueva estación
95569	Una esperanza para las crías
95603	Murciélagos locos de remate
95611	Ritos de respeto
95613	Que la Luz no se apague
95615	En memoria
95621	Problemas en el valle
95642	Magia abominable
95643	Purga indiscriminada
95646	Horrores en las Tierras Altas
95663	Rumores en fauces de draco
95682	Apertura de las Fauces
95697	Gustos variados
95737	En busca de Caitlin
95748	Leyendas de Gurubashi de otrora
95753	Desafío del lobo desértico
95766	Colaboración córvida
95769	Remendar el tejido social
95770	Encontrar la ciudad perdida
95773	Enemigos en el agua
95774	Su nombre es Olgra
95775	La Ciudad Anegada
95776	El único Escamasalada bueno...
95786	Un conocido en Costasur
95787	Dos y un poco de agua
95788	Magia de la Ciudad Anegada
95789	Salvidentes sospechosos
95791	El capitán salvidente
95793	Alto al avance demoníaco
95798	La red de magia
95799	Descubrimientos para la Liga de Expedicionarios
95803	Una muestra de buena fe
95805	Gracia de An'she y Mu'sha
95810	Portador de la reliquia perdida
95882	SE BUSCA: Maestro explorador Vargas
95883	El alma torturada
95884	La piedra de ofrenda
95885	La ofrenda de sangre
95913	Digno de una princesa
95924	Pánico en la excavación
95925	Un mapa del camino a seguir
95926	El cristal oscuro
95928	Elementos cristalinos
95943	Un supervisor en apuros
95951	Puntas de primera
95955	Ensártalos
95961	Salió un momento
95981	Caminos vigilados
95982	No me metan en este circo
95991	SE BUSCA: Faucespíritu
95992	SE BUSCA: Faucespíritu
95998	Bendita naturaleza
95999	Se busca: incinerador Gar'im
96003	Sustracción de la malevolencia
96009	A toda estaca
96010	Fragmentos de los Pilares
96016	Las armas de la Tempestad
96018	Potenciación de pilares
96025	A vuelo de pájaro
96031	Campamento básico: Peletería
96044	Campamento básico: Herrería
96045	Campamento básico: Alquimia
96046	Campamento básico: Minería
96047	Campamento básico: Primeros auxilios
96050	Campamento básico: Pesca
96055	Campamento básico: Herboristería
96056	Campamento básico: Desuello
96057	Campamento básico: sastrería
96058	Campamento básico: Ingeniería
96059	Campamento básico: Encantamiento
96060	Expectativas moderadas
96075	Registros legales de Roca Negra muy demandados
96077	El anillo de Belle
96078	Una historia alrededor de la fogata
96081	Gasas para heridas
96084	De esta agua no he de beber
96085	Contaminación río arriba
96088	Reliquias de titán muy demandadas
96101	Bendita naturaleza
96102	Campamento básico: Sastrería
96107	Plumas para flechas
96108	Filo venenoso
96125	En busca de alivio
96131	Un viejo amigo carcamal
96135	Responde mi llamado
96137	Daga de Ira
96138	Arco de Merrick
96139	La familia Valor
96145	Más allá de las alas y garras
96204	La ira de los Formavientos
96209	El anciano, Orokai
96241	Hablamos de toxinas, colegas
96246	Faltriqueras Faucenegra
96252	Tesoros trágicos
96255	Médula amalgamada
96259	En defensa de los muertos
96260	Más fuerte que el acero
96261	La madre de linaje
96262	Piñas espinosas
96264	Ayuda elemental
96296	Corrupción fétida
96301	Lavado de poder
96302	Archiabsolución
96303	Niebla de recuerdos
96321	Un dios agonizante
96322	Una venganza amargada
96332	Corta venganza
96334	Pañuelos rojo sangre
96339	Recompensa de legado: Réplica de rifle de aire comprimido de Forjaz
96376	Secretos públicos
96379	Secretos públicos
96381	Un poco de trabajo sucio
96390	Párteles el coco
96391	Mapa subterráneo
96392	La vigilancia de Farsen
96408	Un visitante en Dun Morogh
96435	Un final apropiado
96438	La batalla del Aquelarre Mannoroc
96449	El refugio secreto de Aeonas
96476	En busca de Aeonas
96494	Tormenta inminente
96529	La maestría de Mathias
96550	Recuerdos de batalla
96558	El consuelo del soldado
96559	Paquete de suministros
96603	Magia inestable
96604	Bendita naturaleza
96605	Bendita naturaleza
96606	Bendita naturaleza
96607	Bendita naturaleza
96608	Bendita naturaleza
96609	Sabor a hogar
96616	Hierbas para los heridos y agobiados
96622	Descanso sin dolor
96626	Campamento básico: Cocina
96627	El aventurero
96628	El aventurero
96629	Campamento básico: Cocina
96630	El aventurero
96634	Campamento básico: Cocina
96638	El aventurero
96646	Campamento básico: Cocina
96652	El aventurero
96655	Campamento básico: Cocina
96656	El aventurero
96658	Campamento básico: Cocina
96659	El aventurero
96661	Campamento básico: Cocina
96666	Generosidad de la guarida
96674	Ovejas en fuga
96770	La cabeza del médico brujo
96771	Venganza de los Altonato
96772	El diario del dragón
96773	Ojo del Gélido
96774	Ídolo Gurubashi antiguo
96775	Cabeza de Zum'rah
96776	Resplandor de An'she
96779	Sabotaje a la Hermandad
96781	Dime tu gran idea
96782	Extracción encubierta
96783	Una forma de entrar
96784	Maestro del disfraz
96785	Quién sabe
96786	El aguijón de la Hermandad
96796	Taller de carpintería
96797	El huérfano
96798	Hacia la oscuridad
96799	Una gran responsabilidad
96800	Atrasado
96811	Huir de las sombras
96812	Más espesa que el agua
96821	A pie
96822	Por el honor
96825	Esta fruta sabe cómo defenderse
96830	Vista lejana guiada
96833	Fauces venenosas
96873	Un dolor de cuello
96874	Un hacha espinosa
96876	La mochila perdida de Ukor
96877	Pezuña de Halikor
96895	El emisario Argenta
96896	Una causa justa
96897	El Culto de los Malditos
96898	Los restos de la guerra
96899	Fuerte de Bandarion
96912	Campo de Honor: semana 1
96913	Campo de Honor: semana 2
96914	Campo de Honor: semana 3
96930	La córvida caprichosa
96931	Camino arriba en la montaña
96939	El equilibrio entre la vida y la muerte
96957	Hueso, dulce hueso
96959	Las fogatas del maestro del acero
96964	Una criatura astuta
96971	Astucia de zorro
96978	Venado violento
96979	Refresco sagrado
96982	Tu primer kodo de montar
96983	La senda del viento de Yashiro
96984	El corazón de la perturbación
96986	El Caballero de la tumba
96988	Origen del poder
96989	Tu primer raptor de montar
96991	Asistencia al viajero
96992	Reabastecimiento
96994	Tu primer lobo de montar
96996	Tu primer zancavientos de montar
96997	Un corcel leal más allá de la muerte
96998	Colores tribales
96999	Devolución del paño
97000	Las vetas de la memoria
97001	El legado de los Sawyer
97003	Chol'aruk, el Insaciable
97005	Chol'aruk, el Insaciable
97006	Derecho notariado
97007	De tal palo...
97009	La desdicha de Maerion
97010	Venganza ciega
97017	Tu primer carnero de montar
97018	Aprendiendo a andar
97022	Preséntate ante Danitha
97045	Tu primer caballo
97047	El cocinero en la jaula
97048	Volver al puerto
97049	Esencia de babosas supurantes
97074	Aprendiendo a andar
97119	Algo huele bien
97130	Secretos Gurubashi antiguos
97168	Asistencia material
97170	Aprendiendo a andar
97171	Tu primer caballo
97173	Magia Faucenegra
97174	Un reto digno
97175	Sacrificio pendiente
97176	Exorcismo en Valle del Terror
97177	Actos de misericordia
97178	Ott del Molino Tarren
97179	Recopilación de artículos
97180	La mejor obra de Ott
97184	El cristal de adivinación
97194	Aprendiendo a andar
97196	Ojo del Gélido
97197	Fragmento de las Tierras de Fuego
97198	Magia Faucenegra
97200	Aprendiendo a andar
97203	Aprendiendo a andar
97204	Aprendiendo a andar
97205	Aprendiendo a andar
97220	Favor de Philmor
97222	Víveres de entrada
97223	Matriarca Garrasangre
97225	Ídolos loa olvidados
97234	Zona de lectura
97236	Colmillo de Githyiss
97237	Directo del estante
97242	La mezcla de Yelmak
97243	El llamado del fuego
97244	El llamado del fuego
97245	El llamado del fuego
97246	Comida apetecible
97249	Comida favorita
97250	Falsa acusación, justa redención
97253	Partes y piezas
97257	El llamado del fuego
97263	Tu paquete ha llegado
97264	Reducción de Dentoesquirla
97265	Odio a los Odio Feroz
97275	La prisa de Whuut
97277	Grund y Gozwin
97279	Armas extraviadas
97281	Una tormenta inminente
97282	Potencial tormentoso
97284	La venganza de Vahlarriel
97286	Acceso de investigación
97287	Negociaciones arteras
97289	Tormento eterno
97290	Tormento eterno
97291	Tormento eterno
97292	Tormento eterno
97319	Un primo en el extranjero
97326	De rocas a descansos
97327	Faltriqueras Faucenegra
97328	Todo lo que tenga valor
97329	¿Dónde está la llave?
97331	El gran escape de Zimmix
97332	Tropezar dos veces con la misma piedra
97378	Escamaespejo
97386	El ataque de Grom'gol
97403	Devastadores de dos cabezas
97404	Un asunto molestoso
97405	Quejas por ruido
97411	Una propuesta seria
97412	Una compensación justa
97420	Reduce, reutiliza, recicla
97453	Malezas erradicadas
97485	Tradiciones de la Cima
97490	Un parón en frío
97530	Deudas Machacadunas
97534	Negocios crudos
97536	Basura gnómica
97538	Pigmentos para pinturas
97539	Suturas de seda
97558	Pellejos para los Renegados
97617	Controles de seguridad
97663	Suministros y estudios
97883	El fin de la Horda oscura
97891	Presto portador de la poción
97894	Comercio en Auberdine
97899	Campamento básico: Alquimia
97900	Campamento básico: Herrería
97901	Campamento básico: Encantamiento
97902	Campamento básico: Ingeniería
97903	Campamento básico: Primeros auxilios
97904	Campamento básico: Pesca
97905	Campamento básico: Herboristería
97906	Campamento básico: Peletería
97907	Campamento básico: Minería
97908	Campamento básico: Desuello
97914	Expandiendo tus horizontes
97915	Campamento básico: Alquimia
97916	Campamento básico: Herrería
97917	Campamento básico: Encantamiento
97918	Campamento básico: Ingeniería
97919	Campamento básico: Primeros auxilios
97920	Campamento básico: Pesca
97921	Campamento básico: Herboristería
97922	Campamento básico: Peletería
97923	Campamento básico: Minería
97924	Campamento básico: Desuello
97925	Campamento básico: Sastrería
97926	Acepto el reto
97927	Campamento básico: Alquimia
97928	Campamento básico: Herrería
97929	Campamento básico: Encantamiento
97931	Campamento básico: Primeros auxilios
97932	Campamento básico: Pesca
97933	Campamento básico: Herboristería
97934	Campamento básico: Peletería
97935	Campamento básico: Minería
97936	Campamento básico: Desuello
97938	Campamento básico: Alquimia
97939	Campamento básico: herrería
97940	Campamento básico: Encantamiento
97941	Campamento básico: Ingeniería
97942	Campamento básico: primeros auxilios
97943	Campamento básico: pesca
97944	Campamento básico: herboristería
97946	Campamento básico: peletería
97948	Campamento básico: minería
97949	Campamento básico: desuello
97950	Campamento básico: sastrería
97951	Campamento básico: Alquimia
97952	Campamento básico: Herrería
97953	Campamento básico: Encantamiento
97954	Campamento básico: Ingeniería
97955	Campamento básico: Primeros auxilios
97956	Campamento básico: Pesca
97957	Campamento básico: herboristería
97958	Campamento básico: peletería
97959	Campamento básico: minería
97960	Campamento básico: desuello
97961	Campamento básico: Sastrería
97963	Campamento básico: Alquimia
97964	Campamento básico: Herrería
97965	Campamento básico: Primeros auxilios
97967	Campamento básico: Pesca
97968	Campamento básico: Herboristería
97969	Campamento básico: Peletería
97970	Campamento básico: Minería
97971	Campamento básico: Desuello
97972	Campamento básico: Sastrería
97973	Campamento básico: Sastrería
97977	Llamada de la naturaleza
97979	Los regalos de la diosa
97985	Corazones atronadores
97987	La Suma Orden de Ventormenta
97988	Los Formavientos de Orgrimmar
98013	Fuerzas henchidas
98021	Viaje a la Colina del Centinela
98024	Viaje a El Cruce
98025	SE BUSCA: Jai'vhanel
98027	Collar curvo resplandeciente
98028	Barón Marinous
98042	Es todo diversión hasta que...
98046	Corona de la tierra
98059	Las reservas de Trabalomas
98065	La corona de la Tierra
98067	Ojos de los centinelas
98069	Suministros de Viento Libre robados
98070	Acalla los chillidos
98071	Comercio de cervecero
98072	Crocos del cielo
98093	Campo despejado
98094	El apoyo de los exploradores
98095	Valiosas ventajas
98096	Hermanas en servicio
98155	Pelambres de Pestillejo prístinos
98156	Pelambres prístinas empaquetadas
98189	Devuelve la estatuilla
98190	Un amigo de la familia
98191	Un amigo de la familia
98192	Cuidado, piel cortar
98197	Botín de guerra
98203	Médico brujo Ti'ik
98205	¡Crías malcriadas!
98208	La flor de los cielos
98209	La flor de los cielos
98215	Escamas de dragón para aliviar la quemazón
98216	Comprender nuestro presente
98219	El deshonrado teniente
98221	Desde las cenizas
98223	Viejos hábitos
98230	Esta tierra era su tierra
98231	Ingrediente activo
98233	La espada en la baba
98240	Entrega de cajón carmesí
98245	La punzada de Tajobuche
98246	Tiempos difíciles
98251	Para nunca regresar
98252	Un sendero vacío
98282	Peligros alquímicos
98283	Carnicería
98284	Campamento básico: Encantamiento
98285	Campamento básico: Ingeniería
98286	Campamento básico: Encantamiento
98291	Muerte a los Faucedraco
98293	Desarme forzado
98297	Detener el ciclo
98298	La locura de Arugal
98299	El fin del brote
98300	Mensaje para Forjaz
98310	Vislumbrar nuestro futuro
98313	Se precisa más investigación
98319	Asegura la montaña
98321	Cargamento de Fuegosílex
98322	Asegura la montaña
98323	Asegura la montaña
98325	Sangre y truenos
98326	Aúllaescarcha
98340	El gran espíritu felino
98341	El gran espíritu felino natoviento
98342	El gran espíritu felino
98362	Hacia Cima del Trueno
98386	Molino de Alther
98387	Bloqueo a los Roca Negra
98389	Una luz en la oscuridad
98391	La Hermandad de Elune
98392	Oscuridad en el claro
98393	El gran espíritu felino
98394	El gran espíritu felino
98396	El gran espíritu felino
98397	A Darnassus
98398	Árbol del oráculo
98403	Odio enraizado
98404	El gran espíritu felino natoviento
98405	El gran espíritu felino
98407	Demostración de fuerza
98417	La senda de la venganza
98418	Furia compartida
98423	El Tratado del entendimiento
98424	Notas de Saltatuercas
98427	Cese de operaciones
98430	Los Zancalargos
98435	Informe de Tronacuerno
98459	Falta de virtud
98461	Amor no correspondido
98462	Embozo de Invierno Salvaje
98463	El tema del momento
98477	Magia inestable
98512	Asesinos Al'Aketh
98545	Carta de Leónidas
98574	Memorándum sacralizado
98575	Tablilla corrupta
98576	Papiro glífico
98581	Runa arcaica
98601	Un camino difícil
98731	Bendiciones del gran espíritu felino.
98738	Bendiciones del gran espíritu felino natoviento
98739	Bendiciones del gran espíritu felino.
98815	Pellejos de las Tierras Altas
98824	Prisma prehistórico
98887	El conflicto en las Islas Lanza Negra
98889	El conflicto en las Islas Lanza Negra
98891	El conflicto en las Islas Lanza Negra
98893	El conflicto en las Islas Lanza Negra
98895	Contienda en las Islas Lanza Negra
98897	Contienda en las Islas Lanza Negra
98899	Contienda en las Islas Lanza Negra
98901	Contienda en las Islas Lanza Negra
98903	¡La batalla por las Islas Lanza Negra!
98904	¡La batalla por las Islas Lanza Negra!
98906	¡La batalla por las Islas Lanza Negra!
98907	¡La batalla por las Islas Lanza Negra!
98908	¡La batalla por las Islas Lanza Negra!
99046	La corredora perdida
99047	Aún con vida
99048	Una mano faltante
99049	Amenaza desde las profundidades
99050	El Gran Árbol otorga
99051	Amenaza desde las profundidades
99052	Amenaza desde las profundidades
99053	Escape de Ban'ethil
99073	Aliviar el sufrimiento
99079	Zancalargo Malah
99080	Échenlos
99081	Novedades funestas
99082	El gran jefe
99101	Nuestro enemigo ancestral
99108	Combate de entrenamiento
99123	Sin rumbo en las sombras
99127	Una red desastrosa
99128	Amenaza babosa
99129	Tengo un múrloc pendiente
99130	Una oferta tentadora
99131	El anzuelo para el éxito
99134	Disciplina
99141	Paciencia
99142	Tumbalíseas
99143	Botellas y adornos
99144	Búsqueda de un refugio
99152	Sea abajo como arriba
99153	Aquel que partió
99156	Patrulla de la retaguardia
99158	Alba en las montañas
99159	En busca de calidez
99160	Cólera de helada blanca
99161	Cólera de helada blanca
99162	Frío traicionero
99187	El relicario de Tyr
99193	Un donativo de tejido mágico
99194	Un donativo de paño rúnico
99196	Un donativo de lana
99198	Un donativo de tejido mágico
99199	Un donativo de paño rúnico
99204	 
99208	 
99209	 
99257	Un corazón de cristal
99258	Manía del maná
99260	La misión de Fillion
99411	¡Kyle ha desaparecido!
99435	La gran farsa
99670	Regresa con Jereman
]]
ns.NAMES.n_loc = [[
3	Comecarnes
6	Alimaña kóbold
36	Gólem de la cosecha
38	Matón Defias
40	Minero kóbold
46	Batidor múrloc
48	Guerrero esquelético
68	Guardia de la ciudad de Ventormenta
80	Obrero kóbold
92	Elemental de roca
94	Ratero Defias
95	Contrabandista Defias
97	Cachorro Zarparrío
98	Capataz Zarparrío
114	Vigía de la cosecha
115	Segador de la cosecha
117	Gnoll Zarparrío
118	Merodeador
121	Acechacaminos Defias
122	Bandolero Defias
124	Tosco Zarparrío
126	Correcostas múrloc
127	Cazamareas múrloc
167	Morhan Cobrilengua
171	Guerrero múrloc
196	Eagan Desollapelambres
197	Alguacil McBride
202	Horror esquelético
203	Mago esquelético
205	Sombracechador Penumbría
206	Colmillovil Penumbría
210	Masticahuesos Oseral
212	Guerrero Puñastilla
213	Lobo feroz hambriento
215	Noctámbulo Defias
219	Guardés Lomar
228	Avette Bosquevil
232	Granjero Ray
233	Granjero Saldean
234	Gryan Mantorrecio
237	Granjero Cejade
238	Verna Cejade
239	Tragoamargo Cebatruenos
240	Alguacil Dughan
241	Remy "Dos Veces"
244	La vieja Pedregosa
246	"Tita" Bernice Pedregosa
248	Abuela Pedregosa
252	Tommy Joe Pedregosa
253	William Mortero
257	Trabajador kóbold
261	Guardia Thomas
263	Lord Ello Cerranegro
264	Comandante Althea Cerranegro
265	Lady Eva
266	Wiley el Negro
267	Secretario Daltry
273	Tabernero Smitts
279	Morgan Mortero
285	Múrloc
288	Alterio
294	Mariscal Haggard
295	Tabernero Farley
297	Custodio Folsom
302	Mary la Ciega
332	Maestro Mathias Shaw
341	Supervisor Olento
344	Magistrado Solomon
346	Posadero Daniels
349	Cabo Keeshan
352	Dungar Tragolargo
375	Sacerdotisa Anetta
376	Suma sacerdotisa Laurena
377	Sacerdotisa Josetta
381	Maestro de embarcadero Baren
382	Alguacil Marris
384	Katie Cazadora
392	Capitán Grisillo
415	Verner Osbien
422	Comecarnes múrloc
423	Bastardo de Crestagrana
424	Furtivo de Crestagrana
426	Tosco de Crestagrana
429	Tejeoscuro Pielsombra
430	Místico de Crestagrana
431	Destripador Pielsombra
432	Tosco Pielsombra
433	Gnol Pielsombra
434	Gnoll Pielsombra rabioso
435	Campeón Roca Negra
437	Renegado Roca Negra
440	Bruto Roca Negra
442	Tarántula
445	Alfa de Crestagrana
446	Partecaras de Crestagrana
449	Sacudillo Defias
452	Bandido Zarparrío
453	Místico Zarparrío
456	Oráculo menor múrloc
458	Cazador múrloc
464	Guardia Parker
467	El Traidor de los Defias
469	Teniente Doren
474	Zahorí bribón de Defias
475	Tunelador kóbold
476	Geomántico kóbold
478	Avanzado Zarparrío
480	Gólem de la cosecha oxidado
485	Avanzado Roca Negra
491	Intendente Lewis
500	Explorador Zarparrío
501	Herborista Zarparrío
504	Trampero Defias
505	Tarántula superior
513	Redista múrloc
514	Herrero Argus
515	Asaltante múrloc
517	Oráculo múrloc
524	Jabalí Pielroca
531	Mefisto esquelético
533	Tejesombras Penumbría
539	Telarácnida venenosa pigmea
545	Llamamareas múrloc
548	Llamamareas menor múrloc
565	Lobo temible rabioso
568	Guerrero Pielsombra
570	Comesesos
576	Vigía Ladimor
578	Explorador múrloc
580	Esclavo de Crestagrana
588	Explorador Sangrapellejo
589	Saqueador Defias
590	Despojador Defias
595	Cazador Sangrapellejo
597	Rabioso Sangrapellejo
604	Propagador de la Peste
615	Rastreador Roca Negra
628	Devastador negro
645	Cocinitas
646	Don Mamporro
647	Capitán Verdetez
656	Wilder Cardortiga
658	Sten Brazorrecio
660	Médico brujo Sangrapellejo
669	Cazador Machacacráneos
670	Médico brujo Machacacráneos
671	Rebanacabezas Sangrapellejo
674	Cantero de Ventura y Cía.
678	Aplastador Mosh'Ogg
679	Chamán Mosh'Ogg
681	Tigre joven de Tuercespina
682	Tigre de Tuercespina
683	Pantera joven
684	Pantera Faucesombría
685	Raptor de Tuercespina
686	Raptor colazote
687	Acechador de la selva
689	Basilisco Espina de Cristal
690	Basilisco Ojogélido
691	Elemental de agua inferior
701	Místico Sangrapellejo
702	Carroñero Sangrapellejo
706	Cría de trol Peloescarcha
707	Trogg Comepiedras
708	Jabalí del risco pequeño
709	Belicista Mosh'Ogg
710	Creaconjuros Mosh'Ogg
712	Descarnador de Crestagrana
713	Balir Martilloescarcha
714	Talin Ojo Ávido
716	Barnil Jarropetra
724	Trogg Comepiedras fornido
732	Rondador múrloc
733	Sargento Yohwa
735	Correcorrientes múrloc
736	Pantera
738	Soldado Thorsen
739	Hermano Nimetz
740	Cría adolescente
744	Horrocrusto verde
747	Múrloc de marisma
750	Vomitatintas de marisma
751	Comecarnes de marisma
752	Oráculo de marisma
755	Rondafango Perdido
759	Cazador Perdido
760	Habitabosta Perdido
764	Caminalodo
767	Jaguar del pantano
769	Tarántula Golpemortal
770	Cabo Kaleb
781	Rebanacabezas Machacacráneos
783	Rabioso Machacacráneos
785	Guarda esquelético
786	Grelin Barbablanca
787	Sanador esquelético
819	Vasallo de Ilgalar
821	Capitán Danuvin
822	Oso del bosque joven
823	Ayudante de alguacil Willem
824	Cavador Defias
836	Durnan Cortapieles
837	Silo Khalder
840	Vigía Backus
853	Montaraz Crestanevada
858	Hilapenas
878	Explorador Galiaan
888	Vigía Dodds
889	Ogro Puñastilla
892	Capataz Puñastilla
898	Huargen Penumbría
900	Alguacil Conacher
903	Guardia Howe
909	Filonocturno Defias
910	Encantador Defias
918	Osborne el Nocturno
920	Corrupto Nocturno
923	Devastador negro joven
925	Hermano Sammuel
927	Hermano Fijalontad
928	Lord Grisillo Quiebrasombras
937	Jíbaro de Kurzen
938	Comando Kurzen
939	Élite de Kurzen
940	Auxiliador de Kurzen
941	Reductor de cabezas de Kurzen
946	Novicio Peloescarcha
950	Voz del pantano
951	Hermano Paxton
952	Hermano Neals
963	Ayudante de alguacil Rainer
978	Subjefe de Kurzen
1007	Gnoll Pellejomusgo
1008	Bastardo Pellejomusgo
1010	Correcubil Pellejomusgo
1011	Trampero Pellejomusgo
1012	Tosco Pellejomusgo
1015	Raptor de las Tierras Altas
1016	Colazote de las Tierras Altas
1017	Segador de la Tierras Altas
1018	Tajobuche de las Tierras Altas
1019	Ancestro Tajobuche
1020	Raptor jaspeado
1021	Estridador jaspeado
1022	Segador jaspeado
1023	Tajobuche jaspeado
1024	Múrloc Branquiazul
1025	Saltacharco Branquiazul
1028	Habitabosta Branquiazul
1031	Moco Carmesí
1033	Moco monstruoso
1034	Asaltante Faucedraco
1040	Trepador del cubil
1043	Cría perdida
1051	Enano Hierro Negro
1052	Saboteador Hierro Negro
1053	Tunelador Hierro Negro
1054	Demoledor Hierro Negro
1057	Guardahuesos Faucedraco
1064	Bruto de Grom'gol
1069	Cría carmesí
1070	Ayudante de alguacil Feldon
1071	Largatrenza el Nefasto
1072	Roggo Jartumul
1073	Ashlan Risapétrea
1076	Merrin Tejepiedra
1078	Ormer Trenzaferro
1082	Crocolisco Denteserra
1083	Zancorillas múrloc
1084	Crocolisco Denteserra joven
1085	Tigre de Tuercespina mayor
1089	Montaraz Pedernal
1090	Montaraz Muroplof
1091	Montaraz Gravagau
1092	Capitán Rugelfuss
1093	Ingeniero jefe Hinderweir VII
1094	Minero de Ventura y Cía.
1096	Geólogo de Ventura y Cía.
1105	Jern Cornamenta
1108	Gorila Velo de Bruma
1110	Asaltante esquelético
1111	Acechador sanguijuela
1115	Aplastacráneos Comepiedras
1116	Emboscador Comepiedras
1117	Cascahuesos Comepiedras
1118	Partedorsales Comepiedras
1120	Trol Peloescarcha
1122	Desollador Peloescarcha
1123	Rebanacabezas Peloescarcha
1126	Jabalí del risco grande
1127	Jabalí del risco anciano
1131	Lobo invernal
1134	Wendigo joven
1139	Magistrado Narizroma
1142	Tosco Mosh'Ogg
1144	Médico brujo Mosh'Ogg
1151	Crocolisco marino
1154	Marek Coracero
1156	Vyrin Vientoveloz
1157	Marinero maldito
1158	Marino maldito
1161	Trogg Rompecantos
1162	Explorador Rompecantos
1163	Aplastacráneos Rompecantos
1164	Cascahuesos Rompecantos
1165	Geomántico Rompecantos
1166	Vidente Rompecantos
1167	Cavador Rompecantos
1169	Insurgente Hierro Negro
1172	Alimaña Ratatúnel
1173	Explorador Ratatúnel
1174	Geomántico Ratatúnel
1175	Cavador Ratatúnel
1178	Ogro Mo'grosh
1179	Déspota Mo'grosh
1180	Tosco Mo'grosh
1182	Hermano Anton
1185	Rondadora maderera
1187	Daryl el Jovenzuelo
1188	Oso negro grisáceo
1192	Jabalí montés mayor
1193	Demente del Loch
1194	Águila ratonera montesa
1196	Oso zarpahelada
1197	Chamán Rompecantos
1199	Leopardo de la nieve joven
1200	Morbent Vil
1201	Leopardo de las nieves
1205	Gromug
1206	Rechín
1207	Camorrista
1211	Gnomo paria
1212	Obispo Lontananza
1215	Alquimista Mallory
1217	Glorin Frenteacerada
1218	Herborista Pomarrosa
1228	Magis Chispamanto
1229	Granis Hachaveloz
1231	Grif Corazón Salvaje
1232	Azar Martillopujante
1236	Cavador kóbold
1239	Contramaestre Fistimos
1241	Tognus Fuegosílex
1243	Hegnar Estruendo
1244	Rethiel el Guardaverde
1247	Tabernero Belm
1251	Temófogo Puñastilla
1252	Senir Barbablanca
1253	Padre Gavin
1254	Supervisor Petrocejas
1256	Capataz de cantera Thesten
1261	Veron Semperámbar
1265	Rudra Semperámbar
1267	Ragnar Cebatruenos
1269	Razzle Engranágil
1270	Cadáver fétido
1274	Senador Barin Rocarroja
1284	Arzobispo Benedictus
1325	Jasper Vil
1340	Montaraz Kadrell
1342	Montaraz Piedragar
1343	Montaraz Pico Tormenta
1344	Prospector Vetaferro
1345	Magmar Ceñimal
1356	Prospector Pico Tormenta
1374	Rejold Cebadiz
1375	Marleth Cebadiz
1376	Beldin Brasacerada
1377	Piloto Roscapiedra
1378	Piloto Bramiz
1397	Vidente Peloescarcha
1418	Asaltante Branquiazul
1422	Cabo Sethman
1423	Guardia de Ventormenta
1426	Minero Zarparrío
1431	Suzetta Galina
1432	Renato Galina
1434	Argos de Menethil
1435	Zardeth de los Zarpanegra
1440	Milton Gavilla
1442	Helgrum el Veloz
1444	Hermano Kristoff
1464	Tabernero Helbrek
1466	Gretta Bueneje
1470	Ghak Sanadón
1480	Caitlin Pastal
1481	Bart Mareaqua
1495	Guardia de la Muerte Linnea
1496	Guardia de la Muerte Dillinger
1498	Bethor Duroyelo
1499	Magistrado Sevren
1501	Zombi descerebrado
1502	Zombi espantoso
1504	Nocturácnida joven
1505	Araña nocturácnida
1506	Converso Escarlata
1507	Iniciado Escarlata
1515	Ejecutor Zygand
1518	Boticario Johaan
1519	Guardia de la Muerte Simmer
1520	Soldado armadóseo
1523	Soldado testapartida
1525	Muerto en podredumbre
1526	Cuerpo devastado
1527	Muerte hambrienta
1529	Horror sangrante
1530	Ancestro en podredumbre
1532	Espíritu deambulante
1534	Ancestro gemebundo
1535	Guerrero Escarlata
1536	Misionero Escarlata
1537	Zelote Escarlata
1538	Fraile Escarlata
1540	Vanguardia Escarlata
1543	Saltacharco Anca Vil
1548	Can oscuro maldito
1549	Can oscuro voraz
1550	Basilisco Colastador
1551	Basilisco Quijahierro
1554	Murciumbrío vampírico
1555	Nocturácnida sañosa
1557	Gorila Velo de Bruma anciano
1558	Patriarca Lomoplata
1563	Espadachín Velasangre
1564	Brujo Velasangre
1568	Enterrador Mordo
1569	Sacerdote de las Sombras Sarvis
1570	Ejecutor Arren
1651	Lee Moreno
1652	Guardia de la Muerte Burgess
1660	Guardaespaldas Escarlata
1661	Novicia Elreth
1662	Capitán Perrine
1663	Dextren Tutor
1664	Capitán Vachon
1665	Capitán Melrache
1666	Kam Furiahonda
1674	Gnoll Putrepellejo
1675	Bastardo Putrepellejo
1681	Brock Buscapiedras
1684	Khara Aguahonda
1693	Crocolisco del lago
1696	Targor el Pavoroso
1702	Bronk Comengranaje
1713	Pantera Faucesombría vieja
1718	Asaltante Comepiedras
1719	Celador Thelagua
1720	Bruegal Nudoferro
1727	Peón Defias
1738	Guardia de la Muerte Terrence
1740	Guardia de la Muerte Saltain
1742	Guardia de la Muerte Bartholomew
1746	Guardia de la Muerte Cyrus
1748	Alto señor Bolvar Fordragón
1755	Marzon el Filo Silencioso
1765	Huargo
1767	Machacador Anca Vil
1768	Cazamareas Anca Vil
1769	Canoso Furia Lunar
1770	Correoscuro Furia Lunar
1772	Asaltaclaros Putrepellejo
1780	Acechamusgo
1781	Trepador de la niebla
1782	Almanegra Furia Lunar
1783	Despellejador esquelético
1784	Hechicero esquelético
1785	Terror esquelético
1787	Verdugo esquelético
1791	Necrófago esclavizante
1793	Necrófago en podredumbre
1796	Necrófago gélido
1802	Ánima hambrienta
1804	Muerte gemebunda
1806	Babosa vil
1808	Moco devorador
1812	Benemoth putrefacto
1815	Oso negro malsano
1816	Oso pardo malsano
1817	Lobo malsano
1822	Rondador Brumatósigo
1826	Mago Escarlata
1831	Cazador Escarlata
1833	Caballero Escarlata
1842	Alto señor Taelan Vadín
1854	Sumo sacerdote Thel'danis
1855	Tirión Vadín
1865	Asaltante Corvozarpa
1866	Bracero Corvozarpa
1867	Aprendiz de Dalaran
1868	Sirviente Corvozarpa
1869	Campeón Corvozarpa
1872	Tharek Piedranegra
1883	Trabajador Escarlata
1884	Leñador Escarlata
1888	Vigía de Dalaran
1889	Zahorí de Dalaran
1890	Esqueleto armadóseo
1907	Expedicionario naga
1908	Oráculo Anca Vil
1909	Acechalagos Anca Vil
1912	Protector de Dalaran
1913	Depositario de Dalaran
1914	Mago de Dalaran
1915	Conjuradora de Dalaran
1922	Lobo gris del bosque
1923	Lupo Sangrocico
1931	Zelote Escarlata capturado
1934	Granjero de Tirisfal
1935	Mozo de labranza de Tirisfal
1937	Boticario Renferrel
1938	Dalar Tejealba
1940	Siembrapestes Putrepellejo
1941	Asaltatumbas Putrepellejo
1942	Salvaje Putrepellejo
1943	Putrepellejo enfurecido
1949	Vasallo de Azora
1952	Sumo ejecutor Hadrec
1953	Vagador del Lago
1955	Trepador del Lago
1956	Trepador del Lago viejo
1957	Trepacostas Anca Vil
1958	Clamamareas Anca Vil
1959	Montaraz Cebadiz
1960	Piloto Podomartillo
1963	Vidra Hogartufa
1965	Montaraz Thalos
1973	Guardián Corvozarpa
1974	Esclavo Corvozarpa
1977	Senador Mehr Piedrasanta
1978	Mortacechador Erland
1984	Jabalí cardo joven
1985	Jabalí Cardo
1986	Araña Tejemadera
1996	Estridador estrígido
1998	Rondador Tejemadera
2002	Duende granuja
2003	Duende sombrío
2004	Duende oscuro
2005	Grell sañoso
2008	Guerrero Tuercepinos
2009	Chamán Tuercepinos
2010	Defensor Tuercepinos
2011	Augurio Tuercepinos
2012	Abrecaminos Tuercepinos
2013	Vengador Tuercepinos
2015	Arpía Sangrepluma
2017	Pícaro Sangrepluma
2021	Matriarca Sangrepluma
2022	Brezomadera
2027	Pisoteador Brezomadera
2029	Lodobestia Brezomadera
2030	Brezomadera anciano
2031	Sable de la noche joven
2032	Sable de la noche sarnoso
2039	Ursal el Violento
2043	Acechador sable de la noche
2053	Refugiado Haggard
2054	Refugiado enfermo
2055	Maestro boticario Faranell
2058	Mortacechadora Faerleia
2060	Consejero Herrera
2077	Melithar Corzocelada
2078	Athridas Manto de Oso
2079	Conservador Ilthalaine
2081	Centinela Kyra Cantoestelar
2082	Gilshalan Caminaviento
2083	Syral Filohoja
2086	Valstag Quijahierro
2089	Crocolisco gigante de Los Humedales
2092	Piloto Barbalarga
2093	Eina Pillapedra
2096	Tarrel Tejepiedra
2102	Bruto Faucedraco
2103	Explorador Faucedraco
2104	Capitán Puñorrecio
2111	Shida
2121	Sacerdote de las Sombras Allister
2123	Clérigo oscuro Duesten
2128	Cain Pirosón
2129	Clérigo oscuro Beryl
2132	Carolai Anís
2150	Zenn Nauseapezuña
2151	Sacerdotisa Lunar Amara
2152	Emboscador Tuercepinos
2155	Centinela Shayla Brisa Nocturna
2156	Gólem partido
2164	Oso cardo rabioso
2165	Oso cardo grisáceo
2167	Abrecaminos Bosque Negro
2168	Guerrero Bosque Negro
2169	Totémico Bosque Negro
2170	Ursa Bosque Negro
2176	Altonato maldito
2177	Altonato en pena
2178	Altonato gemebunda
2179	Jinete de olas Escama Tormentosa
2180	Sirena Escama Tormentosa
2181	Myrmidón Escama Tormentosa
2182	Hechicera Escama Tormentosa
2183	Guerrero Escama Tormentosa
2187	Trillador de Costa Oscura anciano
2189	Duende vil
2190	Grell salvaje
2198	Pregonero Buenhombre
2203	Profeta Brumagris
2211	Montaraz capturado
2214	Mortacechadora Lesh
2215	Suma ejecutora Darthalia
2216	Boticario Lydon
2228	Teniente Farren Orinelle
2237	Patriarca Acechalunas
2240	Asaltante de caminos de la Hermandad
2241	Ladrón de la Hermandad
2242	Espía de la Hermandad
2243	Avizor de la Hermandad
2244	Mago oscuro de la Hermandad
2246	Asesino de la Hermandad
2247	Déspota de la Hermandad
2248	Yeti de las cuevas
2249	Yeti feroz
2250	Yeti montés
2251	Yeti gigante
2252	Ogro Aplastacresta
2253	Tosco Aplastacresta
2254	Aplastador Aplastacresta
2260	Pícaro de la Hermandad
2261	Velador de la Hermandad
2263	Alguacil Rutagrana
2265	Herrero aprendiz de Trabalomas
2266	Granjero de Trabalomas
2267	Campesino de Trabalomas
2268	Lacayo de Trabalomas
2269	Minero de Trabalomas
2270	Avizor de Trabalomas
2271	Guardia escudero de Dalaran
2276	Magistrado Henry Maleb
2277	Maestro cultural Dibbs
2285	Conde Remington Bonacresta
2287	Belicista Aplastacresta
2304	Capitán Ferrocolina
2305	Supervisor Bonds
2318	Mago oscuro Artus
2319	Zahorí de la Hermandad
2324	Soplaviento Bosque Negro
2333	Secuaz Valik
2335	Magistrado Ladoquemao
2336	Fanático de la Facción Oscura
2339	Matón Crepuscular
2344	Montaraz de Dun Garok
2345	Fusilero de Dun Garok
2346	Sacerdote de Dun Garok
2348	Trepamusgo anciano
2349	Trepamusgo gigante
2350	Trepamusgo del bosque
2352	Tabernero Anderson
2358	Invocador de Dalaran
2359	Esclavo elemental
2360	Mozo de labranza de Trabalomas
2366	Posadero Kelly
2368	Acechacostas Espinadaga
2369	Cazacostas Espinadaga
2371	Sirena Espinadaga
2372	Gnoll Morrobarro
2373	Chamán Morrobarro
2374	Habitabosta Rompeanca
2375	Correcostas Rompeanca
2376	Oráculo Rompeanca
2377	Cazamareas Rompeanca
2382	Darren Malavista
2384	León de montaña famélico
2386	Guardia de Costasur
2387	Consejero de Trabalomas
2388	Tabernero Shay
2403	Granjero Getz
2404	Herrero Verringtan
2405	Guardia de la Muerte del Molino Tarren
2406	León de montaña
2407	León de montaña descomunal
2410	Magus Wordeen Vacuamirada
2418	Guardia de la Muerte Samsa
2419	Guardia de la Muerte Humbert
2429	Novicio Thaivand
2431	Carcelero Borhuin
2437	Vigilante Bel'varil
2439	Mayor Samuelson
2448	Funcionario Horracio Corzalbal
2449	Ciudadano Wilkes
2450	Minero Hackett
2451	Granjera Kalaba
2464	Comandante Aggro'gosh
2465	Clarividente Mok'thardin
2486	Fin Fizqueta
2487	Maestro de flota Cuernomarino
2490	Contramaestre Crazz
2491	Whiskey el Delgado
2493	Dizzy el Tuerto
2494	Corsario Bloads
2496	Barón Revilgaz
2498	Loquillo Pinchabujas
2500	Capitán Hecklebury Smotts
2501	MacKinley "Lobo de Mar"
2502	Phillipe el "Trémulo"
2503	Supervisor de Trabalomas
2505	Quijaforte marino
2521	Gorila Cieloleno
2522	Acechador Jaguero
2542	Catelyn la Afilada
2543	Archimago Ansirem Tejerruna
2546	Maestro de flota Firallon
2548	Capitán Sinquilla
2550	Capitán Aguasmansas
2554	Lanzahachas Secacorteza
2555	Médico brujo Secacorteza
2556	Rebanacabezas Secacorteza
2557	Cazador de las Sombras Secacorteza
2558	Rabioso Secacorteza
2561	Acechacarne de las Tierras Altas
2562	Ogro Puño de Roca
2564	Déspota Puño de Roca
2566	Tosco Puño de Roca
2567	Magus Puño de Roca
2569	Aplastador Puño de Roca
2570	Chamán Puño de Roca
2571	Señor Puño de Roca
2572	Kóbold Mostacho Seco
2573	Perito Mostacho Seco
2574	Cavador Mostacho Seco
2581	Miliciano Dabyrie
2582	Obrero Dabyrie
2586	Bandolero de la Hermandad
2587	Acechacaminos de la Hermandad
2588	Merodeador de la Hermandad
2589	Mercenario de la Hermandad
2590	Conjurador de la Hermandad
2592	Exiliado estruendoso
2594	Tardo
2595	Asaltante Espinadaga
2596	Hechicera Espinadaga
2610	Temblores O'Breen
2616	Corsario Groy
2618	Peón Sentencia
2619	Bruto Sentencia
2621	Guardián de Sentencia
2634	Princesa Poobah
2640	Médico brujo Vilrama
2643	Rabioso Vilrama
2645	Cazador de las Sombras Vilrama
2646	Bebesangre Vilrama
2647	Comealmas Vilrama
2648	Guardia Aman'zasi Vilrama
2649	Arrancacabelleras Secacorteza
2650	Zelote Secacorteza
2651	Desollador Secacorteza
2652	Sangreveneno Secacorteza
2655	Lodo verde
2656	Moco de jade
2670	Xizk Cortefino
2686	Guardia del linaje Secacorteza
2687	Gnaz Flamerrada
2692	Explorador Vallealto
2693	Tirador Vallealto
2696	Nubos MacKreel
2700	Capitana Nials
2705	Maestro cervecero Bilger
2708	Archimago Malin
2716	Cazavermis Rotapolvo
2717	Aplastador Rotapolvo
2719	Señor Rotapolvo
2720	Mago ogro Rotapolvo
2723	Gólem de piedra
2725	Cría hirviente
2727	Coyote del risco
2728	Coyote del risco feral
2730	Coyote del risco rabioso
2731	Acechador de la cresta
2734	Patriarca acechador de la cresta
2735	Elemental de roca inferior
2736	Elemental de roca superior
2739	Tunelador de Forjatiniebla
2740	Tejeoscuro de Forjatiniebla
2742	Corista de Forjatiniebla
2743	Guerrero de Forjatiniebla
2760	Exiliado ardiente
2761	Éxilu coronador
2762	Exiliado tronador
2766	Lolo el Oteador
2767	Contramaestre Nizlix
2768	Profesor Fiseltor
2769	Capitán Tripacero
2770	Sebo
2771	Bombo Vil
2772	Korin Vil
2782	Custodio Alaric
2784	Rey Magni Barbabronce
2785	Theldurin el Perdido
2786	Gerrig Agarrahueso
2788	Aprendiz Kryten
2790	Gran mampostero Marmolez
2791	Elemental de roca iracundo
2817	Aparejez
2831	Águila ratonera gigante
2832	Nixxrax Vasolleno
2860	Sigrun Extracero
2893	Cascahuesos Grutacanto
2909	Grez Piemartillo
2911	Arqueólogo Gargavino
2912	Arqueólogo Jefe Mostachogris
2913	Arqueóloga Hollee
2916	Karnik el Historiador
2917	Prospector Tripirrem
2918	Consejero Belgrum
2920	Lucien Borlallave
2923	Melenargenta sarnoso
2925	Aullador melenargenta
2926	Acechador melenargenta
2929	Lechubestia salvaje
2930	Centinela Glynda Nal'Shea
2934	Vigilante Bel'dugur
2947	Harken Tótem de Viento
2948	Mull Tronacuerno
2949	Peletero Crines Pálidas
2950	Desollador Crines Pálidas
2951	Furtivo Crines Pálidos
2952	Jabaespín Erizapúas
2953	Chamán Erizapúas
2954	Jabaguerrero Erizapúas
2956	Zancudo de llanura adulto
2959	Acechador de pradera
2962	Arpía Viento Furioso
2963	Ventobruja Viento Furioso
2964	Hechicera Viento Furioso
2965	Matriarca Viento Furioso
2966	Jabaguerrero
2967	Centauro Galak
2968	Avanzado Galak
2970	Aguilón
2975	Contratista de Ventura y Cía.
2976	Obrero de Ventura y Cía.
2978	Trabajador de Ventura y Cía.
2979	Controlador de Ventura y Cía.
2980	Grull Viento de Halcón
2981	Jefe Viento de Halcón
2982	Vidente Lenguagris
2984	Vidente Corredor Sabio
2985	Ruul Garraguilar
2986	Dorn Acechallanos
2987	Eyahn Garra de Águila
2988	Morin Acechanubes
2989	Cavador de Bael'dun
2990	Tasador de Bael'dun
2991	Abuela Viento de Halcón
2993	Baine Pezuña de Sangre
2994	Espíritu ancestral
3001	Brek Pezuña Pétrea
3009	Bena Pezuña Invernal
3013	Komin Pezuña Invernal
3024	Tah Pezuña Invernal
3032	Beram Cazacielo
3033	Turak Tótem de Runa
3039	Holt Tronacuerno
3041	Torm Tótem de Ira
3047	Archimago Shymm
3050	Veren Zancaalta
3052	Skorn Nubeblanca
3054	Zarlman Dos Lunas
3055	Maur Clamalluvias
3057	Cairne Pezuña de Sangre
3059	Harutt Tronacuerno
3060	Gart Correbruma
3061	Lanka Tirolejano
3062	Meela Caminalba
3063	Krang Pezuña Pétrea
3064	Gennia Tótem de Runa
3065	Yaw Crinafilada
3066	Narm Cazacielo
3067	Pyall Trancosilencio
3069	Chaw Pellejofuerte
3084	Guardián del Trueno
3098	Jabalí jaspeado
3099	Jabalí jaspeado feroz
3101	Familiar vil
3102	Acechador vil
3107	Reptador de espuma
3110	Crocolisco Fauzatroz
3111	Jabaespín Crines de Acero
3112	Explorador Crines de Acero
3113	Correpolvo Crines de Acero
3114	Guardia de batalla Crines de Acero
3115	Arpía Viento Seco
3116	Saqueadora Viento Seco
3117	Salvaje Viento Seco
3118	Bruja de la Tormenta Viento Seco
3119	Esclavo Kolkar
3120	Avanzado Kolkar
3121	Tigre de Durotar
3123	Garrasangre Rojomorro
3126	Escórpido acorazado
3128	Navegante Kul Tiras
3129	Marinero Kul Tiras
3130	Truenagarto
3131	Lomorrayo
3140	Lar Colmillo Acechador
3142	Orgnil Escaralma
3145	Zureetha Vistalonga
3147	Furl Ceñosprecio
3159	Kzan Trallafusta
3169	Tarshaw Marcauna
3188	Maestro Gadrin
3191	Cocinero Torka
3192	Teniente Benedict
3194	Vel'rin Colmillo
3195	Matón Filo Ardiente
3196	Neófito Filo Ardiente
3197	Fanático Filo Ardiente
3198	Aprendiz Filo Ardiente
3199	Cultor Filo Ardiente
3206	Trol vudú
3207	Trol embrujado
3209	Valiente Pluma de Viento
3216	Neeru Hojafuego
3222	Valiente Corresalvaje
3232	Intruso Erizapúas
3233	Tradicionalista Tótem de Lluvia
3238	Tormentero
3252	Enjambrista silítido
3260	Buscaqua Erizapúas
3261	Tejespina Erizapúas
3263	Geomántica Erizapúas
3265	Cazador Crines de Acero
3266	Defensor Crines de Acero
3267	Buscaqua Crines de Acero
3268	Tejespina Crines de Acero
3269	Geomántica Crines de Acero
3276	Arpía Alabruja
3277	Malapluma Alabruja
3278	Destripadora Alabruja
3280	Clamavientos Alabruja
3282	Mercenario de Ventura y Cía.
3283	Déspota de Ventura y Cía.
3284	Esclavo de Ventura y Cía.
3285	Peón de Ventura y Cía.
3286	Sobrestante de Ventura y Cía.
3292	Maestro cervecero Drohn
3297	Vigía de Sen'jin
3304	Maestro Vornal
3336	Takrin Abrecaminos
3337	Kargal Marca de Guerra
3338	Sergra Espinoscura
3339	Capitán Thalo'thas Solbrillante
3341	Gann Aguja de Piedra
3352	Ormak Tirosiniestro
3362	Ogunaro Correlobo
3374	Excavador de Bael'dun
3375	Supervisor de Bael'dun
3376	Soldado de Bael'dun
3377	Fusilero de Bael'dun
3378	Oficial de Bael'dun
3379	Truhán Filo Ardiente
3380	Acólito Filo Ardiente
3381	Salteador de los Mares del Sur
3382	Cañonero de los Mares del Sur
3383	Degollador de los Mares del Sur
3384	Corsario de los Mares del Sur
3385	Marino de Theramore
3387	Jorn Vidente del Cielo
3388	Mahren Vidente del Cielo
3389	Regthar Portamorta
3390	Boticario Helbrim
3393	Capitana Justamonta
3416	Matriarca de la sabana
3418	Kirge Astadura
3419	Boticaria Zamah
3421	Feegly el Exiliado
3430	Quebrantadientes
3433	Jironack Forjacero
3439	Machacador de Rabiaire
3441	Melor Pezuña Pétrea
3442	Petardol
3448	Tonga Tótem de Runa
3449	Darsok Movedaga
3453	Maestro de muelles Vertipeluca
3454	Cañonero Smythe
3455	Cañonero Whessan
3456	Abrecaminos Crines de Acero
3457	Acechador Crines de Acero
3458	Vidente Crines de Acero
3459	Frenético bélico Crines de Acero
3461	Quijaforte de oasis
3465	Gilthares Ramafuego
3483	Jahan Ala Halcón
3514	Tenaron Tormentagarre
3515	Corithras Furia Lunar
3516	Archidruida Fandral Corzocelada
3517	Rellian Verdeguja
3519	Centinela Arynia Quiebranubes
3520	Vieja Emma
3523	Bowen Bribuesa
3566	Merodeador de las estepas
3567	Tallonkai Cruzarraíz
3568	Niebla
3583	Barithras Sombra Lunar
3586	Minero Johnson
3594	Frahun Sombrusurro
3596	Ayanna Semprerguida
3597	Mardant Cebaforte
3598	Kyra Espada del Viento
3599	Jannok Brisón
3600	Laurna Luzdelalba
3603	Cyndra Suavesurro
3604	Malorne Filohoja
3605	Nadyia Tejecrín
3606	Alanna Cuervojo
3616	Onus
3639	Centinela Tysha Filoluna
3644	Cerellean Zarpablanca
3649	Thundris Tejevientos
3657	Centinela Elissa Brisa Estelar
3661	Balthule Golpesombra
3663	Delgren el Purificador
3665	Operador de grúa Pelardo
3666	Maniveo Zumbang
3682	Vrang Sangrevaje
3685	Harb Garrapezuña
3690	Kar Tormensón
3691	Raene Correlobo
3694	Centinela Selarin
3701	Tharnariun Espinarbolado
3702	Alanndarian Arrullanoche
3711	Myrmidón Colafuria
3712	Filón Colafuria
3713	Jinete de olas Colafuria
3717	Hechicera Colafuria
3725	Cultor de la Facción Oscura
3732	Buscador Renegado
3743	Guerrero Maderiza
3746	Vigilante del cubil Maderiza
3749	Ursa Maderiza
3750	Totémico Maderiza
3752	Pícaro Xavian
3754	Desertor Xavian
3755	Jurapenas Xavian
3757	Clamainferno Xavian
3763	Acechasombras Putredor
3767	Tramposo Almaumbría
3770	Acechasombras Almaumbría
3772	Guardia maldito inferior
3774	Destripador vil
3780	Comemusgo Sombramatorral
3783	Clamalluvias Sombramatorral
3789	Desgarrador Luporror
3799	Druida aislado
3806	Infiltrado Renegado
3807	Asesino Renegado
3808	Acechador oscuro Renegado
3809	Oso de Vallefresno
3817	Venado Necraste
3836	Montaraz Guijarro
3845	Shindrell Fuegoveloz
3847	Orendil Hojagrande
3848	Kayneth Ventoleve
3872	Capitán Juramorte
3880	Centinela Melyria Sombrigélida
3885	Centinela Velene Estrella
3886	Zarpador el Carnicero
3887	Barón Filargenta
3891	Cadáver de Teronis
3894	Pelturas Lunablanca
3917	Elemental de agua podrida
3919	Anciano marchito
3921	Ursa Piel de Cardo
3922	Totémico Piel de Cardo
3923	Vigía del cubil Piel de Cardo
3924	Chamán Piel de Cardo
3925	Vengador Piel de Cardo
3927	Maestro de lobos Nandos
3932	Guardia Sangradientes
3934	Tabernero Boorand Ventollano
3936	Shandris Plumaluna
3940	Taneel Leñoscuro
3941	Uthil Llamaluna
3942	Mavoris Quiebranubes
3944	Sacerdotisa Colafuria
3945	Caravanero Ruzzgot
3974	Maestro de canes Loksey
3977	Alta inquisidora Melenablanca
3978	Sabio Buscador de la Verdad
3980	Raleigh el Devoto
3983	Interrogador Vishas
3989	Maderero de Ventura y Cía.
3991	Deforestador de Ventura y Cía.
3994	Vigilante Albagorm
3995	Médico brujo Jin'Zil
3999	Cavador Cortaviento
4003	Geomántico Cortaviento
4004	Señor Supremo Cortaviento
4005	Trepador Musgondo
4006	Tejerred Musgondo
4007	Escupetósigo Musgondo
4008	Tormentabisal
4013	Cazacielos Alaorgullo
4020	Bestia de savia
4022	Arpía Furia Sangrienta
4023	Malapluma Furia Sangrienta
4024	Destripadora Furia Sangrienta
4025	Emboscadora Furia Sangrienta
4026	Clamavientos Furia Sangrienta
4027	Bruja de la Tormenta Furia Sangrienta
4040	Acechador de cuevas
4046	Magatha Tótem Siniestro
4047	Zor Árbol Solitario
4048	Díscolo Falfindel
4049	Seereth Petrajada
4051	Botánico Cenarion
4053	Hija de Cenario
4054	Hermana sonriente
4057	Hijo de Cenarius
4067	Corredor Crepuscular
4077	Gaxim Silvóxido
4079	Centinela Thenysil
4080	Kaela Lanzasombra
4081	Lomac Destrabaengranajes
4090	Astarii Buscaestelar
4093	Retador Galak
4094	Explorador Galak
4095	Destructor Galak
4096	Cazavientos Galak
4097	Tormento Galak
4099	Maleante Galak
4100	Arpía estridente
4101	Malapluma estridente
4104	Clamavientos estridente
4107	Dracoleón Nido Alto
4119	Serpiente nubosa viejo
4126	Acechador del risco
4128	Acechador Dentecenado
4130	Buscador silítido
4131	Invasor silítido
4133	Zángano de colmena silítido
4147	Basilisco Piedra de sal
4150	Observador Piedra de sal
4151	Vitropiel Piedra de sal
4198	Braelyn Manofuego
4214	Erion Sombrusurro
4217	Mathrengyl Garroso
4248	Hiena Pestillejo
4249	Gruñidor Pestillejo
4256	Golnir Dedorroca
4262	Centinela de Darnassus
4274	Fenrus el Devorador
4275	Archimago Arugal
4278	Comandante Vallefont
4279	Odo el Cegato
4323	Prole abrasadora
4324	Cría abrasadora
4328	Horrocrusto Pirocabello
4329	Explorador Pirocabello
4331	Ceniazote Pirocabello
4341	Crocolisco secorrón
4344	Crocolisco secorrón jaspeado
4351	Raptor Cienorrojo
4352	Estridador Faucerroja
4356	Tajobuche Faucerroja
4357	Colazote Faucerroja
4358	Saltacharco Ancalodo
4359	Múrloc Ancalodo
4360	Guerrero Ancalodo
4361	Habitabosta Ancalodo
4362	Correcostas Ancalodo
4363	Oráculo Ancalodo
4376	Araña Niebla Negra
4377	Rondador Niebla Negra
4378	Ermitaña Niebla Negra
4379	Virasedal Niebla Negra
4393	Moco ácido del pantano
4402	Quebrador Valvafango
4403	Tenazario Valvafango
4405	Zarpador Valvafango
4415	Araña Colmiumbrío gigante
4420	Señor Supremo Colmicarnero
4421	Charlga Filonavaja
4422	Agathelos el Furioso
4424	Aggem Malaespina
4425	Cazador ciego
4428	Médium Jargba
4438	Cuerolanza de Rajacieno
4452	Kravel Karbarbán
4453	Wizzle Pernolatón
4454	Fizzle Pernolatón
4455	Red Jack Sílex
4456	Fiora Orejona
4461	Guerrero Ancaniebla
4463	Invocador Roca Negra
4466	Arrancacabelleras Vilrama
4467	Veritas Vilrama
4472	Visión encantada
4474	Cadáver en podredumbre
4475	Zombi contagiado
4484	Feero Ferramán
4485	Belgrom Destrozarroca
4489	Braug Espíritu Tenue
4495	Encargado de foso gnomo
4496	Encargado de foso goblin
4498	Maurin Partehuesos
4500	Señor supremo Mok'Morokk
4503	Fangolpe Piesucio
4542	Alto inquisidor Ribalimpia
4543	Mago sangriento Thalnos
4544	Krueg Machacacráneos
4563	Revientalmas Kaal
4567	Pierce Esqueletonio
4604	Abigail Sierra
4607	Padre Lankester
4618	Martek el Exiliado
4629	Maestro rastreador Zherin
4631	Jefe de embarcadero Lozgil
4632	Centauro Kolkar
4633	Explorador Kolkar
4634	Aplastador Kolkar
4636	Señor de batalla Kolkar
4649	Cazavientos Gelkis
4651	Clamatierras Gelkis
4652	Aplastador Gelkis
4653	Maleante Gelkis
4657	Cazavientos Maraudine
4661	Estruendor Gelkis
4663	Augur Filo Ardiente
4664	Atracador Filo Ardiente
4665	Adepto Filo Ardiente
4666	Jurapenas Filo Ardiente
4670	Pícaro Odio Feroz
4671	Tramposo Odio Feroz
4672	Jurapenas Odio Feroz
4673	Traidor Odio Feroz
4674	Acechasombras Odio Feroz
4675	Clamainferno Odio Feroz
4695	Horror carroñero
4700	Kodo envejecido
4711	Naga Filozante
4712	Hechicera Filozante
4714	Mirmidón Filozante
4719	Bruja de mar Filozante
4721	Zangen Pezuña Pétrea
4722	Rau Abiscorredor
4731	Zacarías Posta
4732	Randal Predatio
4772	Ulthaan Ferrocorno
4791	Nazeer Picasangre
4792	"Ojolodo" Jarl
4830	Viejo Serra'kis
4832	Señor Crepuscular Kelris
4834	Infiltrado de Theramore
4842	Clamatierras Halmgar
4921	Guardia Byron
4941	Caz Dosdientes
4944	Capitán Garran Vimes
4947	Teniente de Theramore
4948	Ayudante Tesoran
4960	Obispo DeLavey
4961	Dashel Puñopiedra
4962	Tapoke "El Flaco" Jahn
4964	Comandante Samaul
4966	Soldado Hendel
4967	Archimago Tervosh
4968	Lady Jaina Valiente
4979	Guardia de Theramore
4984	Argos Susurro Nocturno
5057	Desertor de Theramore
5081	Connor Ríos
5083	Secretario Lendry
5085	Guardia del Punto Argos
5111	Tabernero Brebefuego
5113	Kelv Martillodusto
5116	Olmin Barbardiente
5137	Reyna Ramapiedra
5149	Brandur Martiyerro
5165	Hulfdan Barbanegra
5172	Brezospina
5184	Avizor de Theramore
5204	Boticaria Zinge
5229	Ogro Gordunni
5232	Tosco Gordunni
5234	Aplastador Gordunni
5236	Chamán Gordunni
5237	Ogro mago Gordunni
5238	Maestro de batalla Gordunni
5240	Brujo Gordunni
5245	Avispa Zukk'ash
5246	Trabajador Zukk'ash
5247	Tunelador Zukk'ash
5249	Bastardo Zarpaleña
5251	Trampero Zarpaleña
5253	Tosco Zarpaleña
5254	Místico Zarpaleña
5255	Atracador Zarpaleña
5258	Alfa Zarpaleña
5260	Simio Groddoc
5272	Oso Cueracero grisáceo
5292	Yeti Cicatriz Feral
5293	Cicatriz Feral descomunal
5295	Cicatriz Feral iracundo
5300	Hipogrifo Plumavieja
5304	Alacervo Plumavieja
5305	Asaltacielo Plumavieja
5333	Guardia serpiente Crestafuria
5334	Myrmidón Crestafuria
5335	Gritón Crestafuria
5336	Hechicera Crestafuria
5362	Arpía Nortearroyo
5363	Malapluma Nortearroyo
5364	Destripadora Nortearroyo
5366	Clamaviento Nortearroyo
5384	Brohann Barriliga
5385	Vigía Mahar Ba
5386	Acólito Dellis
5387	Alto expedicionario Magellas
5391	Galen Bonguarda
5392	Yarr Martillal
5393	Intendente Lungertz
5394	Neeka Marca de Sangre
5395	Felgur Doscortes
5396	Capitán Pentigast
5397	Uthek la Sabia
5411	Krinkle Buenacero
5412	Gurda Ferocrín
5413	Furen Barbalarga
5414	Boticario Faustin
5416	Infiltrado Marksen
5418	Mortacechador Zraedus
5430	Roc abrasador
5452	Trabajador Hazzali
5454	Atracador Hazzali
5455	Avispa Centipaar
5456	Aguijonero Centipaar
5458	Trabajador Centipaar
5464	Maestro de vigilantes Sorigal
5472	Déspota Machacaduna
5474	Tosco Machacaduna
5476	Vigía Biggs
5485	Enraizador Cardizal
5489	Hermano Joshua
5490	Cardizal nudoso
5492	Katherine la Pura
5497	Jennea Cañón
5504	Sheldras Árbol Lunar
5513	Gelman Petramano
5515	Einris Lanza Reluciente
5520	Spackle Zarzamora
5594	Alquimista Morterozugg
5595	Guardia de Forjaz
5598	Exiliado Atal'ai
5615	Pícaro Vagayermo
5616	Ladrón Vagayermo
5617	Mago oscuro Vagayermo
5618	Bandido Vagayermo
5623	Asesino Vagayermo
5624	Guardián de Entrañas
5634	Rapsodio Machacacanillas
5635	Falstad Martillo Salvaje
5636	Maestro de grifos Garracha
5637	Roetten Rocamartillo
5641	Takata Hoja de Acero
5642	Vahlarriel Destripademonios
5676	Abisario invocado
5677	Súcubo invocado
5688	Tabernera Renee
5694	Sumo Hechicero Andromath
5695	Vance Bajopenumbra
5709	Sombra de Eranikus
5710	Jammal'an el Profeta
5752	Cabo Melkins
5753	Martha Forza
5759	Enfermera Neela
5766	Cachorro de la sabana
5769	Archidruida Hamuul Tótem de Runa
5770	Nara Ferocrín
5771	Jugkar Lug'vara
5775	Verdan el Eterno
5814	Tabernero Thulbek
5839	Geólogo Hierro Negro
5844	Esclavista Hierro Negro
5846	Capataz Hierro Negro
5854	Gólem de guerra pesado
5855	Elemental de magma
5857	Araña de lava abrasadora
5858	Araña de lava superior
5875	Ojo sangriento de Gan'rul
5878	Thun'grim Vistafuego
5887	Canaga Clamatierras
5888	Vidente Pluma de Cuervo
5891	Manifestación de tierra menor
5892	Searn Guardafogo
5895	Manifestación de agua menor
5899	Salmuera
5901	Islen Vidente del Agua
5905	Prate Vidente de las Nubes
5906	Xanis Tejedor de Fuego
5908	Bruto Dogran
5911	Bruto Logmar
5912	Dragón feérico descarriado
5938	Uthan Aguaserena
5939	Vira Pezuña Joven
5952	Bruto del cubil
5953	Bruto de Rajacieno
5974	Ogro Fauzatroz
5976	Tosco Fauzatroz
5977	Destructor Fauzatroz
5978	Brujo Machacamiedo
5982	Destripador negro
5984	Hiena risitas famélica
5988	Aguijonero Scorpok
5993	Jabinferno
5996	Minero de Nethergarde
5997	Ingeniero de Nethergarde
5999	Soldado de Nethergarde
6004	Cultor Sombra Jurada
6005	Matón Sombra Jurada
6006	Adepto Sombra Jurada
6015	Thorta
6019	Hornizz Zumbala
6020	Valvababosa makrura
6031	Tormus Forjahonda
6073	Infernal abrasador
6087	Centinela de Astranaar
6114	Muren Pico Tormenta
6115	Guardia maldito
6116	Aparecida Altonato
6117	Exanimato Altonato
6120	Yago Llavenegra
6122	Gakin el Presotenebra
6123	Espía Hierro Negro
6125	Sátiro Haldarr
6126	Tramposo Haldarr
6127	Jurapenas Haldarr
6135	Pinzador Arkkoran
6137	Tenazario Arkkoran
6138	Oráculo Arkkoran
6166	Yorus Cebadiz
6169	Klockmort Palmalicate
6176	Bath'rah el Vigía del viento
6178	Muiredon Forjabatalla
6179	Tiza Forjabatalla
6181	Jordan Fontana
6182	Daphne Fontana
6185	Guerrero Fauces de Madera
6188	Chamán Fauces de Madera
6189	Ursa Fauces de Madera
6190	Guerrero Látigo de Ira
6193	Vociferadora Látigo de Ira
6198	Perito elfo de sangre
6199	Reivindicador elfo de sangre
6200	Sátiro Legashi
6201	Pícaro Legashi
6202	Clamainferno Legashi
6221	Paria loco
6228	Embajador Hierro Negro
6229	Golpeamasa 9-60
6235	Electrocutor 6000
6238	Will el Grande
6244	Takar el Vidente
6252	Acólito Magaz
6254	Acólito Wytula
6266	Menara Nadiz
6268	Manáfago invocado
6272	Tabernera Janene
6287	Radnaal Tejecrín
6290	Yonn Corte Profundo
6291	Balthus Cazarrocas
6294	Krom Brazorrecio
6297	Kurdram Rocamartillo
6300	Elisa Mano de Acero
6301	Gorbold Mano de Acero
6306	Helene Desollapelambres
6375	Hipogrifo Tronatesta
6382	Jubahl Buscador de cadáveres
6389	Guardia de la Muerte Podrig
6390	Ulag el Cuchillero
6394	Ruga Tótem de Ira
6410	Orm Pezuña Pétrea
6411	Velora Noctis
6487	Arcanista Doan
6488	Campeón caído
6489	Dorsacerado
6490	Azshir el Insomne
6498	Demosaurio
6506	Corredor Ravasaurio
6507	Cazador ravasaurio
6508	Ravasaurio Pellejo Venenoso
6509	Azotador Sangrepétalo
6510	Despellejador Sangrepétalo
6511	Trillador Sangrepétalo
6512	Trampero Sangrepétalo
6513	Vapuleador de Un'Goro
6514	Gorila de Un'Goro
6516	Tronador de Un'Goro
6518	Rondador de alquitrán
6521	Llamarada viviente
6549	Demonio del orbe
6550	Oleada de maná
6553	Atracador Gorishi
6555	Tunelador Gorishi
6577	Bingles Pimpampum
6579	Shoni la Shilenshiosha
6626	"Desplumado" Johnson
6669	El Trillomajareitor 4100
6670	Ebanista de los Páramos de Poniente
6727	Tabernero Brianna
6734	Tabernero Hogartufa
6735	Tabernero Saelienne
6736	Tabernero Keldamyr
6737	Tabernera Shaussiy
6738	Tabernera Kimlya
6739	Tabernero Bates
6740	Tabernera Allison
6741	Tabernero Norman
6746	Tabernera Pala
6747	Tabernero Kauth
6774	Falkhaan Isenzancas
6775	Antur Barbecho
6777	Zan Sivadento
6782	Manit Piñomuelle
6784	Calvin Montesco
6788	Madre del cubil
6790	Tabernera Trelayne
6791	Tabernero Wiley
6806	Tannok Martilloescarcha
6807	Tabernero Skindle
6868	Jarkal Musgofusión
6928	Tabernero Grosk
6929	Tabernera Gryshka
6930	Tabernero Karkul
6946	Renzik "Chafarote"
7010	Zilzibin Tambor Sabio
7023	Centinela Obsidiano
7024	Agente Kearnen
7027	Destripador Roca Negra
7028	Brujo Roca Negra
7029	Maestro de batalla Roca Negra
7033	Ogro Pirontraña
7034	Ogro mago Pirontraña
7035	Tosco Pirontraña
7039	Atracador de guerra
7040	Dragauro negro
7041	Verminte negro
7044	Draco negro
7047	Estirpe negra
7079	Radiactivo viscoso
7086	Moco maldito
7092	Moco corrupto
7093	Moco malvado
7100	Arrancamusgo Alabeo
7105	Sátiro Fuego de Jade
7106	Pícaro Fuego de Jade
7107	Timador Fuego de Jade
7108	Traidor Fuego de Jade
7109	Jurapenas Fuego de Jade
7110	Acechasombras Fuego de Jade
7111	Clamainferno Fuego de Jade
7112	Cultor Jaedenar
7113	Guardián Jaedenar
7115	Adepto Jaedenar
7118	Tejeoscuro Jaedenar
7125	Can Jaedenar
7132	Horror tóxico
7139	Vapuleador Troncoferro
7153	Guerrero Muertobosque
7154	Jardinero Muertobosque
7155	Abrecaminos Muertobosque
7156	Vigía del cubil Muertobosque
7157	Vengador Muertobosque
7158	Chamán Muertobosque
7161	Desdio el Desdichado
7206	Vigilante pétreo anciano
7232	Borgus Mano de Acero
7233	Capataz Burbujita
7235	Místico Tuercepinos
7267	Jefe Ukorz Cabellarena
7271	Médico brujo Zum'rah
7272	Theka el Mártir
7291	Galgann Flamartillo
7292	Dinita Mantopétreo
7307	Vigía de Ventura y Cía.
7308	Patrulla de Ventura y Cía.
7310	Zángano mutado de Ventura y Cía.
7313	Sacerdotisa A'moora
7315	Darnath Rugefilo
7316	Hermana Aquinne
7317	Oben Garrafuria
7318	Garrafuria
7354	Morrandrajos
7357	Mordresh Ojo de Fuego
7358	Amnennar el Gélido
7363	Kum'isha el Coleccionista
7370	Sombra inquieta
7371	Destructor Vientomuerto
7407	Ingeniero jefe Pasaquillas
7408	Grifoperador Llantalunket
7431	Sable de Hielo
7433	Cazadora Sable de Hielo
7438	Ursa Nevada
7439	Chamán Nevada
7440	Vigía del cubil Nevada
7441	Totémico Nevada
7442	Abrecaminos Nevada
7445	Dentoesquirla anciano
7446	Dentoesquirla rabioso
7449	Devastador Viento Gélido
7450	Lechubestia pulgosa
7451	Lechubestia enfurecida
7453	Lechubestia lunadón
7454	Lechubestia rabiosa
7460	Patriarca Cardo Nevado
7505	Mago sangriento Drazial
7506	Maga sangrienta Lynnore
7523	Altonato sufrido
7524	Altonato angustiada
7564	Marin Tragonublo
7572	Héroe caído de la Horda
7583	Roxio
7623	Comandante de envíos Ruag
7668	Sirviente de Razelikh
7669	Sirviente de Grol
7670	Sirviente de Allistarj
7671	Sirviente de Sevine
7714	Tabernero Byula
7724	Perito jefe Picoflojo
7725	Asaltante Tótem Siniestro
7726	Naturalista Tótem Siniestro
7727	Chamán Tótem Siniestro
7729	Espíritu de Kirith
7730	Bruto Espolón
7731	Tabernera Jayka
7733	Tabernero Fizzgrimble
7736	Tabernero Shyria
7737	Tabernera Greul
7740	Gracina Poderespíritu
7744	Tabernero Thulfram
7750	Cabo Thund Pezuña Quebrada
7763	Curgle Saltamanivela
7764	Troyas Brisaluna
7765	Muerdepiedras
7771	Marvon Buscarroblones
7774	Shay Correhoja
7775	Gregan Tirabirras
7776	Talo Pezuñahendida
7783	Loramus Thalimedes
7784	Robot mensajero OOX-17/TN
7795	Hidromántica Velratha
7800	Mekigeniero Termochufe
7801	Gilveradin Cazasol
7802	Galvan el Antiguo
7806	Robot mensajero OOX-09/TI
7807	Robot mensajero OOX-22/FE
7826	Embajador Ardalan
7854	Jangdor Zanco Veloz
7855	Pirata de los Mares del Sur
7856	Filibustero de los Mares del Sur
7857	Portuario de los Mares del Sur
7858	Espadachín de los Mares del Sur
7865	Avizor Martillo Salvaje
7875	Hadoken Zanco Veloz
7877	Latronicus Lanzaluna
7878	Vestia Lanzaluna
7879	Quintis Jonguja
7880	Ginro Mechogar
7882	Jefe de seguridad Pasaquillas
7884	Fraggar Mantrueno
7885	Maestra de batalla Látigo de Ira
7886	Encantadora Látigo de Ira
7900	Angelas Brisaluna
7907	Daryn Brisela
7916	Erelas Cieloámbar
7918	Vigía de piedra de Norgannon
7937	Manitas Mayor Mekkatorque
7939	Centinela Plumaluna
7941	Mardrack Fonverde
7954	Binjy Plumasilba
7955	Milli Plumasilba
7956	Kindal Tejeluna
7957	Jer'kai Tejeluna
7975	Protector de Mulgore
7995	Sacerdotisa vil Hexx
7999	Tyrande Susurravientos
8016	Guarda de los Baldíos
8021	Orwin Cacharrejos
8022	Thadius Sombramacabra
8026	Thyn'tel Tejespada
8115	Médico brujo Uzer'i
8147	Valiente de Campamento Mojache
8151	Guardia de Punta de Nijel
8155	Bruto Kargath
8256	Comisario Torio
8284	Dorius Tienrroca
8379	Archimago Xylem
8385	Mura Tótem de Runa
8390	Químico Cuely
8392	Piloto Xiggs Luzfusil
8393	Thersa Son del Viento
8396	Centinela Dalia Filosol
8416	Félix Rayaullido
8417	Arqueólogo moribundo
8418	Fala Viento Sabio
8436	Zamael Cardolún
8479	Kalaran Espada del Viento
8509	Escudero Maltrake
8517	Xiggs Luzfusil
8518	Rynthariel la Maestra de llaves
8520	Devastador de peste
8526	Taumaturgo oscuro
8527	Guardia de la Plaga
8541	Chillona de odio
8542	Trovamuerte
8546	Adepto oscuro
8548	Tutor vil
8550	Mago oscuro
8555	Mefisto de la cripta
8557	Horror de la cripta
8558	Destripador de la cripta
8560	Explorador Fustamusgo
8561	Cazasombras Fustamusgo
8563	Trabajador forestal
8564	Forestal
8565	Zancamino
8567	Glotón
8576	Ag'tor Puñosangre
8583	Dirania Brillargente
8588	Umbranse el Hablaalmas
8596	Cachorro de can de peste
8597	Can de peste
8598	Can de peste demenciado
8600	Murcipeste
8601	Murcipeste nocivo
8602	Murcipeste monstruoso
8606	Pútrido viviente
8612	Espíritu estridador
8679	Knaz Flamerrada
8837	Salpicadura de mugre
8879	Historiadora Real Archesonus
8923	Panzor el Invencible
8929	Princesa Moira Barbabronce
8931	Tabernera Heather
8957	Pardo Zarpira
8961	Devastador Zarpayel
8983	Señor Gólem Argelmach
8997	Gershala Susurro Nocturno
9018	Alto Interrogador Gerstahn
9019	Emperador Dagran Thaurissan
9024	Piromántico Fruto del Saber
9033	General Forjainquina
9041	Guarda Stilgiss
9056	Finoso Virunegro
9077	Señor de la guerra Dientegore
9079	Hierofante Theodora Mulvadania
9082	Thal'trak Colmillo Orgulloso
9087	Bashana Tótem de Runa
9116	Eridan Vientoazul
9136	Sha'ni Colmillo Orgulloso
9156	Embajador Latifuego
9165	Pterrordáctilo volantón
9166	Pterrordáctilo
9167	Pterrordáctilo demenciado
9196	Alto señor Omokk
9217	Señor Magus Cumbrerroca
9218	Señor de batalla Cumbrerroca
9219	Carnicero Cumbrerroca
9236	Cazador de las Sombras Vosh'gajin
9237	Maestro de guerra Voone
9272	Chispik Minamal
9298	Donova Cubilnevado
9316	Wenikee Tuercasmil
9317	Rilli Gapegajoso
9318	Incendosaurio
9319	Maestro de canes Grebmar
9356	Tabernero Shul'kar
9376	Correfuego
9459	Cyrus Therepentio
9465	Golhine el Encapuchado
9499	Plugger Aropatoso
9501	Tabernero Adegwa
9502	Falange
9516	Lord Pesadilla
9525	Valiente Librevento
9528	Arathandris Cielargento
9529	Maybess Brisa de Río
9536	Maxwort Suprandor
9543	Ribbly Llavenrosca
9560	Mariscal Maxwell
9562	Helendis Rivacuerno
9563	John Andrajoso
9565	Mayara Alasol
9568	Señor supremo Vermiothalak
9596	Bannok Hacha Macabra
9616	Laris Cadenartida
9618	Karna Tripirrem
9619	Torwa Abrecaminos
9623	Memo 01
9660	Agnar Domabestias
9736	Intendente Zigris
9778	Incendiario flamante
9779	Furibundo flamante
9816	Piroguardia Brasadivino
9878	Bestia entrópica
9879	Horror entrópico
9996	Winna Riessgo
10036	Déspota Murohelecho
10079	Valiente Cuerno de Luna
10080	Sandarr Asaltadunas
10081	Ánima de polvo
10090	Belia Tronagranito
10118	Nessa Cantosombrío
10136	Químico Fuely
10158	Lechúcico lunar
10160	Lechúcico lunar enfurecido
10181	Lady Sylvanas Brisaveloz
10267	Tinkee Vaporio
10278	Thrag Pezuña Pétrea
10301	Jaron Tallapiedras
10303	Ventisca Pezuña Umbría
10304	Aurora Llamacielo
10305	Umi Risitas
10306	Trull Fallarruina
10307	Médica bruja Mau'ari
10321	Brasaliza
10323	Viscoso
10376	Colmillo de cristal
10427	Pao'ka Monte Presto
10428	Motega Pirocabello
10430	La Bestia
10431	Gregor Pedragris
10433	Marduz Pozonegro
10435	Magistrado Barthilas
10436	Baronesa Anastari
10438	Maleki el Pálido
10440	Barón Osahendido
10460	Prospector Ferrobota
10468	Felnok Acerovera
10505	Instructora Malicia
10507	El Devorador
10508	Ras Murmuhielo
10509	Jed Vigía de las Runas
10516	El Imperdonable
10537	Vigiarrisco Cuerno Largo
10539	Hagar Pezuña del Rayo
10556	Peón vago
10558	Cantachimeneas Forresten
10596	Madre Telabrasada
10605	Médico Escarlata
10616	Supervisora Raelen
10638	Kanati Nube Gris
10645	Thalia Ocultaámbar
10646	Lakota Son del Viento
10665	Boticario auxiliar Holland
10667	Cromi
10668	Cadáver apaleado
10696	Defensor de Refugio de la Zaga
10717	Parásito temporal
10720	Asesino Galak
10737	Shi-Rotam
10738	Gran Jefe Nevada
10739	Mulgris Río Hondo
10757	Elemental de ebullición
10759	Vapuleador Tótem Siniestro
10760	Geomántico Tótem Siniestro
10761	Atracador Tótem Siniestro
10778	Janice Piedra Mácula
10781	Sobrestante real Bauhaus
10782	Agente Real Bathrilor
10801	Necrófago farfullante
10807	Brumerán
10809	Pidrespina
10811	Archivista Galford
10837	Sumo ejecutor Derrington
10838	Comandante Ashlam Puñovalor
10839	Oficial Argenta Garush
10840	Oficial Argenta Purocorazón
10877	Mensajero Sentencia
10878	Heraldo Acechalunas
10879	Presagista Balthazad
10880	Clamaguerras Gorlach
10881	Asaltaviento Correbrisa
10901	Tradicionalista Polkelt
10902	Torre uno de Andorhal
10903	Torre dos de Andorhal
10904	Torre tres de Andorhal
10905	Torre cuatro de Andorhal
10920	Kelek Guardacielo
10921	Taronn Plumarroja
10922	Greta Pezuñamusgo
10924	Ivy Correhoja
10926	Pamela Rutagrana
10927	Marlene Rutagrana
10941	Wizlo Rodabrillante
10997	Maestro cañonero Willey
11016	Arko'narin capturada
11019	Jessir Arcolunar
11020	Restos de Trey Forjaluz
11026	Duendy Ruedadentada
11028	Jemma Clicveloz
11032	Malor el Fanático
11034	Lord Maxwell Neófitus
11036	Leonid Barthalomew el Venerado
11038	Custodio Alen
11039	Duque Nicholas Zverenhoff
11048	Víctor Tutor
11053	Suma sacerdotisa MacDonnell
11055	Sacerdotisa de las Sombras Vandis
11056	Alquimista Arbington
11057	Boticario Dithers
11063	Carlin Rutagrana
11064	Espíritu de Villa Darrow
11065	Thonys Piedrapilar
11071	Mot Caminalba
11072	Kitta Vientofuego
11079	Wynd Cazanoche
11103	Tabernero Lyshaerya
11106	Tabernera Sikewa
11116	Tabernero Abeqwa
11118	Tabernera Vizzie
11180	Valiente de Puesto del Veneno
11188	Evie Brebegira
11218	Kerlonian Semprumbrío
11219	Liladris Rioluna
11259	Nataka Cuerno Largo
11286	Magistrado Marduke
11290	Zombi Fustamusgo
11291	Arrancamusgo sin vida
11378	Supervisor Thazz'ril
11401	Sacerdotisa Alathea
11406	Sumo sacerdote Rohan
11438	Bibbly F'utzhebilla
11486	Príncipe Tortheldrin
11488	Illyanna Roblecuervo
11489	Tendris Alabeo
11490	Zevrim Pezuñahendida
11492	Alzzin el Formaferal
11501	Rey Gordok
11516	Depositario Fauces de Madera
11517	Ogglesílex
11518	Jergosh el Convocador
11520	Taragaman el Hambriento
11555	Monóculo de Gorn
11559	Necromántico paria
11561	Devastador no-muerto
11562	Reptador Golpeseco
11596	Smeed Mezclatornillos
11610	Kirsta Sombraprofunda
11611	Hidalgo Durgen
11613	Montero Radley
11622	Traquesangre
11624	Taiga Crin Sabia
11629	Jessica Rutagrana
11681	Deforestador de la Horda
11682	Bruto de la Horda
11683	Chamán de la Horda
11697	Mannoroc Latiguez
11711	Centinela Aynasha
11718	Sar Ojomarrón
11740	Asediador deslizante
11741	Triturador deslizante
11744	Agitador sirocoso
11746	Estruendor del desierto
11754	Meggi Rocaliz
11755	Harlo Contorecio
11802	Dendrita Rafagaestelar
11806	Centinela Onaeya
11807	Tristane Pietrasombra
11821	Darn Ganchagarra
11856	Kaya Pezuña Plana
11857	Makaba Pezuña Plana
11858	Grundig Nube Negra
11860	Maggran Vinculador Terrestre
11864	Tammra Campo de Viento
11872	Myranda la Fada
11877	Roon Ferocrín
11878	Nathanos Clamañublo
11881	Geoseñor Crepuscular
11882	Clamapiedras Crepuscular
11898	Señor Cruzado Valdemar
11910	Rufián Tótem Siniestro
11911	Mercenario Tótem Siniestro
11912	Tosco Tótem Siniestro
11913	Hechicero Tótem Siniestro
11915	Vigilapedras Gogger
11917	Geomántico Gogger
11918	Machacapedras Gogger
11936	Artista Renfray
11937	Guardián del portal de demonios
11957	Gran espíritu felino
12046	Gor'marok el Devastador
12126	Lord Tirion Vadín
12144	Espíritu de Garraluna
12160	Centinela de Cañada Umbría
12178	Druida torturado
12179	Centinela torturada
12196	Tabernera Kaylisk
12201	Princesa Theradras
12203	Derrumblo
12225	Celebras el Maldito
12236	Lord Lenguavil
12237	Meshlok el Cosechador
12247	Estructura de la Plaga
12258	Latisable
12277	Melizza Zumbala
12296	Gacela enferma
12298	Ciervo enfermo
12336	Hermano Cuerviz
12338	Guardián Cazasombras
12340	Druzlzegar Garfarrapo
12352	Tropista Escarlata
12377	Espectro de los Lamentos
12378	Alma maldita
12380	Residente sin vida
12384	Augustus el Agraciado
12423	Guardia Roberts
12425	Flint Sombramás
12427	Montaraz Dolf
12428	Guardia de la Muerte Kel
12429	Centinela Shaya
12430	Bruto Kor'ja
12576	Grish Largo Camino
12696	Senani Corazón Atronador
12724	Pixie
12737	Mastok Bufido
12738	Nori Rumborgullo
12818	Ruul Pezuña Nevada
12837	Yama Pezuña Nevada
12856	Avanzada de Vallefresno
12863	Corredor Grito de Guerra
12877	Ertog Colmillorrabioso
12896	Centinela Ala de Plata
12897	Guerrero Ala de Plata
12903	Guardia del Hachazo
12940	Vorsha la Azotadora
13076	Montaraz de Dun Morogh
13085	Myrokos Silenforma
13155	Agente Mortacechador
13220	Layo Golpe Estelar
13280	Hidromilecio
13417	Sagorne Zanca Cresta
13596	Escamapodrida
13601	Manitas Gizlock
14304	Élite Kor'kron
14321	Guardia Fengus
14322	Vapuleador Kreeg
14323	Guardia Slip'kik
14324	Cho'Rush el Observador
14325	Capitán Kromcrush
14326	Guardia Mol'dar
14354	Pusillín
14394	Mayor Mattingly
14436	Mor'zul Sangredoble
14437	Gorzeeki Ojosalvajes
14450	Supervisora de huérfanos Ruiseñor
14463	Daio el Decrépito
14469	Niby el Todopoderoso
14470	Diblis
14564	Espíritu del Valle del Terror
14624	Herrero maestro Burninate
14626	Capataz Scrange
14627	Hansel Manospesadas
14634	Capitán de vigía Lolo Zancalarga
14637	Zorbin Hipnoviento
14640	Gigante del Acantilado machacado
14723	Mistina Escudacero
14725	Raedon Levantapolvo
14728	Rumstag Zangenio
14730	Vigilante Sañadiente
14736	Primigenia Colmillopartido
14737	Herrero Arbolescoria
14739	Mística Yayo'jin
14740	Katoom el Pescador
14741	Montero Markhor
14757	Anciano Colmillopartido
14828	Gelvas Roñoso
14842	Melnan Rocanegra
14843	Kruban Filoscuro
14990	Emisaria de los Rapiñadores
15105	Emisario Grito de Guerra
15106	Emisaria Lobo Gélido
15165	Modista Jactancia
15170	Rutgar Glifoforma
15171	Frankal Petraponte
15181	Comandante Mar'alith
15183	Geóloga Trotuina
15187	Emisaria Cenarion Lunajade
15188	Emisario Cenarion Pezuñanegra
15189	Beetix Castañeta
15190	Noggle Castañeta
15191	Clamavientos Cuerno Digno
15194	Ermitaño Ortell
15201	Flamatracador Crepuscular
15215	Maestra Natalia Mar'alith
15270	Huum Ferocrín
15306	Bor Ferocrín
15350	Belisario de la Horda
15351	General de brigada de la Alianza
15466	Esbirro de Augurio
15692	Secuestrador Hierro Negro
16014	Mux Cazamaná
16256	Jessica Cuevas
16422	Soldado esquelético
16423	Aparecido espectral
16437	Espíritu espectral
16438	Recluta esquelético
16458	Tabernero Faralia
16479	Clon polimórfico
17804	Escudero Rowe
20735	Archimago Lan'dalock
29049	Arille Mirada Azur
31439	Archimago Tiemporeja
34365	Supervisora de huérfanos Aria
40833	Tiala Melenablanca
49808	Grenhild Garfaoscura
185335	Íncubo invocado
185336	Íncubo de Jezelle
205729	Boarton Totemsombrío
212753	Alma torturada
214529	Valiente Petroantorcha
215655	Illari Plumaumbría
217957	Cruzado Escarlata asesinado
218160	Aeonas, el Vindicado
218229	Capitana Aransas
218236	Bolsa roja
221269	Maseara Lunaotoño
221587	Aeonas, el Vindicado
222478	Centinela Keldara Filosol
222856	Tótem raro
222857	Tótem raro
228216	Numi
228619	Lorthas
229018	Cadáver de enano en descomposición
235906	Ancestra Muerdezarzas
235909	Aulaga
236573	Guardián Gruñefuria
236867	Robaalmas Legashi
236874	Desatainferno Legashi
236876	Guardanegro Legashi
239822	Comandante Canto Veraz
239831	Saria Lunaclara
240482	Berdun Beberriscos
243855	Toron Pezuña Rocosa
244425	Matriarca Piel de Corteza
244517	Sefira Brillo Eterno
244808	Aramis Manomartillo
246016	Enigma arcano
246143	Paladín aterrorizada
246152	Shari Fontana
246344	Alodan, el Optimista
246389	Hilda, la Ultrajadora
246600	Eco de maná
247001	Remanente saturado
247003	Remanente de búsqueda
247126	Atrexis, el Caballero de la tumba
247226	Kelsey Abisma
247264	Emisario Jacques
247449	Escrito sobre invocación sin'dorei
247473	Izvi Burbuoro
248367	Jacinto
248395	Mata corrupta
248415	Tordrin Filosevero
248709	Rajacorteza
248755	Lumina Vientocantor
249052	Barbamarchita
249228	Cuervero desgarracarne
249229	Centinela guardia vil
249234	Johun "Peleón" Dillis
249235	Kayleena Encantaflores
249237	Centinela eterno
249247	Soldado olvidado
249363	Yala Vigía del Viento
249549	Fenwick Saltamuelle
249551	Cultor puanegra
249713	Niña extraña
249853	Tradicionalista Nok
249968	Hnaz Flamerrada
250282	Vidente Anca Vil
250283	Atacante Anca Vil
250539	Aprendiz paladín
250541	Aprendiz paladín
250873	Vuldren joven
250874	Vuldren alfa
250926	Ursera escuálida
250927	Ursera Ventarrosombra
250929	Ensamblaje de ciclones descompuesto
250937	Carroñero ursera
251096	Espíritu resentido
251143	Vientos turbios
251145	Bruto Al'Aketh
251160	Converso Al'Aketh
251166	Manifestación de tierra menor
251169	Cirrovuelo molesto
251261	Matriarca hipogrifo
251284	Protector hipogrifo
251291	Hipogrifo joven
251320	Campesino
251361	Rorian, el Buscadías
251362	Ailee Corazón Lejano
251363	Dalia, la Coleccionista
251366	Aetheen de los Vendavales
251368	Elatrell Plumaligera
251371	Falorne Ventocaída
251373	Xyton Ventargento
251374	Formavientos Boro
251376	Tai'ree Vistadista
251379	Dorii Susurro Alegre
251389	Akeri Hoja Umbría
251402	Soldado cirrovuelo
251404	Reina cirrovuelo
251448	Neófito Al'Aketh
251451	Emboscadora Al'Aketh
251487	Ventaari Deseoalegre
251493	Capitán McManus
251523	Agente Aonda
251662	Relámpago viviente
251676	Hoya del viento
251684	Ermitaño extraño
251707	Zancavientos enfurruñado
251727	Saltanubes
251902	Illaya Ventámbar
251903	Rathiril Lanzasol
251904	Sania Rioplata
251905	Zerril Brisaleve
251906	Teeri Bonovento
251913	Aedi Tripleforja
251918	Bandido de las Tierras Altas
251964	Maestra del acero Ren
251968	Ayessa Cantoalba
251991	Taleen Paño Brillante
251992	Fenn Buentiempo
251993	Indari Cosesoles
252063	Guardián del cubil Muertobosque
252068	Clamatormentas Al'Aketh
252085	Archimaga Celindra
252095	Hanaa Brisa Nocturna
252096	Cuidavil Muertobosque
252116	Totémico Muertobosque
252155	Pacificador Vaaniel
252172	Danarii Velobramido
252359	Lotheluum Brisa Estelar
252373	Anathamaas Vientoéter
252377	Seena Rompecielos
252378	Yorana Junco Alabeado
252382	Sessaria Zancacielo
252383	Valennia Puñotormenta
252389	Quel'ana Ventarrápido
252448	Alvarion Campo de Viento
252475	Elaadrin Ventopar
252476	Talaanis Cantosombrío
252664	Trotatormentas Al'Aketh
252665	Soldado de a pie Al'Aketh
252666	Comandante Belguilos
252762	Guardián Al'Aketh
252763	Clamaespíritus Al'Aketh
252764	Sacerdocielo Al'Aketh
252765	Maestro del acero Al'Aketh
252767	Guardia de honor Al'Aketh
252800	Aamelia Campo de Viento
252802	Bandido hambriento
252863	Ferauu, el Cachiporrazo
252875	Secuaz bandido
253002	Fillion Brisallama
253004	Iaadaria Vientoglacial
253092	Alba Lunaclara
253204	Dondallion Susurravientos
253215	Matriarca ravasaurio
253279	Alba Lunaclara
253282	Volantón chillín
253283	Matriarca chillín
253284	Fillion Brisallama
253285	Fillion Brisallama
253372	Cultor de la muerte
253395	Ozwin Piñón de Hierro
253431	Gelkis cautivo
253446	Huesos demacrados
253471	Mordent Sombrapar
253511	Saqueador Al'Aketh
253524	Nómada Erizapúas
253525	Tejespina Erizapúas
253526	Trituracráneos Erizapúas
253527	Kog'thug, el Valiente
253576	Hyusaa Ventirraudo
253590	Valennia Puñotormenta
253782	Atacante Al'Aketh
253844	Valennia Puñotormenta
254078	Tom "Mediopez" Wilson
254082	Aarnor Ventinazo
254084	Elayaa Ventocalma
254089	Coriella Brisacalma
254131	Señor del Cielo Omnuron
254151	Vayn Ojolunar
254283	Explorador marginado
254284	Merodeador marginado
254294	Mago de la Suma Orden
254296	Chamán Formavientos
254344	Endaria Miraniebla
254345	Syriel Noctiluvio
254411	Quel'dora Ventarrápido
254501	Rama de árbol
254588	Reptador de Son del Viento
254596	Sanador Al'Aketh
254626	Asesino Al'Aketh
254644	Paquete de supervivencia personal
254656	Magíster Kirandis
254674	Sinosauco
254915	Thisalee Cuervo
255009	Veterano de la Tercera Guerra
255038	Veterano de la Tercera Guerra
255151	Rhylin Petraspina
255191	Veterano de la Tercera Guerra
255305	Veterano de la Tercera Guerra
255373	Encantadora Strashaz
255486	Biraxas, el Historiador
255534	Bennic "Malvento"
255597	Padre Tuttle
255678	Quolga, la Sabia
255685	Solsticio
255771	Pelusurro
255829	Puñoklug
255830	Tormenta malévola
255894	Tabernera Zizplink
255897	Friz Chisporreante
255898	Oráculo múrloc
255940	Donaal Infrabrisa
255995	Soldado Strashaz
256083	Riaani Nochebrisa
256108	Aullador Ventarrosombra
256247	Belathaan Deseoalegre
256250	Tormenta viviente
256359	Zahorí de Dalaran
256383	Mozo de labranza de Arroyo del Prado
256507	Belann Vientosauco
256618	Chamán formavientos
256619	Mago de la Suma Orden
256626	Fennar Melenamusgo
256627	Anciano Zarpabruma
256629	Dala Faucejusta
256646	Osi Pataniebla
256650	Anciano Orapinos
256657	Kreza Espinoscura
256660	Thobon Garrasavia
256675	Tabernera Toka
256801	Guerrero múrloc
256809	Venado de Hyjal depredador
256831	Aprendiza Claire
256935	Malduko Rompenubes
256966	Sacerdocielo Aanders
256996	Guerrero Al'Aketh
257006	Nyalah Lumifuego
257018	Naleeia Sanandrajo
257019	Nyassa Racharrauda
257020	Nasalanna Vientocantor
257021	Halassa Brisecho
257022	Messana Crestavento
257024	Mendalass Sanandrajo
257065	Misionero Jasaan
257446	Teo Mazatormenta
257521	Aprendiz de la Suma Orden
257532	Vidente novato formavientos
257551	Valreaa Vallevento
257554	Halaan Ojo de Halcón
257591	Ashe Salámbar
257595	Maestro de barracones Harlan
257597	Bruegs Sangrellamas
257648	Tanis Alisero
257655	Guardia de la Muerte Billmuth
257663	Guardia de la Muerte Falgan
257753	Cuerva curiosa
257808	Braldir Mantogrís
257861	Almirante Lamora
257901	Bucanero de los Mares del Este
257910	Mosquetero de los Mares del Este
257915	Asaltante de los Mares del Este
257916	Bombardero de los Mares del Este
257926	Explorador de Farholde
257944	Elegael Zarzaspina
258023	Sargento Riftan
258031	Neza Sanguinapia
258043	Norric Lagolord
258098	Eldrun Rompetormentas
258113	Ingrid Montocre
258130	Jorel Vientocantor
258134	Naaleos Frondarrullo
258573	Oráculo Aletalodo
258574	Guerrero Aletalodo
258697	Granjero Elbrim
258785	Suma sacerdotisa Mims
259012	Ealaane Caminanimbos
259023	Veyric Horcatrueno
259046	Crocolisco de agua dulce
259058	Chamán formavientos
259060	Mago de la Suma Orden
259084	Denaaris Tempestrella
259118	Muln Furiatierra
259119	Alana Caminatormentas
259158	Pelusa
259190	Ephram Bárbaro
259254	Caballo perdido
259352	Vigía Cornelius
259377	Guardia de la muerte herido
259433	Zelote mancillado
259434	Esclavo mancillado
259611	Guardia de la muerte Baldren
259620	Lumina Vientocantor
259875	Cabecilla Bramafauces
259897	Viejo Ojofuego
259961	Maestro de muelles Zumbidoz
259962	Fimbo Grasapuños
260042	Capitán Alzapavor
260070	Bertrand Frente Férrea
260080	Ember Filosusurro
260101	Aprendiz paladín
260231	Argo Salsilba
260353	Forense salvidente
260383	Sargento Ulka
260390	Capitán Doblón
260405	Maestro de muelles Silvapor
260422	Acólito cinéreo
260428	Merodeador vallesombra
260430	Místico vallesombra
260431	Merodeador vallesombra
260432	Místico vallesombra
260440	Brashann Umbroscuro
260540	Jasper Engranatón
260661	Suma Melenamusgo
260825	Phoebe Plumalta
261367	Terry Tragolargo
261529	Sable de hielo de montar rayado
261578	Sable de la noche de montar rayado
261579	Sable de hielo de montar moteado
261711	Tosco potenciado
261786	Ravasaurio pielférrea
261813	Cimaveneno
262006	Círculo ritual Crepuscular
262031	Hermana Rowland
262037	Murciumbrío posado
262169	Ritualista Crepuscular
262560	Hana Pezuña Ligera
263089	Tessa Deslumbralba
263113	Myriaal Brotaniebla
263120	Gray Deslumbralba
263394	Bethra'zel, el Frágil
263406	Elaena Susurrolunar
263445	Mayena Buscatierra
263613	Hermano Lowley
263615	Krek, el Nocivo
263664	Raan Bravovento
263757	Vilpirotazo
264072	Yorn Tótem Siniestro
264078	Sutara Acechallanos
264079	Prole del Alto Penumbroso
264082	Madre de linaje Valraxx
264083	Soldado del Alto Penumbroso
264287	Cuidador de zancavientos
264306	Babosa de ceniza vil despertada
264508	Mensajera puanegra
264570	Adepto puanegra
264795	Marn Corneu
264936	Videnterra Farsen
265375	Veterano de la Tercera Guerra
265472	Sable del alba de montar rayado
265675	Mago de la Suma Orden
265756	Genn Buentiempo
265810	Kuga Cascosalvaje
265811	Lyreena Hoja Umbría
265813	Eric Martillo Radiante
265862	Enho Cascorruina
265866	Trigg Manoyerro
266508	Sargento Danneth
266524	Teniente Connar
266593	Sargento Danneth
266802	Tark Gorax
266849	Rondador sombrarrisco
266850	Trepador sombrarrisco
267006	Neófito oscuro
267008	Leonid Barthalomew el Venerado
267109	Galvinquam Señorhoja
267182	Ve'han Garfamanos
267214	Va'xug Piel de Fuego
267216	Kodo de montar blanco
267226	Kodo de montar gris
267227	Kodo de montar marrón
267291	Raptor de montar esmeralda
267297	Raptor turquesa de montar
267298	Raptor violeta de montar
267299	Lobo de montar marrón
267300	Lobo de montar temible
267301	Lobo de montar gris
267302	Lobo de montar negro
267304	Zancavientos empíreo
267305	Zancavientos tormentoso
267306	Zancavientos umbrío
267354	Caballo esquelético negro
267357	Caballo esquelético rojo
267358	Caballo esquelético azul
267364	Caballo esquelético marrón
267439	Guardia apocalíptico Xarkul
267473	Carnero marrón
267474	Carnero blanco
267475	Carnero gris
267525	Wizzik Polvóxido
267674	Caballo marrón
267677	Yegua zaina
267683	Mecazancudo rojo
267684	Mecazancudo verde
267687	Mecazancudo azul
267688	Mecazancudo sin pintar
268168	Lisbael Plumalta
268313	Semental negro
268314	Caballo marrón
268316	Yegua zaina
268423	Zalfan Umbraluna
268425	Ranath Zancanoche
268511	Manifestación de dependiente Philmor
268557	Olana Pezuña Brillante
268592	Olariaan Fuegoveloz
268622	Soldado invasor
268623	Saqueador indignado
268679	Blandón de la llama eterna
268762	Blandón de ofrenda
268765	Tótem emanador de lava
268925	Mensajera elfa de la noche
268992	Zimmix Chisporroteo
269068	Eylah Cuernosol
269075	Merodeador leopardo de las nieves
269127	Imagen de la archimaga Modera
269153	Montaraz Ylva
269175	Hierba carnívora
269185	Partecabezas
269730	Destrero resucitado
270054	Tove Rocarroja
270112	Saera Zumbavuelo
270191	Cielonato caída
270201	Camorrista Al'Aketh
270263	Clarividente Maret Cuidafuegos
270438	Masoj Mortacechador
270459	Alfina Vistanoche
270637	Howin Plumamable
270667	Sacerdote de Farholde
270723	Drazzit Gotera
270727	Gizzix Gluglú
270844	Sylessa Susurro del Anochecer
271167	Guardia Jameson
271181	Ojo de Kilrogg
271346	Infiltrado Faucedraco
271348	Vinculador de almas Faucedraco
271351	Reivindicador Faucedraco
271373	Dragauro sometido
271481	Elemental de fuego cautivo
271546	Montaraz Gretchen
271613	Abominación incompleta
271961	Renegado enredado
271968	Aventurero renegado
272054	Avatar de Saeyleenan
272096	Tejemadera contaminada
272203	Perith Pezuña Tempestuosa
272633	Nuara Sismozuña
273017	Piedra de viento Fendaal
273127	Finaida Perforatierra
273967	Mensajero de la Suma Orden
274734	Yiyo Noctámbula
274834	Sempiterno
274844	Culli Ventovera
274845	Pallwick Osamento
274868	Gabbel Vendastilla
274873	Beliforja Vaelgrim
274912	Relreo Ascualumbra
274916	Guardia de la Muerte vigilante
274930	Lyvia Tormensón
275044	Depositario Faucedraco
275045	Saboteador Faucedraco
275103	Guardia de la Muerte veterano
275437	Déspota oscuro
275657	Heglan Sombramira
275683	Centinela Eralya Sombra de Hoja
275744	Centinela Lynessa Flor del Ocaso
275767	Herak el Saqueador
275789	Malah Ventolongo
275954	Bareth Piedra del Alba
276003	Elemental de hielo menor
276110	Caballero del luto
276170	Belanaa Velovento
276171	Oura Tejetempestades
276215	Agente del Kirin Tor
276401	Protector del pilar neonato
276415	Guardia Formavientos
276416	Elementalista Formavientos
276730	Sable de la tempestad presto
276731	Sable de la niebla presto
276732	Sable de hielo presto
276737	Carnero gris presto
276779	Carnero marrón presto
276783	Carnero blanco presto
276805	Lobo grisáceo presto
276832	Lobo gris presto
276833	Lobo marrón presto
276876	Gran kodo marrón
276877	Gran kodo gris
276879	Gran kodo blanco
277154	Kyle el Demenciado
277182	Ahab Pezuña de Trigo
277723	Jaekal Tirovento
278116	Adem Espirasón
]]
ns.NAMES.o_loc = [[
31	Estatua de león antigua
33	Cofre cerrado
34	Vieja jarra
35	Baúl del Capitán
36	Barrica rota
47	Se busca: Teniente Fangore
55	Un cadáver medio comido
56	Cadáver de Rolf
59	Montón de tierra
60	Se busca: Gath'Ilzogg
61	Una tumba erosionada
68	Cartel de Se busca
76	Un tarro vacío
256	¡Se busca!
257	Barrica sospechosa
259	Barrica semienterrada
261	Cajón dañado
269	Barrica de Cerveza del Trueno custodiado
270	Barrica de Cerveza del Trueno sin vigilar
287	Documentos del corredor Herod
288	Caja fuerte del corredor Herod
711	¡Se busca!
1561	Cajón sellado
1585	Carga explosiva
1593	Barco cargado de cadáveres
1599	Tumba poco profunda
1609	Catapulta Faucedraco
1627	Cajón de Dalaran
1721	Cadena con bola de preso
1722	Cadena con bola de preso
1728	Alfombra polvorienta
1738	Documentos de la Hermandad
1739	Documentos de la Hermandad
1740	Documentos de la Hermandad
1761	Proclamación de Trabalomas
1763	SE BUSCA
1767	Tumba de Helcular
1768	Llama de Azel
1769	Llama de Veraz
1770	Llama de Uzel
2008	¡Peligro!
2059	Un cadáver de enano
2076	Caldera en ebullición
2083	Correspondencia de los Velasangre
2553	Un viejo pergamino
2555	Pergamino mohoso
2556	El tesoro de Cortello
2652	Cadáver de Ebenezer Herrumbra
2688	Piedra angular
2701	Fragmentos iridiscentes
2702	Piedra de Vínculo Interior
2703	Tumba de Aterratrols
2704	Alijo de explosivos
2713	Tablón de Se busca
2734	Cofre con marcas de agua
2868	Mapa arrugado
2875	Esqueleto de enano maltrecho
2908	Cajón de suministros sellado
3189	Plan de ataque: Valle de los Retos
3190	Plan de ataque: Poblado Sen'jin
3192	Plan de ataque: Orgrimmar
3525	El Altar de Fuego
3643	Baúl antiguo
3644	Máquina voladora de Bael Modan
3737	Fisura burbujeante
3972	SE BUSCA
4072	Válvula de control principal
4141	Consola de control
6751	Planta con extraños frutos
6752	Planta con extrañas hojas
6906	Nido de raptor rojo
6907	Nido de raptor azul
6908	Nido de raptor amarillo
7923	Maceta de Denalan
10076	Cuenco de visión
12666	Libro del Crepúsculo
15885	Santuario de Remulos
16393	Llama antigua
17182	Caja mecánica 827
17183	Caja mecánica 411
17184	Caja mecánica 323
17185	Caja mecánica 525
17188	La instauración de Ameth'Aran
17189	La caída de Ameth'Aran
19024	Santuario Oculto
19027	Libro de Mel'Thandris
19030	Túmulo de barro
19594	Ventura y Cía. Copter Pad
19599	Tesoro de El Cubil del Espolón
19901	Círculo de Encarcelamiento
20352	Círculo de Encarcelamiento
20359	Huevo de Onyxia
20805	Planes sin vigilancia de Rizzle
20985	Porquería blanda
20992	Escudo negro
21015	Huellas de pezuñas
21016	Huellas de pezuñas
21042	Identificación de guardia de Theramore
24776	Lápida de Yuriv
32569	Caja fuerte de Galen
35251	Cofre de Karnitol
50961	Cofre de Malem
61934	Blandón de la Llama Latente
61935	Válvula reguladora
61936	Válvula de control de combustible
102986	Montón de Ju-Ju
112888	Estantería polvorienta
112948	Caja fuerte de El Intrépido cerrada
113791	Blandón de Siemprefuente
138492	Fragmentos de Myzrael
138498	Templo de la Fuente de la Luna
141980	Arcón espectral
142122	Cartel de Se busca
142127	Secreto de Rin'ji
142151	Barrica sellada
142179	Glorieta de Solarsal
142195	Mapa de batalla de los Zarpaleña
142343	Pedestal de Uldum
142702	Botella de veneno
142703	Botella de veneno
142704	Botella de veneno
142705	Botella de veneno
142958	Feralas: Una historia
144063	Monolito de Equinex
144066	Primera jaula Secacorteza
144067	Segunda jaula Secacorteza
144068	Tercera jaula Secacorteza
144070	Jaula de Picoafilado
144071	Registros de Vallealto
144072	Notas de Vallealto
144073	Informe de Vallealto
148498	Altar de Suntara
148503	Punto caliente de la Cresta del Penacho en Llamas
148504	Una lápida llamativa
149025	Blandón de avizor
149030	Blandón de avizor
149031	Blandón de avizor
149032	Blandón de avizor
149047	Antorcha de reprensión
149502	Tesoro oculto del Vuelo Negro
150075	Cartel de Se busca
151286	Escrito sobre invocación Kaldorei
153556	Reliquia Thaurissan
156561	Cartel de Se busca
160840	Montículo de tierra blanda
161504	Un paquetito
161505	Una balsa estropeada
164909	Restos de un bote de remos
164953	Mochilas de piel grandes
164954	Vaina de Zukk'ash
164955	Torre de cristal del Norte
164956	Torre de cristal del Oeste
164957	Torre de cristal del Este
173265	Letrina de madera
174682	Cuidado con los pterrordáctilos
175226	Criatura marina varada
175227	Criatura marina varada
175230	Criatura marina varada
175233	Criatura marina varada
175320	¡Se busca: Viscoso!
175524	Cristal rojo misterioso
175586	Carro de Jaron
175587	Cajón dañado
175704	Carta chamuscada
175894	Paquete de Janice
175944	Fuego sagrado de vida
176091	Caldera de Muertobosque
176115	Cartel de Se busca: Arnak Tótem Siniestro
176158	Blandón del Dolor
176159	Blandón de la Maldad
176160	Blandón del Sufrimiento
176161	Blandón del Odio
176190	Tortuga marina varada
176191	Tortuga marina varada
176192	Catálogo del Díscolo
176196	Tortuga marina varada
176197	Tortuga marina varada
176198	Tortuga marina varada
176317	Bastión Argenta
176361	Caldera de la Plaga
176392	Caldera de la Plaga
176393	Caldera de la Plaga
177289	Caldera de la Plaga
177491	Barrica de termitas
177667	Pergamino roto
177675	Túmulo de barro
177786	Cofre de Masatormento
177787	Cuaderno de bitácora de Masatormento
177904	Cartel de Se busca: Besseleth
177929	Túmulo de Gaia
178090	Tumba de Marla
179827	Se busca/Desaparecido/Objetos perdidos
179913	¡A las armas!
180448	Cartel de Se busca: Pinzamorten
406918	Bolso de mensajero
409289	Orbe extraño
409311	Lanza de Mannoroth
409315	Orbe destrozado
410369	Punto de entrega
415106	Restos quemados
415107	Restos quemados
417072	Tabla clavada
417353	Hoguera apagada
418855	Alijo de botín de Illari
423703	Martillo de guerra roto
424005	Basura de bolsillo
424006	Cartera enrollada a las apuradas
424007	Figurilla tallada
424010	Tabla clavada
424012	Túmulo de barro
441061	Grabado desgastado
456682	Meca medio enterrado
456685	Trampilla de acceso
457056	Bolsa roja
462236	Cofre misterioso
506307	Caldera de los Legashi
527828	Morral de Saria
556628	Documentos de la Hermandad
556669	¡Peligro!
556670	SE BUSCA
563442	Huellas de kóbold
566037	Restos carbonizados
577959	Pilar Shen'dralar
581820	Saco de dormir polvoriento
581822	Bolsón manchado de sangre
581918	¡SE BUSCA!
610954	Recompensa disponible: ¡Vulgara, la Insaciable!
613848	Alijo de batalla
619896	Santuario olvidado
625582	Tesoro de Pelusa
628948	¡SE BUSCA!
629761	Cuero pintado
630696	Catapulta faucedraco
630887	Libro de contabilidad de Ventura y Cía.
645153	Piedra de ofrenda
645164	¡SE BUSCA!
645166	¡SE BUSCA!
649051	Se busca: incinerador Gar'im
650234	Engranaje suelto
651262	Tumba anónima
651409	Tumor corrupto
652438	Talla
652449	Montón de huesos
654121	Vaina bordada
654126	Ancla deteriorada
654846	Diario perdido
654925	Diario perdido
656157	Baúl de la Hermandad
656786	Restos de trol
656789	Cajón de embalaje perdido
656815	Guardarropas viejo
658115	Cajón de embalaje perdido
658116	Cajón de embalaje perdido
658117	Cajón de embalaje perdido
660739	Fuego de ritual
660964	Paquetes extraviados
661516	Suministros recuperados cuidadosamente
661778	Estatua de Malorne
665289	Caja de herramientas de pesca desechada
668183	Orientadora Argenta
669176	Colgante curvo resplandeciente
671518	Libro de hechizos destrozado
672330	Armamentos Faucedraco
673378	Corteza de árbol de oráculo
697118	Formación de piedra de viento
707249	Se busca
]]
