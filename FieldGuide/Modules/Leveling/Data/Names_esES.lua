-- Names of quests, creatures and objects (esES), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
if GetLocale() ~= "esES" then return end
local ns = select(2, ...).Leveling.module
ns.NAMES.q_loc = [[
2	La garra de Garrafilada
5	La hambruna de Gato
6	La recompensa por Garrick Piesuaves
7	La limpieza del campamento kóbold
8	Un trato de pícaro
9	Campos de la muerte
10	La redención de Patagolpe
11	Recompensas por los gnolls Zarparrío
12	Las Milicias del Pueblo
13	Las Milicias del Pueblo
14	Las Milicias del Pueblo
15	Investiga la Mina del Eco
18	Hermandad de ladrones
20	La amenaza de los Roca Negra
21	Escarmuza en la Mina del eco
22	Pastel de hígado de dentosangre
23	La zarpa de Ursangous
24	La cabeza de Shadumbra
25	Paso del Espolón bloqueado
26	Una lección que aprender
27	Una lección que aprender
28	La prueba del lago
29	La prueba del lago
30	La prueba del león marino
31	Forma acuática
32	La sublevación de los silítidos
33	Los lobos cruzan la frontera
34	Una visita poco grata
35	Más preocupaciones
36	Estofado de los Páramos de Poniente
37	Encuentra a los guardias perdidos
38	Estofado de los Páramos de Poniente
39	Entrega el informe de Thomas
40	Un peligro con olor a pescado
45	Descubre el destino de Rolf
46	Recompensas por los murlocs
47	Intercambio de polvo de oro
48	Dulce ámbar
49	Dulce ámbar
52	Proteger la frontera
53	Dulce ámbar
54	Informa en Villadorada
55	Morbent Vil
56	Vigilancia nocturna
57	Vigilancia nocturna
58	Vigilancia nocturna
59	Armadura de tela y cuero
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
87	Dientes de oro
88	¡Princesa debe morir!
89	La reconstrucción del puente
90	Kebab de lobo salpimentado
91	Ley de Salomón
92	Estofado de Crestagrana
93	Las croquetas de cangrejo
94	Un ojo vigilante
95	La venganza de Sven
96	La llamada del agua
97	La leyenda de Stalvan
98	La leyenda de Stalvan
99	La locura de Arugal
100	La llamada del agua
101	El Tótem de castigo
102	En patrulla por Páramos de Poniente
103	Guardián de la Llama
104	La amenaza costera
105	Ah, Andorhal
106	Jóvenes enamorados
107	Una nota para William
109	Habla con Gryan Mantorrecio
110	Análisis de trozos de insecto
111	Habla con la abuelita
112	La recolección de Kelp
113	Análisis de trozos de insecto
114	La fuga
115	Magia de las Sombras
116	Tiempos de sequía
118	El precio de unas herraduras
119	Vuelve con Verner
120	Mensajero a Páramos de Poniente
121	Mensajero a Páramos de Poniente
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
143	Mensajero a Páramos de Poniente
144	Mensajero a Villa Oscura
145	Mensajero a Villa Oscura
146	Mensajero a Villa Oscura
147	La persecución
148	Suministros de Villa Oscura
149	Hilo de pelo de fantasma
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
167	Oh hermano. . .
168	La recolección de Tarjetas del Sindicato Minero
169	Se busca: Gath'Ilzogg
170	Una nueva amenaza
173	Ferocanis en el bosque
174	Mira las estrellas
175	Mira las estrellas
176	Se busca: Hogger
177	Mira las estrellas
178	Theocritus recupera el colgante
179	Los enanos modistos
180	Se busca: teniente Fangore
181	Mira las estrellas
182	La cueva de los trols
183	Cazador de jabalíes
184	La escritura de Furlbrow
185	Domina el tigre
186	Maestría en tigres
187	Domina el tigre
188	Domina el tigre
189	Orejas de Sangrapellejo
190	Domina la pantera
191	Domina la pantera
192	Domina la pantera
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
209	Colmillos de Machacacráneos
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
221	Ferocanis en el bosque
222	Ferocanis en el bosque
223	Ferocanis en el bosque
224	En defensa de las tierras del rey
225	La lápida desgastada
226	Con los lobos en los talones
227	Morgan Ladimor
229	La hija superviviente
230	El campamento de Sven
231	El amor de una hija
232	Una recado para la boticaria Zinge
233	Entrega de correo en el Valle de Crestanevada
234	Entrega de correo en el Valle de Crestanevada
235	La Caza de Vallefresno
237	En defensa de las tierras del rey
238	Una recado para la boticaria Zinge
239	El Cuartel de Arroyoeste necesita ayuda
240	Entrega para Gato
243	In situ
244	Gnolls invasores
245	Las amenazas de ocho patas
246	Evaluar la amenaza
247	El fin de la Caza
248	Ver más allá
249	Gran mago Doane
250	Se aproxima una oscura amenaza
251	Traduce la nota de Abercrombie
252	Una traducción para Ello
253	La novia del embalsamador
255	Mercenarios
256	SE BUSCAN: Chok'sul
257	La fanfarronada de un cazador
258	El reto de un cazador
261	El sendero Escarlata
262	La figura en las sombras
263	En defensa de las tierras del rey
264	Hasta que la muerte nos separe
265	La búsqueda de la figura continúa
266	Busqueda en la posada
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
310	Cerveza rivales
311	Vuleve con Marleth
312	La reserva robada de Tundra MacGrann
313	El Cubil Pardo
314	La protección del rebaño
315	La cerveza perfecta
317	Los suministros del reactor a vapor
318	La tajada
319	Un favor a cambio de un barril de tajada
320	Vuelve con Bramiz
321	Hierro Forjaluz
322	Brazo bendito
323	Prueba de valor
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
337	Un libro de Historia viejo
338	Las verdes colinas de Tuercespina
339	Capítulo I
340	Capítulo II
341	Capítulo III
342	Capítulo IV
343	Hablando de fortaleza
344	Hermano Paxton
345	Suministros de tinta
346	Vuelve con Kristoff
347	Mineral de Rethban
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
374	Prueba de la muerte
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
398	Se busca: Ojo de gusano
399	Principios humildes
400	Herramientas para Brasacerada
401	Espera a que Sirra acabe
404	Una tarea pútrida
405	El exánime pródigo
407	Campos de pena
408	La Cripta de la Familia
409	Prueba de lealtad
411	El regreso del exánime pródigo
412	Operación Recombobulador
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
430	Vuelve con Quinn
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
453	Encuentra a la figura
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
468	Preséntate ante el montaraz Rockgar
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
485	¡Encuentra a OOX-09/HL!
486	Ursal el Violento
487	El camino a Darnassus
488	Las apuestas de Zenn
489	¡Búsqueda de redención!
490	Recompensa: Fúrbolg Tuercepino
491	Una varita para Bethor
492	Una nueva Peste
493	Viaja a Laderas de Trabalomas
494	El momento de atacar
495	La Corona de la Voluntad
496	Elixir del sufrimiento
498	El rescate
499	Elixir del sufrimiento
500	La recompensa Aplastacresta
501	Elixir de dolor
502	Elixir del dolor
504	Belicistas Aplastacresta
505	Hermandad de asesinos
506	El legado de Lodonegro
508	Un regalo de Taretha
509	Elixir de agonía
510	Documentos de planificación
511	Una carta cifrada
512	Nobles muertes
513	Elixir de agonía
514	Una carta para Pico Tormenta
516	El Desafío de Beren
517	Elixir de agonía
518	Corona de la Voluntad
519	Corona de la Voluntad
520	Corona de la Voluntad
521	Corona de la Voluntad
522	Contrato de asesino
523	Muerte al Barón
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
536	Al lo largo de la costa
537	Consejo oscuro
538	Costasur
539	La batalla de Trabalomas
540	Proteger el conocimiento
541	La batalla de Trabalomas
542	Vuelve con Milton
543	La Tiara Perenolde
544	Colarse en la cárcel
545	Las patrullas de Dalaran
546	Recuerdos de muerte
547	La espada de Humbert
549	SE BUSCA: Personal de la Hermandad
550	La batalla de Trabalomas
551	El pergamino encantado
552	La venganza de Helcular
553	La venganza de Helcular
554	La descodificación de Pico Tormenta
555	Sopa de tortuga calmante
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
580	El grog de Whiskey Slim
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
591	El Ojo de la Mente
592	Salvar a Yenniku
594	Mensaje en una botella
595	Bucaneros Velasangre
596	Collares de huesos sangrientos
597	Bucaneros Velasangre
598	Collares de huesos partidos
599	Bucaneros Velasangre
600	La minería de Ventura y Cía.
601	Elementales de agua
602	Análisis mágico
603	Llave de Ansirem
604	Bucaneros Velasangre
605	Fragmentos de cristales canto azules
606	Asusta a Trémulo
607	Vuelve con MacKinley
608	Bucaneros Velasangre
609	El vudú debido
610	"El Guapo" Duncan"
611	La maldición de las mareas
613	El pie roto de Maury
616	La isla fantasma
617	Tallos de juncos akiris
621	El secreto de Zanzil
622	Vuelve con el cabo Kaleb
623	Tallos de juncos akiris
624	El enigma de Cortello
625	El enigma de Cortello
626	El enigma de Cortello
627	Un favor a Krazek
628	Borceguí
629	El Arrecife Mortal
630	Mensaje en una botella
631	El puente Thandol
632	El puente Thandol
633	El puente Thandol
634	Petición a la Alianza
635	Cristal en las montañas
637	La carta de Sully Balloo
638	Aterratrols
639	El sigilo de Strom
640	El sigilo roto
641	El sigilo de Thoradin
642	La princesa secuestrada
643	El sigilo de Arathor
644	El sigilo de Aterratrols
647	Licor de Luna de Mackreel
648	¡Rescatar a OOX-17/TN!
649	Recupera el calimocho
650	Recupera el calimocho
651	Piedras de vínculo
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
667	La muerte viene de las profundidades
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
682	Insignias de Stromgarde
683	Un favor a Sara Balloo
684	Se busca: Marez Cowl
685	Se busca: Otto y Lord Cresta de Halcón
686	Un homenaje real
687	Theldurin, el perdido
688	Aliados de Myzrael
689	Un homenaje real
690	Una petición de Malin
691	Valer su peso en oro
692	Los fragmentos perdidos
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
706	Encantamientos de fuego abrasador
707	¡Vetaferro te necesita!
710	Estudio de los elementos: roca
711	Estudio de los elementos: roca
712	Estudio de los elementos: roca
713	Mantener la cabeza fría
714	Un giro... ¿Qué?
717	Terremotos
718	Espejismos
719	Un enanos y sus herramientas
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
749	La caravana devastada
750	La caza sigue
751	La caravana devastada
752	Una humilde contribución
753	Una humilde contribución
754	La purificación de Pezuña Invernal
755	Ritos de la Madre Tierra
756	El tótem de Tronacuerno
757	Rito de la fuerza
758	La purificación de Tronacuerno
759	El tótem Ferocrín
760	La purificación de Bravacrín
761	La caza de los aguilones
762	Un embajador de mal
763	Ritos de la Madre Tierra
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
783	Una amenaza del interior
784	Vencer a los traidores
786	Frustrar la los planes kolkar
788	Dientes afilados
789	Aguijón de escórpido
791	Asume tu responsabilidad
792	Familiares viles
793	Alianzas rotas
794	El medallón del Filo Ardiente
805	Preséntate en el poblado Sen'jin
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
825	Los restos del naufragio…
827	Roca del Cráneo
829	Neeru Hojafuego
830	Las órdenes del almirante
831	Las órdenes del almirante
832	Sombras Ardientes
833	Cementerio sagrado
834	Las arpías Viento Seco
835	Asegurar las rutas
836	¡Rescata a OOX-09/HL!
837	Invasión
840	Nuevo recluta de la Horda
842	Servicio militar en El Cruce
843	La reclamación de Gann
844	La amenaza de los zancudos de llanura
845	El astacebra
846	La venganza de Gann
847	La astucia del raptor
848	Esporas de hongos
849	La venganza de Gann
850	Los jefes de Kolkar
851	Verog el Derviche
852	Hezrul Marcasangre
853	Boticaria Zamah
854	Viaja a El Cruce
855	Los brazales de centauro
857	La Lágrima de las Lunas
858	La llave de contacto
860	Sergra Espinoscura
861	Los hábitos del cazador
863	La fuga
864	Regresa junto a la boticaria Zinge
865	Los cuernos de raptor
867	Arpías saqueadoras
868	¡A cazar huevos!
869	Los raptores ladrones
870	Las Charcas del Olvido
871	Acabar con los ataques de los Crines de Acero
872	El fin de las hostilidades
874	Mahren Visioceleste
875	Las tenientes arpías
876	Serena Sangrepluma
877	El Oasis Estancado
878	Tribus en guerra
879	Traidores
880	Fuentes de vida
886	El oasis de Los Baldíos
887	Los filibusteros del Mar del Sur
888	El botín robado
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
903	Merodeadores de los Baldíos
905	La ira de los segadores
906	Traidores
907	La rabia de los truenagartos
913	El chillido del halcón trueno
916	Veneno de tejemadera
917	Huevo de Tejemadera
918	Semillas de Brezomadera
919	Brotes de Brezomadera
920	Las invocaciones de Tenaron
921	La corona de la Tierra
922	Rellian Verdeguja
923	Los tumores
924	La Semilla del Demonio
927	El corazón musgoso
928	La corona de la Tierra
929	La corona de la Tierra
930	El fruto resplandeciente
931	Flora luminosa
932	Odio enraizado
933	La corona de la Tierra
935	La corona de la Tierra
936	Ayuda al archidruida Runatótem
937	El claro encantado
938	Niebla
939	La Flauta de Xavaric
941	Plantar el corazón
942	El prospector despistado
943	El prospector despistado
944	El Glaive del Maestro
945	La fuga de Therylune
947	La cueva de los champiñones
948	Onus
949	El campamento del Azote del Ocaso
950	Vuelve con Onus
951	Las reliquias de Mathystra
952	El Páramo de los Ancestros
953	La caída de Ameth'Aran
958	Las herramientas de los altonatos
959	¡A por la botella!
962	Repitilia
963	Un amor eterno
964	Fragmentos esqueléticos
965	La torre de Althalaxx
966	La torre de Althalaxx
967	La torre de Althalaxx
968	Los Poderes Subyacentes
969	Que la suerte sea contigo
970	La torre de Althalaxx
973	La torre de Althalaxx
974	Busca la fuente
975	Alijo de Mau'ari
976	Suministros a Auberdine
977	Yeti... ¿ya hemos llegado?
978	Lechúcico Lunadón
979	Encuentra a Ranshalla
980	Nuevos manantiales
981	La torre de Althalaxx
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
1007	La antigua estatuilla
1008	La Ensenada de Zoram
1010	Cabello de Bathran
1011	Los males de los Renegados
1012	Druidas dementes
1015	La nueva frontera
1017	Mago invocador
1018	La nueva frontera
1019	La nueva frontera
1020	El remedio de Orendil
1021	¡Vil sátiro! ¡Dríade en peligro!
1022	La Vega del Aullido
1023	La limpieza de Raene
1024	La limpieza de Raene
1025	Una defensa agresiva
1026	La limpieza de Raene
1027	La limpieza de Raene
1028	La limpieza de Raene
1029	La limpieza de Raene
1030	La limpieza de Raene
1031	La Rama de Cenario
1032	¡Muerte a los sátiros!
1033	Lágrima de Elune
1034	Las ruinas del Polvo Estelar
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
1060	Una carta para Jin'Zil
1061	Los espíritus del Espolón
1062	Los invasores goblin
1063	La vieja bruja
1064	La ayuda de los Renegados
1065	Viaja a Molino Tarren
1066	Sangre de inocentes
1067	Vuelve a Cima del Trueno
1068	Las sierras XT:4 y XT:9
1069	Huevos de arañas musgondo
1070	Estar de guardia en Espolón
1071	Una tregua para el gnomo
1072	Un viejo colega
1074	Ineptitud + Productos químicos = Diversión
1075	Un pergamino de Mauren
1076	Demonios en Páramos de Poniente
1077	Entrega especial para Gaxim
1078	Escamas cristalizadas para Mauren
1079	Operaciones secretas: plan A
1080	Operaciones secretas: plan B
1081	El recibimiento de Tyrande
1082	Noticias para Centinela Thenysil
1083	Los espíritus enfurecidos
1084	Los antárboles corruptos
1085	Estar de guardia en Espolón
1086	El minipuerto
1087	El legado de Cenario
1089	El Cubil
1090	Órdenes de Gerenzo
1091	Noticias para Kaela
1092	Órdenes de Gerenzo
1093	Súper Leñadora 6000
1094	Más instrucciones
1095	Más instrucciones
1096	Gerenzo Silbillave
1097	La tarea de Elmore
1100	El diario de Henrig Soliceja
1104	Veneno de escórpidos salados
1105	Caparazones endurecidos
1106	Martek el Exiliado
1107	Aletas dorsales escamadas
1108	Indurio
1110	Piezas de coches cohete
1111	Maestro de los muelles Vertipeluca
1112	Las piezas de Kravel
1113	Corazones de fervor
1114	Un envío para los gnomos
1115	Rumores
1116	Polvo de sueño en el pantano
1117	Rumores para Kravel
1118	De vuelta a Bahía del Botín
1119	La mezcla y cerveza de tontos de Zanzil
1120	Emborrachar a los gnomos
1121	Emborrachar a los goblin
1122	Volver a informar a Pinchabujas,
1124	Páramo
1125	Los espíritus de Viento del Sur
1126	Una colmena en la torre
1130	Melor Pezuñapétrea
1131	Metaleador
1132	Fiora Orejona
1133	Viaje a Astranaar
1134	Alaorgullo del Esploón
1135	Glándulas de veneno de Nido Alto
1136	Faucehielo
1137	Noticias para Fizzle
1138	Rico marisco
1140	La Torre de Althalaxx
1141	La familia y la caña de pescar
1143	La torre de Althalaxx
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
1164	Robar a un ladrón…
1166	Las pertenencias del Señor Supremo Mok'Morokk
1167	La torre de Althalaxx
1168	El ejército de los dragones negros
1169	Identifica a los cachorros
1170	Los hijos de Onyxia
1171	Los hijos de Onyxia
1172	Los hijos de Onyxia
1173	Desafiar al Señor Supremo Mok'Morokk
1175	Un bache en la carretera
1176	Menos peso
1177	¡Qué hambre!
1178	Patrocinio goblin
1179	Los hermanos Pernolatón
1180	Patrocinio goblin
1181	Patrocinio goblin
1182	Apoyo al goblin
1183	Apoyo al goblin
1184	Pedazos del enjambre
1185	Debajo de la quitina había…
1186	El piloto nº18
1187	Los ajustes de Razzeric'
1188	La seguridad primero
1189	La seguridad primero
1190	Mantener la velocidad
1194	Los esquemas de Rizzle
1195	La llama Sagrada
1196	La llama Sagrada
1197	La llama Sagrada
1201	Los espías de Theramore
1202	El puerto de Theramore
1204	Sopa de fangorroca con tropezones
1205	Lodomuerto
1206	Jarl necesita ojos
1218	Especias calmantes
1219	El informe orco
1220	Capitán Vimes
1238	El informe perdido
1239	La cabeza decapitada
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
1258	... con tropezones
1259	Teniente Paval Reethe
1261	Las declaraciones de Marg
1262	Informa a Zor
1264	El diplomático desaparecido
1265	El diplomático desaparecido
1266	El diplomático desaparecido
1267	El diplomático desaparecido
1268	Huellas pezuñales sospechosas
1269	Teniente Paval Reethe
1271	¡Una fiesta en tu honor!
1273	El interrogatorio de Reethe
1274	El diplomático desaparecido
1276	El escudo negro
1282	Lo llaman Jim Sonrisas
1284	Huellas pezuñales sospechosas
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
1396	Contra la fauna feroz
1398	Madera a la deriva
1418	Neeka Marca de Sangre
1419	Ladrones coyote
1420	Un informe para Helgrum
1421	La caravana perdida
1422	La amenaza marítima
1424	Charca de Lágrimas
1425	Envío de suministros
1426	La amenaza marítima
1427	La amenaza marítima
1428	La amenaza continua
1429	El exiliado Atal'ai
1430	Carne fresca
1431	Las relaciones de la Alianza
1432	Las relaciones de la Alianza
1433	Las relaciones de la Alianza
1434	La contaminación del sátiro
1435	Los espíritus ardientes
1436	Las relaciones de la Alianza
1437	Buscando a Vahlarriel
1438	Buscando a Vahlarriel
1439	Buscando a Tyranis
1440	Vuelve con Vahlarriel
1444	Vuelve con Fel'Zerul
1447	El diplomático desaparecido
1448	En búsqueda del templo
1449	A las Tierras del Interior
1450	Maestro de grifos Garracha
1451	Rapsodio Machacacanillas
1452	El cubata de Kalimdor de Rapsodio
1453	Los negocios de los Reivindicadores en Desolace
1454	El naufragio de Karnitol
1455	El naufragio de Karnitol
1456	El naufragio de Karnitol
1457	El naufragio de Karnitol
1458	Componentes para Reivindicadores y Cía.
1459	Componentes para Reivindicadores y Cía.
1465	Buscando a Vahlarriel
1466	Componentes para Reivindicadores y Cía.
1467	Componentes para Reivindicadores y Cía.
1469	El relato de Rapsodio
1470	Descubrir el misterio
1471	El vínculo
1472	Devoradora de almas
1473	Criatura abisal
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
1489	Hamuul Runatótem
1490	Nara Bravacrín
1492	Vertipeluca, el maestro de muelles
1498	Camino de defensa
1499	Familiares viles
1501	Criatura abisal
1502	Thun'grim Vistafuego
1503	Acero fundido
1504	El vínculo
1505	Uzzek, el veterano
1506	Las invocaciones de Gan'rul
1507	Devoradora de almas
1508	Cazul, el ciego
1509	Noticias de Dogran
1510	Noticias de Dogran
1511	Poción de Ken'zigla
1512	Un regalo de amor
1513	El vínculo
1515	El cautiverio de Dogran
1516	Clamor de Tierra
1517	Clamor de Tierra
1518	Clamor de Tierra
1519	La llamada de la tierra
1520	La llamada de la tierra
1521	La llamada de la tierra
1523	La llamada del Fuego
1524	La llamada del Fuego
1525	La llamada del Fuego
1526	La llamada del Fuego
1527	La llamada del Fuego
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
1642	El Libro de la Divinidad
1643	El Libro de la Divinidad
1644	El Libro de la Divinidad
1646	El Libro de la Divinidad
1647	El Libro de la Divinidad
1648	El Libro de la Divinidad
1649	Escrito sobre valor
1650	Libro del valor
1651	Libro del valor
1652	Libro del valor
1656	Una tarea por terminar
1661	Libro de la nobleza
1665	La jarra de Bartleby
1666	El alguacil Haggard
1667	Jack Dentomuerto
1679	Muren Pico Tormenta
1680	Tormus Forjahonda
1681	Complejo Vetaferro
1682	Armas de hierro gris
1683	Vorlus Pezuñavil
1685	La invocación de Gakin
1686	La sombra de Elura
1689	El vínculo
1690	Justicia para bandidos
1691	Más justicia para bandidos
1692	Mathiel, el herrero
1698	Yorus Cebadiz
1699	El guantelete de Rethban
1701	Armadura de mallas endurecida con fuego
1702	El forjador de escudos
1705	Sangre ardiente
1706	La armadura de Grimand
1707	Cazador de bolsas de agua
1708	Coral férreo
1710	Cáscaras asoladas
1712	Cicloniano
1713	La invocación
1715	El Cordero Degollado
1716	Devoradora de almas
1717	La invocación de Gakin
1718	El isleño
1719	La Reyerta
1738	Duramen
1739	El vínculo
1758	El Libro del Conciliábulo
1778	El Libro de la Divinidad
1779	El Libro de la Divinidad
1780	Escrito sobre divinidad
1781	El Libro de la Divinidad
1783	El Libro de la Divinidad
1784	El Libro de la Divinidad
1785	El Libro de la Divinidad
1786	Escrito sobre divinidad
1787	Libro de la Divinidad
1788	Libro de la Divinidad
1791	El Cazavientos
1795	El vínculo
1798	Buscando a Strahad
1799	Los fragmentos del orbe de Orahil
1801	El Libro del Conciliábulo
1802	Libro del Conciliábulo
1803	Libro del conciliábulo
1804	Libro del Conciliábulo
1805	Libro del Conciliábulo
1806	La prueba de rectitud
1818	Habla con Dillinger
1819	Ulag, el cuchillero
1820	Habla con Coleman
1821	Reliquias Agamand
1822	Arma reliquia
1823	Habla con Ruga
1824	Prueba en Tierra de Gigantes
1825	Habla con Thun'grim
1839	Ula'elek y los guanteletes brutales
1840	Orm Pezuñapétrea y el yelmo brutal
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
1886	Los Mortacechadores
1898	Los Mortacechadores
1899	Los Mortacechadores
1918	El elemento podrido
1919	Preséntate ante Jennea
1920	Investiga lo que pasa en El Ermitaño Azul
1921	Recolección de materiales
1938	Tratado de Ur sobre la Magia de las Sombras
1939	Alto Hechicero Andromath
1940	Seda prístina de araña
1941	Toga Tejemaná
1942	Prendas de nudo astral
1943	Habla con Deino
1944	Aguas de Xavian
1945	Hermanas sonrientes
1946	Prendas de encaje abisal
1947	Viaje al pantano
1948	Objetos de poder
1949	Secretos escondidos
1950	Santo y seña
1952	Varitas de mago
1953	Regreso al pantano
1954	El orbe infernal
1955	El exorcismo
1957	Oleadas de maná
1958	Poder celestial
1959	Preséntate ante Anastasia
1960	Investiga la tienda de alquimia
1961	Recolección de materiales
1962	Toga Fuegohechizo
1963	Mano Destrozada
1978	Los Mortacechadores
1999	Herramientas de comercio
2038	Suministros de Bingles
2039	Encuentra a Bingles
2041	Habla con Shoni
2078	La venganza de Gyromast
2098	La búsqueda de Gyromast
2118	Tierras infestadas
2138	La limpieza de la infección
2139	La esperanza de Tharnariun
2158	Descanso y relajación
2159	Envío desde Dolanaar
2160	Suministros para Tannok
2161	Un cargamento de peón
2205	Busca el SI: 7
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
2383	Pergamino sencillo
2438	El atrapasueños esmeralda
2439	Los discos de platino
2440	Los discos de platino
2458	Agente encubierto
2459	Ferocitas el Comesueños
2460	El saludo de los Mano Destrozada
2478	Misión: posible, pero no probable
2479	La ayuda de Hinott
2480	La ayuda de Hinott
2498	El regreso a Denalan
2499	Roblegüello
2500	Componentes de Tierras Inhóspitas
2518	Las lagrimas de la Luna
2519	El templo de la Luna
2520	El Sacrificio de Sathrah
2541	El druida durmiente
2561	El druida de la garra
2581	Papadas de hiena risita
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
2623	El Hablador del pantano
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
2781	SE BUSCA: Caliph Escorpijón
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
2870	En contra del Señor Shalzaru
2871	Entrega la reliquia
2872	La deuda de Stoley
2873	el Cargamento de Stoley
2874	Un envío para MacKinley
2875	SE BUSCA: Andre Barbafuego
2876	El registro náutico
2877	La limpieza de Roca Oculta
2879	El Bastón de Equinex
2880	Los collares de trols
2902	Investiga a los Zarpaleña
2903	Los planes de batalla de los Zarpaleña
2933	Botellas de veneno
2934	Glándula de veneno intacta
2935	Consulta al maestro Gadrin
2937	Invocar a Shadra
2938	Veneno para Entrañas
2939	La búsqueda del conocimiento
2940	Feralas: una historia
2941	El préstamo
2942	La Piedra del mañana
2943	Vuelva con Troyas
2944	Superistánea FX
2946	A ver qué pasa
2948	Mejora gnómica
2950	Nogg mejora el anillo
2954	El guardapiedras
2963	Presagios de Uldum
2964	Un tarea futura
2965	Presagios de Uldum
2966	A ver qué pasa
2967	El regreso a Cima del Trueno
2968	Una tarea futura
2969	Libertad para todas las criaturas
2970	La justicia del castigo
2972	La justicia del castigo
2973	Una capa nueva
2974	Un descubrimiento siniestro
2975	Los ogros de Feralas
2976	Un descubrimiento siniestro
2977	El regreso a Forjaz
2978	El pergamino Gordunni
2979	Una ceremonia oscura
2980	Los ogros de Feralas
2981	Una amenaza en Feralas
2982	Las Altas Tierras Salvajes
2983	La llamada del Fuego
2984	La llamada del Fuego
2987	El cobalto Gordunni
2988	Las jaulas de Secacorteza
2989	El Altar de Zul
2990	Thadius Sombramacabra
2992	El ritual de adivinación
2993	Vuelve a las Tierras del Interior
2994	Salvar a Picoafilado
2995	Líneas de comunicación
2996	Buscando a Strahad
2997	El Libro de la Divinidad
2998	Libro de la Divinidad
2999	El Libro de la Divinidad
3001	Buscando a Strahad
3002	El orbe Gordunni
3022	Un envío frágil
3062	Negro corazón
3063	Vengarse de las Nortearroyo
3065	Tablilla sencilla
3082	Tablilla con grabados
3083	Tablilla encriptada
3084	Tablilla inscrita con runas
3085	Tablilla Sagrada
3086	Tablilla con glifos
3087	Pergamino con grabados
3088	Pergamino encriptado
3089	Pergamino inscrito con runas
3090	Pergamino corrupto
3091	La nota simple
3092	La nota con grabados
3093	La nota con runas
3094	La nota verde
3095	Un pergamino simple
3096	Un pergamino encriptado
3097	Un pergamino sagrado
3098	Un pergamino con glifos
3099	Un pergamino manchado
3100	Una carta simple
3101	Una carta consagrada
3102	Una carta cifrada
3103	Una carta sacralizada
3104	Una carta con glifos
3105	Una carta manchada
3106	Runa simple
3107	Runa consagrada
3108	Runa con grabados
3109	Runa encriptada
3110	Runa sagrada
3112	Memorándum simple
3113	Memorándum encriptado
3114	Memorándum con inscripciones
3115	Memorándum corrupto
3116	El sigilo simple
3117	El sigilo con grabados
3118	El sigilo cifrado
3119	El sigilo sagrado
3120	El sigilo verdeante
3121	Una extraña petición
3122	Regresa junto al médico brujo Uzer'i
3123	Probar la vasija
3124	Hipogrifos muisek
3125	Dragones feéricos muisek
3126	Antárboles muisek
3127	Gigantes de montaña muisek
3128	Materiales naturales
3129	Armas del espíritu
3130	En contra de los Crestafuria
3161	Gahz'rilo
3181	El cuerno de la bestia
3182	Certificado de autenticidad
3201	¡Al fin!
3221	Habla con Renferrel
3261	Jorn Visioceleste
3281	La plata robada
3301	Mura Runatótem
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
3377	Oración a Elune
3378	Oración a Elune
3441	Castigo divino
3442	La llama pura
3443	Forjar el mango
3444	El Círculo de Piedras
3445	El Templo Sumergido
3448	Encargarse de la investigación
3449	Runas arcanas
3450	Un simple envío
3451	Una señal para el envío
3452	El soporte para la llama
3453	La Antorcha de Reprensión
3454	La Antorcha de Reprensión
3461	Vuelve con Tymor
3462	Escudero Maltrake
3463	¡Préndelas fuego!
3481	Abalarios...
3501	Todo cuenta en grandes cantidades
3505	Traición
3508	Romper el amuleto
3509	El nombre de la bestia
3510	El nombre de la bestia
3511	El nombre de la bestia
3512	Como diría Eranikus…
3513	El pergamino rúnico
3514	La presencia de la Horda
3517	El robo de conocimientos
3518	Entrega a Magatha
3519	Un amigo en apuros
3520	Los espíritus de los estriadores
3521	En antídoto de Iverron
3522	En antídoto de Iverron
3524	Varado
3541	Entrega a Jes'rimon
3542	Entrega a Andron Gant
3561	Entrega al archimago Xylem
3562	El pago de Magatha a Jediga
3563	El pago de Jes'rimon a Jediga
3564	El pago de Andron a Jediga
3565	El pago de Xylem a Jediga
3566	¡Arriba, Obsidion!
3568	La filtración de la Corrupción
3569	La filtración de la corrupción
3601	¡Kim'jael, claro!
3602	Azsharita
3621	La formación de Felbane
3625	Armas Fel en Azsharita encantada
3626	El regreso a Las Tierras Devastadas
3627	Juntar pedazos del amuleto
3628	Eres Rakh'likh, demonio
3631	Invoca un malignoecus
3661	¿Creados por Elune?
3681	Libro de la Divinidad
3701	Las humeantes Ruinas de Thaurissan
3702	Las ruinas humeantes de Thaurissan
3721	Tu propio OOX
3741	El collar de Hilary
3761	Tierra de Un'Goro
3762	Ayuda al archidruida Tótem de Runa
3763	Ayuda al archidruida Corzocelada
3764	La tierra de Un'Goro
3765	Lejana corrupción
3781	Investigar la mañagrana
3782	Investigar la mañagrana
3783	Yeti... ¿ya hemos llegado?
3784	Ayuda al archidruida Runatótem
3787	La petición de Jonguja
3788	La petición de Jonguja
3789	Ayuda al archidruida Corzocelada
3790	Ayuda al archidruida Corzocelada
3821	Roca Machacamiedo
3823	El exterminio de los Ardentrañas
3824	Gor'tesh, el Señor bruto
3825	Una cabeza ogro empalada = FIESTA
3841	Un huérfano que busca un hogar
3843	Un nuevo miembro en la familia
3844	Un secreto bien guardado
3845	Un secreto bien guardado
3881	Expedición Salvación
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
4101	Limpiar Frondavil
4102	Limpiar Frondavil
4120	La fuerza de la corrupción
4124	El mensajero desaparecido
4125	El mensajero desaparecido
4127	Los restos del bote
4129	La revelación del cuchillo
4130	Lectura psicométrica
4131	Los gnolls Zarpaleña
4135	Las Entrañas Retorcidas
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
4267	El alzamiento de los silítidos
4281	Una entrega en Thalanaar
4283	¡CINCUENTA! ¡SÍ!
4284	Cristales de poder
4285	La Torre del Norte
4287	La Torre del Este
4288	La Torre del Oeste
4289	Los simios de Un'Goro
4290	La comida de Lar'korwi
4291	Una aroma irresistible para Lar'korwi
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
4485	Libro de la nobleza
4486	Libro de la nobleza
4487	Invoca un malignoecus
4488	Invoca un malignoecus
4489	Invoca un malignoecus
4490	Invoca un malignoecus
4493	La marcha de los silítidos
4494	La marcha de los silítidos
4495	Un buen amigo
4496	Que jungla tan chunga
4501	Cuidado con los pterrordáctilos
4502	Actividad volcánica
4503	El aparato volador de Shizzle
4504	Superpegajoso
4505	El pozo de la corrupción
4506	Dientes de sable corruptos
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
4765	Entrega a Crestabuena
4767	Jinete del viento
4770	De vuelta casa
4781	Los componentes para la toga de sangre dorada encantada
4782	Los componentes para la toga de sangre dorada encantada
4783	Los componentes para la toga de sangre dorada encantada
4784	Los componentes para la toga de sangre dorada encantada
4786	Toga terminada
4787	El huevo antiguo
4808	Felnok Acerovera
4809	Cuernos de quimera venfresco
4810	Vuelve con Tinkee
4811	El cristal rojo
4812	Agua en cascada
4813	Los fragmentos del interior
4821	Un huevo extraño
4841	Apaciguar al centauro
4842	Fuentes extrañas
4861	Lechúcico iracundo
4863	Lechúcico salvaje iracundo
4864	Lechúcico iracundo
4865	Venganza
4881	Complot de asesinato
4882	Guardar un secreto
4883	Guardar un secreto
4901	Guardianes del altar
4902	Lechúcico de Elune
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
4969	El conocimiento del Orbe de Orahil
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
5050	Talismán de la buena suerte
5052	Fragmentos ensangrentados de Agamaggan
5054	Ursius de los dentoesquirla
5055	Brumeran de los Venfresco
5056	Shi-Rotam
5061	Forma acuática
5062	El fuego Sagrado
5064	Espiando a los Tótem Siniestro
5065	Las tablillas perdidas de Mosh'aru
5066	Un llamamiento a las armas: las Tierras de la Peste
5082	La amenaza de los Nevada
5083	Piroagua Nevada
5084	Sucumbir a la corrupción
5085	Baba misteriosa
5086	Horrores tóxicos
5087	Corredores Nevada
5090	Un llamamiento a las armas: las Tierras de la Peste
5091	Un llamamiento a las armas: las Tierras de la Peste
5092	Despejando el camino
5093	Un llamamiento a las armas: las Tierras de la Peste
5094	Un llamamiento a las armas: las Tierras de la Peste
5095	Un llamamiento a las armas: las Tierras de la Peste
5096	Distracción Escarlata
5097	Todas las torres
5098	Todas las atalayas
5121	Alto Jefe Nevada
5123	La pieza final
5128	Palabras del Gran Jefe
5142	La pequeña Pamela
5147	Se busca: Arnak Tótem Siniestro
5151	Hipercondensador
5152	Tía Marlene
5153	Un extraño historiador
5154	Las Crónicas de Villa Darrow
5155	Las fuerzas de Jaedenar
5156	Investigación acerca de la corrupción
5157	Una muestra de agua corrupta
5158	Buscando ayuda espiritual
5159	El agua purificada vuelve a Frondavil
5161	La cólera del Vuelo Azul
5162	La cólera del Vuelo Azul
5163	Yeti... ¿ya hemos llegado?
5164	Catálogo del Díscolo
5165	Sofocar las llamas de protección
5166	Coraza del Vuelo Cromático
5167	Quijotes del Desafiante cromático
5168	Los héroes de Villa Darrow
5181	Los villanos de Villa Darrow
5202	Una extraña llave roja
5203	El rescate en Jaedenar
5204	La reprensión de la Luz
5206	Los merodeadores de Villa Dorrow
5210	Carlin, el hermano de Joseph
5211	Los defensores de Villa Darrow
5215	Las calderas de la Plaga
5216	Objetivo: Campo de Piedra Mácula
5217	El regreso al Campamento del Orvallo
5219	Objetivo: Llanto de Dalson
5220	El regreso al Campamento del Orvallo
5222	Objetivo: El Tormento
5223	El regreso al Campamento del Orvallo
5225	Objetivo: Gangrena de Gahrron
5226	El regreso al Campamento del Orvallo
5228	Los calderos de la Plaga
5229	Objetivo: Campo de Piedra Mácula
5230	El regreso a El Baluarte
5231	Objetivo: Lamento de Dalson
5232	El regreso a El Baluarte
5233	Objetivo: El Tormento
5234	El regreso a El Baluarte
5235	Objetivo: Gangrena de Gahrron
5236	El regreso a El Baluarte
5237	¡Misión cumplida!
5238	¡Misión cumplida!
5241	Tío Carlin
5242	El golpe final
5244	Las ruinas de Kel'Theril
5245	Espíritus condenados de Kel'Theril
5246	Fragmentos del pasado
5249	¡A la Cuna del Invierno!
5250	Estrella Fugaz
5261	Eagan Desollapieles
5264	Lord Maxwell Neófitus
5265	El Bastión Argenta
5321	El despertar
5342	El último de los Barov
5344	El último de los Barov
5361	Árbol genealógico
5381	La Mano de Iruxos
5385	Restos de Trey Forjaluz
5386	La pesca del día
5401	Comisión del Alba Argenta
5405	Comisión de El Alba Argenta
5441	Peones vagos
5461	El humano, Ras Levescarcha
5462	El moribundo, Ras Levescarcha
5465	Memorias del Vínculo del Alma
5481	La tarea de Gordo
5482	Apocalíseas
5501	Colección de kodos
5503	Comisión del Alba Argenta
5505	La llave de Scholomance
5511	La llave de Scholomance
5514	Molde rima con... ¿oro?
5527	Un relicario de pureza
5534	El equipamiento "perdido" de Kim'jael
5535	Agitación espiritual
5536	Una tierra llena de odio
5537	Fragmentos esqueléticos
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
5713	Un tiro. Un muerto.
5726	Enemigos ocultos
5727	Enemigos ocultos
5729	Enemigos ocultos
5730	Enemigos ocultos
5741	El Cetro de la Luz
5742	Redención
5762	Hemet Decautela
5763	La caza en Tuercespina
5781	De recuerdos olvidados
5801	La forja del Penacho en Llamas
5802	La forja del Penacho en Llamas
5803	El escarabajo de Araj
5804	El escarabeo de Araj
5821	El guardaespaldas
5845	Del honor perdido
5846	De amor y familia
5861	Encuentra a Myranda
5862	La Ilusión Escarlata
5863	El Territorio Machacaduna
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
5925	Atendiendo a la llamada
5926	Escucha la llamada
5928	Escucha la llamada
5929	Espíritu del gran oso
5930	Espíritu del gran oso
5931	El regreso a Darnassus
5932	Vuelve a Cima del Trueno
5941	Vuelve con Chromie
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
6081	Entrenar a la bestia
6082	Domesticar la bestia
6083	Domesticar la bestia
6084	Domesticar la bestia
6085	Domesticar la bestia
6086	Entrenar a la bestia
6087	Domesticar la bestia
6088	Domesticar la bestia
6089	Entrenar a la bestia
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
6133	La orden del Señor de exploradores
6134	La caza de ectoplamas
6135	Alatardecer, cómo te odio…
6136	El corpulento
6141	Hermano Antón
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
6183	Honrar a los muertos
6184	Flint Sombramás
6185	Las pestes del este
6186	El regreso de Clamorinfecto
6261	Dungar Tragolargo
6281	Prosigue hasta Ventormenta
6282	La ameneza de la arpías
6283	El linaje Furia Sangrienta
6284	Aracnofobia
6285	Regresa con Lewis
6301	El ciclo del renacimiento
6321	Suministros para El Sepulcro
6323	Vuela a Entrañas
6324	Vuelve con Podrig
6341	La prodigalidad de Teldrassil
6342	Vuela a Auberdine
6343	Vuelve con Nessa
6344	Nessa Cantosombrío
6361	Un fardo de pieles
6362	Un viaje a Cima del Trueno
6363	Tal, maestro de jinetes del viento
6364	Volver junto a Jahan
6365	Entrega de carne a Orgrimmar
6381	Nueva vida
6382	La Caza de Vallefresno
6383	La Caza de Vallefresno
6384	Un viaje a Orgrimmar
6385	Doras, maestro de jinetes del viento
6386	El regreso a El Cruce
6387	Estudiantes de honor
6389	Una Peste en la Cruzada
6390	Una Peste en la Cruzada
6391	Vuela a Forjaz
6392	Vuelve con Brock
6393	Guerra elemental
6394	Pico de Thazz'ril
6395	El último deseo de Marla
6401	Kaya está viva
6402	Tienes un cita en Ventormenta
6403	La gran farsa
6421	Barranco del Alud
6441	Los cuernos de sátiro
6442	Naga en la Ensenada de Zoram
6461	Chupasangres
6462	Los talismanes trols
6481	El despertar del terráneo
6482	Liberar a Ruul
6501	El Ojo del dragón
6502	Amuleto Pirodraco
6503	Avanzada de Vallefresno
6523	Proteje a Kaya
6541	Preséntate ante Kadrak
6542	Preséntate ante Kadrak
6543	Los informes Grito de Guerra
6544	El asalto de Torek
6548	Venga mi aldea
6566	Lo que trae el viento
6567	El Campeón de la Horda
6568	El testamento de Rexxar
6569	Ilusiones oculares
6570	Brasaliza
6571	Suministros Grito de Guerra
6582	La prueba de las calaveras, Arúspice
6583	La prueba de las calaveras, Somnus
6584	La prueba de los cráneos, Chronalis
6585	La prueba de las calaveras, Axtroz
6601	El ascenso
6602	La sangre de dragón negro campeón
6603	Problemas en Cuna del Invierno
6604	Lechúcico iracundo
6605	Algo extraño
6621	El rey de los Corrupto
6627	Prueba de conocimiento
6628	Prueba de conocimiento
6629	Mata a Grundig Nube Negra
6641	Vorsha la Azotadora
6681	Mansión Ravenholdt
6721	El camino del cazador
6761	La nueva frontera
6844	Umber, el archivista
6845	El descubrimiento de los secretos del pasado
6981	El fragmento brillante
7003	Gigantes reducidos
7383	La corona de la Tierra
7541	Un servicio para la Horda
7562	Mor'zul Sangredoble
7563	La ira de sangre
7564	Ojosalvajes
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
7701	SE BUSCA: vigía Maltorius
7721	Combustible para el Ultra-reductor
7722	La receta del fluido ardiente
7723	¡Malditos dedos gordos!
7724	Amenaza abrasadora
7727	¿Incendosaurio? Loqueseasaurio más bien
7728	OBJETOS ROBADOS: Tobera y espejo espía
7729	OPORTUNIDAD LABORAL: Acabar con la competencia
7730	Infestación de Zukk'ash
7731	Aguijolatigador
7732	El informe Zukk'ash
7733	Calidad mejorada
7734	Calidad mejorada
7790	Una tragedia en el río
7791	Un donativo de lana
7792	Un donativo de lana
7793	Un donativo de seda
7794	Un donativo de paño mágico
7795	Un donativo de paño rúnico
7798	Un donativo de seda
7799	Un donativo de paño mágico
7800	Un donativo de paño rúnico
7802	Un donativo de lana
7803	Un donativo de seda
7804	Un donativo de paño mágico
7805	Un donativo de paño rúnico
7807	Un donativo de lana
7808	Un donativo de seda
7809	Un donativo de paño mágico
7811	Un donativo de paño rúnico
7813	Un donativo de lana
7814	Un donativo de seda
7815	Los quijafortes
7816	Gammerita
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
7840	Lard perdió su comida
7844	Unos primos caníbales
7845	El secuestro del anciano Cuernorroto
7846	¡Recupera la llave!
7847	Vuelve con Primigenia Cuernorroto
7849	Una separación angustiosa
7850	Vasijas oscuras
7861	Se busca: sacerdotisa vil Hexx y sus esbirros
7862	Oferta de empleo: capitán de la guardia de Poblado Sañadiente
7905	La Feria de la Luna Negra
7926	La Feria de la Luna Negra
8151	El talismán del cazador
8153	Cuernos de corcel
8231	Los vándalos marinos
8233	Un pedido sencillo
8234	Bolsa azur sellada
8235	Los fragmentos codificados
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
8279	El Lexicón del Crepúsculo
8280	Asegurar las rutas de suministros
8281	Intensificar la seguridad
8282	La cartera perdida de Noggle
8283	Se busca: Pinzamorten el Terror de las arenas
8284	El misterio del Crepúsculo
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
8365	¡Sombreros de pirata da babor!
8366	Mamporros en el Mar del Sur
8410	Maestría elemental
8411	ominar los elementos
8412	ótem de espíritu
8414	Expulsión de los demonios
8415	Campamento del Orvallo
8416	Piedras inertes de la Plaga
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
8470	El tótem ritual de los Muertobosque
8471	Tótem ritual Nevada
8551	El cofre del capitán
8552	La banda con monograma
8553	El aflanje del capitán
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
8978	Vuelve con Mokvar
8986	Más componentes importantes
8988	Más componentes importantes
8997	Regreso al principio
9051	Prueba de toxicidad
9052	Veneno de pétalo de sangre
9063	Torwa Abrecaminos
9364	Magia fragmentada
65593	Los corazones de los amantes
65597	El vínculo
65601	El amor duele
65602	¿Qué es el amor?
65603	El vínculo
65604	El vínculo
65610	Ojalá estuvieras aquí
76156	Al acecho con la Madre Tierra
76160	Al acecho con la Madre Tierra
76240	Al acecho con la Madre Tierra
78088	Un artefacto extraño
78089	Buscar consejo en Ventormenta
78090	Una segunda opinión
78091	Ganarse la sal
78092	Debe ser destruido
78093	Volver con Delgren
78124	El almanaque de Nar'thalas
78127	El compendio de Dalaran
78142	Encantamientos y embelesamientos
78143	Secretos de los soñadores
78145	El manual de sistemas arcánicos
78146	Los pergaminos de Goaz
78147	Crímenes contra la anatomía
78148	Runas de los reyes hechiceros
78149	La furia de la tierra
78150	Un amigo de la biblioteca
78261	El Cuerno de Xelthos
78270	Las ganzúas goblin
78676	El ojo de Bhossca
78823	El terror de los cielos del desierto
78830	El terror de los cielos del desierto
79007	y la nota que has encontrado...
79008	y la nota que has encontrado...
79092	Diario de investigación del archimago Theocritus
79093	Rumi de Gnomeregan: Obras completas
79095	Manual de metafísica del boticario
79096	Ataeric: sobre curiosidades Arcanas
79097	Baxtan: Sobre la magia destructiva
79192	Peldaños
79229	Atraco a mano armada
79235	A la fuga
79236	Una jarra y te lo cuento
79242	No hay honor entre ladrones
79358	Tormenta, tierra y fuego
79360	Ayuda elemental
79362	Escudo de Grant
79363	Espada de Silvia
79364	Ojos en el cielo
79365	Con el viento bajo las alas
79366	Acudid a mi llamada
79442	El azote de la tormenta
79535	Basiliscos: ¿hay que temer la petrificación?
79536	Un gran amigo de la biblioteca
79624	Cualquiera puede cocinar
79677	Una compra rápida
79678	La cata
79939	El martillo roto
79940	Un hermano perdido
79947	Geomancia: la dura realidad
79948	Magias defensivas para novatos
79949	Una red de mentiras: desmontando mitos y leyendas
79950	Los demonios y tú
79951	Momias: guía para una no-muerte desagradable
79952	¡RwlRwlRwlRwl!
79974	Un trabajo sucio
79975	El puño del águila
79976	Este debe de ser el lugar
79980	Revolver
80411	El dije de Kazdor
80453	Un plan sin fisuras
80454	Una última entrega
80455	Esperando al momento oportuno
80526	Se acabaron los engaños
81762	Buenas noticias
81764	El comerciante misterioso
81765	Paladín de la Mano de Plata Elrick
81790	Materiales esenciales
81900	La bestia ardiente
81917	Cadenas que someten
81919	La bestia domada
81924	La sabiduría de los guardianes
81944	Un nuevo propósito...
81947	Brujería sanguina
81949	Leyendas de los Sabiomar
81952	Etiqueta cotidiana
81953	Diseño de Fraguapiedra
81954	Viajes venenosos
81955	Mente metálica
81956	Códice de conjurador
82084	Una lección sobre escritura
82208	Un gran amigo de la biblioteca
83934	¡La pasta primero!
84135	El robot de la playa
84137	Romance mecánico
84138	Favores helados
84146	La bolsa roja extraviada
84147	Una propuesta seria
84148	Una propuesta seria
84149	Una propuesta seria
84150	Una propuesta seria
84151	Una propuesta seria
84152	Una propuesta seria
84153	Una propuesta seria
84154	Una propuesta seria
84155	Una propuesta seria
84156	Una propuesta seria
84157	Una propuesta seria
84158	Una propuesta seria
84159	Una propuesta seria
84160	Una propuesta seria
84161	Una propuesta seria
84162	Una propuesta seria
84163	Una compensación justa
84165	Una compensación justa
84167	Una compensación justa
84168	Una compensación justa
84170	Una compensación justa
84175	Una compensación justa
84186	La despedida de Anthion
84211	Guarida de furtivos
84212	Devolución de libros
84213	Falla allá
84318	¡Oye!
84319	¡Ay, no, tú no!
84330	Una pizca de nigromancia
84332	La gratitud de un señor feudal
84377	El fin de la Horda Oscura
84394	Un gran amigo de la biblioteca
84395	Patatas no-muertas
84396	¿Magma o lava?
84397	Guía completa del norte de Kalimdor
84398	Estudio de la Luz
84399	¡Ca-bum!
84400	El caballero y la doncella
84401	La Plaga: ¿Amenaza no-muerta o incomprendida?
84402	Nigromancia para principiantes
84414	Hacia una nueva aventura
86574	Reparto de suministros al Espolón
86576	Los dijes Furia sangrienta
86577	Una muestra de putrescencia
86585	Estandarte de los Caídos
86611	El adorno de señor de los venados
86612	El adorno de señor de los venados
86613	Herramientas de excavación
86614	El plateado de las olas
86615	Obligaciones del tratado
86616	Tótems reutilizados
86620	El rescate de un volantón
86667	Recogida de nieve
86746	La amenaza Legashi
86752	Informar a Gruñefuria
86757	Trabas al avance orco
86758	Retorcer el cuchillo
86776	Ingredientes para la forja
86777	El maestro Pavoria
86784	Palos y huesos
86791	Los exploradores Faucenegra desaparecidos
86792	Diezmar sus filas
86796	Me doy el piro, sátiro
86797	Volver con Gruñefuria
86798	Los refuerzos Fauces de Madera
86799	Corrupción invasora
86804	Un origen poco probable
86812	Tintura transmutada
86813	Una posible panacea
86814	Contraataque Faucenegra
86925	Doble zozobra
86926	Fuego vil y una caldera burbujeante
86927	Piroagua potable
87288	Los pelambres de sable de la noche suaves
87295	Superficie reflectora
87346	El jefe Sangrefauce
87491	La chispa de la libertad
87492	Un cristal asombroso
87494	Contaminación de microcristales
87760	Buceador sagrado
88756	Un encargo explosivo
88807	Muerte a los Látigo de Ira
88809	Proteger Eldarath
88812	Reclamar la casa Cresta Cuervo
88813	La cabeza de la serpiente
88821	Establecer contacto
88857	Salvar a la centinela
88884	Las tablillas de los Altonato
88917	Saqueadores serpenteantes
89001	Mi tienda es tu tienda
89013	Entrando en calor
89015	La captura más mortífera
89037	Múrlocs ladrones
89038	Una tarea monumental
89053	Tu recompensa final
89228	Caladero fronterizo de invierno
89470	Malas noticias
90487	Aliados ancianos
90647	El bastón de la montaña
90702	La tumba perturbada
90750	¿Más trabajo?
90854	Cuero para el tiempo inclemente
90865	Ojos de los vigías
90902	Redescubriendo la Luz
91208	Momento de aceptación
91209	Proseguir tu entrenamiento
91282	Un segundo hogar
91285	Múrlocs a las puertas
91294	Una visita por el recinto
91316	Trabajos de reparación
91317	Los mancillados
91488	Mi tienda es tu tienda
91497	Sellos de los sin'dorei
91500	Una jugada explosiva
91531	Venganza cobrada
91538	El escrito de invocación sin'dorei
91547	El escrito de invocación sin'dorei
91568	Largos paseos por la playa
91569	Oro azul
91608	Entrando en calor
91610	Caladero fronterizo de invierno
91611	La captura más mortífera
91685	La Ley del mercado
91688	A la Cima de la Eternidad
91696	Temporada de caza
91697	Reunión con los ancianos
91698	Fuga Pielcorteza
91723	Instrumental delicado
91724	Instrumental delicado
91725	Suministros de encantamiento robados
91732	Acero del bueno
91733	Aguas abajo
91734	Contacto remoto
91735	Contacto remoto
91737	Contacto remoto
91740	Cabeza de Croador
91741	El libro mordisqueado
91743	Roedores traviesos
91745	Asesores de minería
91746	La cabeza de Zarpaolmo
91751	Pelambres de lobo toscas
91752	La situación en su conjunto
91753	Una lección de encantamiento
91754	Frota un poco de tierra
91755	Hojas para ligaduras
91758	¡Sigue a ese kóbold!
91770	Mordisco de corteza
91772	¡Shhh! Aquí se cazan kóbolds
91775	Devolución de libros
91777	Rarezas del bibliófilo
91794	Las banderas de nuestros antepasados
91858	Incidente diplomático
91859	Una extraña pareja
91860	Un destino funesto
91861	En el castillo de Fenris
91862	Lumina Vientocantor
91877	Caza de cazadores de demonios
91881	El puesto occidental
91882	La Gran Alianza
91883	La lanza del señor del cielo
91920	Ojos salvajes
91921	Vuelve con Quinn (de nuevo)
91923	Celastrus el Amargado
91952	El origen de la corrupción
92008	Piezas de primera calidad
92009	Es de cajón
92011	Rebuscar entre escombros
92014	Pillería zorruna
92015	Control de pestes
92016	Trabajar las raíces
92017	Vientos purificadores
92020	El gran libro de grandes lagartos de Hol'anyee
92064	Libre del árbol
92065	Reclamación Faucenegra
92066	Los osos gemelos
92069	Garras que desgarran, colmillos que perforan
92070	Un recuerdo perdido
92100	En cualquier lugar menos aquí
92101	Exaltado por el legado
92102	Alabanza
92109	Mi primer juego de alquimia
92110	Mi primera poción de verdad
92111	Amigos peludos
92124	Inventario de libros
92147	Ayudante de Cimapluma
92169	El Pacto debe pagar
92171	Nuevas cotas
92189	De vuelta al tajo
92317	Vida robada
92328	Máquinas de asedio
92329	Montar un escándalo
92335	Ascenso de las Cenizas de la Legión
92343	La raíz de todo
92344	La raíz de todo
92345	Bajo Nordrassil
92346	Bajo Nordrassil
92415	Recuerda el amor que te tengo
92432	Una petición alarmante
92433	Nos vamos a poner las botas
92434	Sangre en las calles
92446	Rascacabezas
92449	Adiós a la Plaga
92456	Una muestra verde
92457	Arcana famélica
92458	El corazón de la perturbación
92459	Amistad con el Kirin Tor
92460	Edad adulta
92461	Armonía en el equilibrio
92462	Investigación de plagas
92463	La reina mosca de cirro
92464	Agitación elemental
92465	Agitadores
92466	La llamada de la tierra
92467	La llamada de la tierra
92468	La llamada de la tierra
92469	Vuelve con Rorian
92470	Matriarca funesta
92471	Aetheen de los Vendavales
92472	El paso siguiente
92473	Invasión agresiva
92474	Caer con elegancia
92479	Una carta garabateada
92481	El estudio de lo Arcano
92482	La senda del cazador
92483	Un hogar entre las sombras
92484	Uno con los elementos
92485	El estudio de la naturaleza
92489	Poder sobrecogedor
92500	Un trozo de cielo
92514	La Aldea Shen'dar
92515	El problema con las garramanadas
92516	Incordio hipogrífico
92517	El elemento criminal
92519	Suministros para la enfermería
92528	Entre los fieles
92529	Aldea Falaath
92532	La senda del guerrero
92533	Herramientas retorcidas
92544	Maleantes Al'Aketh
92550	Caos en las Tierras Altas
92551	Suministros robados
92553	Reponer la alacena
92579	A Valanaar
92591	Muerte definitiva
92592	Muerte definitiva
92593	Avalancha de corrupción
92594	Reducido a astillas
92595	Los Formavientos
92596	La Orden Eminente
92597	Lectura de líneas Ley
92598	El don de la Visión cielonata
92609	Por un puñado de plumas
92612	Ayuda de Claro de la Luna
92640	Tiempos desesperados
92642	Ataque a la logística
92643	Cambiacapas
92644	Malas noticias
92645	Romper a la Rompedora
92646	La confrontación con Lorthuna
92679	Diezmo de sangre
92682	Prestar tus servicios
92683	Polvo de alabatiente
92684	Unos zancavendavales muy malhumorados
92685	Las colinas tienen ojos
92693	Nos mantenemos firmes
92698	¿Cuál es mi propósito?
92699	El magister supremo
92700	La suma vidente del cielo
92701	A Valanaar
92702	Ramificación
92703	La entrega de las noticias
92706	SE BUSCA: Bruuz
92707	Brazales colosales
92708	Una gran aventura
92709	Una gran aventura
92727	El erudito desaparecido
92741	Visitas inoportunas
92742	Probar los pozos
92743	Una corona para un conquistador
92744	Branquias de múrloc
92745	El estado de las minas
92747	Espionaje en Arroyo de la Luna
92748	Consultoría explosiva
92750	Detonación a distancia
92751	Detonación a distancia
92752	Consultoría explosiva
92753	Destrucción en las Minas de la Muerte
92754	Se necesita protección contra las Sombras
92814	Necesito un sastre
92817	Maestría con el cuero
92818	Hachas de hierro grandes no, MASIVAS
92819	Destrucción en las Minas de la Muerte
92833	La caída de Ve'han
92834	Venganza desmedida
92840	Estudiar el viento
92841	El Valle de los Huesos
92842	Un primo lejano
92844	Montaña de huesos
92846	Nigromantes desterrados
92847	Lágrimas corruptoras
92849	El erudito desaparecido
92850	El erudito desaparecido
92858	SE BUSCA: Ohk'zi
92859	El velo de la naturaleza invernal
92860	Al servicio de Zephras
92867	Una tierra que proteger
92871	Al servicio de Zephras
92872	Pasos obedientes
92873	Prueba de valía
92878	Sin palabras
92880	Regreso a Valanaar
92881	La petición del sumo anciano
92893	Sin piedad para los débiles
92894	Reanimación de huesos
92909	Cosechar a los cosechadores
92910	Cosechar a los cosechadores
92911	Cosechar a los cosechadores
92914	Pilones extraños
92947	Es nuestro turno
92959	Los ancianos moribundos
92960	Esencia efímera extraída
93016	Una breve lección de historia
93030	El Caballero Doliente
93034	El Valle de los Huesos
93035	Devastación devastadora
93036	Infiltrarse en el culto
93037	Desterrando a los desterrados
93041	Enfrentarse a la verdad
93044	Un llanto purificador
93045	Una teoría a prueba
93058	Salvar a los nuestros
93062	Entierro de huesos
93065	Preparativos para la batalla
93066	Retiro Erizapúas
93072	Soluciones a largo plazo
93089	Lo que está por venir
93090	Lo que está por venir
93122	Vigilancia de los Magram
93125	Vuelta a casa
93127	Centinelas de la cima
93129	Amenaza de inanición
93159	El ermitaño extraño
93160	La recompensa del bosque
93165	La misericordia no existe
93172	Libera a los huecos
93176	Amiguitos por doquier
93188	Volver con Orgrul
93197	Comunicación sanadora
93224	Tótems de los centauros tallados
93225	Tótems de los centauros tallados
93226	Amistad comprada: Magram
93227	Amistad comprada: Gelkis
93269	Responder al correo
93317	Temporada de cangrejo
93318	SE BUSCA: Vulgara el Insaciable
93319	Piedras de viento birladas
93320	Defender las torres
93341	Jardines Desolados
93362	Flores de otro día
93383	Contenido bajo presión
93394	Conocer al magister
93404	Podredumbre y remordimiento
93406	Entregas descongeladas
93407	Una espina en la pata
93422	Eliminación de Endrinos
93429	Sangre de mi sangre
93430	Recuperar el cebo
93443	El cajón de transporte perdido
93444	Un cebo para la bestia
93450	Problemas fantasmales
93461	La Aldea Shen'dar
93464	El mago visitante
93465	Notas sobre la draenetista
93510	Despertar recuerdos
93521	Desafío a los dioses
93546	La mena de hierro espectral
93547	Una solución espinosa
93551	Alabanza
93552	Cosecha de piedras de viento
93567	Mantenerse a flote
93584	El final del culto
93585	Esta es mi Luz
93594	El alma del bosque
93601	La culpa, para otro
93604	La sangre de Agamaggan
93606	No se dirigen el gruñido
93615	Gatitos traviesitos
93617	Presa y depredador
93663	Perdido en tránsito
93678	Notas resumidas sobre la draenetista
93679	Visiones de otro
93680	La llave de la ciudad
93684	El Encontrado
93685	Al servicio de Kum'isha
93735	El constructo roto
93736	Espíritus no deseados
93737	El constructo roto
93738	El constructo roto
93739	Explorar la Horda
93740	Sangre por sangre
93746	Una respuesta firme
93747	De la violencia al verdor
93759	La cosecha de la naturaleza
93773	El pacto
93786	Un mensaje sangriento
93787	Botín en la granja
93788	Hojas prestadas
93791	Hablar con Belann
93797	Ramas en el viento
93825	Bendiciones en la corteza
93826	Muerte a los Muertobosque
93827	Resguardos azotados por el viento
93828	Hierbas de las oquedades
93830	Agua de Hyjal
93831	Mermelada patadulce
93832	Pulverizar a los vigías de piedra
93833	Sabiduría sañosa
93834	Alfazaques excavadores
93835	La confrontación con Lorthuna
93836	El destino de Zephras
93848	Un trabajo bien hecho
93862	Devolución de cajón
93926	La torre occidental
93927	Una última petición
93948	Entrega el sello
93949	Vigilados
93951	Belleza de un plumazo
93952	Equilibrio mediante la fuerza
93958	El Sagrario Interior
93963	Explorar la Alianza
94003	El baluarte Rompecielos
94006	El gran espíritu de Ursera
94007	Domar a la bestia
94013	Domar a la bestia
94050	Entrenar a la bestia
94369	El destino de Zephras
94373	La llamada de la tierra
94374	La llamada de la tierra
94375	La llamada de la tierra
94399	Provisiones de ravasaurio
94411	Magos entrometidos
94413	Una afrenta mágica
94414	Los anclajes de Zephras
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
94479	La basura de unos...
94483	Que vean cómo se hace
94484	Un silencio inquietante
94485	Lágrimas de doncella
94486	Vendas plumíferas
94487	Indeseados e indignos
94488	Los lazos que nos unen
94489	Las heridas de la traición
94490	La misiva rasgada
94491	El destino del cubil
94494	La llamada del agua
94495	La llamada del agua
94497	La llamada del agua
94499	La llamada del agua
94500	La llamada del agua
94501	La llamada del agua
94502	La llamada del agua
94503	La llamada del agua
94504	Principios Pielcorteza
94505	La llamada del agua
94568	Las verdaderas intenciones del culto
94614	Diablillos de agua dulce
94615	No tengo potra
94617	A cazar coyotes
94618	Los corceles huidos de los Wheeler
94638	Fuerza y misericordia
94773	Gracia divina
94774	Gracia divina
94782	El puesto occidental
94789	La llamada del aire
94792	Domar a la bestia
94793	Entrenar a la bestia
94817	Destello desconcertante
94819	Plan de contingencia
94824	Destello desconcertante
94829	Lo perdido
94832	El anillo de Belle
94841	El cajón de transporte perdido
94842	Abono gourmet
94843	De la semilla al brote
94857	Si un árbol cae y nadie lo oye...
94858	Todo lo que queda
94863	Domar a la bestia
94864	Domar a la bestia
94872	Amistad comprada: Magram
94873	Amistad comprada: Gelkis
94879	Retazos de conocimiento
94881	Abalorios curiosos
94884	Un descubrimiento perturbador
94885	El registro de Mariscal de campo
94890	Traedme su cabeza
94891	Noticias para Farholde
94894	La amenaza Crepuscular
94895	El cajón de transporte perdido
94896	Ayuda para los refugiados
94897	El destino de un amado
94911	Descendiente de la naturaleza
94912	Descendiente de la naturaleza
94913	Claro de la Luna
94914	Claro de la Luna
94926	Abajo el martillo
94929	Entrega del segundo envío
94930	El cajón de transporte perdido
94931	Sierras robadas
94946	La ciudad mágica de Dalaran
94947	La bienvenida a Azeroth
94963	Morder la mano
94968	El ojo de Mugg
94971	El corcel de un paladín
94972	El escrito del Crepúsculo
94974	Los ingredientes de la llave
94975	Una prueba de venganza
94978	Domar a la bestia
94979	Domar a la bestia
94980	La moldura Krol'Dok
94981	Los ingredientes de la llave
94982	El ojo de Mugg
94983	Recuerdos Crepusculares
94997	Esencia persistente
94998	Curiosidad por los recuerdos
95006	Poder robado
95026	Adiós a la Plaga
95027	Por un puñado de plumas
95034	La deuda
95036	Una hoja tocada por la luna
95041	Acaparadores de datos
95059	La caja de Friz Chispachás
95062	La caja de Friz Chispachás
95065	Jornada de pesca
95107	La muerte de Rugeprofundo
95108	Mezcla mística
95111	Un talento infravalorado
95118	Salvajes de agua salada
95119	Una competencia poco amistosa
95121	El sabor del mar
95122	Una expansión descontrolada
95123	¡A volar, mequetrefes!
95124	El almirante Lamora
95125	Obra maestra de Ott
95126	La hoja de plata lunar
95140	Viejo Ojofuego
95141	Informar en Rog'mar
95143	La búsqueda de Tan'jani
95144	Entrega de ultramar
95156	Rellenar y plantar
95161	Recuerda el amor que te tengo
95165	¡Adiós, tunantes!
95184	La hoja más afilada
95189	El blasón de Lordaeron
95194	Nuestro hombre en Theramore
95196	Ándate con ojo
95198	¿El retorno del rey?
95212	La calidad nunca es «sen-silla»
95213	Pólvora robada
95214	Pólvora robada
95217	El herrero de la cantera
95218	Más de lo mismo
95219	De puerto a puerto
95248	A la Cima de la Eternidad
95254	SE BUSCA: Garratrampa
95260	Terror en las profundidades
95264	Shaw tiene que saberlo
95267	La bestia asoma
95273	Agua de Hyjal
95283	Los Kor'kron perdidos
95284	La élite de la élite
95285	Lugar correcto, momento equivocado
95288	El paraíso de los contrabandistas
95293	El especial de la contrabandista
95295	Conozco a alguien que...
95296	Envíos y portes
95314	El elixir verde de Sombravalle
95315	El informe de Clarofluvial
95316	El método experimental
95317	Anotación, anotación, anotación
95318	El sabor de la ceniza
95319	Recogida de cristales
95320	Una pregunta interesante
95322	Conseguir la mercancía
95325	¡Nos han robado!
95326	Venganza y Cía.
95327	Bien está lo que bien acaba
95328	Residuo de horror susurrante
95330	Cuida del prójimo
95349	El Anillo de la Tierra
95350	La bienvenida a Azeroth
95378	La cabeza de la hidra
95379	Una venganza muy dulce
95380	Una fuente prolífica
95428	Por decreto de Puñotorta
95494	Orgullo herido y pieles de león
95495	El peletero ermitaño
95507	Las presas de Vrang
95508	Huéspedes no deseados
95511	Tu primer amigo felino
95534	Un misterio en Strahnbrad
95561	La niña de sus ojos
95562	Que les corten la cabeza
95568	Semillas para una nueva estación
95569	Esperanza para los polluelos
95603	Murciélagos en el campanario
95611	Ritos de respeto
95613	Que no se apague la Luz
95615	En memoria
95621	Problemas en el valle
95642	Magias abominables
95643	Purga indiscriminada
95646	Horrores en las Tierras Altas
95663	Rumores de los Faucedraco
95682	Abre las Fauces
95697	Cambio de paladar
95737	En busca de Caitlin
95748	Las leyendas ancestrales de los Gurubashi
95753	Desafío del lobo del desierto
95766	Un refinado amigo emplumado
95769	Tejer la solución
95770	Localizar la ciudad perdida
95773	Enemigos en el agua
95774	Se llama Olgra
95775	La Ciudad Sumergida
95776	El único Escamasalada bueno...
95786	Alguien conocido en Costasur
95787	Segunda prueba con el agua
95788	La magia de la Ciudad Sumergida
95789	Videntesal sospechosos
95791	El capitán Videntesal
95793	Frenar la marea demoníaca
95798	Una red de magia
95799	Descubrimientos para la Liga de Expedicionarios
95803	Una muestra de buena fe
95805	La gracia de An'she y Mu'sha
95810	Transporte de reliquia perdida
95882	SE BUSCA: Maestro de exploradores Vargas
95883	El alma torturada
95884	La piedra de ofrendas
95885	La ofrenda de sangre
95913	Digno de una princesa
95924	Pánico en la excavación
95925	Cartografiar el camino
95926	El cristal oscuro
95928	Elementos cristalinos
95943	La afición del supervisor
95951	Afila y afloja
95955	Pínchaloh
95961	Ausencia
95981	Vigilar los caminos
95982	No es mi circo ni son mis monos
95991	SE BUSCA: Faucespectral
95992	SE BUSCA: Faucespectral
95998	El gran mundo exterior
95999	SE BUSCA: Incinerador Gar'im
96003	Mermar la malevolencia
96009	Alto riesgo
96010	Fragmentos de los pilones
96016	El azote de la tormenta
96018	Activar los pilones
96025	A vuelo de cuervo
96031	Acampada para novatos: peletería
96044	Acampada para novatos: herrería
96045	Acampada para novatos: alquimia
96046	Acampada para novatos: minería
96047	Acampada para novatos: primeros auxilios
96050	Acampada para novatos: pesca
96055	Acampada para novatos: herboristería
96056	Acampada para novatos: desuello
96057	Acampada para novatos: sastrería
96058	Acampada para novatos: ingeniería
96059	Acampada para novatos: encantamiento
96060	Expectativas templadas
96075	Se buscan registros legales de Roca Negra
96077	El anillo de Belle
96078	Un relato junto al fuego
96081	Vendas para heridas
96084	Algo en el agua
96085	Contaminación en el curso alto
96088	Se buscan reliquias titánicas
96101	El gran mundo exterior
96102	Acampada para novatos: sastrería
96107	Plumas letales
96108	Puntas envenenadas
96125	Un poquito de ayuda
96131	Viejo aburrido, viejo amigo
96135	Acudid a mi llamada
96137	Daga de Ira
96138	Arco de Merrick
96139	La familia Valor
96145	Con alas y garras
96204	La cólera de la Formavientos
96209	El anciano Orokai
96222	El khan Hratha
96241	Un veneno extraordinario
96246	Faltriqueras de los Faucenegra
96252	Tesoros deslustrados
96255	Amalgama de tuétano
96259	Defender a los muertos
96260	Más fuerte que el acero
96261	La madre de linaje
96262	Piñas con púas
96264	Ayuda elemental
96296	Corrupción fétida
96301	Limpieza a fondo
96302	Archiabsolución
96303	Recuerdo borroso
96321	El dios moribundo
96322	Ahora, la venganza es amarga
96332	Corta venganza
96334	Pañuelos rojo sangre
96339	Recompensa clásica: réplica de rifle de aire comprimido de Forjaz
96376	Secretos de Estado
96379	Secretos de Estado
96381	Un poquito de trabajo sucio
96390	Arráncalos de raíz
96391	Mapa subterráneo
96392	La vigilancia de Farsen
96408	Un visitante en Dun Morogh
96435	Un final apropiado
96438	Batalla en el Aquelarre Mannoroc
96449	El refugio secreto de Aeonas
96476	En busca de Aeonas
96494	Tormenta inminente
96529	El impacto del pacto
96550	Recuerdos de batalla
96558	El consuelo del soldado
96559	Entrega de suministros
96603	Magia inestable
96604	El gran mundo exterior
96605	El gran mundo exterior
96606	El gran mundo exterior
96607	El gran mundo exterior
96608	El gran mundo exterior
96609	El sabor del hogar
96616	Hierbas para los magullados y cansados
96622	Descanso sin dolor
96626	Acampada para novatos: cocinar
96627	El aventurero
96628	El aventurero
96629	Acampada para novatos: cocinar
96630	El aventurero
96634	Acampada para novatos: cocinar
96638	El aventurero
96646	Acampada para novatos: cocinar
96652	El aventurero
96655	Acampada para novatos: cocinar
96656	La aventurera
96658	Acampada para novatos: cocinar
96659	La aventurera
96661	Acampada para novatos: cocinar
96666	Predilección Pielcorteza
96674	Borregos a la fuga
96676	Infiltración en el Pacto Endrino
96770	La cabeza del médico brujo
96771	La venganza del Altonato
96772	El diario del dragón
96773	El ojo del Gélido
96774	Un antiguo ídolo Gurubashi
96775	La cabeza de Zum'Rah
96776	Resplandor de An'she
96779	Sabotaje al Sindicato
96781	Despejando incógnitas
96782	Extracción encubierta
96783	La entrada
96784	Maestro del disfraz
96785	No pienso irme de la lengua
96786	El gran golpe de la Hermandad
96796	El taller de los bosques
96797	El huérfano
96798	Hacia la oscuridad
96799	Una seria responsabilidad
96800	Fuera de plazo
96811	Escapar de las sombras
96812	La sangre tira
96821	Pies, para qué os quiero
96822	Por honor
96825	La fruta que devuelve el mordisco
96830	Visión lejana guiada
96833	Fauces venenosas
96873	Dolor cervical
96874	Hacha de espinazo
96876	Bolsa perdida de Ukor
96877	Pezuña de Halikor
96895	El emisario Argenta
96896	Una causa justa
96897	El Culto de los Malditos
96898	Remanentes de guerra
96899	Castillo de Bandarion
96912	Campo de honor: semana 1
96913	Campo de honor: semana 2
96914	Campo de honor: semana 3
96930	El córvido caprichoso
96931	Montaña arriba
96939	El equilibrio entre la vida y la muerte
96957	Huesos, dulces huesos
96959	Las fogatas del maestro del acero
96964	Una astuta criatura
96971	Engañar a un demonio
96978	Venado violento
96979	Refresco sagrado
96982	Tu primer kodo de montar
96983	La senda del viento de Yashiro
96984	El corazón de la perturbación
96986	El Caballero de la Tumba
96988	Fuente de poder
96989	Tu primer raptor de montar
96991	Ayuda de altas cumbres
96992	Reabastecimiento
96994	Tu primer lobo de montar
96996	Tu primer zancavendavales
96997	Un corcel en la muerte como lo fue en vida
96998	Colores tribales
96999	Devolución a domicilio
97000	Recuerdos en la sierra
97001	El legado de los Sierra
97003	Chol'aruk el Devorador
97005	Chol'aruk el Devorador
97006	Reivindicación ante notario
97007	Preservación de la madera
97009	La miseria de Maerion
97010	Revancha rúnica
97017	Tu primer carnero de montar
97018	Lecciones de monta
97022	Informar a Danitha
97045	Tu primer caballo
97046	Tu primer mecazancudo
97047	Cocinero entre rejas
97048	Vuelta al puerto
97049	Esencia de babosa rezumante
97074	Lecciones de monta
97119	Nos vamos a poner las botas
97130	Antiguos secretos Gurubashi
97168	Asistencia material
97169	La amenaza de Atracoscuro
97170	Lecciones de monta
97171	Tu primer caballo
97173	Magia Faucenegra
97174	Un esfuerzo digno
97175	Un sacrificio necesario
97176	Exorcismo en Valle del Terror
97177	Actos de piedad
97178	Ott de Molino Tarren
97179	Recopilación de artículos
97180	La obra maestra de Ott
97184	El cristal de adivinación
97186	Alimento para caballos enriquecido con maná
97188	Lecciones de monta
97194	Lecciones de monta
97196	El ojo del Gélido
97197	El fragmento de las Tierras de Fuego
97198	Magia Faucenegra
97200	Lecciones de monta
97203	Lecciones de monta
97204	Lecciones de monta
97205	Lecciones de monta
97220	El favor de Philmor
97222	Bienes de la torre de entrada
97223	Matriarca Garrasangre
97225	Ídolos loa olvidados
97234	Sala de lectura
97236	Colmillo de Githyiss
97237	Estanterías a tu disposición
97242	El popurrí de Yelmak
97243	La llamada del fuego
97244	La llamada del fuego
97245	La llamada del fuego
97246	A plato puesto
97249	Comida favorita
97250	Culpa incorrecta, corregida
97253	Volver con piezas de una pieza
97257	La llamada del fuego
97263	Ha llegado tu paquete
97264	Control de los Dentoesquirla
97265	Odio al Odio Feroz
97275	Elaboración a fuego lento
97277	Grund y Gozwin
97279	Armas extraviadas
97281	Una tormenta inminente
97282	Potencial tormentoso
97284	Venganza de Vahlarriel
97286	Acceso a la investigación
97287	Negociaciones astutas
97289	Tormento interminable
97290	Tormento interminable
97291	Tormento interminable
97292	Tormento interminable
97319	Un primo lejano
97326	Descanso rocoso
97327	Faltriqueras de los Faucenegra
97328	Cualquier objeto de valor
97329	¿Dónde está la llave?
97331	La gran evasión de Zimmix
97332	Tropezar dos veces con la misma piedra
97378	Escamarreflejo
97386	La ofensa de Grom'gol
97403	Devastadores bicéfalos
97404	Un carácter horror-oso
97405	Quejas por ruidos
97411	Una propuesta seria
97412	Una compensación justa
97420	Reduce, reutiliza, reconcilia
97447	Una propuesta seria
97448	Una compensación justa
97453	Mala hierba segada
97485	Tradiciones de la cima
97490	Que escampe la granizada
97530	Machacadunas deudores
97534	Las arenas del trapicheo
97536	Basura gnómica
97538	Pigmentos para pinturas
97539	Suturas sedosas
97558	Pieles para los Renegados
97617	Comprobaciones de seguridad
97663	Suministros y estudios
97883	El fin de la Horda Oscura
97891	Veloz corredor de pociones
97894	Asuntos en Auberdine
97899	Acampada para novatos: alquimia
97900	Acampada para novatos: herrería
97901	Acampada para novatos: encantamiento
97902	Acampada para novatos: ingeniería
97903	Acampada para novatos: primeros auxilios
97904	Acampada para novatos: pesca
97905	Acampada para novatos: herboristería
97906	Acampada para novatos: peletería
97907	Acampada para novatos: minería
97908	Acampada para novatos: desuello
97914	Expansión de horizontes
97915	Acampada para novatos: alquimia
97916	Acampada para novatos: herrería
97917	Acampada para novatos: encantamiento
97918	Acampada para novatos: ingeniería
97919	Acampada para novatos: primeros auxilios
97920	Acampada para novatos: pesca
97921	Acampada para novatos: herboristería
97922	Acampada para novatos: peletería
97923	Acampada para novatos: minería
97924	Acampada para novatos: desuello
97925	Acampada para novatos: sastrería
97926	A duras penas
97927	Acampada para novatos: alquimia
97928	Acampada para novatos: herrería
97929	Acampada para novatos: encantamiento
97931	Acampada para novatos: primeros auxilios
97932	Acampada para novatos: pesca
97933	Acampada para novatos: herboristería
97934	Acampada para novatos: peletería
97935	Acampada para novatos: minería
97936	Acampada para novatos: desuello
97938	Acampada para novatos: alquimia
97939	Acampada para novatos: herrería
97940	Acampada para novatos: encantamiento
97942	Acampada para novatos: primeros auxilios
97943	Acampada para novatos: pesca
97944	Acampada para novatos: herboristería
97946	Acampada para novatos: peletería
97948	Acampada para novatos: minería
97949	Acampada para novatos: desuello
97950	Acampada para novatos: sastrería
97951	Acampada para novatos: alquimia
97952	Acampada para novatos: herrería
97953	Acampada para novatos: encantamiento
97954	Acampada para novatos: ingeniería
97955	Acampada para novatos: primeros auxilios
97956	Acampada para novatos: pesca
97957	Acampada para novatos: herboristería
97958	Acampada para novatos: peletería
97959	Acampada para novatos: minería
97960	Acampada para novatos: desuello
97961	Acampada para novatos: sastrería
97963	Acampada para novatos: alquimia
97964	Acampada para novatos: herrería
97965	Acampada para novatos: primeros auxilios
97967	Acampada para novatos: pesca
97968	Acampada para novatos: herboristería
97969	Acampada para novatos: peletería
97970	Acampada para novatos: minería
97971	Acampada para novatos: desuello
97972	Acampada para novatos: sastrería
97973	Acampada para novatos: sastrería
97977	La llamada de la naturaleza
97979	La diosa provee
97985	Corazones atronadores
97987	Orden Eminente de Ventormenta
97988	Formavientos de Orgrimmar
98013	Fuerzas henchidas
98021	Viaje a la Colina del Centinela
98024	Viaje a El Cruce
98025	SE BUSCA: Jai'vhanel
98027	El collar de media luna resplandeciente
98028	Barón Marinous
98042	Todo son risas hasta que...
98046	La corona de la Tierra
98059	El tesoro de Trabalomas
98065	La corona de la Tierra
98067	Ojos de los centinelas
98069	Los suministros de Viento Libre robados
98070	Silenciar el chirrido
98071	El oficio de cervecero
98072	Crocos del cielo
98093	Un campo que despejar
98094	Asistencia a los exploradores
98095	Ventajas valiosas
98096	Hermanas en el deber
98155	Las pelambres de pestillejo prístinas
98156	Pelambres prístinas empaquetadas
98189	Devolver la Estatuilla
98190	Un amigo de la familia
98191	Un amigo de la familia
98192	Despellejar con cuidado y con destreza
98197	Botín de guerra
98203	Médico brujo Ti'ik
98205	¡Las crías son lo peor!
98208	Flor de los cielos
98209	Flor de los cielos
98215	Escamas de dragón y colas chamuscadas
98216	Comprender el presente
98219	Un teniente avergonzado
98221	Desde las cenizas
98223	Viejas costumbres
98230	Esta era su tierra
98231	Ingrediente activo
98233	La espada en el cieno
98240	Entrega de caja carmesí
98245	Agujas de tajobuche
98246	Tiempos difíciles
98251	No pienso volver
98252	Un camino vacío
98282	Los peligros de la alquimia
98283	Carnicería
98284	Acampada para novatos: encantamiento
98285	Acampada para novatos: ingeniería
98286	Acampada para novatos: encantamiento
98291	Muerte a los Faucedraco
98293	Desarme forzado
98297	Detener el ciclo
98298	La locura de Arugal
98299	Detener la propagación
98300	Mensaje a Forjaz
98310	La forja del futuro
98313	Un estudio más exhaustivo
98319	Asegurar la montaña
98321	Envío de Fuegosílex
98322	Asegurar la montaña
98323	Asegurar la montaña
98325	Sangre y truenos
98326	Aúllaescarcha
98340	El gran espíritu felino
98341	El espíritu del gran felino natoviento
98342	El gran espíritu felino
98362	Viaje a Cima del Trueno
98386	El Molino de Alther
98387	Bloqueo Roca Negra
98389	Una luz en la oscuridad
98391	La Hermandad de Elune
98392	Oscuridad en el claro
98393	El gran espíritu felino
98394	El gran espíritu felino
98396	El gran espíritu felino
98397	A Darnassus
98398	El Árbol del Oráculo
98403	Odio enraizado
98404	El espíritu del gran felino natoviento
98405	El gran espíritu felino
98407	Demostración de fuerza
98417	La senda de la venganza
98418	Furia compartida
98423	El tratado de entendimiento
98424	Las notas de Saltatuercas
98427	Cese de operaciones
98430	Los caminantes
98435	Informe de Astatrueno
98459	Falta de virtud
98461	Amor no correspondido
98462	El velo de la naturaleza invernal
98463	En boca de todos
98477	Magia inestable
98512	Asesinos Al'Aketh
98545	La carta de Leonid
98574	Memorándum santificado
98575	Tablilla corrupta
98576	El papiro glífico
98581	Runa arcaica
98601	Una senda complicada
98731	Bendiciones del gran espíritu felino
98738	Bendiciones del gran espíritu felino natoviento
98739	Bendiciones del gran espíritu felino
98815	Pellejos de las Tierras Altas
98824	Prisma prehistórico
98887	Conflicto en las Islas Lanza Negra
98889	Conflicto en las Islas Lanza Negra
98891	Conflicto en las Islas Lanza Negra
98893	Conflicto en las Islas Lanza Negra
98895	Enfrentamiento en las Islas Lanza Negra
98897	Enfrentamiento en las Islas Lanza Negra
98899	Enfrentamiento en las Islas Lanza Negra
98901	Enfrentamiento en las Islas Lanza Negra
98903	¡La batalla por las Islas Lanza Negra!
98904	¡La batalla por las Islas Lanza Negra!
98905	¡La batalla por las Islas Lanza Negra!
98906	¡La batalla por las Islas Lanza Negra!
98907	¡La batalla por las Islas Lanza Negra!
98908	¡La batalla por las Islas Lanza Negra!
99046	La mensajera perdida
99047	Aún con vida
99048	La Mano desaparecida
99049	La amenaza de las profundidades
99050	El Gran Árbol provee
99051	La amenaza de las profundidades
99052	La amenaza de las profundidades
99053	Fuga de Ban'ethil
99073	Aliviar el sufrimiento
99079	Caminante Malah
99080	Hay que expulsarlos
99081	Noticias aciagas
99082	El Gran jefe
99101	Nuestro viejo enemigo
99108	Combate de práctica
99123	Perdida en las sombras
99127	Desastre pesquero
99128	Amenaza babosa
99129	Múrloc por liebre
99130	Una oferta tentadora
99131	El cebo del éxito
99134	Disciplina
99141	Paciencia
99142	Tumbalíseas
99143	Botellas y baratijas
99144	En busca de refugio
99152	Arriba y abajo
99153	No lo dejes escapar
99156	Patrulla de la retaguardia
99158	El alba en las montañas
99159	En busca de calor
99160	Cólera escarchada
99161	Cólera escarchada
99162	Frío traicionero
99187	El relicario de Tyr
99193	Un donativo de paño mágico
99196	Un donativo de lana
99198	Un donativo de paño mágico
99199	Un donativo de paño rúnico
99203	Veloz como el viento
99204	Veloz como el viento
99257	Un corazón de cristal
99258	Manamanía
99260	La misión de Fillion
99411	¡Kyle ha desaparecido!
99435	La gran farsa
99670	Vuelve con Jereman
]]
ns.NAMES.n_loc = [[
3	Comecarnes
6	Alimaña kóbold
36	Gólem de la cosecha
38	Matón Defias
40	Minero klbold
46	Batidor múrloc
48	Guerrero esquelético
68	Guardia urbano de Ventormenta
80	Obrero kóbold
92	Elemental de piedra
94	Cortapurso Defias
95	Contrabandista Defias
97	Jabato Zarparrío
98	Capataz Zarparrío
114	Vigilante de la cosecha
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
246	"Tía" Bernice Pedregosa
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
288	Altero
294	Alguacil Haggard
295	Tabernero Farley
297	Custodio Folsom
302	Mary la Ciega
332	Maestro Mathias Shaw
341	Supervisor Olento
344	Magistrado Salomón
346	Posadero Daniels
349	Cabo Keeshan
352	Dungar Tragolargo
375	Sacerdotisa Anetta
376	Suma Sacerdotisa Laurena
377	Sacerdotisa Josetta
381	Maestro de embarcadero Baren
382	Alguacil Marris
392	Capitán Grisillo
415	Verner Bonmete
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
474	Zahorí bribón Defias
475	Tunelador kóbold
476	Geomántico kóbold
478	Avanzado Zarparrío
480	Gólem oxidado de la cosecha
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
524	Jabalí Ocultorroca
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
588	Explorador Cabellesangre
589	Saqueador Defias
590	Despojador Defias
595	Cazador Cabellesangre
597	Rabioso Cabellesangre
604	Propagador de la Peste
615	Rastreador Roca Negra
628	Devastador negro
645	Cocinitas
646	Don Mamporro
647	Capitán Verdetez
656	Wilder Cardortiga
658	Sten Brazofuerte
660	Médico brujo Cabellesangre
669	Cazador Machacacráneos
670	Médico Brujo Machacacráneos
671	Rebanacabezas Cabellesangre
674	Minero exterior de Ventura y Cía.
678	Destructor Mosh'Ogg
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
701	Místico Cabellesangre
702	Carroñero Cabellesangre
706	Cría de trol Peloescarcha
707	Trogg Mentueso
708	Jabalí del risco pequeño
709	Belicista Mosh'Ogg
710	Creaconjuros Mosh'Ogg
712	Descarnador de Crestagrana
713	Balir Martilloescarcha
714	Talin Ojoagudo
715	Hemet Decautela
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
747	Múrloc del pantano
750	Vomitatintas del pantano
751	Comecarnes del pantano
752	Oráculo del pantano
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
823	Ayudante del alguacil Willem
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
918	Osborne
920	Corrupto Nocturno
923	Nicroyermo joven
925	Hermano Sammuel
927	Hermano Fijalontad
928	Lord Grisillo Quiebrasombras
937	Jíbaro Kurzen
938	Comando Kurzen
939	Élite Kurzen
940	Auxiliador Kurzen
941	Reductor de cabezas Kurzen
946	Novicio Peloescarcha
950	Hablador del pantano
951	Hermano Paxton
952	Hermano Neals
963	Ayudante del alguacil Rainer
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
1093	Ingeniero Jefe Hinderweir VII
1094	Minero de Ventura y Cía.
1096	Geólogo de Ventura y Cía.
1105	Jern Cornamenta
1108	Gorila Velo de Bruma
1110	Asaltante esquelético
1111	Acechador sanguijuela
1115	Aplastacráneos Mentueso
1116	Emboscador Mentueso
1117	Quebrantahuesos Mentueso
1118	Partedorsales Mentueso
1120	Trol Peloescarcha
1122	Desollador Peloescarcha
1123	Rebanacabezas Peloescarcha
1126	Grande jabalí del risco
1127	Jabalí del risco mayor
1131	Lobo invernal
1134	Wendigo joven
1139	Magistrado Romonariz
1142	Tosco Mosh'Ogg
1144	Médico brujo Mosh'Ogg
1151	Crocolisco Aguasalada
1154	Marek Coracero
1156	Vyrin Vientoveloz
1157	Marinero maldito
1158	Marino maldito
1161	Trogg Rompecantos
1162	Explorador Rompecantos
1163	Aplastacráneos Rompecantos
1164	Partehuesos Rompecantos
1165	Geomántico Rompecantos
1166	Profeta Rompecantos
1167	Cavador Rompecantos
1169	Insurgente Hierro Negro
1172	Alimaña Ratatúnel
1173	Explorador Ratatúnel
1174	Geomántico Ratatúnel
1175	Cavador Ratatúnel
1178	Ogro Mo'grosh
1179	Déspota Mo'grosh
1180	Tosco Mo'grosh
1182	Hermano Antón
1185	Rondadora maderera
1187	Daryl el Jovenzuelo
1188	Oso negro grizul
1192	Jabalí montés mayor
1193	Demente del Loch
1194	Águila ratonera montés
1196	Oso zarpahelada
1197	Chamán Rompecantos
1199	Leopardo de la nieve joven
1200	Morbent Vil
1201	Leopardo de la nieve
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
1239	Primer oficial Fistimos
1241	Tognus Fuegosílex
1243	Hegnar Estruendo
1244	Rethiel el Guardaverde
1247	Tabernero Belm
1251	Temófogo Puñastilla
1252	Senir Barbablanca
1253	Padre Gavin
1254	Supervisor Petrocejas
1256	Capataz de cantera Thesten
1261	Veron Calmámbar
1265	Rudra Calmámbar
1267	Ragnar Cebatruenos
1269	Razzle Energiodentado
1270	Cadáver fétido
1274	Senador Barin Rocaroja
1284	Arzobispo Benedictus
1340	Montaraz Kadrell
1342	Montaraz Rockgar
1343	Montaraz Pico Tormenta
1344	Prospector Vetaferro
1345	Magmar Ceñimal
1356	Prospector Pico Tormenta
1374	Rejold Cebadiz
1375	Marleth Cebadiz
1376	Beldin Brasacerada
1377	Piloto Roscapiedra
1378	Piloto Bramiz
1397	Profeta Peloescarcha
1418	Asaltante Branquiazul
1422	Cabo Sethman
1423	Guardia de Ventormenta
1426	Minero Zarparrío
1434	Argos de Menethil
1435	Zardeth de los Zarpanegra
1440	Milton Gavilla
1442	Helgrum el Veloz
1444	Hermano Kristoff
1464	Tabernero Helbrek
1466	Gretta Bueneje
1470	Ghak Sanadón
1481	Bart Mareaqua
1495	Guardia de la Muerte Linnea
1496	Guardia de la Muerte Dillinger
1497	Gunther Arcanos
1498	Bethor Duroyelo
1499	Magistrado Sevren
1500	Coleman Lontananza
1501	Zombi descerebrado
1502	Zombi desdichado
1504	Nocturácnida joven
1505	Araña nocturácnida
1506	Convertido Escarlata
1507	Iniciado Escarlata
1515	Ejecutor Zygand
1518	Boticario Johann
1519	Guardia de la Muerte Simmer
1520	Soldado armadóseo
1523	Soldado testapartida
1525	Muerto putrefacto
1526	Cuerpo estragado
1527	Muerte hambrienta
1529	Horror sangrante
1530	Anciano putrefacto
1532	Espíritu deambulante
1534	Ancestro de los Lamentos
1535	Guerrero Escarlata
1536	Misionero Escarlata
1537	Zelote Escarlata
1538	Fraile Escarlata
1540	Soldado de Caballería Escarlata
1543	Saltacharco Anca Vil
1548	Can oscuro maldito
1549	Can oscuro voraz
1550	Basilisco Colastador
1551	Basilisco Quijahierro
1554	Murciumbrío vampírico
1555	Nocturácnida sañosa
1557	Gorila Velo de Bruma anciano
1558	Patriarca Lomoplata
1560	Yvette Lontananza
1563	Espadachín Velasangre
1564	Brujo Velasangre
1568	Enterrador Mordo
1569	Sacerdote de las Sombras Sarvis
1570	Ejecutor Arren
1652	Guardia de la Muerte Burgess
1660	Guardaespaldas Escarlata
1661	Novicio Elreth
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
1718	Asaltante Mentueso
1719	Alcaide Thelagua
1720	Bruegal Nudoferro
1727	Peón Defias
1738	Guardia de la Muerte Terrence
1740	Guardia de la Muerte Saltain
1742	Guardia de la Muerte Bartholomew
1746	Guardia de la Muerte Cyrus
1748	Alto Señor Bolvar Fordragon
1755	Marzon el Filo Silencioso
1765	Lupo
1767	Machacador Anca Vil
1768	Cazamareas Anca Vil
1769	Canoso Furia Lunar
1770	Correoscuro Furia Lunar
1772	Asaltaclaros Putrepellejo
1780	Acechamusgo
1781	Trepanieblas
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
1854	Sumo Sacerdote Thel'danis
1855	Tirión Vadín
1865	Asaltante Corvozarpa
1866	Esclavo Corvozarpa
1867	Aprendiz Dalaran
1868	Sirviente Corvozarpa
1869	Campeón Corvozarpa
1872	Piedranegra
1883	Trabajador Escarlata
1884	Leñador Escarlata
1888	Vigilante Dalaran
1889	Zahorí Dalaran
1890	Esqueleto armadóseo
1907	Expedicionario naga
1908	Oráculo Anca Vil
1909	Acechalagos Anca Vil
1912	Protector Dalaran
1913	Pastor Dalaran
1914	Mago Dalaran
1915	Conjurador Dalaran
1922	Lobo gris del bosque
1923	Lupo Sangrocico
1931	Integrista Escarlata capturado
1934	Granjero de Tirisfal
1935	Mozo de labranza de Tirisfal
1937	Boticario Renferrel
1938	Dalar Tejalba
1940	Siembrapestes Putrepellejo
1941	Asaltatumbas Putrepellejo
1942	Salvaje Putrepellejo
1943	Putrepellejo enfurecido
1949	Vasallo de Azora
1952	Sumo Ejecutor Hadrec
1953	Vigilante del Lago
1955	Trepador del Lago
1956	Trepador del Lago viejo
1957	Trepacostas Anca Vil
1958	Llamamareas Anca Vil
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
2029	Bestia del lodo Brezomadera
2030	Ancestro Cuaderna
2031	Sable de la noche joven
2032	Sable de la noche sarnoso
2039	Ursal el Violento
2043	Acechador sable de la noche
2053	Refugiado Haggard
2054	Refugiado enfermo
2055	Maestro boticario Faranell
2058	Mortacechador Faerleia
2060	Consejero Herrera
2077	Melithar Corzocelada
2078	Athridas Manto de Oso
2079	Conservador Ilthalaine
2081	Centinela Kyra Cantoestelar
2082	Gilshalan Caminaviento
2083	Syral Filohoja
2086	Valcorno Quijahierro
2089	Crocolisco gigante de Los Humedales
2092	Piloto Barbalarga
2093	Eina Pillapedra
2096	Tarrel Tejepiedra
2102	Bruto Faucedraco
2103	Explorador Faucedraco
2104	Capitán Puñorrecio
2111	Shida
2121	Sacerdote de las Sombras Allister
2123	Clérico oscuro Duesten
2128	Cain Pirosón
2129	Clérico oscuro Beryl
2132	Carolai Anís
2150	Zenn Nauseapezuña
2151	Sacerdotisa Lunar Amara
2152	Emboscador Tuercepinos
2155	Centinela Shayla Brisa Nocturna
2156	Gólem partido
2164	Oso Cardo rabioso
2165	Grisoso cardo
2167	Abrecaminos Bosque Negro
2168	Guerrero Bosque Negro
2169	Totémico Bosque Negro
2170	Ursa Bosque Negro
2176	Altonato maldito
2177	Altonato en pena
2178	Altonato de los Lamentos
2179	Jinete de olas Escama Tormentosa
2180	Sirena Escama Tormentosa
2181	Myrmidón Escama Tormentosa
2182	Hechicera Escama Tormentosa
2183	Guerrero Escama Tormentosa
2187	Trillador de la Costa Oscura
2189	Duende vil
2190	Grel salvaje
2198	Crier Bonombre
2203	Profeta Brumagris
2211	Montaraz capturado
2214	Mortacechador Lesh
2215	Suma ejecutora Darthalia
2216	Boticario Lydon
2228	Teniente Farren Orinelle
2237	Señor Acechalunas
2240	Asaltante de caminos del Sindicato
2241	Ladrón del Sindicato
2242	Espía del Sindicato
2243	Argos del Sindicato
2244	Mago oscuro de la Hermandad
2246	Asesino de la Hermandad
2247	Déspota del Sindicato
2248	Yeti de cuevas
2249	Yeti feroz
2250	Yeti montés
2251	Yeti gigante
2252	Ogro Aplastacresta
2253	Tosco Aplastacresta
2254	Destructor Aplastacresta
2260	Pícaro de la Hermandad
2261	Velador de la Hermandad
2263	Alguacil Rutagrana
2265	Herrero aprendiz de Trabalomas
2266	Granjero de Trabalomas
2267	Campesino de Trabalomas
2268	Lacayo de Trabalomas
2269	Minero de Trabalomas
2270	Argos de Trabalomas
2271	Guardia escudero Dalaran
2274	Filoja
2276	Magistrado Henry Maleb
2277	Maestro cultural Dibbs
2285	Conde Remington Bonacresta
2287	Belicista Aplastacresta
2304	Capitán Ferrocolina
2305	Supervisor Bonds
2318	Mago oscuro Artus
2319	Zahorí del Sindicato
2324	Soplaviento Bosquenegro
2333	Secuaz Valik
2335	Magistrado Ladoquemao
2336	Fanático de la Facción Oscura
2339	Matón Crepuscular
2344	Montaraz de Dun Garok
2345	Fusilero de Dun Garok
2346	Sacerdote de Dun Garok
2348	Trepamusgo mayor
2349	Trepamusgo gigante
2350	Trepamusgo del bosque
2352	Tabernero Anderson
2358	Invocador Dalaran
2359	Esclavo elemental
2360	Mozo de labranza de Trabalomas
2366	Posadero Kelly
2368	Acechacostas Espinadaga
2369	Cazacostas Espinadaga
2371	Sirena Espinadaga
2372	Gnoll Fangorroca
2373	Chamán Fangorroca
2374	Habitabosta Rompeanca
2375	Correcostas Rompeanca
2376	Oráculo Rompeanca
2377	Cazamareas Rompeanca
2382	Darren Malavista
2384	León montés hambriento
2386	Guardia de Costasur
2387	Consejero de Trabalomas
2388	Tabernero Shay
2403	Granjero Getz
2404	Herrero Verrintan
2405	Guardia de la Muerte del Molino Tarren
2406	León de montaña
2407	León de montaña descomunal
2410	Magus Wordeen Vacuamirada
2418	Guardia de la Muerte Samsa
2419	Guardia de la Muerte Humbert
2429	Novicio Thaivand
2437	Vigilante Bel'varil
2439	Mayor Samuelson
2448	Dependiente Horracio Corzalbal
2449	Ciudadano Wilkes
2450	Minero Hackett
2451	Granjero Kalaba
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
2505	Quijaforte Aguasalada
2521	Gorila Cieloleno
2522	Acechador Jaguero
2542	Catelyn la Afilada
2543	Archimago Ansirem Tejerruna
2546	Maestro de Flota Firallon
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
2569	Destructor Puño de Roca
2570	Chamán Puño de Roca
2571	Señor Puño de Roca
2572	Kóbold Mostacho Seco
2573	Perito Mostacho Seco
2574	Cavador Mostacho Seco
2581	Miliciano Dabyrie
2582	Obrero Dabyrie
2586	Bandolero de la Hermandad
2587	Acechacaminos del Sindicato
2588	Merodeador del Sindicato
2589	Mercenario de la Hermandad
2590	Conjurador del Sindicato
2592	Exiliado estruendoso
2594	Tardo
2595	Asaltante Espinadaga
2596	Hechicera Espinadaga
2616	Corsario Groy
2618	Peón Sentencia
2619	Bruto Sentencia
2621	Guardián de Sentencia
2634	Princesa Pooh-Bah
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
2655	Barroso verde
2656	Moco de jade
2670	Xizk Cortefino
2686	Guardia de la prole Secacorteza
2687	Gnaz Flamerrada
2692	Explorador Vallealto
2693	Tirador Vallealto
2696	Nubos MacKreel
2700	Capitán Nials
2705	Maestro cervecero Bilger
2708	Archimago Malin
2716	Cazavermis Rotapolvo
2717	Destructor Rotapolvo
2719	Señor Rotapolvo
2720	Mago ogro Rotapolvo
2723	Gólem de piedra
2725	Cría hirviente
2727	Coyote del risco
2728	Coyote del risco feral
2730	Coyote del risco rabioso
2731	Acechador de la cresta
2734	Patriarca acechador de la cresta
2735	Elemental de piedra inferior
2736	Elemental de piedra mayor
2739	Tunelador Forjatiniebla
2740	Tejeoscuro Forjatiniebla
2742	Corista Forjatiniebla
2743	Guerrero Forjatiniebla
2760	Exiliado ardiente
2761	Éxilu coronador
2762	Exiliado tronador
2766	Lolo el Vigía
2767	Primer oficial Nizlix
2768	Profesor Fiseltor
2769	Capitán Tripacero
2770	Sebo
2771	Bombo Vil
2782	Custodio Alaric
2784	Rey Magni Barbabronce
2785	Theldurin el Perdido
2786	Gerrig Agarrahueso
2788	Aprendiz Kryten
2790	Gran mampostero Marmolez
2791	Elemental de piedra enfurecido
2817	Aparejez
2831	Águila ratonera gigante
2832	Nixxrax Vasolleno
2860	Sigrun Extracero
2893	Partehuesos Grutacanto
2909	Grez Dedomaza
2911	Arqueólogo Gargavino
2912	Arqueólogo Jefe Mostachogris
2913	Arqueólogo Hollee
2916	Karnik el Historiador
2917	Prospector Tripirrem
2918	Consejero Belgrum
2920	Lucien Tosselramienta
2923	Melenargenta sarnoso
2925	Aullador Melenargenta
2926	Acechador melenargenta
2929	Lechubestia salvaje
2930	Centinela Glynda Nal'Shea
2934	Vigilante Bel'dugur
2947	Harken Tótem de Viento
2948	Mull Tronacuerno
2949	Peletero Crines Pálidas
2950	Desollador Crines Pálidas
2951	Furtivo Crines Pálidos
2952	Jabaespín Lomopelo
2953	Chamán Lomopelo
2954	Jabaguerrero Lomopelo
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
2982	Profeta Lenguagris
2984	Profeta Velocisabio
2985	Ruul Garraguilar
2986	Dorn Acechallanos
2987	Eyahn Garraguilar
2988	Morin Acechanubes
2989	Cavador de Bael'dun
2990	Tasador Bael'dun
2991	Gran Madre Vientaguilar
2993	Baine Pezuña de Sangre
2994	Espíritu ancestral
3001	Brek Pezuñapétrea
3009	Bena Pezuña Invernal
3013	Komin Pezuña Invernal
3024	Tah Pezuña Invernal
3032	Beram Cazacielo
3033	Turak Runatótem
3039	Holt Tronacuerno
3041	Torm Furiatótem
3044	Miles Galés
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
3199	Fiel Filo Ardiente
3206	Trol vudú
3207	Trol embrujado
3209	Valiente Pluma de Viento
3216	Neeru Hojafuego
3222	Valiente Corresalvaje
3232	Intruso Lomopelo
3233	Tradicionalista Totemlluvia
3238	Tormentero
3252	Enjambrista silítido
3260	Buscaqua Erizapúas
3261	Tejespina Erizapúas
3263	Geomántica Erizapúas
3265	Cazador Crines de Acero
3266	Defensor Crines de Acero
3267	Buscaqua Crines de Acero
3268	Tejespina Crines de Acero
3269	Geomántico Crines de Acero
3276	Arpía Alabruja
3277	Malapluma Alabruja
3278	Destripador Alabruja
3280	Clamavientos Alabruja
3282	Mercenario de Ventura y Cía.
3283	Déspota de Ventura y Cía.
3284	Esclavo de Ventura y Cía.
3285	Peón de Ventura y Cía.
3286	Sobrestante de Ventura y Cía.
3292	Cebador Drohn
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
3376	Soldado Bael'dun
3377	Fusilero Bael'dun
3378	Oficial Bael'Dun
3379	Truhán Filo Ardiente
3380	Acólito Filo Ardiente
3381	Brigadier del Mar del Sur
3382	Cañonero del Mar del Sur
3383	Degollador del Mar del Sur
3384	Corsario del Mar del Sur
3385	Marino de Theramore
3387	Jorn Vidente del Cielo
3388	Mahren Videncielo
3389	Regthar Portamorta
3390	Boticario Helbrim
3393	Capitán Justamonta
3416	Matriarca de la sabana
3418	Kirge Astadura
3419	Boticaria Zamah
3421	Feegly el Exiliado
3430	Quebrantadientes
3433	Tatternack Forjacero
3439	Machacador de Rabiaire
3441	Melor Pezuñapétrea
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
3515	Coriithas Furia Lunar
3516	Archidruida Fandral Corzocelada
3517	Rellian Verdeguja
3519	Centinela Arynia Quiebranubes
3520	Vieja Emma
3523	Bowen Bribuesa
3566	Merodeador de las estepas
3567	Tallonkai Cruzarraíz
3568	Niebla
3583	Barithras Sombraluna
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
3767	Timador Lobrecuore
3770	Acechasombras Lobrecuore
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
3847	Orendil Hojasangre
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
3932	Guardia Dentesangre
3934	Tabernero Boorand Ventollano
3936	Shandris Plumaluna
3940	Taneel Leñoscuro
3941	Uthil Llamaluna
3942	Mavoris Quiebranubes
3944	Sacerdotisa Colafuria
3945	Caravanero Ruzzgot
3974	Maestro de canes Loksey
3977	Alta inquisidora Melenablanca
3978	Sabio Buscaverdad
3980	Raleigh el Devoto
3983	Interrogador Vishas
3989	Leñero de Ventura y Cía.
3991	Deforestador de Ventura y Cía.
3994	Vigilante Albagorm
3995	Médico brujo Jin'Zil
3999	Cavador Cortaviento
4003	Geomántico Cortaviento
4004	Señor Supremo Cortaviento
4005	Trepador Musgondo
4006	Tejerred Musgondo
4007	Escupeveneno Musgondo
4008	Tormentabisal
4013	Cazacielos Alargullo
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
4048	Díscolo Falfildel
4049	Seereth Rompepedras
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
4133	Zángano de la Colmena silítida
4147	Basilisco Gapo Salino
4150	Observador Gapo Salino
4151	Vitropiel Gapo Salino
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
4323	Trampedor abrasador
4324	Cría abrasadora
4328	Horrocrusto Pirocabello
4329	Explorador Pirocabello
4331	Ceniazote Pirocabello
4341	Crocolisco secorrón
4344	Crocolisco secorrón jaspeado
4351	Raptor Faucerroja
4352	Estridador Faucerroja
4356	Tajobuche Faucerroja
4357	Colazote Faucerroja
4358	Saltacharco Ancalodo
4359	Múrloc Ancalodo
4360	Guerrero Ancalodo
4361	Habitabosta Ancalodo
4362	Correcostas Mirefín
4363	Oráculo Ancalodo
4376	Araña Niebla Negra
4377	Rondadora Niebla Negra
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
4455	Red Llavesílex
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
4489	Braug Espiritoscuro
4495	Encargado de fosa gnomo
4496	Encargado de fosa goblin
4498	Maurin Partehuesos
4500	Señor Supremo Mok'Morkk
4503	Fangolpe Piesucio
4542	Alto inquisidor Ribalimpia
4543	Mago sangriento Thalnos
4544	Krueg Machacacráneos
4563	Revientalmas Kaal
4567	Pierce Esqueletonio
4568	Anastasia Pozovenado
4595	Baltus Avez
4604	Abigail Sierra
4607	Padre Lankester
4618	Martek el Exiliado
4629	Maestro rastreador Zherin
4630	Pozík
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
4721	Zangen Pezuñapétrea
4722	Rau Abiscorredor
4731	Zacarías Posta
4732	Randal Predatio
4772	Ulthaan Ferrocorno
4791	Nazeer Picasangre
4792	"Ojolodo" Jarl
4830	Viejo Serra'kis
4832	Señor Crepuscular Kelris
4834	Infiltrador de Theramore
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
4984	Argos Noctusurro
5057	Desertor de Theramore
5081	Connor Ríos
5083	Dependiente Lendry
5085	Guardia del Punto Argos
5111	Tabernero Brebefuego
5113	Kelv Martillodusto
5116	Olmin Barbanllamas
5137	Reyna Ramapiedra
5149	Brandur Martiyerro
5165	Hulfdan Barbanegra
5172	Brezospina
5184	Argos de Theramore
5204	Boticaria Zinge
5229	Ogro Gordunni
5232	Tosco Gordunni
5234	Aplastador Gordunni
5236	Chamán Gordunni
5237	Mago ogro Gordunni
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
5293	Fierescara descomunal
5295	Cicatriz Feral iracundo
5300	Hipogrifo Plumavieja
5304	Alacervo Plumavieja
5305	Tormento Rozapluma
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
5387	Alto Expedicionario Magellas
5391	Galen Bonguarda
5392	Yarr Martillal
5393	Intendente Lungertz
5394	Neeka Marca de Sangre
5395	Felgur Doscortes
5396	Capitán Pentigast
5397	Uthek la Sabia
5411	Krinkle Buenacero
5412	Gurda Bravacrín
5413	Furen Barbalarga
5414	Boticario Faustin
5416	Infiltrador Marksen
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
5513	Gelman Petramano
5515	Einris Relulanza
5520	Spackle Espinamora
5594	Alquimista Morterozugg
5595	Guardia de Forjaz
5598	Exiliado Atal'ai
5615	Pícaro Deambulador
5616	Ladrón Deambulador
5617	Mago oscuro Deambulador
5618	Bandido Deambulador
5623	Asesino Deambulador
5624	Guardián de Entrañas
5634	Rapsodio Machacacanillas
5635	Falstad Martillo Salvaje
5636	Maestro de grifos Garracha
5637	Roetten Rocamartillo
5641	Takata Hoja de Acero
5642	Vahlarriel Destripademonios
5667	Venya Martmani
5676	Abisario invocado
5677	Súcubo invocado
5688	Tabernero Renee
5694	Sumo Hechicero Andromath
5695	Vance Bajopenumbra
5709	Sombra de Eranikus
5710	Jammal'an el Profeta
5752	Cabo Melkins
5753	Martha Forza
5759	Enfermera Neela
5766	Cachorro de la sabana
5769	Archidruida Hamuul Runatótem
5770	Nara Bravacrín
5775	Verdan el Eterno
5814	Tabernero Thulbek
5839	Geólogo Hierro Negro
5844	Esclavista Hierro Negro
5846	Capataz Hierro Negro
5854	Gólem de guerra pesado
5855	Elemental de magma
5857	Lavaraña abrasadora
5858	Lavaraña superior
5875	Ojo sangriento de Gan'rul
5878	Thun'grim Vistafuego
5887	Canaga Clamatierras
5888	Vidente Pluma de Cuervo
5891	Manifestación de tierra menor
5892	Searn Guardafogo
5895	Manifestación de agua menor
5899	Salmuera
5901	Islen Vident'aqua
5905	Prate Vidente de las Nubes
5906	Xanis Tejedor de Fuego
5908	Bruto Dogran
5911	Bruto Logmar
5912	Dragón feérico descarriado
5938	Uthan Aguasmansas
5939	Vira Pezuña Joven
5952	Bruto del cubil
5953	Bruto de Rajacieno
5974	Ogro Fauzatroz
5976	Tosco Fauzatroz
5977	Destructor Fauzatroz
5978	Brujo Machacamiedo
5982	Destripador negro
5984	Hiena risitas hambrienta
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
6020	Valvababosa Makrura
6031	Tormus Forjahonda
6073	Infernal abrasador
6087	Centinela de Astranaar
6114	Muren Pico Tormenta
6115	Guardia maldito
6116	Aparecida Altonato
6117	Exanimato Altonato
6120	Llago Llavenegra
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
6272	Tabernero Janene
6287	Radnaal Tejecrín
6290	Yonn Corte Profundo
6291	Balthus Cazarrocas
6294	Krom Brazorrecio
6297	Kurdram Rocamartillo
6300	Elisa Mano de Acero
6301	Gorbold Mano de Acero
6306	Helene Desollapelambres
6375	Hipogrifo Tronatesta
6382	Jubahl Buscadáver
6389	Guardia de la Muerte Podrig
6390	Ulag el Cuchillero
6394	Ruga Tótem de Ira
6410	Orm Pezuñapétrea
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
6518	Rondador Tar
6521	Llamarada viviente
6549	Demonio del orbe
6550	Oleada de maná
6553	Atracador Gorishi
6555	Tunelador Gorishi
6577	Bingles Pimpampum
6579	Shoni el Shilenshioso
6626	"Desplumado" Johnson
6669	El Trillomajareitor 4100
6670	Ebanista de los Páramos de Poniente
6727	Tabernero Brianna
6734	Tabernero Hogartufa
6735	Tabernero Saelienne
6736	Tabernero Keldamyr
6737	Tabernero Shaussiy
6738	Tabernero Kimlya
6739	Tabernero Bates
6740	Tabernera Allison
6741	Tabernero Norman
6746	Tabernera Pala
6747	Tabernero Kauth
6774	Falkhaan Isenzancas
6777	Zan Sivadento
6782	Manit Dentafonte
6788	Madre del cubil
6790	Tabernera Trelayne
6791	Tabernero Wiley
6806	Tannok Martilloescarcha
6807	Tabernero Skindle
6868	Jarkal Musgofusión
6928	Tabernero Grosk
6929	Tabernero Gryshka
6930	Tabernero Karkul
6946	Renzik "Cuchillo"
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
7440	Vigilante del cubil Nevada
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
7506	Mago sangriento Lynnore
7523	Altonato sufrido
7524	Altonato angustiada
7564	Marin Tragonublo
7572	Héroe caído de la Horda
7583	Roxio
7623	Comandante de envíos Ruag
7668	Sirviente de Razelikh
7669	Vasallo de Grol
7670	Sirviente de Allistarj
7671	Vasallo de Sevine
7714	Tabernera Byula
7724	Perito jefe Picoflojo
7725	Asaltante Tótem Siniestro
7726	Naturalista Tótem Siniestro
7727	Chamán Tótem Siniestro
7729	Espíritu de Kirith
7730	Bruto Espolón
7731	Tabernero Jayka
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
7775	Gregan Vomitabrebaje
7776	Talo Pezuñahendida
7784	Robot mensajero OOX-17/TN
7795	Hidromántica Velratha
7800	Mekigeniero Termochufe
7801	Gilveradin Cazasol
7802	Galvan el Antiguo
7806	Robot mensajero OOX-09/TI
7807	Robot mensajero OOX-22/FE
7825	Oran Contorpiente
7826	Embajador Ardalan
7854	Jangdor Zanco Veloz
7855	Pirata del Mar del Sur
7856	Filibustero del Mar del Sur
7857	Portuario del Mar del Sur
7858	Aventurero del Mar del Sur
7865	Avizor Martillo Salvaje
7875	Hadoken Zanco Veloz
7877	Latronicus Lanzaluna
7878	Vestia Lanzaluna
7879	Quintis Jonguja
7880	Ginro Mechogar
7882	Jefe de seguridad Silvaina
7884	Fraggar Mantrueno
7885	Maestra de batalla Látigo de Ira
7886	Encantadora Látigo de Ira
7900	Ángelas Brisaluna
7907	Daryn Brisela
7916	Erelas Cieloámbar
7918	Vigía de piedra de Norgannon
7937	Alto Mecachifle Mekkatorque
7939	Centinela Plumaluna
7941	Mardrack Fonverde
7954	Binjy Plumasilba
7955	Milli Plumasilba
7956	Kindal Tejeluna
7957	Jer'kai Tejeluna
7975	Protector de Mulgore
7995	Sacerdotisa Vil Hexx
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
8385	Mura Runatótem
8390	Químico Cuely
8392	Piloto Xiggs Luzfusil
8393	Thersa Son del Viento
8396	Centinela Dalia Filosol
8416	Félix Rayaullido
8417	Arqueólogo moribundo
8418	Fala Ventsalvia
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
8564	Especialista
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
8879	Historiador Real Archesonus
8923	Panzor el Invencible
8929	Princesa Moira Barbabronce
8931	Tabernera Heather
8957	Pardo Zarpira
8961	Devastador Zarpayel
8983	Señor Gólem Argelmach
8997	Gershala Noctusurro
9018	Alto Interrogador Gerstahn
9019	Emperador Dagran Thaurissan
9024	Piromántico Fruto del Saber
9033	General Forjainquina
9041	Guarda Stilgiss
9056	Finoso Virunegro
9077	Señor de la guerra Dientegore
9079	Hierofante Theodora Mulvadania
9082	Thal'trak Colmorgullo
9087	Bashana Runatótem
9116	Eridan Vientoazul
9136	Sha'ni Colminilludo
9156	Embajador Latifuego
9165	Pterrordáctilo volantón
9166	Pterrordáctilo
9167	Pterrordáctilo demenciado
9196	Alto Señor Omokk
9217	Señor Magus Cumbrerroca
9218	Señor de batalla Cumbrerroca
9219	Carnicero Cumbrerroca
9236	Cazador de las Sombras Vosh'gajin
9237	Maestro de guerra Voone
9272	Chispik Nilminer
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
9501	Tabernero Abegwa
9502	Falange
9516	Lord Pesadilla
9525	Valiente Librevento
9528	Arathandris Cielargente
9529	Maybess Brisafluvial
9536	Maxwort Suprandor
9543	Ribbly Llavenrosca
9560	Mariscal Maxwell
9562	Helendis Rivacuerno
9563	John Andrajoso
9565	Mayara Alasol
9568	Señor Supremo Vermiothalak
9596	Bannok Hacha Macabra
9616	Laris Cadenartida
9618	Karna Tripirrem
9619	Abrecaminos Torwa
9623	Memo 01
9660	Agnar Domabestias
9736	Intendente Zigris
9778	Incendiario flamante
9779	Furibundo flamante
9816	Piroguardián brasadivino
9878	Bestia entrópica
9879	Horror entrópico
9997	Spraggle Habitus
10036	Déspota Murelecho
10079	Valiente Lunasta
10080	Sandarr Asaltadunas
10081	Ánima de polvo
10090	Belia Tronagranito
10118	Nessa Cantosombrío
10136	Químico Fuely
10158	Lechúcico lunar
10160	Lechúcico lunar enfurecido
10181	Lady Sylvanas Brisaveloz
10267	Tinkee Vaporio
10278	Thrag Pezuñapétrea
10301	Jaron Tallapiedras
10303	Ventisca Pezuña Umbría
10304	Aurora Llamacielo
10305	Umi Risitas
10306	Trull Fallarruina
10307	Médico bruja Mau'ari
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
10507	El Devorador
10508	Ras Murmuhielo
10509	Jed Observarrunas
10516	El Imperdonable
10537	Vigiarrisco Cuernolargo
10539	Hagar Relampafauce
10556	Peón vago
10558	Cantachimeneas Forresten
10596	Madre Telabrasada
10605	Médico Escarlata
10638	Kanati Nubegris
10645	Thalia Pielámbar
10646	Lakota Son del Viento
10665	Boticario de segunda Holland
10667	Cromi
10668	Cadáver apaleado
10696	Defensor de Refugio de la Zaga
10717	Parásito temporal
10720	Asesino Galak
10737	Shi-Rotam
10738	Gran Jefe Nevada
10739	Mulgris Riohondo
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
10927	Marlene Sendaroja
10941	Wizlo Rodabrillante
10997	Maestro cañonero Willey
11016	Arko'narin capturado
11019	Jessir Arcolunar
11020	Restos de Trey Forjaluz
11026	Duendy Ruedadentada
11028	Jemma Cambioveloz
11032	Malor el Fanático
11034	Lord Maxwell Neófitus
11036	Leonid Barthalomew el Venerado
11038	Custodio Alen
11039	Duque Nicholas Zverenhoff
11048	Víctor Tutor
11053	Suma Sacerdotisa MacDonnel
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
11106	Tabernero Sikewa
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
11406	Sumo Sacerdote Rohan
11486	Príncipe Tortheldrin
11487	Magistral Kalendris
11488	Illyanna Roblecuervo
11489	Tendris Alabeo
11490	Zevrim Pezuñahendida
11492	Alzzin el Formaferal
11501	Rey Gordok
11516	Depositario Fauces de Madera
11517	Ogglesílex
11518	Jergosh el Conjurador
11520	Taragaman el Hambriento
11555	Monóculo de Gorn
11559	Necromántico paria
11561	Devastador no-muerto
11562	Reptador Golpeseco
11596	Smeed Mezclatornillos
11610	Kirsta Sombraprofunda
11611	Hidalgo Durgen
11613	Cazador Radley
11622	Traquesangre
11624	Taiga Melenasabia
11629	Jessica Rutagrana
11681	Deforestador de la Horda
11682	Bruto de la Horda
11683	Chamán de la Horda
11697	Mannoroc Latiguez
11711	Centinela Aynasha
11718	Sar Ojomarrón
11740	Artillero de arrastre
11741	Triturador de arrastre
11744	Sirocoso
11746	Estruendor del desierto
11754	Meggi Rocaliz
11755	Harlo Contorecio
11802	Dendrite Rafagaestelar
11806	Centinela Onaeya
11807	Tristane Pietrasombra
11821	Darn Ganchagarra
11856	Kaya Patatleta
11857	Makaba Patatleta
11858	Grundig Nube Negra
11860	Ligaterra Maggram
11864	Tammra Campovento
11872	Myranda la Fada
11877	Roon Bravacrín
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
11937	Guardia del portal demoníaco
11957	Gran espíritu felino
12046	Gor'marok el Devastador
12144	Espíritu de Garraluna
12160	Centinela de Cañada Umbría
12178	Druida torturado
12179	Centinela torturada
12196	Tabernero Kaylisk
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
12576	Grish Largocamino
12696	Senani Truenozón
12724	Pixie
12737	Mastok Sibilante
12738	Nori Rumborgullo
12818	Ruul Pezuña Nevada
12837	Yama Pezuñablanca
12856	Avanzado de Vallefresno
12863	Corredor Grito de Guerra
12877	Ertog Colmillorrabioso
12896	Centinela Ala de Plata
12897	Guerrero Ala de Plata
12903	Guardia del Hachazo
12920	Doctor Gregory Víctor
12940	Vorsha la Azotadora
13076	Montaraz de Dun Morogh
13085	Myrokos Silenforma
13155	Agente Mortacechador
13220	Layo Estrella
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
14624	Maestro herrero Cremación
14626	Capataz Scrange
14627	Hansel Manospesadas
14634	Capitán de vigía Lolo Zancalarga
14637	Zorbin Ventipnotizador
14640	Gigante del Acantilado machacado
14723	Mistina Escudacero
14725	Raedon Levantapolvo
14728	Rumstag Zangenio
14730	Vigilante Sañadiente
14736	Primigenia Cuernorroto
14737	Herrero Esco
14739	Místico Yayo'jin
14740	Katoom el Pescador
14741	Cazador Markhor
14743	Jhordy Mantoforja
14757	Cuernorroto mayor
14828	Gelvas Roñas
14842	Melnan Rocanegra
14843	Kruban Filoscuro
14990	Emisario envilecido
15105	Emisario Grito de Guerra
15106	Emisaria Lobo Gélido
15165	Modista Jonti
15170	Rutgar Glifoforma
15171	Frankal Petraponte
15181	Comandante Mar'alith
15183	Geóloga Trotuina
15187	Emisario Cenarion Lunajade
15188	Emisario Cenarion Pezuñanegra
15189	Beetix Castaneo
15190	Noggle Castaneo
15191	Clamavientos Cuernorgullo
15194	Ermitaño Ortell
15201	Flamatracador Crepuscular
15215	Maestra Natalia Mar'alith
15270	Huum Bravacrín
15306	Bor Bravacrín
15350	Belisario de la Horda
15351	Brigadier general de la Alianza
15466	Esbirro de Augurio
15692	Secuestrador Hierro Negro
16014	Mux Cazamaná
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
205729	Boarton Sombratótem
212753	Alma torturada
214529	Petrantorcha valiente
215655	Illari Plumaocaso
217957	Cruzado Escarlata asesinado
218160	Aeonas el Reivindicado
218229	Capitana Aransas
221269	Maseara Lunaotoñal
221587	Aeonas el Reivindicado
222478	Centinela Keldara Filosol
222856	Tótem raro
222857	Tótem raro
229018	Cadáver de enano en descomposición
235906	Anciana Parterrama
236573	Portero Gruñefuria
236867	Robaalmas Legashi
236874	Alzainferno Legashi
236876	Guardanegro Legashi
239822	Comandante Cantocertero
239831	Saria Lunajusta
240482	Berdun Riscobrebaje
243855	Toron Pezuña Rocosa
244425	Matriarca Pielcorteza
244517	Sefira Brilloeterno
244808	Aramis Manomartillo
246016	Enigma Arcano
246143	Paladina aterrorizada
246152	Shari Fontana
246344	Alodan el Esperanzado
246389	Hilda la Rompedora
247126	Atrexis el Caballero de la Tumba
247226	Kelsey Abisal
247264	Emisario Jacques
247449	Tomo de invocación sin'dorei
248367	Jacinto
248395	Arbusto corrupto
248415	Tordrin Hojadusta
248709	Cortezahendida
248755	Lumina Vientocantor
249052	Barbamarchita
249228	Desollacarne saqueador
249229	Centinela guardia vil
249235	Kaylaena Susurro Primaveral
249237	Centinela eterno
249247	Soldado olvidado
249363	Yala Cazavientos
249549	Fenwick Muellealterno
249551	Cultor Endrino
249713	Niña extraña
249853	Tradicionalista Nok
249968	Hnaz Flamerrada
250282	Vidente Anca Vil
250283	Atacante Anca Vil
250539	Aprendiz de paladín
250541	Aprendiz de paladín
250873	Vuldren juvenil
250874	Vuldren alfa
250926	Ursera escuálido
250927	Ursera ventosombra
250929	Ensamblaje de ciclón averiado
250937	Ursera carroñero
251096	Espíritu amargo
251143	Vientos arremolinados
251145	Bruto Al'Aketh
251160	Convertido Al'Aketh
251166	Manifestación de tierra menor
251169	Mosca de cirro molesta
251261	Matriarca hipogrifo
251284	Protector hipogrifo
251291	Hipogrifo joven
251320	Campesino
251361	Rorian el Buscadía
251362	Ailee Corazón Lejano
251363	Dalia la Coleccionista
251366	Aetheen de los Vendavales
251368	Elatrell Plumaligera
251371	Falorne Trombaviento
251373	Xyton Ventargento
251374	Formavientos Boro
251376	Tai'ree Vista Lejana
251379	Dorii Susurro Brillante
251389	Akeri Hoja Umbría
251402	Mosca de cirro soldado
251404	Reina mosca de cirro
251448	Neófito Al'Aketh
251451	Emboscadora Al'Aketh
251487	Ventaari Deseo Claro
251493	Capitán McManus
251523	Condestable Aonda
251662	Relámpago viviente
251676	Hueco ventoso
251684	Ermitaño extraño
251707	Zancavendavales malhumorado
251727	Saltanubes
251902	Illaya Ventámbar
251903	Rathiril Lanzasol
251904	Sania Torrenteplata
251905	Zerril Brisaleve
251906	Teeri Bonviento
251913	Aedi Tripleforjado
251918	Bandido de las Tierras Altas
251964	Maestra del acero Ren
251968	Ayessa Cantoalba
251991	Taleen Pañobrillante
251992	Fenn Buentiempo
251993	Indari Vetasol
252063	Guardián del cubil Muertobosque
252068	Clamatormentas Al'Aketh
252085	Archimaga Celindra
252095	Hanaa Brisanoche
252096	Nutrevil Muertobosque
252116	Totémico Muertobosque
252155	Pacificador Vaaniel
252172	Danarii Velobramido
252359	Lotheluum Brisa Estelar
252373	Anathamaas Vientoéter
252377	Seena Rompecielos
252378	Yorana Juncoventoso
252382	Sessaria Caminante del Cielo
252383	Valennia Puñotormenta
252389	Quel'ana Prestovendaval
252448	Alvarion Campovento
252475	Elaadrin Vendaval del Atardecer
252476	Talaanis Cantosombrío
252664	Rastreatormentas Al'Aketh
252665	Soldado de a pie Al'Aketh
252666	Comandante Belguilos
252762	Guardián Al'Aketh
252763	Clamaespíritus Al'Aketh
252764	Sacerdote del cielo Al'Aketh
252765	Maestro del acero Al'Aketh
252767	Guardia de honor Al'Aketh
252800	Aamelia Campovento
252802	Bandido hambriento
252863	Ferauu el Cachiporra
252875	Bandido secuaz
253002	Fillion Brisallama
253004	Iaadaria Vientoamargo
253092	Alba Lunajusta
253204	Dondallion Susurravientos
253279	Alba Lunajusta
253282	Cría de chilladora
253283	Matriarca chilladora
253284	Fillion Brisallama
253285	Fillion Brisallama
253372	Cultor muerto
253395	Ozwin Ferropiñón
253431	Cautivo Gelkis
253446	Huesos descarnados
253471	Mordent Sombrapar
253511	Saqueador Al'Aketh
253524	Nómada Lomopelo
253525	Tejespina Lomopelo
253526	Rompecráneos Lomopelo
253527	Kog'thug el Valiente
253576	Hyusaa Brisa Presta
253590	Valennia Puñotormenta
253782	Atacante Al'Aketh
253844	Valennia Puñotormenta
254078	Tom "Mediopez" Wilson
254082	Aarnor Choquevendaval
254084	Elayaa Vientoalivio
254089	Coriella Brisa Calmada
254131	Señor del cielo Omnuron
254151	Vayn Miraluna
254283	Explorador desterrado
254284	Maleante desterrado
254294	Mago de la Orden Eminente
254296	Chamán Formavientos
254344	Endaria Brumavista
254345	Syriel Nochelluvia
254411	Quel'dora Prestovendaval
254501	Rama de árbol
254588	Reptador Canzalvaje
254596	Sanador Al'Aketh
254626	Asesino Al'Aketh
254644	Kit de supervivencia personal
254674	Ánima del bosque
254915	Thisalee Cuervo
255009	Veterano de la Tercera Guerra
255038	Veterano de la Tercera Guerra
255151	Rhylin Espinapiedra
255191	Veterano de la Tercera Guerra
255305	Veterano de la Tercera Guerra
255486	Historiador Biraxas
255534	"Malabrisa" Bennic
255597	Padre Tuttle
255678	Quolga la Sabia
255685	Solsticio
255771	Susurropelaje
255829	Puñotorta
255830	Tormenta malévola
255894	Tabernera Zizplink
255897	Friz Chispachás
255898	Oráculo múrloc
255940	Donaal Brisabaja
256083	Riaani Brisanoche
256108	Aullador ventosombra
256247	Belathaan Deseo Claro
256250	Tormenta viviente
256359	Zahorí de Dalaran
256383	Mozo de labranza de Campoarroyo
256507	Belann Vientomadera
256618	Chamán Formavientos
256619	Mago de la Orden Eminente
256626	Fennar Melenamusgo
256627	Anciano Zarpaniebla
256629	Dala Faucejusta
256646	Osi Zarpaniebla
256650	Anciano Parlapino
256657	Kreza Espinoscura
256660	Thobon Saviazarpa
256675	Tabernera Toka
256801	Guerrero múrloc
256809	Venado de Hyjal depredador
256831	Aprendiza Claire
256935	Malduko Crujenubes
256966	Sacerdote del cielo Aanders
256996	Guerrero Al'Aketh
257006	Nyalah Brillofuego
257018	Naleeia Coseandrajo
257019	Nyassa Prestobrebaje
257020	Nasalanna Vientocantor
257021	Halassa Brisafronda
257022	Messana Ventoblasón
257024	Mendalass Coseandrajo
257065	Misionero Jasaan
257446	Teo Mazotormenta
257521	Aprendiz de la Orden Eminente
257532	Vidente novato Formavientos
257551	Valreaa Valleviento
257554	Halaan Ojo de Halcón
257591	Ashe Salámbar
257595	Maestro de barracones Harlan
257597	Bruegs Prendecirios
257655	Guardia de la Muerte Billmuth
257663	Guardia de la Muerte Falgan
257753	Cuervo curioso
257808	Braldir Mantoceniza
257861	Almirante Lamora
257901	Bucanero de Estemar
257910	Mosquetera de Estemar
257915	Asaltante de Estemar
257916	Bombardera de Estemar
257926	Explorador de Farholde
257944	Elegael Pataespina
258023	Sargento Riftan
258031	Neza Sangrocico
258098	Eldrun Rompetormentas
258113	Ingrid Montocre
258130	Jorel Vientocantor
258134	Naaleos Hojasusurro
258573	Oráculo Aletalodo
258574	Guerrero Aletalodo
258697	Granjero Elbrim
258785	Suma sacerdotisa Mims
259012	Ealaane Caminanimbo
259023	Veyric Tronador
259046	Crocolisco de agua dulce
259058	Chamán Formavientos
259060	Mago de la Orden Eminente
259084	Denaaris Vendaval Estelar
259118	Muln Furiatierra
259119	Alaana Caminatormentas
259254	Caballo perdido
259352	Vigía Cornelius
259377	Guardia de la Muerte herido
259433	Zelote mancillado
259434	Bracero mancillado
259611	Guardia de la Muerte Baldren
259620	Lumina Vientocantor
259875	Jefe Rugeprofundo
259897	Viejo Ojofuego
259961	Maestro de los muelles Silbazumbido
259962	Fimbo Grasas
260070	Bertrand Frente Recia
260080	Ember Filosusurro
260101	Aprendiz de paladín
260231	Argo Silbasalobre
260383	Sargento Ulka
260390	Capitán Doblamoneda
260405	Maestro de los muelles Vaporchispa
260422	Acólita cinérea
260428	Rondador sombravalle
260430	Místico sombravalle
260431	Rondador sombravalle
260432	Místico sombravalle
260440	Brashann Penaoscura
260540	Jasper Piñoalterno
260661	Suma Melenamusgo
260825	Phoebe Cimapluma
261367	Terry Tragolargo
261529	Sable de hielo de montar a rayas
261578	Sable de la noche de montar a rayas
261579	Sable de hielo de montar moteado
261711	Bruto potenciado
262031	Hermana Rowland
262037	Murciumbrío cacareador
262169	Ritualista Crepuscular
262560	Hana Pezuñaluz
263089	Tessa Albabrillante
263113	Myriaal Brumapaso
263120	Gray Albabrillante
263394	Bethra'zel el Flojo
263399	Sam Zarzaparrilla
263406	Elaena Susurrolunar
263445	Mayena Abretierra
263613	Hermano Lowley
263615	Krek el Nocivo
263664	Raan Vientosalvaje
263757	Lanzavil
264072	Yorn Tótem Siniestro
264078	Sutara Acechaprados
264079	Prole altopenumbra
264082	Madre de linaje Valraxx
264083	Soldado altopenumbra
264287	Cuidador de zancavendavales
264306	Babosa de ceniza vil despierta
264508	Mensajera Endrina
264570	Adepta Endrina
264936	Videnterra Farsen
265375	Veterano de la Tercera Guerra
265472	Sable del alba rayado de montar
265675	Mago de la Orden Eminente
265756	Genn Buentiempo
265810	Kaga Pezuña Salvaje
265811	Lyreena Hoja Umbría
265812	Eleanor Tembleque
265813	Eric Martillo Radiante
265862	Enho Pezuñarruna
265866	Trigg Ferramán
266508	Sargento Danneth
266524	Teniente Connar
266593	Sargento Danneth
266803	Quintus Valvano
266849	Rondador crestasombra
266850	Trepador crestasombra
267006	Neófito oscuro
267008	Leonid Barthalomew el Venerado
267109	Galvinquam Hojaser
267113	Tuétanis
267182	Ve'han Agarragarfa
267214	Va'xug Fuegoinquina
267216	Kodo blanco de montar
267226	Kodo gris de montar
267227	Kodo marrón de montar
267291	Raptor esmeralda de montar
267297	Raptor turquesa de montar
267298	Raptor violeta de montar
267299	Lobo marrón de montar
267300	Lobo feroz de montar
267301	Lobo maderero de montar
267302	Lobo negro de montar
267304	Zancavendavales empíreo
267305	Zancavendavales tormentoso
267306	Zancavendavales umbrío
267354	Caballo esquelético negro
267357	Caballo esquelético rojo
267358	Caballo esquelético azul
267364	Caballo esquelético marrón
267439	Guardia apocalíptico Xarkul
267473	Carnero marrón
267474	Carnero blanco
267475	Carnero gris
267525	Wizzik Polvoburbuja
267674	Caballo marrón
267677	Yegua zaina
267683	Mecazancudo rojo
267684	Mecazancudo verde
267687	Mecazancudo azul
267688	Mecazancudo sin pintar
268168	Lisbael Cimapluma
268313	Semental negro
268314	Caballo marrón
268316	Yegua zaina
268425	Ranath Zancanoche
268511	Redactor de manifiestos Philmor
268557	Olana Pezuña Reluciente
268592	Olariaan Ardeveloz
268622	Soldado invasor
268623	Saqueador indignado
268679	Blandón de la Llama eterna
268762	Blandón de ofrendas
268765	Tótem emanador de lava
268925	Mensajera elfa de la noche
268992	Zimmix Escupechispa
269068	Eylah Solecuerno
269075	Leopardo de la nieve merodeador
269127	Imagen de la archimaga Modera
269153	Montaraz Ylva
269175	Hierba carnívora
269185	Partecabezas
269730	Destrero resucitado
270054	Tove Rocarroja
270191	Cielonata caída
270201	Camorrista Al'Aketh
270263	Clarividente Maret Atiendefuego
270438	Mortacechador Masoj
270459	Alfina Miradanocturna
270637	Howin Plumamable
270667	Sacerdote de Farholde
270723	Drazzit Gotera
270727	Gizzix Gluglú
270844	Sylessa Susurro del Anochecer
271167	Guardia Jameson
271346	Infiltrado Faucedraco
271348	Vinculador de almas Faucedraco
271351	Reivindicador Faucedraco
271373	Dragauro subyugado
271481	Elemental de fuego renegado
271546	Montaraz Gretchen
271613	Abominación a medio hacer
271961	Renegado atrapado en telarañas
271968	Aventurero renegado
272054	Avatar de Saeyleenan
272096	Tejemadera contaminada
272203	Perith Pezuña Tempestuosa
272633	Nuara Tiemblapezuña
273017	Fendaal Piedraviento
273127	Finaida Perforatierra
273967	Mensajero de la Orden Eminente
274734	Yiyo Andanoche
274834	Siempreterno
274844	Culli Brisaprimavera
274845	Pallwick Ligahuesos
274868	Gabbel Quiebravientos
274873	Vaelgrim, herrero de batalla
274912	Relreo Luzardiente
274916	Guardia de la muerte vigilante
274930	Lyvia Tormensón
275103	Guardia de la muerte veterano
275437	Déspota oscuro
275657	Heglan Ojoumbrío
275683	Centinela Eralya Sombra de Hoja
275744	Centinela Lynessa Florocaso
275767	Herak el Saqueador
275789	Malah Ventolongo
275954	Bareth Piedra del Alba
276003	Elemental de hielo menor
276110	Caballero Doliente
276170	Belanaa Velovento
276171	Oura Giratormentas
276215	Déspota del Kirin Tor
276401	Protector del pilón naciente
276415	Guardián Formaviento
276416	Elementalista Formaviento
276730	Sable de la Tempestad veloz
276731	Sable de la Niebla veloz
276732	Sable de Hielo veloz
276737	Carnero gris veloz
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
277402	Xephos Lefarsi
277723	Jaekal Tirovendaval
278116	Adem Cimasón
]]
ns.NAMES.o_loc = [[
31	Estatua de león antigua
33	Cofre cerrado
34	Jarra antigua
35	Baúl del Capitán
36	Barril roto
47	Se busca: Teniente Fangore
55	Un cadáver medio comido
56	Cadáver de Rolf
59	Montón de tierra
60	Se busca: Gath'Ilzogg
61	Una tumba erosionada
68	Cartel de Se busca
76	Una jarra vacía
256	SE BUSCA
257	Barril sospechoso
259	Barril semienterrado
261	Cajón dañado
269	Barril de Cerveza del Trueno custodiado
270	Barril de Cerveza del Trueno sin vigilar
287	Documentos de Bookie Herod
288	Caja fuerte de Bookie Herod
711	¡Se busca!
1561	Cajón sellado
1585	Carga explosiva
1593	Barco cargado de cadáveres
1599	Tumba poco profunda
1609	Catapulta Faucedraco
1627	Caja de Dalaran
1721	Cadena con bola de preso
1722	Cadena con bola de preso
1728	Alfombra polvorienta
1738	Documentos de Hermandad
1739	Documentos del Sindicato
1740	Documentos del Sindicato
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
2555	Pergamino enmohecido
2556	El tesoro de Cortello
2652	Cadáver de Ebenezer Herrumbra
2688	Piedra angular
2701	Fragmentos iridiscentes
2702	Piedra de Vínculo Interior
2703	Tumba de Aterratrols
2704	Alijo de explosivos
2713	Tabla de Se busca
2734	Cofre con marcas de agua
2868	Mapa arrugado
2875	Esqueleto de enano maltrecho
2908	Cajón de provisiones sellado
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
6751	Planta extraña con frutos
6752	Planta extraña con frutos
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
19030	Túmulo de porquería
19594	Ventura y Cía. Copter Pad
19599	Reserva del Cubil del Espolón
19901	Círculo de Encarcelamiento
20352	Círculo de Encarcelamiento
20359	Huevo de Onyxia
20805	Planes vigilados de Rizzle
20985	Porquería blanda
20992	Escudo negro
21015	Huellas pezuñales
21016	Huellas pezuñales
21042	Identificación de guardia de Theramore
24776	Lápida de Yuriv
32569	Caja fuerte de Galen
35251	Cofre de Karnitol
50961	Cofre de Malem
61934	Blandón de la Llama Latente
61935	Válvula reguladora
61936	Válvula de control de combustible
102986	Montón Ju-Ju
112888	Estantería polvorienta
112948	Caja fuerte de Intrepid cerrada
113791	Blandón de Siemprefuente
138492	Fragmentos de Myzrael
138498	Templo de la Fuente de la Luna
141980	Arcón espectral
142122	Cartel de Se busca
142127	El secreto de Rin'ji
142151	Barril selllado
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
144071	Archivos de Vallealto
144072	Notas de Vallealto
144073	Informe de Vallealto
148498	Altar de Suntara
148503	Punto caliente de la Cresta del Penacho en Llamas
148504	Una lápida llamativa
149025	Blandón de centinela
149030	Blandón de centinela
149031	Blandón de centinela
149032	Blandón de centinela
149047	Antorcha de retribución
149502	Tesoro del Vuelo Negro
150075	Cartel de Se busca
151286	Tomo de invocación Kaldorei
153556	Reliquia Thaurissan
156561	Cartel de Se busca
160840	Montículo de tierra blanda
161504	Un paquetito
161505	Una balsa estropeada
164909	Restos de un bote de remos
164953	Mochilas de piel grandes
164954	Vaina de Zukk'ash
164955	Torreta de cristal norte
164956	Torreta de cristal oeste
164957	Torre de cristal Este
173265	Banco de madera
174682	Cuidado con Pterrordax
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
177491	Barril de termitas
177667	Pergamino roto
177675	Túmulo de porquería
177786	Cofre de Rackmore
177787	Cuaderno de bitácora de Rackmore
177904	Cartel de Se busca: Besseleth
177929	Túmulo de Gaia
178090	Tumba de Marla
179827	Se busca/Desaparecido/Objetos perdidos
179913	¡A las armas!
180448	Cartel de Se busca: Pinzamorten
406918	Bolsa de mensajero
409289	Orbe extraño
409311	Lanza de Mannoroth
409315	Orbe destrozado
410369	Escondite secreto
415106	Restos carbonizados
415107	Restos carbonizados
417072	Tablón claveteado
417353	Hoguera apagada
418855	Alijo de botín de Illari
423703	Martillo de guerra roto
424005	Basura de bolsillo
424006	Cartera enrollada a toda prisa
424007	Figurilla tallada
424010	Tablón claveteado
424012	Túmulo de barro
441061	Grabado deteriorado
456682	Meca semienterrado
456685	Trampilla de acceso
457056	Bolsa roja
459259	Brazo mecánico
462236	Arcón misterioso
506307	Caldera Legashi
527828	Morral de Saria
556628	Documentos de la Hermandad
556669	¡Peligro!
556670	SE BUSCA
563442	Rastros kóbold
566037	Restos carbonizados
577959	Pilón Shen'dralar
581820	Saco de dormir polvoriento
581822	Bolsa manchada de sangre
581918	¡SE BUSCA!
610954	Recompensa disponible: ¡Vulgara el Insaciable!
613848	Alijo de batalla
619896	Santuario olvidado
625582	Tesoro de Fuzzle
628948	¡SE BUSCA!
629761	Pellejo pintado
630696	Catapulta Faucedraco
630887	Libro de contabilidad de Ventura y Cía.
645153	Piedra de ofrendas
645164	¡SE BUSCA!
645166	¡SE BUSCA!
649051	Se busca: Incinerador Gar'im
650234	Piñón suelto
651262	Tumba anónima
651409	Tumor corrupto
652438	Talla
652449	Montón de huesos
654121	Vaina bordada
654126	Ancla desgastada
654846	Diario perdido
654925	Diario perdido
656157	Baúl de la Hermandad
656786	Restos de trol
656789	Cajón de transporte perdido
656815	Ropero viejo
658115	Cajón de transporte perdido
658116	Cajón de transporte perdido
658117	Cajón de transporte perdido
660739	Fuego ritual
660964	Paquetes extraviados
661516	Suministros arramblados a fondo
661778	Estatua de Malorne
665289	Caja de herramientas de pesca abandonada
668183	Buscarrutas Argenta
669176	Colgante de media luna resplandeciente
671518	Libro de hechizos andrajoso
672330	Armamento Faucedraco
673378	Corteza de árbol de oráculo
697118	Formación de piedras de viento
707249	Se busca
710894	Estante
]]
