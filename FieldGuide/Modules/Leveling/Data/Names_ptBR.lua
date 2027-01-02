-- Names of quests, creatures and objects (ptBR), the game's own. From Polestar's name tables (see Licences/CREDITS.txt).
if GetLocale() ~= "ptBR" then return end
local ns = select(2, ...).Leveling.module
ns.NAMES.q_loc = [[
2	Garra de Garraguda
5	A barriga roncante de Medrisco
6	Recompensa por Garrick Patatenra
7	Limpeza no acampamento dos kobolds
8	Palavra de ladino
9	Campos mortais
10	Um sonho de voltar vivo pra cidade
11	Caçando gnolls
12	A Milícia do Povo
13	A Milícia do Povo
14	A Milícia do Povo
15	Investigue a Serra do Eco
18	Irmandade dos Ladrões
20	Ameaça dos Rochas Negras
21	Escaramuça na Serra do Eco
22	Empadão de Fígado de Goretusco
23	Pata de Ursangous
24	Cabeça de Shadumbra
25	Paralisação nas Torres de Pedra
26	Uma lição a aprender
27	Uma lição a aprender
28	A prova do lago
29	A prova do lago
30	Missão do leão marinho
31	Forma aquática
32	A ascensão dos silitídeos
33	Só louco não come lobo
34	O penetra
35	Mais preocupações
36	Ensopado de Cerro Oeste
37	Encontre os guardas perdidos
38	Ensopado de Cerro Oeste
39	O relatório de Tomás
40	Perigo anfíbio
45	Descubra o destino de Rodolfo
46	Barbatanas de molho
47	Trocando Pó de Ouro
48	Doce âmbar
49	Doce âmbar
52	Proteja a fronteira
53	Doce âmbar
54	Apresente-se em Vila d'Ouro
55	Morbídio Vil
56	A Vigília Noturna
57	A Vigília Noturna
58	A Vigília Noturna
59	Armadura de pano e couro
60	Velas dos kobolds
61	Frete para Ventobravo
62	A Mina Vailafundo
63	Clamor da água
64	Herança esquecida
65	A Irmandade Défias
66	A lenda de Galvão
67	A lenda de Galvão
68	A lenda de Galvão
69	A lenda de Galvão
70	A lenda de Galvão
71	Apresente-se a Tomás
72	A lenda de Galvão
74	A lenda de Galvão
75	A lenda de Galvão
76	A Mina de Jaspe
77	Pega a joça!
78	A lenda de Galvão
79	A lenda de Galvão
80	A lenda de Galvão
81	Entrega de suco gami
82	Investigação no Covil Nóxio
83	Além do linho vermelho
84	...com a vontade de comer
85	O colar perdido
86	Juntando a fome...
87	Dentadouro
88	Princesa tem que morrer!
89	A ponte do Lago Plácido
90	Kebab Temperado de Lobo
91	A lei de Salomão
92	Gulache de Cristarrubra
93	Bolinhos de Caranguejo Crepuscular
94	Olho vigilante
95	A vingança de Noel
96	Clamor da água
97	A lenda de Galvão
98	A lenda de Galvão
99	A loucura de Arugal
100	O clamor da Água
101	O totem do castigo
102	A patrulha do Cerro Oeste
103	A chama não pode apagar
104	O mar não está para peixe
105	Adeus, Andorhal
106	Jovens amantes
107	Bilhete para Durval
109	Fale com Miguel Mantoforte
110	Análise de pedaços de inseto
111	Fale com a vovó
112	Coletando alga
113	Análise de pedaços de inseto
114	A fuga
115	Magia Sombria
116	Tempos de seca
118	O preço da ferradura
119	Fale novamente com Vervo
120	Mensagem para Ventobravo
121	Mensagem para Ventobravo
122	Escamas do ventre
123	O Coletor
124	Gnoll que ladra também morde
125	As ferramentas perdidas
126	O gnoll de Vila Plácida
127	O lago está para peixe
128	Recompensa pelos Rocha Negra
129	Almoço grátis
130	Visita à herborista
131	Narcisos para entrega
132	A Irmandade Défias
133	Boneco de carniçal
134	Ogros ladrões
135	A Irmandade Défias
136	O tesouro escondido do Capitão Albernaz
138	O tesouro escondido do Capitão Albernaz
139	O tesouro escondido do Capitão Albernaz
140	O tesouro escondido do Capitão Albernaz
141	A Irmandade Défias
142	A Irmandade Défias
143	Mensagem para Cerro Oeste
144	Mensagem para Cerro Oeste
145	Mensagem para Vila Sombria
146	Mensagem para Vila Sombria
147	Perseguição implacável
148	Suprimentos da Vila Sombria
149	Linha de Cabelo de Fantasma
150	Caçadores de murlocs
151	Pobre Velha Brancurinha
152	Há perigo na costa
153	Bandanas vermelhas de couro
154	Devolva o pente
155	A Irmandade Défias
156	Coleta de flores do mal
157	Entregue a linha
158	Suco de zumbi
159	Alguém pediu um suco?
160	Carta ao prefeito
161	Uma ameaça sombria à espreita
162	A ascensão dos silitídeos
163	Monte Corvo
164	Entrega para Noel
165	O eremita
167	Meu irmão...
168	Lembranças dos que se foram
169	Procura-se: Gath'Ilzogg
170	Uma nova ameaça
173	Worgens na floresta
174	Ora (direis) ouvir estrelas!
175	Ora (direis) ouvir estrelas!
176	Procura-se: "Hogger"
177	Ora (direis) ouvir estrelas!
178	A resposta de Teócrito
179	Provedores enânicos
180	Procura-se: Tenente Mordente
181	Ora (direis) ouvir estrelas
182	A caverna dos trolls
183	Caçando javali
184	Escritura do Taturana
185	Maestria em tigres
186	Maestria em tigres
187	Maestria em tigres
188	Maestria em tigres
189	Orelhas de Sanguescalpo
190	Maestria em panteras
191	Maestria em panteras
192	Maestria em panteras
193	Maestria em panteras
194	Maestria em raptores
195	Maestria em raptores
196	Maestria em raptores
197	Maestria em raptores
198	Suprimentos para o Recruta Turgo
199	Uma ameaça sombria à espreita
200	Contador Herodes
201	Investigue o acampamento
202	Coronel Kurzen
203	A segunda rebelião
204	Remédio do mal
205	Bruxaria trólica
207	O mistério de Kurzen
208	A grande caçada
209	Presas Rachacrânio
210	A cozinha de Krazek
211	Adeus, Andorhal
212	A festança é um prato que se come frio
213	Abordagem hostil
215	Segredos da selva
216	No meio do caminho tinha uma pedra... e um pelocardo...
217	Em defesa das terras do Rei
218	O diário roubado
219	Desaparecidos em ação
220	O clamor da Água
221	Worgens na floresta
222	Worgens na floresta
223	Worgens na floresta
224	Em defesa das terras do Rei
225	A velha lápide
226	Lobos nos nossos calcanhares
229	A filha sobrevivente
230	Acampamento do Noel
231	Amor de filha
232	Tarefa para a Boticária Zilda
233	Correio de Vale Cristálgida
234	Correio de Vale Cristálgida
235	A caçada do Vale Gris
237	Em defesa das terras do Rei
238	Tarefa para a Boticária Zilda
239	Ribeira d'Oeste precisa de ajuda!
240	Fale novamente com Medrisco
243	Trabalho de campo
244	Invasão de gnolls
245	Ameaças de oito patas
246	Avaliando a ameaça
247	Caçada do Vale Gris terminada
248	Vendo além
250	Uma ameaça sombria à espreita
251	Tradução da carta de Abercrombie
252	Tradução para Malaquias
253	A noiva do Embalsamador
255	Mercenários
256	PROCURA-SE: Chok'sul
257	Modéstia de Caçador
258	Desafio de caçador
261	No caminho Escarlate
262	O vulto sombrio
263	Em defesa das terras do Rei
264	Até que a morte nos separe
265	A busca sombria continua
266	Perguntas na estalagem
267	A ameaça dos troggs
268	Respostas a Noel
269	Em busca da sabedoria
270	A esquadra naufragada
271	A vingança de Vyrin
272	Missão do leão marinho
273	Suprimentos para o sítio
274	Uma ameaça sombria à espreita
275	Pústulas na terra
276	Patas pisoteantes
277	Tabu do fogo
278	Uma ameaça sombria à espreita
279	Garras das profundezas
280	Uma ameaça sombria à espreita
281	O que é nosso de direito
282	Observações de Senir
283	Uma ameaça sombria à espreita
284	A busca continua
285	Vasculhe mais cabanas
286	Devolva a estatueta
287	A Fortaleza Jubafria
288	A terceira frota
289	A tripulação amaldiçoada
290	O fim da maldição
291	Os relatórios
292	Olho de Paleth
293	A purificação do olho
294	A revanche de Ormer
295	A revanche de Ormer
296	A revanche de Ormer
297	Juntando ídolos
298	Relatório de progresso da escavação
299	Desvendando o passado
301	Apresente-se a Altaforja
302	Pólvora para Bandaferro
303	A guerra dos Ferro Negro
304	Uma tarefa cruel
305	Em busca da equipe de escavação
306	Em busca da equipe de escavação
307	Patas nojentas
309	Em defesa do carregamento
310	A guerra das cervejas
311	Fale novamente com Marleth
312	Por baixo da carne-seca
313	O Covil Cinzento
314	Amarre sua cabra pois Ragash está solto
315	Em busca da cerveja perfeita
317	Provisões para a Vaporeta
318	Sempre-aceso
319	Tudo pela Sempre-aceso
320	Fale novamente com Urrabolha
321	Ferro da Forja de Luz
322	Braço abençoado
323	Prova de valor
324	Os lingotes perdidos
325	Com bala na agulha
328	A chave oculta
329	O espião é revelado!
330	Itinerário das patrulhas
331	Relatório para Doren
332	A propaganda é a alma do negócio
333	A lista de material do Fialho
334	Entrega para Antônio Armarinho
335	Uma bebida para poucos
336	Uma bebida para poucos
337	Um velho livro de história
338	Grande Espinhaço: Veredas
339	Capítulo I
340	Capítulo II
341	Capítulo III
342	Capítulo IV
343	Falando sobre fortitude
344	Irmão Paxeco
345	Estoque de tinta
346	De novo com Kristoff
347	Minério Retibano
348	Febre da Selva do Espinhaço
350	Procurando um velho amigo
351	Encontre OOX-17/TN!
353	Entrega para Lançatroz
354	Mortes na família
355	Fale com Sevren
356	Patrulha da retaguarda
357	A identidade do lich
358	Roubacovas
359	Deveres Renegados
360	De volta ao Magistrado
361	A carta que nunca chegou
362	Os moinhos assombrados
363	Despertar bruto
364	Os desmiolados
365	Campos de mágoa
366	Devolva o livro
367	A nova peste
368	A nova peste
369	A nova peste
370	Guerra à Cruzada Escarlate
371	Guerra à Cruzada Escarlate
372	Guerra à Cruzada Escarlate
373	Uma carta não enviada
374	Prova da morte
375	O frio da morte
376	Os malditos
379	Mate a sede
380	Vale Teia da Noite
381	A Cruzada Escarlate
382	O mensageiro escarlate
383	Informações cruciais
384	Costelinhas de javali na cerveja
385	Crocoliscos na mira
389	Basílio Taborda
392	Visitante suspeito
393	Sombra do passado
394	A cabeça da fera
395	Fim da irmandade
396	Uma audiência com o rei
397	Atendimento nota 10
398	Procura-se: Olho de Verme
399	Origens humildes
400	Ferramentas para Gradaço
401	Espere Sirra terminar
404	Uma tarefa podre
405	O Lich pródigo
407	Campos de mágoa
408	A cripta da família
409	Prova de lealdade
411	A volta do Lich pródigo
412	Operação remendão
413	Cerveja Tremeluz
414	Cerveja para Kadrell
415	A nova cerveja do Rejold
416	Caça ao rato
417	A vingança do piloto
418	Chouriço de Thelsamar
419	O piloto perdido
420	Observações de Senir
421	Prove seu valor
422	A loucura de Arugal
423	A loucura de Arugal
424	A loucura de Arugal
425	Ivar, o Imundo
426	Os moinhos invadidos
427	Guerra à Cruzada Escarlate
428	Sicários perdidos
429	Corações selvagens
430	Reencontrando Quintino
432	Malditos troggs!
433	O funcionário público
434	O ataque!
435	Uma escolta para Orlando
436	Sítio de Escavação de Bandaferro
437	Os Campos Estéreis
438	Os Campos Apodrecidos
439	Pistas dos Putricouro
440	O anel gravado
441	Olavo e a Cidade Baixa
442	Ataque à Ilha de Fenris
443	Linfa de Putricouro
444	A origem dos Putricouro
445	Entrega na Floresta de Pinhaprata
446	Thule Corvinalle
447	Receita mortal
448	Relatório para Hadrec
449	Relatório dos Sicários
450	Receita mortal
451	Receita mortal
452	Emboscada de Lenhardente
453	À procura do Vulto Sombrio
454	O rescaldo da emboscada
455	Sufoco em Algaz
456	O equilíbrio da natureza
457	O equilíbrio da natureza
458	A protetora dos bosques
459	A protetora dos bosques
460	Descanse em pedaços
461	O nicho escondido
463	O Verdião
464	Estandartes de guerra
465	A artimanha de Nek'rosh
466	À procura de incendicita
467	A busca de Marchapedra
468	Apresente-se ao Montanhista Rochapeixe
469	Entrega diária
470	Escavando a Gosma
471	Deveres de aprendiz
472	Queda de Dun Modr
473	Apresente-se ao Capitão Punhoforte
474	Derrotar Nek'rosh
475	Uma leve brisa
476	Corrupção Masca-pinho
477	Cruzando fronteiras
478	Mapas e runas
479	Investigações de Lenhâmbar
480	O tecelão
481	Análise de Dalar
482	As intenções de Dalaran
483	As relíquias do despertar
485	Encontre OOX-09/HL!
486	Ursal, o Espancador
487	A estrada para Darnassus
488	O comando de Zenn
489	Consiga redenção!
490	Recompensa: Pelurso Masca-pinho
491	Uma boa varinha para Boanerges
492	Uma nova peste
493	Jornada ao Contraforte de Eira dos Montes
494	Hora de atacar
495	A Coroa da Vontade
496	Elixir do sofrimento
498	O resgate
499	Elixir do Sofrimento
500	Caça de Massacrista
501	Elixir da dor
502	Elixir da dor
504	Fomentadores da Guerra Massacrista
505	Assassinos da Camarilha
506	O legado de Pantanegro
507	Lorde Aliden Perenolde
508	O presente de Taretha
509	Elixir da Agonia
510	Planos agourentos
511	Carta cifrada
512	Mortes nobres
513	O elixir da agonia
514	Uma carta para Lançatroz
516	Cilada de Beren
517	O elixir da agonia
518	A Coroa da Vontade
519	A Coroa da Vontade
520	A Coroa da Vontade
521	A Coroa da Vontade
522	Contrato do assassino
523	A morte do Barão
524	O elixir da agonia
525	Outros mistérios
526	Lingotes da forja de luz
527	A batalha de Eira dos Montes
528	A batalha de Eira dos Montes
529	A batalha de Eira dos Montes
530	A vingança do marido
531	A vingança de Vyrin
532	A batalha de Eira dos Montes
533	Infiltração
535	Vito
536	Desceu pro mar
537	Concílio sombrio
538	Costa Sul
539	A batalha de Eira dos Montes
540	O conhecimento precisa ser preservado
541	A batalha de Eira dos Montes
542	Fale novamente com Milton
543	A Tiara de Perenolde
544	Invasão da prisão
545	Patrulhas de Dalaran
546	Lembrancinhas da morte
547	Espada do Humberto
549	PROCURA-SE: integrantes da Camarilha
550	A batalha de Eira dos Montes
551	Pergaminho encantado
552	Uma vingança para Helcolar
553	Uma vingança para Helcolar
554	Decifração de Lançatroz
555	Caldo reconfortante de tartaruga
556	Fichas de pedra
557	Braçadeiras da vinculação
559	A prova de Fárrio
560	A prova de Fárrio
561	A prova de Fárrio
562	Ventobravo, avante!
563	Transferência
564	Ameaça cara
566	PROCURA-SE: Barão Vardus
567	Perigo!
568	A defesa de Grom'gol
569	A defesa de Grom'gol
570	O encantamento de Mok'thardin
571	O encantamento de Mok'thardin
572	O encantamento de Mok'thardin
573	O encantamento de Mok'thardin
574	Forças especiais
575	Oferta e demanda
576	Fique de olho
577	Algumas partes faltando
578	A Pedra das Marés
580	O grogue perdido do Aldo Isque
581	A caçada ao Yennikan
582	Caçando cabeças
583	Boas-vindas à selva
584	Cabeças do Clã Sanguescalpo
585	Falando com Nezzliok
586	Falando com Gan'zulah
587	Levaram o rapé
588	O destino de Yennikan
589	Os cristais cantantes
590	Palavra de ladino
591	O Olho da Mente
592	Salvando Yennikan
594	Mensagem na garrafa
595	Os bucaneiros da Vela Sangrenta
596	Colares de osso ensanguentado
597	Os bucaneiros da Vela Sangrenta
598	Colar de Osso Partido
599	Os bucaneiros da Vela Sangrenta
600	Mineração da Empreendimentos S.A.
601	Elementais da água
602	Análise mágica
603	Chave de Ansirem
604	Os bucaneiros da Vela Sangrenta
605	Estilhaços azuis cantantes
606	Fazendo o Sacode tremer
607	Fale novamente com MacKinley
608	Os bucaneiros da Vela Sangrenta
609	Vodu devido
610	Duncan "Bonitão"
611	A maldição das marés
613	Abrindo o pé do Maury
616	A ilha assombrada
617	Akiris aos montes
621	O segredo de Zanzil
622	Fale novamente com o Cabo Kaleb
623	Akiris aos montes
624	Charada do Cortello
625	Charada do Cortello
626	Charada do Cortello
627	Um favor para Krazek
629	O Arrecife Torpe
630	Mensagem na garrafa
631	Ponte Thandol
632	Ponte Thandol
633	Ponte Thandol
634	Súplica à Aliança
635	Um cristal nas montanhas
637	Carta de Sully Balof
638	Matatroll
639	Signo de Strom
640	O signo partido
641	Signo de Thoradin
642	A princesa aprisionada
643	Signo de Arathor
644	Signo de Matatroll
647	Pinga de Mackreel
648	Resgate OOX-17/TN!
649	Recuperando suco gami
650	Recuperando suco gami
651	Pedras de união
652	Quebrando a pedra-chave
653	Aliados de Myzrael
655	Ruína do Martelo
656	Evocação da Princesa
657	Sinais de uma nova peste?
658	Sinais de uma nova peste?
659	Sinais de uma nova peste?
660	Sinais de uma nova peste?
661	Sinais de uma nova peste?
662	Resgate no mar profundo
663	Terra à vista!
664	Afogando as mágoas
665	Tesouro submerso
666	Tesouro submerso
667	A morte vem das profundezas
668	Tesouro submerso
669	Tesouro submerso
670	Tesouro submerso
671	Magias torpes
672	Espíritos elevados
673	Magias torpes
674	Espíritos elevados
675	Espíritos elevados
676	O Martelo pode ruir
677	Chamado às armas
678	Chamado às armas
679	Chamado às armas
680	A ameaça real
681	Casa Grande do Norte
682	Insígnias de Stromgarde
683	Apelo de Sara Caxias
684	Procura-se: Marez Capucho
685	Procura-se: Otto e Falcocrista
686	Homenagem real
687	Theldurin, o Perdido
688	Aliados de Myzrael
689	Homenagem real
690	O pedido de Malin
691	Isto vale ouro
692	Os fragmentos perdidos
693	Entre a varinha e a espada
694	As defesas de Trelane
695	O encantamento de um aprendiz
696	Ataque à torre
697	O pedido de Malin
698	Falta de suprimentos
699	Falta de suprimentos
700	Homenagem real
701	A astúcia dos raptores
702	A astúcia dos raptores
703	Churrasquinho de urubu
705	Pescando pérolas
706	Encantamentos de Labareda Abrasadora
707	Bandaferro quer você!
710	Um estudo dos elementos: rocha
711	Um estudo dos elementos: rocha
712	Um estudo dos elementos: rocha
713	Cuca fresca
714	Girosc... é o quê?
717	Tremores da Terra
718	Miragens
719	Um anão e suas ferramentas
720	Um sinal de esperança
723	Prospector da fé
724	Prospector da fé
725	A notícia de uma ameaça
726	A notícia de uma ameaça
727	Em busca do Compêndio de Yagyin em Altaforja
728	Em busca do compêndio de Yagyin na Cidade Baixa
729	O prospector distraído
730	Problemas na Costa Negra?
731	O prospector distraído
732	Tremores da Terra
733	Fuçando
734	Isso vai ser difícil!
735	A estrela, a mão e o coração
736	A estrela, a mão e o coração
737	Conhecimento proibido
738	Encontre Agmundo
741	O prospector distraído
742	A caçada do Vale Gris
743	Perigos das Ventofúria
744	Os preparativos da cerimônia
745	Dividindo a terra
746	Escavação enânica
747	A caçada começa
748	Água venenosa
749	A caravana devastada
750	A caçada continua
751	A caravana devastada
752	Uma humilde tarefa
753	Uma humilde tarefa
754	A purificação de Casco Invernal
755	Ritos da Mãe Terra
756	Totem de Chifre Troante
757	Rito de força
758	Purificação de Chifre Troante
759	Totem de Juba Agreste
760	Purificação de Juba Agreste
761	Caçada ao rapineiro
762	Um embaixador do mal
763	Ritos da Mãe Terra
764	Empreendimentos S.A.
765	Supervisor Geringonça
767	Rito de Visão
769	Bolsa de Pelego de Kodo
770	O manto marcado por demônios
771	Rito de visão
772	Rito de visão
773	Rito de sabedoria
775	Siga para o Penhasco do Trovão
776	Ritos da Mãe Terra
777	Isso vai ser difícil!
778	Isso vai ser difícil!
780	Os javaliços
781	Aldeia Narache sob ataque
782	Alianças rompidas
783	A ameaça interna
784	Aniquile os invasores
786	Frustrando o ataque dos Kolkar
788	Dentes cortantes
789	A ferroada do escorpídeo
791	Carregue suas tralhas
792	Familiares torpes
793	Alianças rompidas
794	Medalhão da Lâmina Ardente
805	Apresente-se na Aldeia Sen'jin
806	Tempestades sombrias
808	O crânio de Minshina
812	Busca da cura
815	Quebrar alguns ovos
816	Em memória
817	Presa prática
818	Um espírito solvente
819	Barril Vazio do Chen
821	Barril Vazio do Chen
823	Apresente-se a Orgnil
824	Je'neu da Harmonia Telúrica
825	Dos destroços...
827	A Rocha da Caveira
829	Neeru Cortafogo
830	As ordens do almirante
831	As ordens do almirante
832	Sombras incandescentes
833	Sepultamento sagrado
834	Ventos do deserto
835	Faça o que eu digo...
836	Resgate OOX-09/HL!
837	Invasão
838	Scolomântia
840	Recruta da Horda
842	Recrutamento na Encruzilhada
843	Reivindicação de Gann
844	A ameaça pinote
845	As zevras
846	A vingança de Gann
847	A astúcia dos raptores
848	Esporos de Fungos
849	A vingança de Gann
850	Os líderes Kolkar
851	Verog, o Dervixe
852	Hezrul Marca de Sangue
853	Boticária Zaqueia
854	Jornada para a Encruzilhada
855	Braçadeiras de centauro
857	A Lágrima das Luas
858	Ignição
860	Sergra Espinhonegro
861	A senda do caçador
863	A fuga
864	Fale novamente com a Boticária Zilda
865	Chifres de raptor
867	As harpias bandoleiras
868	Ovo tipo extra
869	Raptores ladrões
870	Os Charcos Esquecidos
871	Cortando o ataque pela raiz
872	Adeus aos ataques
874	Mahren Vidente do Céu
875	Tenentes harpias
876	Serena Plumassangue
877	O Oásis Estagnado
878	Tribos em guerra
879	Traição fatal
880	Seres alterados
881	Echeyaki
885	Anhan Guera
886	Oásis nos Sertões
887	Os Flibusteiros dos Mares do Sul
888	Butim Roubado
890	Carregamento perdido
891	Os canhões da Guardanorte
892	Carregamento perdido
893	Armas preferidas
894	A rebimboca
895	PROCURA-SE: Barão Longacosta
896	A fortuna do mineiro
897	O ceifador
898	Ex-detento
899	Consumido pelo ódio
900	A rebimboca
901	A rebimboca
902	A rebimboca
903	Predadores dos Sertões
905	Garrafoices furiosos
906	Traição intestina
907	Lagartos trovejantes enfurecidos
913	O grito do Falcotrom
916	Peçonha de lenhateia
917	Ovo de Lenhateia
918	Sementes de muscoide
919	Brotos de muscoide
920	O chamado de Tenaron
921	Coroa da Terra
922	Rellian Spiraverde
923	Tumores
924	A Semente Demoníaca
927	O coração enroscado em musgo
928	Coroa da Terra
929	Coroa da Terra
930	A fruta brilhante
931	A fronde cintilante
932	Aversão pervertida
933	Coroa da Terra
935	Coroa da Terra
936	Auxílio ao Arquidruida Runa Totem
937	A Clareira Encantada
938	Bruma
939	Flauta de Xavaric
941	Plantando coração
942	O prospector distraído
943	O prospector distraído
944	Glaive do Mestre
945	A fuga de Therylune
947	Cogumelos da caverna
949	O Acampamento do Crepúsculo
950	A volta a Onu
951	Relíquias de Mathistra
952	Bosque dos Ancientes
953	A queda de Ameth'Aran
958	Ferramentas dos Altaneiros
959	Encrencas nas docas
962	Ofídeas
963	Amor eterno
964	Fragmentos de Ossos
965	A Torre de Althalaxx
966	A Torre de Althalaxx
967	A Torre de Althalaxx
968	Os Poderes de Baixo
969	Que a sorte esteja contigo
970	A Torre de Althalaxx
973	A Torre de Althalaxx
974	Morno... morno... quente!
975	Provisões de Mau'ari
976	Suprimentos para Auberdine
977	Eu yeti falar uma coisa...
978	Coruscantes Lunamarca
979	Encontrando Ranshalla
980	As novas fontes
981	A Torre de Althalaxx
982	Nas profundezas do mar
983	Caixazorra 827
984	Uma grande ameaça?
985	Uma grande ameaça
986	Um mestre perdido
990	Viagem ao Vale Gris
991	O expurgo de Raene
992	Levantamento das águas de Geringontzan
993	Um mestre perdido
994	Fuga difícil
995	Fuga furtiva
997	A terra de Denalan
1000	Uma nova fronteira
1001	Caixazorra 411
1002	Caixazorra 323
1003	Caixazorra 525
1004	Uma nova fronteira
1007	A estatueta ancestral
1008	Praia de Zoram
1010	Cabelo-de-bathran
1011	Moléstias renegadas
1012	Druidas insanos
1015	Uma nova fronteira
1017	O mago evocador
1018	Uma nova fronteira
1019	Uma nova fronteira
1020	Cura de Orendil
1021	Malditos sátiros! Dríades em perigo!
1022	Vale Uivante
1023	O expurgo de Raene
1024	O expurgo de Raene
1025	Uma defesa agressiva
1026	O expurgo de Raene
1027	O expurgo de Raene
1028	O expurgo de Raene
1029	O expurgo de Raene
1030	O expurgo de Raene
1031	O ramo de Cenarius
1032	Temporada de caça aos sátiros
1033	Lágrima de Eluna
1034	Ruínas de Poeira Estelar
1035	Lago Céu Caído
1037	Velinde Stelacanto
1038	Os efeitos de Velinde
1039	O porto dos Sertões
1040	Um barco para a Angra do Butim
1041	Na estrada com a Caravana
1042	A família Carevino
1043	A foice de Eluna
1044	Perguntas esclarecidas
1045	O expurgo de Raene
1046	O expurgo de Raene
1047	Uma nova fronteira
1052	No caminho Escarlate
1054	Contendo a ameaça
1055	O expurgo de Raene
1056	A jornada para o Morro das Torres de Pedra
1057	Reivindicando o Vale Carbonizado
1058	A magia florestal de Jin'Zil
1059	Reivindicando o Vale Carbonizado
1060	Uma carta para Jin'Zil
1061	Os espíritos das Torres de Pedra
1062	Invasores goblins
1063	A Bruxa Anciã
1064	Ajuda Renegada
1065	A jornada para Serraria Tarren
1066	Sangue dos Inocentes
1067	Volte ao Penhasco do Trovão
1068	Retalhando as máquinas retalhadoras
1069	Ovos de Aranha de Fundolimo
1070	Em guarda nas Torres de Pedra
1071	Adiamento gnômico
1072	Um velho colega
1074	Inaptidão + Reagentes = Diversão
1075	Um pergaminho de Mauren
1076	Redemoinhos no Cerro Oeste
1077	Entrega especial para Gaxim
1078	Coleta para Columba
1079	Operações secretas – Alfa
1080	Operações secretas - Beta
1081	A recepção de Tyrande
1082	Deixando a Sentinela Tenysil a par de tudo
1083	Espíritos enfurecidos
1084	Ancientes feridos
1085	Em guarda nas Torres de Pedra
1086	Aeroporto de máquinas voadoras
1087	O legado de Cenarius
1088	Ornanos
1089	O Retiro
1090	Ordens de Hanfritz
1091	Deixando Kaela a par de tudo
1092	Ordens de Hanfritz
1093	Super Ceifador 6000
1094	Instruções adicionais
1095	Instruções adicionais
1096	Hanfritz Schaventorck
1097	Tarefa de Elmore
1100	Diário do Monocelha
1104	Peçonha do salar
1105	Cascos endurecidos
1106	Martek, o Exilado
1107	Barbatanas de cauda incrustada
1108	Indúrio
1110	Peças de carro-foguete
1111	Mestre Portuário Caruncho
1112	Peças para Kravel
1113	Corações do fanatismo
1114	Entrega para os gnomos
1115	O boateiro
1116	Pó onírico no pantanal
1117	Rumores para Kravel
1118	De volta à Angra do Butim
1119	Preparado de Zanzil e Cerveja Escura do Tonto
1120	Deixe os gnomos bêbados
1121	Deixe os goblins bêbados
1122	Fale novamente com Mirrabolha
1123	Ravine Saturna
1124	Terras Devastadas
1125	Os espíritos de Vento Sul
1126	A colmeia da torre
1130	Melor mandou lembranças
1131	Estalaço
1132	Fiora Longorelhas
1133	Jornada para Astranaar
1134	Os asaltivas das Torres de Pedra
1135	Veneno de Alcândora
1136	Bocarragelo
1137	Um bizu para o xabu
1138	Frutos do mar
1140	A torre de Althalaxx
1141	Vara de canoeiro, prefere pescar
1143	A torre de Althalaxx
1145	O enxame se adensa
1146	O enxame se adensa
1147	O enxame se adensa
1148	Pedaços do enxame
1149	Teste da Fé
1150	Teste de resistência
1151	Teste de força
1152	Teste de saber
1153	Uma nova amostra de minério
1154	Teste de saber
1159	Teste de saber
1164	Ladrão que rouba ladrão
1166	As preocupações do lorde supremo
1167	A torre de Althalaxx
1168	O exército dos dragões negros
1169	Identificando a ninhada
1170	A linhagem de Onyxia
1171	A linhagem de Onyxia
1172	A linhagem de Onyxia
1173	Desafie o lorde supremo Mok'Morokk
1175	Tinha um calombo no meio do caminho
1176	Peso pena
1177	Fome!
1178	Patrocínio goblínico
1179	Os irmãos Latafuso
1180	Patrocínio goblínico
1181	Patrocínio goblínico
1182	Patrocínio goblínico
1183	Patrocínio goblínico
1184	Pedaços do enxame
1185	Sob a carapaça de quitina...
1186	O décimo-oitavo piloto
1187	Do jeitinho do Razzeric
1188	Segurança em primeiro lugar
1189	Segurança em primeiro lugar
1190	Tirando o atraso
1194	Diagramas de Rebu
1195	A Chama Sagrada
1196	A Chama Sagrada
1197	A Chama Sagrada
1201	Os espiões de Theramore
1202	As docas de Theramore
1204	Sopa de pedralama com peixe
1205	Mortocharco
1206	Zé "olho em falta"
1218	Temperos Reconfortantes
1219	O relatório orc
1220	O Capitão Valente
1238	O relatório perdido
1239	A cabeça decepada
1240	O troll mandingueiro
1241	O diplomata desaparecido
1242	O diplomata desaparecido
1243	O diplomata desaparecido
1244	O diplomata desaparecido
1245	O diplomata desaparecido
1246	O diplomata desaparecido
1247	O diplomata desaparecido
1248	O diplomata desaparecido
1249	O diplomata desaparecido
1250	O diplomata desaparecido
1251	O escudo negro
1252	Tenente Paval Reethe
1253	O escudo negro
1258	Caranguejo não é peixe...
1259	Tenente Paval Reethe
1260	Morgado Severo
1261	Assim falou Marg
1262	Apresente-se a Zor
1264	O diplomata desaparecido
1265	O diplomata desaparecido
1266	O diplomata desaparecido
1267	O diplomata desaparecido
1268	Pegadas em forma de casco
1269	Tenente Paval Reethe
1271	O banquete do Recôndito Azulego
1273	O interrogatório de Reethe
1274	O diplomata desaparecido
1276	O escudo negro
1282	Chamam-no Jim Sorridente
1284	Pegadas em forma de casco
1285	Os homens de Daelin
1286	Os desertores
1287	Os desertores
1319	O escudo negro
1320	O escudo negro
1321	O escudo negro
1322	O escudo negro
1323	O escudo negro
1324	O diplomata desaparecido
1338	Ordens dos Lançatroz
1339	Uma tarefa do Montanhista Lançatroz
1358	Uma amostra para Hermógenes
1359	Entrega para Zilda
1361	Regthar Portões-da-morte
1362	Os Kolkar de Desolação
1363	A mando de Mazen
1364	A mando de Mazen
1366	Suvenir de centauro
1367	Aliança com os Magram
1368	Aliança com os Gelkis
1369	Lágrimas partidas
1370	Assalto à dispensa
1372	A mais pura verdade
1373	Ongekan
1382	Aliança inusitada
1383	A mais pura verdade
1384	Onde os fracos não têm vez
1385	Política feroz
1386	Ataque aos Kolkar!
1387	Suvenir de centauro
1388	A mais pura verdade
1389	Cristais de draenetista
1391	A mais pura verdade
1392	Noboru, a Borduna
1393	A fuga de Galen
1394	Passagem final
1395	Suprimentos para Etergarde
1396	Invasão da vida selvagem
1398	Madeira Flutuante
1418	Nika Cicatriz-de-sangue
1419	Coiotes ladrões
1420	Relatório para Helgrum
1421	A caravana perdida
1422	Ameaça do mar
1424	Poço de Lágrimas
1425	Entregue a remessa
1426	Ameaça do mar
1427	Ameaça do mar
1428	Ameaça contínua
1429	O exilado Atal'ai
1430	Carne fresca
1431	Relações da Aliança
1432	Relações da Aliança
1433	Relações da Aliança
1434	Mácula dos sátiros
1435	A queima dos espíritos
1436	Relações da Aliança
1437	A busca de Vahlarriel
1438	A busca de Vahlarriel
1439	A busca por Tyranis
1440	O retorno a Vahlarriel
1444	Retorno a Vil'zerul
1447	O diplomata desaparecido
1448	Em busca do templo
1449	Rumo às Terras Agrestes
1450	Mestre de Grifos Garra-de-acha
1451	Rapsódico Festanjeiro
1452	O Coquetel de Kalimdor do Rapsódico
1453	Trago qualquer coisa em três dias
1454	O naufrágio de Karnitol
1455	O naufrágio de Karnitol
1456	O naufrágio de Karnitol
1457	O naufrágio de Karnitol
1458	Reagentes para Recuperação Ilimitada (Ltda)
1459	Reagentes para Recuperação Ilimitada (Ltda)
1465	A busca de Vahlarriel
1466	Reagentes para Recuperação Ilimitada (Ltda)
1467	Reagentes para Recuperação Ilimitada (Ltda)
1469	O caso do Rapsódico
1470	Perfurando o véu
1471	A vinculação
1472	Devoradora de almas
1473	Criatura do caos
1474	A vinculação
1476	Corações dos Puros
1477	Suprimentos Vitais
1478	Convocação de Hidalgo
1480	O Corruptor
1481	O Corruptor
1482	O Corruptor
1483	Zé Fízzica
1484	O Corruptor
1485	Familiares Vis
1488	O corruptor
1489	Hamuul Runa Totem
1490	Nara Juba Agreste
1492	Mestre Portuário Caruncho
1498	Caminho da defesa
1499	Familiares torpes
1501	Criatura do caos
1502	Thun'grim Olhafogo
1503	Aço forjado
1504	A vinculação
1505	Veterano Uzzek
1506	Convocação de Gan'rul
1507	Devoradora de almas
1508	Cazul cego
1509	Notícias de Dogran
1510	Notícias de Dogran
1511	Trago do Ken'zigla
1512	Presente do amor
1513	A vinculação
1515	O cativeiro de Dogran
1516	Clamor da Terra
1517	Clamor da Terra
1518	Clamor da Terra
1519	Clamor da Terra
1520	Clamor da Terra
1521	Clamor da Terra
1523	Clamor do Fogo
1524	Clamor do Fogo
1525	Clamor do Fogo
1526	Clamor do fogo
1527	Clamor do Fogo
1528	O clamor da água
1529	O clamor da água
1530	O clamor da água
1531	Clamor do ar
1532	Clamor do ar
1534	O clamor da água
1535	O clamor da água
1536	O clamor da água
1560	A missão de Tuga
1598	Ladrão que rouba ladrão...
1599	Primeiros passos
1638	Treinamento de guerreiro
1639	Bartolino, o bebum
1640	Que surra, Bartolino!
1642	Tomo de Divindade
1643	Tomo de Divindade
1644	Tomo de Divindade
1646	Tomo da Divindade
1647	Tomo da Divindade
1648	Tomo da Divindade
1649	Tomo da Bravura
1650	Tomo da Bravura
1651	Tomo da Bravura
1652	Tomo da Bravura
1656	Serviço pela metade
1661	O Tomo de Nobreza
1665	A caneca do Bartolino
1666	Delegado Fadigas
1667	Diogo Dente-podre
1679	Muren Lançatroz
1680	Tormus Baixaforja
1681	Complexo do Bandaferro
1682	Armas de ferro cinza
1683	Vorlus Cascruel
1685	Convocação de Gakin
1686	O vulto de Elura
1689	A vinculação
1690	O erro dos Errantes
1691	O enterro dos Errantes
1692	Mathiel, o ferreiro
1698	Yorus Cervevada
1699	Desafio da Retibana
1701	Malha endurecida a fogo
1702	O fabricante de escudos
1705	Sangue Ardente
1706	Armadura de Grimand
1707	Bolsas de água pra refrescar
1708	Coral de Ferro
1710	Cascas queimadas de sol
1712	Ciclonium
1713	A evocação
1715	O Cordeiro Imolado
1716	Devoradora de almas
1717	Convocação de Gakin
1718	O ilhéu
1719	A contenda
1738	Palocórdio
1739	A vinculação
1758	Tomo do Conluio
1778	Tomo da Divindade
1779	Tomo da Divindade
1780	Tomo da Divindade
1781	Tomo da Divindade
1783	Tomo da Divindade
1784	Tomo da Divindade
1785	Tomo da Divindade
1786	Tomo da Divindade
1787	Tomo da Divindade
1788	Tomo da Divindade
1791	O vigia dos ventos
1795	A vinculação
1798	Procurando Strahad
1799	Fragmentos do Orbe de Orahil
1801	Tomo do Conluio
1802	Tomo do Conluio
1803	Tomo do Conluio
1804	Tomo do Conluio
1805	Tomo do Conluio
1806	A prova da retidão
1818	Uma conversa com Dinis
1819	Ulag, o Cutelo
1820	Encontrando Eurico
1821	A herança dos Agamand
1822	Meu ódio será sua herança
1823	Fale com Ruga
1824	Provação no Campo dos Gigantes
1825	Fale com Thun'grim
1839	Ula'elek e as Manoplas Brutais
1840	Orm Casco de Pedra e o Elmo Brutal
1841	Velora Noitile e as Guarda-pernas Brutais
1842	Cascos de Sátiro
1844	Chifre quimérico
1846	Tíbias de Presa do Dragão
1858	A Mão Despedaçada
1860	Fale com Jana
1861	Lago Espelhado
1879	Fale com Bink
1880	Treconitor magostático
1881	Fale com Anastácia Cordato
1882	A Fazenda dos Balnir
1883	Fale com Un'Thuwa
1884	Pilhas de ju-ju
1885	Júnio Aquino
1886	Os Sicários
1898	Os Sicários
1899	Os Sicários
1918	O elemento conspurcado
1919	Jana tem uma missão
1920	Investigue o Recôndito Azulego
1921	Em busca de materiais
1938	Tratado de Ur sobre Umbromancia
1939	Grão-feiticeiro Andromath
1940	Seda pura de aranha
1941	Veste de fios de mana
1942	Traje do nó astral
1943	Fale com Denya
1944	Águas de Xavian
1945	Irmãs Risonhas
1946	Traje do laço etéreo
1947	Jornada ao pântano
1948	Itens do poder
1949	Segredos ocultos
1950	Tente a sorte
1952	Varinha do Mago
1953	Retorno ao pântano
1954	O Orbe Infernal
1955	O Exorcismo
1957	Surtos de mana
1958	Poder celestial
1959	Apresente-se a Anastácia
1960	Investigue a Loja de Alquimia
1961	Em busca de materiais
1962	Vestes de fogo místico
1963	A Mão Despedaçada
1978	Os Sicários
1998	Fernão Thatros
1999	Ferramentas do ofício
2038	Os suprimentos desaparecidos do Gomez
2039	Cadê o Bingles?
2041	Fale com Shoni
2078	A revanche de Giramastro
2098	Uma mão para Giramastro
2118	Terras pestilentas
2138	Purificação dos infectados
2139	Esperança de Tharnariun
2158	Repouso e relaxamento
2159	Entrega para Dolanaar
2160	Suprimentos para Tannok
2161	O fardo de um peão
2205	Em busca da AVIN
2206	O punguista
2218	Estrada para a salvação
2238	Simples subterfúgio
2239	Relatório de Onin
2241	Amor só dura em liberdade
2242	O destino chama
2258	Busca pelos reagentes dos Ermos
2259	Erion Umbrurmúrio
2260	A mando de Erion
2281	Encontro em Cristarrubra
2282	Serraria Alther
2298	Aperto régio
2299	Ao Hulfdan!
2300	AVIN
2359	Torre do Filipe
2360	Mathias e os Défias
2378	Encontre a Mão Despedaçada
2380	Para Orgrimmar!
2381	Saqueando os saqueadores
2382	Wrenix da Vila Catraca
2383	Pergaminho simples
2438	O apanhador de sonhos de esmeralda
2439	Os discos de platina
2440	Os discos de platina
2458	Missão secreta
2459	Ferócitas, o Comedor de Sonhos
2460	A saudação dos Mão Despedaçada
2478	Missão: possível, mas não provável
2479	A ajuda de Hinoto
2480	A ajuda de Hinoto
2498	Fale com Denalan
2499	Carrancarvalho
2500	Busca pelos reagentes dos Ermos
2518	Lágrima da Lua
2519	O Templo da Lua
2520	Sacrifício de Sathrah
2541	O druida adormecido
2561	Druida da Garra
2581	Mandíbulas de rasgarrindo
2583	A vitalidade dos javalis
2585	Ataque decisivo
2601	A mordida do basilisco
2603	O vigor do abutre
2605	O goblin sedento
2606	Gosto não se discute
2607	O toque de Zanzil
2608	O toque de Zanzil
2609	O toque de Zanzil
2621	O desonrado
2622	As ordens desaparecidas
2623	O falastrão do pantanal
2641	O Ingrediente Secreto de Sguisha
2661	Uma entrega para Marin
2662	O Elixir Nublacuca
2681	As pedras que nos unem
2701	Heróis de outrora
2702	Heróis de outrora
2742	Rin'ji está preso!
2743	O abrigo das trevas
2744	O caçador de demônios
2745	Infiltrando-se no castelo
2746	Itens de alguma consequência
2766	Encontre o OOX-22/FE!
2767	Resgate o OOX-22/FE!
2781	PROCURA-SE: Califa Escorpicada
2782	O segredo de Rin'ji
2783	Brigas mesquinhas
2784	Caindo em desgraça
2801	Uma história de tristeza
2821	Marca de qualidade
2822	Marca de qualidade
2844	O guardião gigante
2845	Shay distraída
2862	Patábua mole em guerra dura
2863	Golpe Alfa
2866	As Ruínas de Solarsal
2867	Regresso ao Domínio de Plumaluna
2869	Cruzada contra as Cristafúrias
2870	Contra o Lorde Shalzaru
2871	A entrega da relíquia
2872	A dívida de Esmirno
2873	Carregamento do Esmirno
2874	Entrega para MacKinley
2875	PROCURA-SE: André Barbarruiva
2876	Cronograma de Navios
2877	Limpeza na Rocha Oculta
2879	O Báculo de Equinex
2880	Recompensa dos colares trólicos
2902	Investigação Patábua
2903	Os planos de batalha
2933	Garrafas de peçonha
2934	Vesícula de peçonha intacta
2935	Consulte o Mestre Gadrin
2937	Evocando Shadra
2938	Veneno para a Cidade Baixa
2939	Em busca de conhecimento
2940	Feralas: uma história
2941	O empréstimo
2942	A pedra matinal
2943	O retorno a Troyas
2944	A Superinstantânea FX
2946	Ver o que acontece
2948	Aperfeiçoamento gnômico
2950	Recauchutagem do anel do Nogg
2954	O vigia pétreo
2963	Os portentos de Uldum
2964	Uma tarefa futura
2965	Os portentos de Uldum
2966	Ver o que acontece
2967	Volte ao Penhasco do Trovão
2968	Uma tarefa futura
2969	Liberdade para todas as criaturas
2970	Distribuindo a justiça
2972	Distribuindo a justiça
2973	Dando um trato na capa
2974	Uma temível descoberta
2975	Os ogros de Feralas
2976	Uma temível descoberta
2977	Retorno a Altaforja
2978	O Pergaminho Gordunni
2979	Cerimônia sombria
2980	Os ogros de Feralas
2981	Uma ameaça em Feralas
2982	A Selva Alta
2983	Clamor do Fogo
2984	Clamor do Fogo
2987	Cobalto Gordunni
2988	Jaulas Cascasseca
2989	Altar de Zul
2990	Tádius Sombraustera
2992	A divinação
2993	Retorno às Terras Agrestes
2994	Salvando Bicoafiado
2995	Linhas de comunicação
2996	Procurando Strahad
2997	Tomo de Divindade
2998	Tomo de Divindade
2999	Tomo de Divindade
3001	Procurando Strahad
3002	O orbe Gordunni
3022	Manuseie com cuidado
3062	Coração sombrio
3063	Vingança em Nascente Norte
3065	Tabuleta Simples
3082	Tabuleta cinzelada
3083	Tabuleta cifrada
3084	Tabuleta inscrita em runas
3085	Tabuleta consagrada
3086	Tabuleta glífica
3087	Pergaminho cinzelado
3088	Pergaminho cifrado
3089	Pergaminho inscrito em runas
3090	Pergaminho maculado
3091	Bilhete
3092	Bilhete cinzelado
3093	Bilhete inscrito em runas
3094	Bilhete verdejante
3095	Pergaminho simples
3096	Pergaminho cifrado
3097	Pergaminho consagrado
3098	Pergaminho glífico
3099	Pergaminho conspurcado
3100	Carta simples
3101	Carta consagrada
3102	Carta cifrada
3103	Carta santificada
3104	Carta glífica
3105	Carta maculada
3106	Runa simples
3107	Runa consagrada
3108	Runa cinzelada
3109	Runa cifrada
3110	Runa santificada
3112	Memorando simples
3113	Memorando cifrado
3114	Memorando Glífico
3115	Memorando Maculado
3116	O selo simples
3117	O selo cinzelado
3118	O selo cifrado
3119	O selo sagrado
3120	O selo verdejante
3121	Um pedido estranho
3122	Fale novamente com Mandingueiro Uzer'i.
3123	O teste do recipiente
3124	Muisec de hipogrifo
3125	Muisec de Dragoleta
3126	Muisec de Arvoroso
3127	Muisec de Gigante da Montanha
3128	Caçadores de matérias-primas perdidas
3129	Armas de espírito
3130	Cruzada contra as Cristafúrias
3181	O chifre da fera
3182	Certificado de realização
3201	Finalmente!
3221	Fale com Renferrel
3261	Jorn Vidente do Céu
3281	Prata roubada
3301	Mura Runa Totem
3361	Um dia na vida de um refugiado
3362	Vale Moitagulhas
3364	Rabo-de-galo em domicílio
3365	Devolva a caneca
3367	Pedras de Suntara
3368	Pedras de Suntara
3369	Em pesadelos
3370	Em pesadelos
3371	Justiça enânica
3372	Liberta os outros
3374	A Essência de Erânicos
3376	Quebra-presadura!
3377	Oração a Eluna
3378	Oração a Eluna
3441	Castigo divino
3442	A chama perfeita
3443	Forjando o bastão
3444	O círculo de pedra
3445	O Templo Submerso
3448	Passando o fardo
3449	Runas arcanas
3450	Uma coleta tranquila
3451	Me chama que eu vou!
3452	O invólucro da chama
3453	A Tocha da Retribuição
3454	A Tocha da Retribuição
3461	Fale novamente com Timor
3462	Escudeiro Maltraque
3463	Taca fogo neles!
3481	Berloques...
3501	Cada pedacinho conta
3505	Traição
3508	Quebrando a proteção
3509	O nome da fera
3510	O nome da fera
3511	O nome da fera
3512	Nas palavras do próprio Erânicos
3513	O pergaminho rúnico
3514	Presença da Horda
3517	Roubando conhecimento
3518	Entrega para Magatha
3519	Um amigo em apuros
3520	Espíritos guinchadores
3521	O antídoto de Iverron
3522	O antídoto de Iverron
3524	Deixa a água me levar
3541	Entrega para Sona'rima
3542	Entrega para Andron Gante
3561	Entrega para o Arquimago Tauriel
3562	O pagamento de Magatha para Jediga
3563	O pagamento de Sona'rima para Jediga
3564	O pagamento de Andron para Jediga
3565	O pagamento de Tauriel para Jediga
3566	Erga-se, Obsidião!
3568	Corrupção líquida
3569	Corrupção líquida
3601	Kam'arawn é a mãe!
3602	Azsharita
3621	A destruição vil
3625	Armamento vil de aszharita encantada
3626	Retorno à Barreira do Inferno
3627	Restaurando o amuleto estilhaçado
3628	Você é Rakh'likh, demônio
3631	Evocar Corcel Vil
3661	Protegidos de Eluna?
3681	Tomo de Divindade
3701	As fumegantes Ruínas de Thaurissan
3702	As fumegantes Ruínas de Thaurissan
3721	Um OOX para chamar de meu
3741	Colar da Hilária
3761	Solo de Un'Goro
3762	Auxílio ao Arquidruida Runa Totem
3763	Auxílio ao Arquidruida Guenelmo
3764	Solo de Un'Goro
3765	A corrupção estrangeira
3781	Pesquisa de grão-matinal
3782	Pesquisa de grão-matinal
3783	Eu yeti falar uma coisa...
3784	Auxílio ao Arquidruida Runa Totem
3787	O pedido de Jonespyre
3788	O pedido de Jonespyre
3789	Auxílio ao Arquidruida Guenelmo
3790	Auxílio ao Arquidruida Guenelmo
3821	Rochedo Malhorrendo
3823	Extinção dos Pirobuchos
3824	Gor'tesh, o lorde dos brutamontes
3825	A festa da cabeça cortada
3841	Um órfão em busca de um lar
3843	O mais novo integrante da família
3844	É segredo para todo mundo
3845	É segredo para todo mundo
3881	A salvação da expedição
3882	Osso duro de roer
3883	Ecologia forânea
3884	Diário de Williden
3901	Desossando alguns Range-ossos
3902	Vasculhando Plangemortis
3903	Madel Quintana
3904	Colheita da Madel
3905	Manifesto da Uva
3908	É segredo para todo mundo
3909	O elixir Videre
3912	Encontro na sepultura
3913	A sepultura
3914	Espada de Linken
3921	Juntatudy Jogafora
3922	Chumbalheiras
3923	Rilli Passomal
3941	Ajuda gnômica
3942	Memória de Linken
3961	A aventura de Linken
3962	É perigoso ir sozinho
4021	Contra-ataque!
4022	O gosto das chamas
4023	O gosto das chamas
4061	O levante das máquinas
4062	O levante das máquinas
4084	Coração de prata
4101	Purificar Selva Maleva
4102	Purificar Selva Maleva
4120	A força da corrupção
4124	Perdido no fluxo postal
4125	Perdido no fluxo postal
4127	Barco naufragado
4129	A faca revelada
4130	Leitura psicométrica
4131	Gnolls Patábua
4135	Profundeza Atormentada
4141	Melco e Lário
4142	Uma visita a Gregan
4145	Lário e Melco
4146	Combustível de fulminadora
4147	Oficina do Marlon
4182	Ameaça draconiana
4183	Os verdadeiros mestres
4184	Os verdadeiros mestres
4185	Os verdadeiros mestres
4186	Os verdadeiros mestres
4223	Os verdadeiros mestres
4224	Os verdadeiros mestres
4243	Procura-se A-Me 01
4244	Procura-se A-Me 01
4245	Procura-se A-Me 01
4261	Espírito antigo
4265	Liberto da colmeia
4266	Uma recepção digna de heróis
4267	A ascensão dos silitídeos
4281	Entrega em Thalanaar
4283	CINQUENTA! ISSO!
4284	Cristais de poder
4285	A torre norte
4287	A torre leste
4288	A torre oeste
4289	Os macacos de Un'Goro
4290	A dieta de Lar'korwi
4291	O olfato de Lar'korwi
4292	A isca para Lar'korwi
4293	Uma amostra de visgo...
4294	... E um lote de gosma
4296	Tabuletas dos Sete
4297	Papá pro piá
4298	Bebê a bordo
4300	Armas de gume de osso
4301	O poderoso U'cha
4321	Entendendo tudo
4402	A surpresa de sabra do Galgar
4421	A corrupção dos Flamejade
4441	Ancientes aviltados
4442	Purificação!
4449	Calça arriada!
4450	Livro-Caixa de Tanaris
4451	A chave para a liberdade
4485	O Tomo de Nobreza
4486	O Tomo de Nobreza
4487	Evocar Corcel Vil
4488	Evocar Corcel Vil
4489	Evocar Corcel Vil
4490	Evocar Corcel Vil
4493	A marcha dos silitídeos
4494	A marcha dos silitídeos
4495	Um bom amigo
4496	Sururu na selva
4501	Cuidado com os pterrordaxes
4502	Atividade vulcânica
4503	O Chislo quer voar!
4504	Supergrudento
4505	Poço da Corrupção
4506	Dentes-de-sabre corrompidos
4507	O peão captura a rainha
4508	A calmaria que precede a tempestade
4509	A calmaria que precede a tempestade
4510	A calmaria que precede a tempestade
4511	A calmaria que precede a tempestade
4512	Gosmologia
4513	Gosmologia
4521	Guardiões selvagens
4542	Mensagem para a Aldeia Vento Livre
4581	Kainet Brisacalma
4641	O seu lugar no mundo
4642	Amálgama de influências
4681	Deixa a água me levar
4721	Guardiões selvagens
4722	Tartaruga Marinha Encalhada
4723	Criatura Marinha Encalhada
4725	Tartaruga marinha encalhada
4726	Essência da Reprodução
4727	Tartaruga Marinha Encalhada
4728	Criatura Marinha Encalhada
4730	Criatura Marinha Encalhada
4731	Tartaruga Marinha Encalhada
4732	Tartaruga Marinha Encalhada
4733	Criatura Marinha Encalhada
4736	Em busca de Menara Nihila
4737	Em busca de Menara Nihila
4738	Em busca de Menara Nihila
4739	Em busca de Menara Nihila
4740	PROCURA-SE: Lodofundo!
4741	Guardiões selvagens
4761	Trovejius Tecevento
4762	Rio Fontescarpa
4763	Os Bosquenero corrompidos
4765	Entrega para Espargosa
4767	Mantícora
4770	Vínculo fraterno
4781	Componentes para um robessangre dourado encantado
4782	Componentes para um robessangre dourado encantado
4783	Componentes para um robessangre dourado encantado
4784	Componentes para um robessangre dourado encantado
4786	Veste prêt-à-porter
4787	O ovo velho
4808	Felnok Molaço
4809	Chifres de ventogelante
4810	Fale novamente com Vera
4811	O cristal vermelho
4812	Como cascatas
4813	Fragmentos incrustados
4821	Ovo alienígena
4841	Pacifique o Centauro
4842	Fontes estranhas
4861	Coruscante enfurecido
4863	Coruscante enfurecido
4864	Coruscante enfurecido
4865	Selva da serpente
4881	Plano de assassinato
4882	Segredos guardados
4883	Segredos guardados
4901	Guardiões do altar
4902	Coruscante de Eluna
4903	O comando do Senhor da Guerra
4904	Liberdade, liberdade
4906	Mais corrupção
4921	Perdida em combate
4941	A sabedoria de Eitrigg
4961	A purificação do Orbe de Orahil
4962	Estilhaço de canisvil
4963	Estilhaço de infernal
4964	Orbe de Dar'Orathil concluído
4965	O conhecimento do Orbe de Orahil
4966	Proteja Kanati Nuvem Cinzenta
4967	O conhecimento do Orbe de Orahil
4968	O conhecimento do Orbe de Orahil
4969	O conhecimento do Orbe de Orahil
4971	É questão de tempo
4972	Contando o tempo
4974	Pela Horda!
4975	O Orbe de Nor'Orahil concluído
4976	Devolução do orbe purificado
4984	A vida selvagem também sofre
4985	A vida selvagem também sofre
4986	Galho de carvalho com glifos
4987	Galho de carvalho com glifos
5021	Antes tarde do que nunca
5022	Antes tarde do que nunca
5023	Antes tarde do que nunca
5041	Suprimentos para a Encruzilhada
5048	Bondosa Bia
5049	O fado de Jeremias
5050	Pingente da Sorte
5052	Estilhaços de Sangue de Agamaggan
5054	Úrsius, o Dentilhaço
5055	Brumeran dos Ventogelante
5061	Forma aquática
5062	Fogo sagrado
5064	Espiando os Temível Totem
5065	As tabuletas Mosh'Aru perdidas
5066	Um chamado às armas: as Terras Pestilentas!
5082	A ameaça dos Invernosos
5083	Aguardente Invernosa
5084	Cedendo à corrupção
5085	Meleca misteriosa
5086	Horrores tóxicos
5087	Mensageiros Invernosos
5090	Um chamado às armas: as Terras Pestilentas!
5091	Um chamado às armas: as Terras Pestilentas!
5092	Abrindo caminho
5093	Um chamado às armas: as Terras Pestilentas!
5094	Um chamado às armas: as Terras Pestilentas!
5095	Um chamado às armas: as Terras Pestilentas!
5096	Distrações escarlate
5097	Você não vê as torres?
5098	Você não vê as torres?
5121	Chefe Supremo Invernoso
5123	A peça final
5128	Palavras do Chefe Supremo
5142	A pequena Pâmela
5147	Procura-se: Arnak Temível Totem
5151	Dispositivo hipercapacitador
5152	Tia Marlene
5153	Uma historiadora estranha
5154	Os Anais da Vila das Flechas
5155	Forças de Jaedenar
5156	Verificar a corrupção
5157	Coletar a água corrompida
5158	À procura de auxílio espiritual
5159	O retorno da água purificada à Selva Maleva
5161	Ira da Revoada Azul
5162	Ira da Revoada Azul
5163	Eu yeti falar uma coisa...
5164	Catálogo do Imprevisível
5165	Extinguindo as chamas da proteção
5166	Peitoral da Revoada Cromática
5167	Coxotes do Desafiante Cromático
5168	Heróis da Vila das Flechas
5181	Vilões da Vila das Flechas
5202	Uma estranha chave vermelha
5203	Resgate de Jaedenar
5204	Retaliação da Luz
5206	Espoliadores da Vila das Flechas
5210	Irmão Carlin
5211	Defensores da Vila das Flechas
5215	Os caldeirões do Flagelo
5216	Alvo: Campo Pedravil
5217	Retorno ao Acampamento Ventogelante
5219	Alvo: Lágrimas de Dalson
5220	Retorno ao Acampamento Ventogelante
5222	Alvo: Antro Repelente
5223	Retorno ao Acampamento Ventogelante
5225	Alvo: Aridez de Garrão
5226	Retorno ao Acampamento Ventogelante
5228	Os caldeirões do Flagelo
5229	Alvo: Campo Pedravil
5230	Retorno a Baluarte
5231	Alvo: Lágrimas de Dalson
5232	Retorno a Baluarte
5233	Alvo: Antro Repelente
5234	Retorno a Baluarte
5235	Alvo: Aridez de Garrão
5236	Retorno a Baluarte
5237	Missão cumprida!
5238	Missão cumprida!
5241	Tio Carlin
5242	O golpe final
5244	Ruínas de Kel'Theril
5245	Espíritos atormentados de Kel'Theril
5246	Fragmentos do passado
5249	Rumo a Hibérnia!
5250	Chuva Estelar
5261	Enzo Peleteiro
5264	Lorde Maximiliano Tyrosus
5265	O Castelo Violeta
5321	A adormecida despertou
5342	O último Barov
5344	O último Barov
5361	Árvore genealógica
5381	Mão da Iruxos
5385	Os Restos Mortais de Trey Forjaleve
5386	Peixe do dia
5401	Ordem da Aurora Argêntea
5405	Ordem da Aurora Argêntea
5441	Peões preguiçosos
5461	Ras Friomúrmuro, o humano
5462	Ras Friomúrmuro, o moribundo
5465	Lembrança Vinculada
5481	Beijo do Gordo
5482	Erva-do-demo
5501	Ossos do ofício
5503	Ordem da Aurora Argêntea
5505	A chave para Scolomântia
5511	A chave para Scolomântia
5514	Um molde que vale ouro
5527	Relicário da Pureza
5533	Scolomântia
5534	Equipamento "Sumido" de Kam'arawn
5535	Perturbação espiritual
5536	Uma terra repleta de ódio
5537	Fragmentos de Ossos
5538	Um molde que vale ouro
5541	Sem munição não tem negócio
5542	Cães demoníacos
5543	Céu tingido de sangue
5544	Carne de verme carniceiro
5545	Um feixe de encrenca
5561	Arrebanhamento de kodos
5581	Portais para a Legião
5601	Irmã Pâmela
5621	Vestes da lua
5622	Em favor de Eluna
5623	Em favor da Luz
5624	Vestes da Luz
5625	Vestes da Luz
5626	Em favor da Luz
5627	As Estrelas-de-Eluna
5629	O retorno ao lar
5637	Prece desesperada
5642	Guarda Sombria
5643	Guarda Sombria
5644	Peste Devoradora
5646	Peste Devoradora
5648	Vestes da espiritualidade
5649	Em favor da espiritualidade
5650	Vestes da escuridão
5651	Em favor da escuridão
5652	Bagata da Fraqueza
5654	Bagata da Fraqueza
5658	Toque de Fraqueza
5660	Toque de Fraqueza
5662	Toque de Fraqueza
5673	A graça de Eluna
5676	Fluxo arcano
5677	Fluxo Arcano
5679	Peste Devoradora
5680	Guarda Sombria
5713	Tiro e queda
5726	Inimigos ocultos
5727	Inimigos ocultos
5729	Inimigos ocultos
5730	Inimigos ocultos
5741	O Cetro de Luz
5742	Redenção
5762	Rosarães Guima
5763	Caçada na Selva do Espinhaço
5781	Elixir de memórias esquecidas
5801	A forja do Pico Penacho de Fogo
5802	A forja do Pico Penacho de Fogo
5803	O escaravelho de Araj
5804	O escaravelho de Araj
5821	Procura-se guarda-costas
5845	Da honra perdida
5846	Do amor e da família
5861	Encontrando Myranda
5862	Subterfúgio Escarlate
5863	O Complexo Dunamalho
5881	Chamando as reservas
5882	Bálsamo via caça
5901	Praga de cupins!
5902	Praga de cupins!
5903	Praga de cupins!
5904	Praga de cupins!
5921	Clareira da Lua
5922	Clareira da Lua
5923	Atendendo o chamado
5924	Atendendo o chamado
5925	Atendendo o chamado
5926	Atendendo o chamado
5928	Atendendo o chamado
5929	Espírito do Grande Urso
5930	Espírito do Grande Urso
5931	De volta a Darnassus
5932	De volta ao Penhasco do Trovão
5941	De novo com Crona
5943	Caravana Gizelton
5944	No mundo dos sonhos
5961	O campeão da Rainha Banshees
6001	Corpo e coração
6002	Corpo e coração
6004	Negócios inacabados
6021	Zaeldarr, o Proscrito
6023	Negócios inacabados
6024	A súplica de Hameya
6025	Negócios inacabados
6027	O Livro dos Anciãos
6028	O relatório de Visteterna
6029	O relatório de Visteterna
6030	Duque Nicolau Zverenhoff
6041	Quando Leandro canta, eu fico violento
6042	Pequenos transtornos da Morte-em-Vida
6061	Domando a fera
6062	Domando a fera
6063	Domando a fera
6064	Domando a fera
6066	O caminho do caçador
6069	O caminho do caçador
6071	O caminho do caçador
6072	O caminho do caçador
6073	O caminho do caçador
6075	O caminho do caçador
6081	Treinando a fera
6082	Domando a fera
6083	Domando a fera
6084	Domando a fera
6085	Domando a fera
6086	Treinando a fera
6087	Domando a fera
6088	Domando a fera
6089	Treinando a fera
6101	Domando a fera
6102	Domando a fera
6103	Treinando a fera
6121	Novas lições
6122	A fonte principal
6123	Colhendo a cura
6124	Curando os doentes
6125	O poder sobre os venenos
6126	Novas lições
6127	A fonte principal
6128	Colhendo a cura
6129	Curando os doentes
6130	O poder sobre os venenos
6132	Me tira daqui!
6133	A mando do lorde patrulheiro
6134	Vá catar fantasmoplasma!
6135	Ah, Quiroscuro, como vos odeio...
6136	O corpulento
6141	Irmão Anton
6142	Boa isca
6143	Camarão que dorme a onda leva
6144	Chamado ao comando
6145	O mensageiro carmesim
6146	O ardil de Nathanos
6147	Retorno a Nathanos
6148	Demétria, o Oráculo Escarlate
6161	O tesouro de Rodovalho!
6162	A última batalha de um marido
6164	O livro-caixa do Augustus
6181	Mensagem rápida
6182	O primeiro e último
6183	Em honra aos mortos
6184	Flint Umbramais
6185	As Pestes do Leste
6186	A ascensão do Arauto da Praga
6261	Dungar Tragolongo
6281	Siga para Ventobravo
6282	Harpias ameaçadoras
6283	O sangue das Furissangue
6284	Aracnofobia
6285	Entrega para Ludovico
6301	Ciclo de renascimento
6321	Suprimentos para o Sepulcro
6322	Miguel Garreta
6323	Carona para a Cidade Baixa
6324	Fale novamente com Rodrigo
6341	O butim de Teldrassil
6342	Voo para Auberdine
6343	Resposta para Nessa
6344	Nessa Cantonegro
6361	Um pacote de peles
6362	Voo para o Penhasco do Trovão
6363	Tal, o Mestre de Mantícoras
6364	Fale novamente com Jahan
6365	Encomenda para Gryshka
6381	Vida nova
6382	A caçada do Vale Gris
6383	A Caçada do Vale Gris
6384	Carona para Orgrimmar
6385	Doraso, o mestre de mantícoras
6386	Retorno à Encruzilhada.
6387	Alunos brilhantes
6388	Grif Trovino
6389	Praga de cupins!
6390	Praga de cupins!
6391	Carona para Altaforja
6392	Fale novamente com Brock
6393	Guerra elemental
6394	A picareta de Thazz'ril
6395	O último desejo de Marla
6401	Kaya está viva
6402	Encontro marcado em Ventobravo
6403	O grande baile de máscaras
6421	Ravina da Avalanche
6441	Chifres de Sátiro
6442	Nagas na Praia de Zoram
6461	Fome sangrenta
6462	Patuá troll
6481	O terrano se ergue
6482	Liberdade para Ruul!
6501	O Olho do Dragão
6502	Amuleto da Chama Dracônica
6503	Vanguardeiros do Vale Gris
6523	Proteja Kaya
6541	Apresente-se a Kadrak
6542	Apresente-se a Kadrak
6543	Os relatórios dos Brado Guerreiro
6544	Junte-se aos bons
6548	Vingue minha vila
6566	O que o vento carrega
6567	O campeão da Horda
6568	O testamento de Rexxar
6569	Ilusões ópticas
6570	Ardeluta
6571	Suprimentos do Brado Guerreiro
6582	O teste dos crânios: Áugure
6583	O teste dos crânios: Somnus
6584	O teste dos crânios: Chronalis
6585	O teste dos crânios: Axtroz
6601	Ascensão...
6602	Sangue do Campeão dos Dragões Negros
6603	Problema em Hibérnia!
6604	Coruscante enfurecido
6605	Sujeitinha esquisita
6621	O rei dos Torpeflora
6627	Teste de saber
6628	Teste de saber
6629	Mate Grundig Nuvem Negra
6641	Vorsha, a Açoitadora
6681	Corvoforte, a mansão
6721	O caminho do caçador
6761	Uma nova fronteira
6762	Ravine Saturna
6844	Umbero, o arquivista
6845	Desvendando segredos do passado
6981	A lasca faiscante
7003	Querida, encolhi os gigantes
7383	Coroa da Terra
7541	Serviço para a Horda
7562	Mor'zul Trazangre
7563	Raiva de Sangue
7564	Olholouco
7582	O revestimento da prisão
7601	O que Niby ordena
7602	Essência Vil Impecável
7603	Núcleo Infernal de Kroshius
7623	Lorde Nihilus
7624	Ulathek, o traidor
7625	Poeira Estelar Zorothiana
7627	Roda da Marcha Negra
7628	Vela do Juízo Final
7637	Ênfase em sacrifício
7638	Lorde Grayson Quebrassombra
7639	O devido julgamento
7640	Exorcizando a Várzea do Medo
7641	O trabalho de Grimand Elmore
7645	Ração de Cavalo Enriquecida com Mana
7646	O Cristal Divinatório
7648	O melhor trabalho de Grimand
7667	Ajuda material
7670	Lorde Grayson Quebrassombra
7701	PROCURA-SE: Feitor Maltorius
7721	Bota dez aí, chefia!
7722	Segue o fluxo
7723	Malditos dedos gordos
7724	Toco cru pegando fogo
7727	Incendossauro? É de comer?
7728	OBJETOS ROUBADOS: Alcaraviz de Ferraria e Luneta do Espia
7729	TEMOS VAGAS: desbancando a concorrência
7730	Infestação Zukk'ash
7731	Cravaçoite
7732	O relatório dos Zukk'ash
7733	Melhoria de qualidade
7734	Melhoria de qualidade
7790	Onde o rio termina
7791	Doação de lã
7792	Uma doação de lã
7793	Doação de seda
7794	Doação de magitrama
7795	Doação de runatrama
7798	Uma doação de seda
7799	Uma doação de magitrama
7800	Uma doação de runatrama
7802	Doação de lã
7803	Doação de seda
7804	Doação de magitrama
7805	Doação de runatrama
7807	Doação de lã
7808	Doação de seda
7809	Doação de magitrama
7811	Doação de runatrama
7813	Uma doação de lã
7814	Uma doação de seda
7815	Mordeliscas, cara!
7816	Gammerita, cara!
7817	Uma doação de magitrama
7818	Uma doação de runatrama
7820	Uma doação de lã
7821	Uma doação de seda
7822	Uma doação de magitrama
7823	Uma doação de runatrama
7824	Uma doação de runatrama
7826	Uma doação de lã
7827	Uma doação de seda
7828	Espreitando os espreitadores
7829	Caça às bestas
7830	Vingar os caídos
7831	Uma doação de magitrama
7833	Uma doação de lã
7834	Uma doação de seda
7835	Uma doação de magitrama
7836	Uma doação de runatrama
7839	Arruaceiros Ramatorpe
7840	Banha perdeu o almoço
7844	Primos canibais
7845	Capturaram o Ancião Presa-arrancada!
7846	Pegue a chave!
7847	Uma resposta para Primeva Presa-arrancada
7849	Angústia da separação
7850	Recipientes negros
7861	Procura-se: Sacerdotisa Torpe Bagata e seus lacaios
7862	Temos vagas: Capitão da Guarda da Aldeia Revatusco
7905	A Feira de Negraluna
7926	A Feira de Negraluna
8151	O amuleto do caçador
8153	Galhada de ginete
8231	Furando onda
8233	Um pedido simples
8234	Saco lazúli lacrado
8235	Fragmentos codificados
8250	Magiaria
8251	Pó Mágico
8252	Coral de sirenas
8254	Ajuda aos cenarianos
8255	Ginetes sagrados
8256	A linfa de morte-viva
8273	A gratidão de Urraca
8275	A retomada de Silithus
8276	A retomada de Silithus
8277	Peçonha mortal do deserto
8278	A última esperança de Noggel
8279	O dicionário do crepúsculo
8280	Defendendo as linhas de suprimento
8281	Aumentando a segurança
8282	Algibeira perdida do Noggel
8283	Procura-se: Agarramata, o Terror das Areias
8284	O mistério do crepúsculo
8285	O desertor
8287	Intenção terrível
8304	Querida Natália
8306	No ventre da loucura
8308	A carta perdida de Brann Barbabronze
8309	À procura de glifos
8310	Quebrando o código
8318	Comunicação secreta
8320	Geolordes do Crepúsculo
8321	Viral, o Vil
8323	Crentes Fiéis
8365	Chapéus de pirata, io-hô!
8366	Recadinho dos Mares do Sul
8410	Mestre dos elementos
8411	Dominando os elementos
8412	Totem de espírito
8414	Dissipando o mal
8415	Morro do Ventogelante
8416	Pedras do Flagelo inertes
8417	Um espírito atormentado
8419	Pedido de diabrete
8421	O enchimento errado
8423	Parentesco guerreiro
8424	Guerra aos devotos da sombra
8460	Aliando-se aos Presamatos
8461	Lenha Morta do Norte
8462	Fale com Nafien
8464	Atividade Invernosa
8465	Fale com Salfa
8470	Totem ritual de Lenha Morta
8471	Totem Ritual Invernoso
8551	O baú do capitão
8552	A faixa com monograma
8553	O alfanje do capitão
8554	Confrontando Negolash
8922	Um dispositivo sobrenatural
8923	Um dispositivo sobrenatural
8924	Em busca de ectoplasma
8925	Fonte de energia portátil
8928	Comerciante ardiloso
8929	À procura de Anthion
8930	À procura de Anthion
8960	O infeliz destino de Bodley
8963	Componentes importantes
8964	Componentes importantes
8965	Componentes importantes
8977	Fale novamente com Deliana
8978	Fale novamente com Mokvar
8986	Mais componentes importantes
8988	Mais componentes importantes
8997	De volta ao começo
9051	Exame de intoxicação
9052	Veneno de Pétala Sangrenta
9063	Torwa Mateiro
9364	Magia fragmentada
65593	Corações dos amantes
65597	A vinculação
65601	O amor machuca
65602	Amar é...
65603	A vinculação
65604	A vinculação
65610	A esperança é a última que morre
76156	À espreita com a Mãe Terra
76160	À espreita com a Mãe Terra
76240	À espreita com a Mãe Terra
78088	Estranho artefato
78089	Conselho de Ventobravo
78090	Segunda opinião
78091	O sal de cada dia
78092	É preciso destruí-lo
78093	De volta a Dinis
78124	Almanaque de Nar'thalas
78127	O Compêndio de Dalaran
78142	Encantamentos e esplendores
78143	Segredos dos sonhadores
78145	Manual de Sistemas Arcânicos
78146	Pergaminhos de Goaz
78147	Crimes contra a Anatomia
78148	Runas dos Reis Feiticeiros
78149	Fúria da terra
78150	Rato de biblioteca
78261	A Trompa de Xelthos
78270	Gazuas goblínicas
78676	Olho de Bhossca
78823	Terror dos céus do deserto
78830	Terror dos céus do deserto
79007	... e aquele bilhete, hein?
79008	... e aquele bilhete, hein?
79092	Diário de pesquisa do arquimago Teócrito
79093	Rumi de Gnomeregan: Trabalhos Reunidos
79095	A Cartilha Metafísica do Boticário
79096	Ataeric: Sobre Curiosidades Arcanas
79097	Baxtan: Sobre Magias Destrutivas
79192	Degraus
79229	Roubo na estrada
79235	Em fuga
79236	Vai uma cerejinha aí?
79242	Sem honra entre ladrões
79358	Tempestade, terra e fogo
79360	Auxílio elemental
79362	Escudo do Brando
79363	Espada de Sílvia
79364	De olhos no céu
79365	Ventos sob as asas
79366	Ouça meu chamado
79442	As armas da tempestade
79535	Basiliscos: quem tem medo de virar pedra?
79536	Rato de biblioteca mor
79624	Qualquer um cozinha
79677	Ida rápida ao mercado
79678	Degustação
79939	O martelo quebrado
79940	Um irmão perdido
79947	Geomancia: a verdade nua e crua
79948	Magia defensiva básica
79949	Uma rede de mentiras: desmascarando mitos e lendas
79950	Demônios e Você
79951	Múmias: um guia para os desagradáveis mortos-vivos
79974	Trabalho suado
79975	Punho da Águia
79976	Deve ser aqui
79980	Rabisco
80411	O Talismã de Kazdor
81762	Boas novas
81764	O mercador misterioso
81765	Elric, paladino do Punho de Prata
81790	Material significativo
81885	O ritual
81900	A fera ardente
81917	A corrente que ata
81924	Sabedoria dos guardiões
81944	Um novo propósito...
81947	Feitiçaria sanguínea
81949	Lendas dos Sábios das Marés
81952	Etiqueta Cotidiana
81953	Desenho forjado em pedra
81954	Jornadas Venenosas
81955	A Mente Metálica
81956	Códice do Conjurador
82084	Uma lição de escrita
82135	O preço da esperança
82208	Rato de biblioteca mor
83934	Cadê o dinheiro?
84135	Robô praiano
84137	Amor de máquina
84138	Favores gelados
84146	Ao resgate da bolsa vermelha
84147	Uma proposta honesta
84148	Uma proposta honesta
84151	Uma proposta honesta
84155	Uma proposta honesta
84156	Uma proposta honesta
84160	Uma proposta honesta
84161	Uma proposta honesta
84172	Recompensa justa
84319	Bah, tu não fez isso!
84330	Um tiquinho de necromancia
84377	O fim da Horda Sombria
84395	Batata de morto-vivo
84396	Magma ou lava?
84397	Atlas de Kalimdor Setentrional
84398	A Luz: um estudo
84399	Cabum!
84400	O cavaleiro e a senhora
84401	Flagelo: ameaça morta-viva ou sociedade incompreendida?
84402	Introdução à Necromancia
86574	Entrega nas Torres de Pedra
86576	Berloques Furissangue
86577	Amostra de putrescência
86585	Estandarte dos Caídos
86611	Badulaque do Lorde Cervo
86612	Badulaque do Lorde Cervo
86613	Ferramentas de Escavação
86614	Prata das ondas
86615	Obrigações de tratado
86616	Totens reaproveitados
86620	Resgate de filhotes
86667	Preso na neve
86746	A ameaça Legashi
86752	Relatório ao Rugifúria
86757	Retardando o avanço dos orcs
86758	Faca na ferida
86776	Ingredientes para a forja
86777	Mestre Dremedo
86784	Paus e ossos
86791	Os batedores Bocanera perdidos
86792	Dizimando as forças deles
86796	Até mais, sátiros
86797	Retorno ao Rugifúria
86798	Reforços dos Presamatos
86799	Corrupção invasora
86804	Uma fonte improvável
86812	Transmutação de tintura
86813	Panaceia potencial
86814	Contraofensiva dos Bocanera
86925	Sim salabim
86926	Caldeirão pra mim
86927	Aguardente corrente
87288	Pelagens de sabre-da-noite macias
87295	Superfície defletora
87346	Chefe Gorjassangue
87491	Centelha da liberdade
87492	Cristal sinistro
87494	Contaminação microcristalina
87760	Mergulhador sagrado
88756	Fogo no paiol
88807	Morte às Iralisca
88809	Preservando Eldarath
88812	A retomada dos Cristacorvo
88813	A cabeça da serpente
88821	Fazendo contato
88857	Salvando uma sentinela
88884	Tabuletas altaneiras
88917	Saqueadoras serpeantes
89001	Um lar na serrinha
89013	Zum de vespa, um ímã
89015	Pesca mortal
89037	Ladrões murlocs
89038	Uma tarefa monumental
89053	Sua última recompensa
89228	Pescaria na fronteira invernal
89470	Notícias agourentas
90487	Antigos aliados
90647	O Cajado da Montanha
90702	Túmulo profanado
90750	Mais trabalho?
90854	Couro contra as intempéries
90865	Os olhos dos vigilantes
90902	Redescobrindo a Luz
91208	Aprender a conviver
91209	Continue seu treinamento
91282	Um segundo lar
91285	Murlocs nos portões
91294	Um passeio pelo pátio
91316	Reformas
91317	Os manchados
91488	Um lar na serrinha
91497	Selos dos sin'dorei
91500	Uma aposta explosiva
91531	Vingança bem-sucedida
91538	Tomo Sin'dorei da Evocação
91547	Tomo Sin'dorei da Evocação
91568	Longas caminhadas na praia
91569	Ouro azul
91608	Zum de vespa, um ímã
91610	Pescaria na fronteira invernal
91611	Pesca mortal
91685	Meridiano da terra
91688	Ao Pico da Eternidade
91697	Conhecendo os anciãos
91723	Instrumentos delicados
91724	Instrumentos delicados
91725	Suprimentos de encantamento roubados
91732	Aço de primeira
91733	A jusante
91734	Contato remoto
91735	Contato remoto
91737	Contato remoto
91740	Cabeça de Coaxinho
91741	Livro mordiscado
91743	Fome de conhecimento
91745	Consultoria em mineração
91746	Cabeça de Patolmo
91751	Pelagens de lobo ásperas
91752	Livro com figura também é leitura
91753	Uma aula encantadora
91754	Passa terra que sara
91755	De folhas a fórmulas
91758	Siga aquele kobold!
91770	Casco corroído
91772	Silêncio! Área de caça a kobolds
91775	Devolução de livros
91777	Livros raros
91794	Bandeiras dos que nos antecederam
91858	Incidente diplomático
91859	Dupla intrigante
91860	Destino sórdido
91861	Entrando no Castelo Fenris
91862	Lúmina Cantavento
91877	À caça de caçadores de demônios
91881	O posto ocidental
91882	A Grande Aliança
91883	Lança do Senhor Celeste
91920	Olhos selvagens
91921	Reencontrando Quintino (de novo)
91923	Celastrus, o Amargo
91952	A fonte da corrupção
92008	Peças de primeira
92009	Caixótimo
92011	Excursão ecológica
92014	Buraco de raposa
92015	Gambás de negação de área
92016	O exame das raízes
92017	Ventos purificadores
92020	O Calhamaço dos Lagartões, de Hol'anyee
92064	Pouso forçado
92065	Retomada Bocanera
92066	Os ursos gêmeos
92069	Garras que rasgam, presas que perfuram
92070	Uma lembrança perdida
92100	Em qualquer lugar, menos aqui
92101	Ascensão pelo legado
92102	Enaltecimento
92109	Meu primeiro conjunto de alquimia
92110	Minha primeira poção de verdade
92111	Sobre amigos e pelos
92124	Inventário de livros
92147	Ao socorro das Plumalta
92169	Acerto de contas com o Pacto
92171	Alçando novas alturas
92317	Vida roubada
92328	A arte do cerco
92329	Problemas retumbantes
92335	Cinzas da ascensão da Legião
92343	A raiz da questão
92344	A raiz da questão
92345	Sob Nordrassil
92346	Sob Nordrassil
92415	Lembre-se de que eu te amo
92432	Um pedido alarmante
92433	Culinária de gente grande
92434	Sangue nas ruas
92446	Coçador de Cabeça
92449	Morte aos mortos-vivos
92456	Uma amostra verde
92457	Fome arcana
92458	No centro da instabilidade
92459	Amigo do Kirin Tor
92460	A maturidade
92461	Harmonia em equilíbrio
92462	Investigação da infestação
92463	A rainha cirromosca
92464	Agitação elemental
92465	Agitadores
92466	O chamado da terra
92467	O chamado da terra
92468	O chamado da terra
92469	Fale novamente com Rorian
92470	Má-triarca
92471	Aetheen das Ventanias
92472	O próximo passo
92473	Ocupação agressiva
92474	Caindo com estilo
92479	Carta garranchada
92481	Estudante do arcano
92482	O caminho do caçador
92483	Um lar nas sombras
92484	Comunhão com os elementos
92485	Estudante da natureza
92489	Poder esmagador
92500	Um pedacinho do céu
92514	Boas-vindas à Aldeia de Shen'dar
92515	O gargalo das garraltivas
92516	Hipogrifos hostis
92517	O elemento criminoso
92519	Reabastecimento da enfermaria
92528	Entre os fiéis
92529	Aldeia de Falaath
92533	Instrumentos do mal
92544	Bandido Al'Aketh
92550	Pânico no planalto
92551	Suprimentos roubados
92553	Reabastecendo a despensa
92579	Rumo a Valanaar
92591	Morte definitiva
92592	Morte definitiva
92593	Avalanche de corrupção
92594	Risco de incêndio florestal
92595	Os Moldavento
92596	A Alta Ordem
92597	Leitura dos meridianos
92598	O dom da visão do céu
92609	Penas aerodinâmicas
92612	Ajuda na Clareira da Lua
92640	Tempos desesperados
92642	Sabotando a logística
92643	O desertor
92644	Uma notícia infeliz
92645	Quebrando a quebradora
92646	Confronto com Lorthuna
92679	Dízimo de sangue
92682	Faça alguma coisa útil
92683	Pó de asaleve
92684	Vagaventos turrões turrões
92685	As colinas têm olhos
92693	Defendendo o que é nosso
92698	Qual é o meu propósito?
92699	O Magíster Supremo
92700	A Grande Vidente do Céu
92701	Rumo a Valanaar
92702	Não se nega um galho a quem precisa
92703	Dê as boas novas
92706	PROCURA-SE: Bruuz
92707	O gigante no esconderijo
92708	Uma grande aventura
92709	Uma grande aventura
92727	O erudito desaparecido
92741	Visitantes indesejados
92742	Testando os poços
92743	A coroa do conquistador
92744	Guelras de Murloc
92745	A situação das minas
92747	Espionagem no Arroio da Lua
92748	Consulta explosiva
92750	Detonação à distância
92751	Detonação à distância
92752	Consulta explosiva
92753	Destruição nas Minas Mortas
92754	Nova necessidade de proteção contra a sombra
92814	Procura-se alfaiate
92817	Técnica em couro
92818	Grandes não, ENOOORMES machados sólidos de ferro!
92819	Destruição nas Minas Mortas
92833	A queda de Ve'han
92834	Paz não é opção
92840	Caça ao vento
92841	Vale dos Ossos
92842	Primo em terras estrangeiras
92844	Montanhas de ossos
92846	Necromantes proscritos
92847	Lágrimas corruptoras
92849	O erudito desaparecido
92850	O erudito desaparecido
92858	PROCURA-SE: Ohk'zi
92859	Mortalha da Natureza Invernal
92860	A serviço de Zefras
92867	Zelando pela bastilha
92871	A serviço de Zefras
92872	Passos de obediência
92873	Prova de conceito
92878	Literalmente sem palavras
92880	Retorno a Valanaar
92881	O pedido do Sumo Ancião
92893	Sem piedade com os fracos
92894	Levantando os ossos
92909	Quem ceifa os ceifadores?
92910	Quem ceifa os ceifadores?
92911	Quem ceifa os ceifadores?
92914	Pilares estranhos
92947	Fazendo nossa jogada
92959	Ancientes moribundos
92960	Essência Efêmera Drenada
93016	Uma breve aula de história
93034	Vale dos Ossos
93035	Quem assola os assoladores?
93036	Infiltrando-se na seita
93037	Prospectando os proscritos
93041	Encarando a verdade
93044	Um brado purificador
93045	Teste sua teoria
93058	Salvando os nossos
93062	Enterro dos ossos
93065	Prepare-se para a batalha
93066	Refúgio dos Costagulha
93072	Soluções de longo prazo
93089	O que vem depois
93090	O que vem depois
93122	Dando uma olhada
93125	Indo para casa
93127	As sentinelas do pico
93129	Ameaça de inanição
93159	O eremita estranho
93160	O tesouro da floresta
93165	Menos misericórdia, mais orelhas
93172	Liberte os Abantesmas
93176	Meus amiguinhos
93188	De volta a Orgrul
93197	Restabelecendo a comunicação
93224	Totens de Centauro Entalhados
93225	Totens de Centauro Entalhados
93226	Amizade se compra: Magram
93227	Amizade se compra: Gelkis
93269	O posto mais alto
93317	Temporada do caranguejo
93318	PROCURA-SE: Vulgara, a Insaciável
93319	Pedras eólicas roubadas
93320	Defendendo a torre
93341	Jardins Desolados
93362	Olha o que fizeram com minhas peônias
93383	Controle de solo chamando Trocamola
93394	Conhecendo o magíster
93404	Podridão e remorso
93406	Entregas descongeladas
93407	Um espinho na sola da pata
93422	Apagão Aguilhanegra
93429	Sangue do meu sangue
93430	Boa isca à casa torna
93443	Caixote de entrega perdido
93444	O fim da fera
93450	Problemas fantasmais
93461	Boas-vindas à Aldeia de Shen'dar
93464	Mago visitante
93465	Anotações sobre a draenetista
93510	Memórias pesarosas
93521	Trama contra os deuses
93546	Minério de ferro espectral
93547	Uma solução espinhosa
93551	Enaltecimento
93552	Coleta de pedras eólicas
93584	Seita suspensa sumariamente
93585	Luz própria
93594	A palavra da floresta
93601	Repassando a culpa
93604	Sangue de Agamaggan
93606	Um javalitígio
93615	Gatinhos e gatões
93617	Caça e caçador
93663	Mercadoria extraviada
93678	Resumo das anotações sobre a draenetista
93679	Visões de outrem
93680	Chave da cidade
93684	Perdido e encontrado
93685	A serviço de Kum'isha
93735	O constructo quebrado
93736	Espíritos indesejáveis
93737	O constructo quebrado
93738	O constructo quebrado
93739	Explorando a Horda
93740	Sangue por sangue
93746	Reação firme
93747	Da violência ao verdor
93759	A fartura da natureza
93773	O Pacto
93786	Mensagem escrita em sangue
93787	Comida fácil
93788	Lâminas emprestadas
93791	Conversando com Belann
93797	Ramos ao vento
93825	Bênçãos oferecidas pela casca
93826	Pavor para os Lenha Morta
93827	Proteções levadas pelo vento
93831	Geleia de patadoce
93835	Confronto com Lorthuna
93836	O destino de Zefras
93848	Trabalho bem-feito
93862	Devolução de caixotes
93926	O Posto do Oeste
93927	Último pedido
93948	Entrega de sinete
93949	De antena em pé
93951	Leve beleza
93952	Equilíbrio pela força
93958	O sanctum sanctorum
93963	Explorando a Aliança
94003	O Baluarte do Rompe-céus
94006	O grande espírito de ursera
94007	Domando a fera
94013	Domando a fera
94050	Treinando a fera
94369	O destino de Zefras
94373	O chamado da terra
94374	O chamado da terra
94375	O chamado da terra
94411	Magos metidos
94413	Uma afronta mágica
94414	As âncoras de Zefras
94427	Uma lição de divindade
94434	Uma lição de divindade
94435	Uma lição de divindade
94436	Uma lição de divindade
94438	Uma lição de divindade
94440	Uma lição de divindade
94441	Uma lição de divindade
94449	Clamor do fogo
94465	Clamor do fogo
94466	Clamor do fogo
94467	Clamor do fogo
94468	Clamor do fogo
94479	O lixo de uns...
94483	Mostre a eles como se faz
94484	Silêncio enervante
94485	Lágrimas da dama
94486	Penas isolantes
94487	Indesejados e indignos
94488	Os laços que unem
94489	As feridas da traição
94490	Missiva rasgada
94491	O destino do esconderijo
94493	Sacrifício em vão
94494	Clamor da Água
94495	Clamor da Água
94497	Clamor da Água
94499	Clamor da Água
94500	Clamor da Água
94501	Clamor da Água
94502	Clamor da Água
94503	Clamor da Água
94504	Um começo com os Pele de Árvore
94505	Clamor da Água
94568	Os verdadeiros planos da seita
94614	Inimigos de água doce
94615	Um mistério cavalar
94617	O coiote se dá mal
94618	Os alazões fugitivos dos Macário
94638	Força e misericórdia
94774	Graça divina
94782	O posto ocidental
94789	Clamor do Ar
94792	Domando a fera
94793	Treinando a fera
94819	Plano de contingência
94824	Clarão desconcertante
94829	O que perdemos
94832	O anel de Belle
94841	Caixote de entrega perdido
94842	A fragrância do crescimento
94843	De sementinha a brotão
94857	Se ninguém escutar a queda da árvore...
94858	O que sobrou
94863	Domando a fera
94864	Domando a fera
94872	Amizade se compra: Magram
94873	Amizade se compra: Gelkis
94879	Fragmentos de saber
94881	Berloques misteriosos
94884	Uma descoberta perturbadora
94885	Registro do Marechal-de-campo
94890	Traga a cabeça dele
94891	Notícias para Ermoforte
94894	A ameaça crepuscular
94895	Caixote de entrega perdido
94896	Auxílio aos refugiados
94897	O destino de um amor
94911	Cria da natureza
94912	Cria da natureza
94913	Clareira da Lua
94914	Clareira da Lua
94926	Larga o martelo
94929	Entregando o segundo carregamento
94930	Caixote de entrega perdido
94931	Serras surrupiadas
94946	A cidade mágica de Dalaran
94947	Boas-vindas a Azeroth
94963	Mordendo a mão
94968	Olho de Mugg
94971	O corcel de um paladino
94972	Tomo do Crepúsculo
94974	Ingredientes-chave
94975	Um símbolo de vingança
94978	Domando a fera
94979	Domando a fera
94980	Molde Krol'dok
94981	Ingredientes-chave
94982	Olho de Mugg
94983	Lembranças do Crepúsculo
94997	Essência duradoura
94998	Cacarecos curiosos
95006	Poder roubado
95026	Morte aos mortos-vivos
95027	Penas aerodinâmicas
95034	A dívida
95036	Uma lâmina beijada pela lua
95041	Acumuladores de dados
95059	O caixote de Faiscansa
95062	O caixote de Faiscansa
95065	Hora da pesca
95111	Um talento subestimado
95118	Selvagens da água salgada
95119	Concorrência nada amigável
95121	Um gostinho do mar
95122	Expansão desenfreada
95123	Alto lá, cães sarnentos!
95124	Almirante Lamora
95125	Obra-prima de Ott
95126	A lâmina de prataluna
95140	Velho Olho-de-fogo
95141	A caminho de Rog'mar
95143	Procurando Tan'jani
95144	Entrega de além-mar
95156	Mete feno e desce o aço
95161	Lembre-se de que eu te amo
95165	Até mais, seus patifes!
95184	A lâmina mais afiada
95189	Escudo de Lordaeron
95194	Nosso homem em Theramore
95196	Não baixe a guarda
95198	O retorno do rei?
95212	Sela com selo de qualidade
95213	Pó Explosivo Roubado
95214	Pó Explosivo Roubado
95217	O ferreiro da Pedreira
95218	Mais do mesmo
95219	De porto a porto
95248	Ao Pico da Eternidade
95254	PROCURA-SE: Garradilha
95260	Pavor das profundezas
95264	Shaw precisa saber
95267	O monstro vem à tona
95283	Os Kor'kron desaparecidos
95284	A elite da elite
95285	Lugar certo, hora errada
95288	Paraíso dos contrabandistas
95293	Surpresa da contrabandista
95295	Conheço um cara
95296	Frete e manuseio
95314	O elixir verde do Vale das Sombras
95315	O relatório das Sendas do Rio
95316	O método experimental
95317	Farta documentação
95318	Gosto de cinza
95319	Coleção cristalina
95320	Pergunta curiosa
95322	Em busca do carregamento
95325	Fomos roubados!
95326	O grande acerto de contas
95327	Tudo tá bem quando termina bem
95328	Resíduo do Horror Sussurrante
95330	Amor ao próximo
95349	Harmonia Telúrica
95350	Boas-vindas a Azeroth
95378	A cabeça da hidra
95379	Uma vingança tão doce
95380	Uma fonte abundante
95428	O decreto de Fortapunho
95494	Perna e orgulho feridos
95495	O curtumeiro ermitão
95507	A caça de Vrang
95508	Convidados indesejáveis
95511	Seu primeiro amigo felino
95534	Mistério em Strahnbrad
95561	Maçante
95562	Cortem as cabeças
95568	Sementes da nova estação
95569	A esperança das corujas
95603	Sossego sem morcego
95611	Ritos de respeito
95613	A luz que nunca se apaga
95615	In memoriam
95621	Problema no vale
95642	Magias abomináveis
95643	Expurgo indiscriminado
95646	Pavores no planalto
95663	Boatos dos Presa do Dragão
95682	Presa fácil
95697	Mudando o cardápio
95737	Procurando Tina
95748	As lendas antigas dos Gurubashi
95753	Desafio do lobo do deserto
95766	Amiga emplumada
95770	Localizando a cidade perdida
95773	Inimigos na água
95774	O nome dela era Olgra
95775	A Cidade Afogada
95776	Escamoura boa é Escamoura...
95786	Um conhecido na Costa Sul
95787	Tabuletas afogadas
95788	Magias da Cidade Afogada
95789	Divinassais escusos
95791	O capitão dos Divinassais
95793	Contenção da maré demoníaca
95798	A teia de magias
95799	Achados para a Liga dos Exploradores
95803	Uma prova de boa-fé
95805	Graça de An'she e Mu'sha
95810	O transporte da relíquia perdida
95882	PROCURA-SE: Batedor Mestre Vargas
95883	A alma torturada
95884	A pedra de oferenda
95885	A oferenda de sangue
95913	Digno de uma princesa
95924	Climão no sítio de escavação
95925	Mapeando o caminho adiante
95926	O cristal escuro
95928	Elementos cristalinos
95943	Os apuros do encarregado
95951	Buscar e talhar
95955	Espeta eles
95961	Dando no pé
95981	De olho nas estradas
95982	Não me pagam pra isso
95991	PROCURA-SE: Gorjalma
95992	PROCURA-SE: Gorjalma
95998	Vida ao ar livre
95999	PROCURADO: Incinerador Gar'im
96003	Drenando a malignidade
96009	Espeto de pau
96010	Fragmentos dos pilares
96016	As armas da tempestade
96018	Potencializando os pilares
96025	Quando o corvo voa
96031	Introdução ao acampamento: Couraria
96044	Introdução ao acampamento: Ferraria
96045	Introdução ao acampamento: Alquimia
96046	Introdução ao acampamento: Mineração
96047	Introdução ao acampamento: Primeiros Socorros
96050	Introdução ao acampamento: Pesca
96055	Introdução ao acampamento: Herborismo
96056	Introdução ao acampamento: Esfolamento
96057	Introdução ao acampamento: Alfaiataria
96058	Introdução ao acampamento: Engenharia
96059	Introdução ao acampamento: Encantamento
96060	Expectativas temperadas
96075	Em alta demanda: registros jurídicos de Rocha Negra
96077	O anel de Belle
96078	Uma lenda contada ao redor da fogueira
96081	Curativos para os feridos
96084	Tem coisa nessa água
96085	Contaminação rio acima
96088	Em alta demanda: relíquias titânicas
96101	Vida ao ar livre
96102	Introdução ao acampamento: Alfaiataria
96107	Penas para flechas
96108	Pontas envenenadas
96125	Estou cansado, chefe
96131	Velho, sim, mas velho amigo
96135	Ouça meu chamado
96137	Adaga de Íria
96138	Arco de Américo
96139	A família Bravura
96145	A duras penas
96204	A ira da Moldavento
96209	O antigo, Orokai
96241	Eu tô falando de toxinas, cara
96246	Sacos Bocanera
96252	Tesouros maculados
96255	Amálgama de tutano
96259	Defendendo os mortos
96260	Mais forte que o aço
96261	A Prolemadre
96262	Pinhas espinhosas
96264	Auxílio elemental
96296	Corrupção fétida
96301	Purificação poderosa
96302	Arquiabsolvilção
96303	Bruma da memória
96321	O deus moribundo
96322	A vingança amargou
96332	Um pouco de vingança
96334	Bandanas vermelho-sangue
96376	Segredos de estado
96379	Segredos de estado
96381	Um trabalhinho sujo
96390	Cortando o mal pela raiz
96391	Mapa subterrâneo
96392	Vigília de Farsen
96408	Um visitante em Dun Morogh
96435	Um fim apropriado
96438	A batalha nas Ruínas de Mannoroc
96449	O refúgio secreto de Aeonas
96476	Em busca de Aeonas
96494	Tempestade iminente
96529	Remetia a Mathias
96550	A reconvocação da batalha
96558	Consolo do soldado
96559	Pacote extraviado
96603	Magia instável
96604	Vida ao ar livre
96605	Vida ao ar livre
96606	Vida ao ar livre
96607	Vida ao ar livre
96608	Vida ao ar livre
96609	Gostinho de lar
96616	Ervas para os feridos e adoentados
96622	Descanso indolor
96626	Introdução ao Acampamento: Cozinha
96627	O aventureiro
96628	O aventureiro
96629	Introdução ao Acampamento: Cozinha
96630	A aventureira
96634	Introdução ao Acampamento: Cozinha
96638	O aventureiro
96646	Introdução ao Acampamento: Cozinha
96652	O aventureiro
96655	Introdução ao Acampamento: Cozinha
96656	O aventureiro
96658	Introdução ao Acampamento: Cozinha
96659	O aventureiro
96661	Introdução ao Acampamento: Cozinha
96666	Vínculos tocantes
96674	Ovelhas desgarradas
96770	A cabeça do mandingueiro
96771	A vingança dos altaneiros
96772	O diário do dragão
96773	O Olho do Frigífero
96774	Ídolo Gurubashi ancestral
96775	Cabeça de Zum'rah
96776	O Resplendor de An'she
96779	Sabotagem na Camarilha
96781	Qual é a grande ideia?
96782	Extração secreta
96783	Uma forma de entrar
96784	Mestre dos disfarces
96785	Mas eu não conto mesmo
96786	A emboscada da Camarilha
96796	A oficina do bosque
96797	O órfão
96798	Escuridão adentro
96800	Passou da validade
96821	Dando no pé
96822	Pela honra
96825	A fruta que fura
96830	Guiar-se pelo que não se vê
96833	Mandíbulas peçonhentas
96873	Uma dor no pescoço
96874	Um machado de arrepiar a espinha
96876	Mochila Perdida de Ukor
96877	Casco de Halikor
96895	O emissário argênteo
96896	Uma causa íntegra
96897	A Seita dos malditos
96898	Vestígios da guerra
96899	Bastilha de Bandarion
96912	Campos de honra: Semana 1
96913	Campos de honra: Semana 2
96930	Corvídea Caprichosa
96931	Subindo a montanha
96939	O equilíbrio entre vida e morte
96957	Lar, ósseo lar
96959	As fogueiras do mestre de espadas
96964	Uma criatura astuta
96971	Raposice demoníaca
96978	Veação revoltosa
96979	Revigoramento sagrado
96982	Seu primeiro kodo de montaria
96983	Yashiro anda sobre o vento
96984	No centro da instabilidade
96986	O Cavaleiro da Sepultura
96988	Fonte de poder
96989	Seu primeiro raptor de montaria
96991	Auxílio na trilha
96994	Seu primeiro lobo de montaria
96996	Seu primeiro vagaventos de montaria
96997	Um corcel fiel até na morte
96998	Cores tribais
96999	Lembranças que marcam
97000	Os veios da memória
97001	O legado da família Arqueda
97003	Chol'aruk, o Rapinante
97005	Chol'aruk, o Rapinante
97009	A miséria de Maerion
97010	Vingança cega
97017	Seu primeiro carneiro de montaria
97018	Aprendendo a montar
97022	Na presença de Danitha
97045	Seu primeiro cavalo
97046	Seu primeiro mecanostruz
97047	O cozinheiro na jaula
97048	Voltando para o porto
97049	Essência de visgo gotejante
97074	Aprendendo a montar
97119	Culinária de gente grande
97130	Segredos Gurubashi ancestrais
97168	Ajuda material
97169	A ameaça de Noctilatrus
97170	Aprendendo a montar
97173	Magia dos Bocanera
97174	Empreitada honrosa
97175	Sacrifício necessário
97176	Exorcizando a Várzea do Medo
97178	Ott, da Serraria Tarren
97179	Coleta de produtos
97188	Aprendendo a montar
97194	Aprendendo a montar
97196	O Olho do Frigífero
97197	Fragmento das Terras do Fogo
97198	Magia dos Bocanera
97200	Aprendendo a montar
97203	Aprendendo a montar
97204	Aprendendo a montar
97205	Aprendendo a montar
97220	Um favor para Philmor
97222	Mercadorias da Portaria
97223	Matriarca Garrassangre
97225	Imagens de loas esquecidos
97234	Sala de leitura
97236	Presa de Gilthyiss
97237	Direto da estante
97242	A mistura de Yelmak
97243	Clamor do fogo
97244	Clamor do fogo
97245	Clamor do fogo
97246	A marmita do Migi
97249	Comida preferida
97250	Culpa errônea justamente corrigida
97253	Peças e pedaços
97257	Clamor do fogo
97263	Sua encomenda chegou
97264	Arrancando dentilhaços
97265	Ódio aos Furiódios
97275	Por Uqueê a pressa?
97277	Grund e Gozwin
97279	Armas extraviadas
97281	Uma tempestade se formando
97282	Potencial trovejante
97284	A vingança de Vahlarriel
97286	Acesso à pesquisa
97287	Negociações arguciosas
97289	Tormento sem fim
97290	Tormento sem fim
97291	Tormento sem fim
97292	Tormento sem fim
97319	Primo em terras estrangeiras
97326	Pedra pra sentar
97327	Sacos Bocanera
97328	Algo de valor
97329	Cadê a chave?
97331	A grande fuga de Zimmix
97332	Confiando duas vezes em quem não merece
97378	Escamespelho
97386	O ataque de Grom'gol
97403	Assoladores de duas cabeças
97404	Velhas de guerra
97405	Perturbação do sossego
97411	Uma proposta honesta
97420	Reduzir, reutilizar, reconciliar
97447	Uma proposta honesta
97453	Passando a roçadeira
97485	Tradições do Penhasco
97490	Arrasar o granizo
97530	Deveres dos Dunamalho
97534	Trabalho arenoso
97536	Lixo Gnômico
97538	Pigmento para tinta
97539	Suturas de seda
97540	Oásis
97558	Pelegos para os Renegados
97617	Verificações de segurança
97663	Suprimentos e estudos
97883	O fim da Horda Sombria
97891	Entrega expressa de poções
97894	Negócios em Auberdine
97899	Introdução ao acampamento: Alquimia
97900	Introdução ao acampamento: Ferraria
97901	Introdução ao acampamento: Encantamento
97902	Introdução ao acampamento: Engenharia
97903	Introdução ao acampamento: Primeiros Socorros
97904	Introdução ao acampamento: Pesca
97905	Introdução ao acampamento: Herborismo
97906	Introdução ao acampamento: Couraria
97907	Introdução ao acampamento: Mineração
97908	Introdução ao acampamento: Esfolamento
97914	Novos horizontes
97915	Introdução ao acampamento: Alquimia
97916	Introdução ao acampamento: Ferraria
97917	Introdução ao acampamento: Encantamento
97918	Introdução ao acampamento: Engenharia
97919	Introdução ao acampamento: Primeiros Socorros
97920	Introdução ao acampamento: Pesca
97921	Introdução ao acampamento: Herborismo
97922	Introdução ao acampamento: Couraria
97923	Introdução ao acampamento: Mineração
97924	Introdução ao acampamento: Esfolamento
97925	Introdução ao acampamento: Alfaiataria
97926	Dando conta
97931	Introdução ao acampamento: Primeiros Socorros
97932	Introdução ao acampamento: Pesca
97933	Introdução ao acampamento: Herborismo
97934	Introdução ao acampamento: Couraria
97935	Introdução ao acampamento: Mineração
97936	Introdução ao acampamento: Esfolamento
97938	Introdução ao acampamento: Alquimia
97939	Introdução ao acampamento: Ferraria
97940	Introdução ao acampamento: Encantamento
97941	Introdução ao acampamento: Engenharia
97942	Introdução ao acampamento: Primeiros Socorros
97943	Introdução ao acampamento: Pesca
97944	Introdução ao acampamento: Herborismo
97946	Introdução ao acampamento: Couraria
97948	Introdução ao acampamento: Mineração
97949	Introdução ao acampamento: Esfolamento
97950	Introdução ao acampamento: Alfaiataria
97951	Introdução ao acampamento: Alquimia
97952	Introdução ao acampamento: Ferraria
97953	Introdução ao acampamento: Encantamento
97954	Introdução ao acampamento: Engenharia
97955	Introdução ao acampamento: Primeiros Socorros
97956	Introdução ao acampamento: Pesca
97957	Introdução ao acampamento: Herborismo
97958	Introdução ao acampamento: Couraria
97959	Introdução ao acampamento: Mineração
97960	Introdução ao acampamento: Esfolamento
97961	Introdução ao acampamento: Alfaiataria
97963	Introdução ao acampamento: Alquimia
97965	Introdução ao acampamento: Primeiros Socorros
97967	Introdução ao acampamento: Pesca
97968	Introdução ao acampamento: Herborismo
97969	Introdução ao acampamento: Couraria
97970	Introdução ao acampamento: Mineração
97971	Introdução ao acampamento: Esfolamento
97973	Introdução ao acampamento: Alfaiataria
97977	O chamado da natureza
97979	A Deusa provê
97985	Corações trovejantes
97987	Alta Ordem de Ventobravo
97988	Os Moldavento de Orgrimmar
98013	Forças crescentes
98021	Jornada ao Morro da Sentinela
98024	Jornada para a Encruzilhada
98025	PROCURA-SE: Jai'vhanel
98027	Colar de Crescente Rebrilhante
98028	Barão Marinous
98042	É tudo muito divertido, até que...
98046	Coroa da Terra
98059	O arsenal de Eira dos Montes
98065	Coroa da Terra
98067	Olhos das sentinelas
98069	Suprimentos de Vento Livre Roubados
98070	Um fim para as guinchadoras
98071	O brique do cervejeiro
98072	Croquinhos do céu
98093	Trabalho de campo
98094	Suporte aos batedores
98095	Vantagens valiosas
98096	Dever de irmãs
98155	Pelagens de Courirrita imaculadas
98156	Pelagens imaculadas empacotadas
98189	Devolva a estatueta
98190	Amigo da família
98191	Amigo da família
98192	Cuidado, pele afiada
98197	Espólios da guerra
98203	Mandingueiro Ti'ik
98205	Ninguém merece dragonete!
98208	Flor dos céus
98209	Flor dos céus
98215	Quem tem escama não reclama
98216	Entendendo nosso presente
98219	O tenente desonrado
98221	Das cinzas
98223	Velhos hábitos
98230	Esta terra pertencia a eles
98231	Ingrediente ativo
98233	Espada na gosma
98240	Entrega do caixote carmesim
98245	Costura Rasgaqueixo
98246	Tempos de penúria
98251	Não volto nunca mais
98252	Um caminho no Caos
98282	Perigos alquímicos
98283	Chacina
98285	Introdução ao acampamento: Engenharia
98286	Introdução ao acampamento: Encantamento
98291	Morte aos Presa do Dragão
98293	Desarmamento forçado
98297	Quebrando o ciclo
98298	A loucura de Arugal
98299	Combate à proliferação
98300	Mensagem para Altaforja
98310	Vislumbrando nosso futuro
98313	Aprofundando os estudos
98319	Protegendo a montanha
98321	Carregamento do Pederfogo
98322	Protegendo a montanha
98323	Protegendo a montanha
98325	Sangue e trovão
98326	Uivo de gelo
98340	O Espírito do Grande Felino
98341	O grande espírito felino pairavento
98342	O Espírito do Grande Felino
98362	Para o Penhasco do Trovão
98386	Serraria Alther
98387	Bloqueio aos Rocha Negra
98389	Uma luz na escuridão
98391	A Irmandade de Eluna
98392	Escuridão na clareira
98393	O Espírito do Grande Felino
98394	O Espírito do Grande Felino
98396	O Espírito do Grande Felino
98397	Para Darnassus
98398	Árvore do Oráculo
98403	Aversão pervertida
98404	O grande espírito felino pairavento
98405	O Espírito do Grande Felino
98407	Demonstração de força
98417	Trilha de vingança
98418	Fúria compartilhada
98423	O Tratado de Entendimento
98424	Anotações do Geringonça
98427	Encerrando as operações
98430	Os Passo-longo
98435	Relatório de Chifre Troante
98459	Virtude não paga a conta
98461	Amor não correspondido
98462	Mortalha da Natureza Invernal
98463	Balada badalada
98477	Magia instável
98512	Assassinos Al'Aketh
98545	A carta de Leonid
98574	Memorando Santificado
98575	Tabuleta turbada
98576	Pergaminho Glífico
98581	Runa arcaica
98601	Um caminho árduo
98731	Bênçãos do Espírito do Grande Felino
98738	Bênçãos do Grande Espírito Felino Pairavento
98739	Bênçãos do Espírito do Grande Felino
98815	Os couros do planalto
98824	Prisma pré-histórico
98887	Conflito nas Ilhas Lançanegra
98889	Conflito nas Ilhas Lançanegra
98891	Conflito nas Ilhas Lançanegra
98893	Conflito nas Ilhas Lançanegra
98895	Conflito nas Ilhas Lançanegra
98897	Conflito nas Ilhas Lançanegra
98899	Conflito nas Ilhas Lançanegra
98903	A batalha pelas Ilhas Lançanegra!
98904	A batalha pelas Ilhas Lançanegra!
98906	A batalha pelas Ilhas Lançanegra!
98907	A batalha pelas Ilhas Lançanegra!
99046	A mensageira perdida
99047	Ainda há esperança
99048	A mão desaparecida
99049	Ameaça vinda de baixo
99050	A Grande Árvore provê
99051	Ameaça vinda de baixo
99052	Ameaça vinda de baixo
99053	Escapando de Ban'ethil
99073	Alívio para o sofrimento
99079	Passo-longo Malah
99080	Expulse todos
99081	Augúrios sinistros
99082	O Grande Chefe
99101	Nosso inimigo ancestral
99108	Treino de pugilato
99123	Perdida nas sombras
99127	Rede furada
99128	Viscosos e perigosos
99129	Como matar seu Murloc
99130	Uma oferta irresistível
99131	Isca do sucesso
99134	Disciplina
99141	Paciência
99142	Erva de Tumba
99143	Botijas e badulaques
99144	Em busca de refúgio
99152	Assim na terra como no céu
99153	E o sectário levou
99156	Patrulha da retaguarda
99158	Aurora nas montanhas
99159	Aquele calorzinho reconfortante
99160	A ira da geada
99161	A ira da geada
99162	Frio traiçoeiro
99187	O Relicário de Tyr
99196	Doação de lã
99198	Doação de magitrama
99199	Doação de runatrama
99205	 
99208	 
99257	Um coração de cristal
99258	Mania de mana
99260	O erudito desaparecido
99411	Kyle sumiu!
99435	O grande baile de máscaras
99670	De volta a Jereman
]]
ns.NAMES.n_loc = [[
3	Comedor de Carne
6	Kobold Daninho
36	Golem Colheiteiro
38	Capanga Défias
40	Minerador Kobold
46	Murloc Colhedor
48	Guerreiro Descarnado
68	Guarda de Ventobravo
80	Operário Kobold
92	Elemental da Rocha
94	Punguista Défias
95	Contrabandista Défias
97	Pata Molhada Miúdo
98	Capataz Pata Molhada
114	Guarda-colheitas
115	Ceifa-colheitas
117	Gnoll Pata Molhada
118	Predador
121	Tocaiante Défias
122	Bandoleiro Défias
124	Brutamontes Pata Molhada
126	Murloc Correcosta
127	Murloc Caçamaré
167	Morthan Linguacupra
171	Murloc Guerreiro
196	Enzo Peleteiro
197	Major Belmonte
198	Gaspar Melchior
202	Horror Descarnado
203	Mago Descarnado
205	Corretreva Nocturno
206	Presa Torpe Nocturno
210	Mastigosso
212	Guerreiro Punhalasca
213	Lobo Hediondo Faminto
215	Noctívago Défias
219	Jardineiro Lomar
228	Avette Cortalenha
232	Fazendeiro Raí
233	Fazendeiro Saldanha
234	Miguel Mantoforte
235	Salma Saldanha
237	Fazendeiro Taturana
238	Vera Taturana
239	Canabraba Cervaforte
240	Delegado Durão
241	Remy "Duas Vezes"
244	Mama Campedra
246	"Titia" Berenice Campedra
247	Guinho Madruga
248	Vovó Campedra
251	Mabel Madruga
252	Tomasino Campedra
253	Durval Pilão
257	Trabalhador Kobold
261	Guarda Tomás
263	Lorde Malaquias Ebanez
264	Comandante Aldora Ebanez
266	Wiley, o Negro
267	Tabelião Azambuja
272	Chef Goroba
273	Taberneiro Oseias
276	Vitório Prismado
278	Sara Albernaz
279	Morgado Pilão
288	Medrisco
294	Delegado Fadigas
295	Estalajadeiro Fábio
297	Zelador Folsom
302	Maria Cega
311	Noel Figueira
313	Teócrito
332	Mestre Mathias Shaw
341	Encarregado Oslow
343	Mestre-cuca Breanna
344	Magistrado Salomão
346	Taberneiro Daniel
349	Cabo Keeshan
352	Dungar Tragolongo
375	Sacerdotisa Anita
376	Alta-sacerdotisa Laurena
377	Sacerdotisa Joselita
381	Mestre de Doca Baren
382	Oficial Marris
383	Jasão Matreiro
384	Carina Caçador
392	Capitão Calvino
415	Vervo Obom
422	Carniceiro Murloc
423	Mestiço de Cristarrubra
424	Caçador Ilegal de Cristarrubra
426	Brutamontes de Cristarrubra
429	Tecetrevas de Umbrapele
430	Místico de Cristarrubra
431	Matador Umbrapele
432	Brutamontes Umbrapele
433	Gnoll Umbrapele
434	Gnoll Umbrapele Raivoso
435	Campeão Rocha Negra
437	Renegado Rocha Negra
440	Bruto Rocha Negra
442	Tarântula
445	Macho-alfa de Cristarrubra
446	Esmagador de Cristarrubra
449	Rufião Défias
452	Bandido Pata Molhada
453	Místico Pata Molhada
456	Oráculo Menor Murloc
458	Murloc Caçador
460	Alamar Carranca
461	Joyce Lopes
464	Guarda Florestan
466	General Marcus Jonas
467	Traidor Défias
469	Tenente Doren
474	Teurgo Proscrito Défias
475	Tuneleiro Kobold
476	Geomante Kobold
478	Vanguardeiro Pata Molhada
480	Golem Colheiteiro Enferrujado
485	Vanguardeiro Rocha Negra
491	Intendente Ludovico
500	Batedor Pata Molhada
501	Herborista Pata Molhada
504	Coureador Défias
505	Grande Tarântula
513	Murloc Redeiro
514	Ferreiro Argus
515	Murloc Saqueador
517	Oráculo Murloc
524	Javali Couropedra
531	Malévolo Descarnado
533	Tece-sombras Nocturno
539	Veneracna Pigmeia
545	Chamaré Murloc
548	Chamaré Murloc Pequeno
565	Lobo Hediondo Raivoso
568	Guerreiro Umbrapele
570	Devora-Cérebros
576	Vigia Ladimore
578	Batedor Murloc
580	Mourejante de Cristarrubra
588	Batedor Sanguescalpo
589	Pilhador Défias
590	Gatuno Défias
595	Caçador Sanguescalpo
597	Berserker Sanguescalpo
604	Vetor da Peste
615	Rastreador Rocha Negra
628	Assolador Negro
633	Elaine Carevino
645	Cuca
646	Sr. Castiga
647	Capitão Peleverde
656	Wilder Urtigão
658	Sten Braçoforte
660	Mandingueiro Sanguescalpo
661	João Carevino
663	Petrônio
669	Caçador Rachacrânio
670	Mandingueiro Rachacrânio
671	Caçador de Cabeças Sanguescalpo
674	Pedreiro da Empreendimentos S.A.
678	Espancador Mosh'Ogg
679	Xamã Mosh'Ogg
681	Tigre-do-espinhaço Jovem
682	Tigre-do-espinhaço
683	Pantera Jovem
684	Pantera Umbragorja
685	Raptor-do-espinhaço
686	Raptor Batecauda
687	Espreitador da Selva
689	Basilisco da Serra dos Cristais
690	Basilisco Olho Frio
691	Elemental Inferior da Água
701	Místico Sanguescalpo
702	Catador Sanguescalpo
706	Jovem Troll Jubafria
707	Trogg Pedraqueixo
708	Rochetusco Pequeno
709	Fomentador de Guerra Mosh'Ogg
710	Feitífice Mosh'Ogg
712	Espancador de Cristarrubra
713	Balir Gelomarra
714	Talin Olhobom
715	Rosarães Guima
716	Eucunha de Clides
717	Merília Ceireles
718	Raciliano Gramos
724	Trogg Pedraqueixo Parrudo
732	Murloc Tocaieiro
733	Sargento Yohwa
735	Murloc Corredor
736	Pantera
738	Recruta Turgo
739	Irmão Nimetz
740	Dragonete Adolescente
744	Escamorte Verde
747	Murloc do Pântano
750	Jogatinta do Pântano
751	Comecarne do Pântano
752	Oráculo do Pântano
755	Moralama dos Perdidos
759	Caçador dos Perdidos
760	Moralodo dos Perdidos
764	Errante do Pântano
767	Jaguar do Pântano
769	Tarântula Mataca
770	Cabo Kaleb
781	Caçador de Cabeças Rachacrânio
783	Berserker Rachacrânio
785	Guardador Descarnado
786	Grolin Barbabranca
787	Curandeiro Descarnado
819	Serviçal de Ilgalar
821	Capitão Danuvin
822	Jovem Urso da Floresta
823	Cabo Vilém
824	Escavador Défias
836	Durnan Cortapelo
840	Vigia Backor
853	Montanhista de Cristálgida
858	Tece-mágoa
878	Batedor Galiaan
888	Vigia Gouveia
889	Ogro Punhalasca
892	Capataz Punhalasca
898	Worgen Nocturno
900	Meirinho Conacher
903	Guarda Howe
909	Apunhalador Noturno Défias
910	Encantador Défias
911	Hipólito Valentim
915	Rufino Raposo
917	Anabela Cabreira
918	Osborne, o Homem da Madrugada
920	Maculado Nocturno
923	Assolador Negro Jovem
925	Irmão Samuel
927	Irmão Guilhermino
928	Lorde Grayson Quebrassombra
937	Guerrilheiro da Selva de Kurzen
938	Tropa de Choque de Kurzen
939	Elite de Kurzen
940	Curandeiro de Kurzen
941	Encolhedor de Cabeças de Kurzen
946	Noviço Jubafria
950	Falastrão do Pantanal
951	Irmão Paxeco
952	Irmão Neals
963	Delegado Ranieri
978	Subchefe de Kurzen
1007	Gnoll Pelemusgo
1008	Mestiço Pelemusgo
1010	Corre-charco Pelemusgo
1011	Coureador Pelemusgo
1012	Brutamontes Pelemusgo
1015	Raptor do Planalto
1016	Batecauda Montanhês
1017	Garrafoice Montanhês
1018	Rasgaqueixo Montanhês
1019	Rasgaqueixo Ancião
1020	Raptor Mosqueado
1021	Guinchador Mosqueado
1022	Garrafoice Mosqueado
1023	Rasgaqueixo Mosqueado
1024	Murloc Guelrazul
1025	Saltapoças Guelrazul
1028	Moralodo Guelrazul
1031	Gosma Carmesim
1033	Gosma Monstruosa
1034	Saqueador Presa do Dragão
1040	Rastejante do Pântano
1043	Dragonete Perdido
1051	Anão Ferro Negro
1052	Sabotador Ferro Negro
1053	Escavador Ferro Negro
1054	Demolidor Ferro Negro
1057	Guarda-ossos Presa do Dragão
1064	Bruto de Grom'gol
1069	Dragonete Carmesim
1070	Subdelegado David
1071	Trançalonga, o Austero
1072	Roggo Raltumul
1073	Ashlan Risadura
1074	Rocio Garmason
1076	Marina Tecepedra
1078	Ormer Trançaferro
1082	Crocolisco Dentesserra
1083	Costacante Murloc
1084	Crocolisco Dentesserra Jovem
1085	Tigre-do-espinhaço Ancião
1089	Montanhista Sapatorro
1090	Montanhista Batemuro
1091	Montanhista Cascalhaça
1092	Capitão Balbúrdia
1093	Engenheiro-chefe Vedaçude VII
1094	Minerador da Empreendimentos S.A.
1096	Geólogo da Empreendimentos S.A.
1103	Elgin
1105	Jern Elmocorno
1108	Gorila do Vale da Névoa
1110	Saqueador Descarnado
1111	Espreitadora Sanguessuga
1115	Batecrânios Pedraqueixo
1116	Emboscador Pedraqueixo
1117	Quebraossos Pedraqueixo
1118	Quebradorso Pedraqueixo
1120	Troll Jubafria
1122	Esfolador Jubafria
1123	Caçador de Cabeças Jubafria
1126	Rochetusco Grande
1127	Rochetusco Ancião
1131	Lobo Invernal
1134	Jovem Wendigo
1139	Magistrado Grã-narina
1141	Angelo Severo
1142	Brutamontes Mosh'Ogg
1144	Mandingueiro Mosh'Ogg
1151	Crocolisco de Água Salgada
1154	Marek Ferrocordis
1156	Vyrin Velozvento
1157	Marinheiro Amaldiçoado
1158	Fuzileiro Amaldiçoado
1161	Trogg Lascapedra
1162	Batedor Lascapedra
1163	Batecrânios Lascapedra
1164	Quebraossos Lascapedra
1165	Geomante Lascapedra
1166	Vidente Lascapedra
1167	Escavador Lascapedra
1169	Insurgente Ferro Negro
1172	Daninho Ratatúnel
1173	Batedor Ratatúnel
1174	Geomante Ratatúnel
1175	Escavador Ratatúnel
1178	Ogro Mo'grosh
1179	Impositor Mo'grosh
1180	Brutamontes Mo'grosh
1182	Irmão Anton
1185	Tocaieira da Mata
1187	Dário, o Novato
1188	Urso Pardo Preto
1192	Javali Montanhês Ancião
1193	Farnesim Lacustre
1194	Urubu Montanhês
1196	Urso Garra de Gelo
1197	Xamã Lascapedra
1199	Leopardo da Neve Juvenil
1200	Morbídio Vil
1201	Leopardo da Neve
1205	Gromug
1206	Triscadente
1207	Brigão
1211	Gnomo Leproso
1212	Bispo Palhares
1215	Alquimista Malheiro
1217	Glorin Testaço
1218	Herborista Pomeroy
1226	Maxan Begurno
1228	Magis Fagulhamanto
1229	Granis Celeraxa
1231	Grif Selvacuore
1232	Avar Marroforte
1236	Escavador Kobold
1239	Primeiro Oficial Simonez
1241	Tognus Pederfogo
1242	Carlos Borba
1243	Hegnar Estremetiro
1244	Rethiel, o Verdião
1247	Estalajadeiro Belm
1251	Foguilhão Punhalasca
1252	Senir Barbabranca
1253	Padre Gavin
1254	Encarregado Pedracenho
1256	Mestre de Pedreira Thesten
1261	Veron Ambarmanso
1265	Rudra Ambarmanso
1267	Ragnar Cervaforte
1269	Razzle Molavivaz
1270	Cadáver Fétido
1274	Senador Barin Itarrubra
1284	Arcebispo Benedictus
1309	Manoela Galante
1323	Larso Norde
1340	Montanhista Kadrell
1342	Montanhista Rochapeixe
1343	Montanhista Lançatroz
1344	Prospector Bandaferro
1345	Magmar Machadeiro
1356	Prospector Lançatroz
1374	Rejold Cervevada
1375	Marleth Cervevada
1376	Beldin Gradaço
1377	Piloto Marchapedra
1378	Piloto Urrabolha
1397	Vidente Jubafria
1418	Saqueador Guelrazul
1422	Cabo Malta
1423	Guarda de Ventobravo
1426	Minerador Pata Molhada
1427	Timóteo Fialho
1428	Isabel Armarinho
1429	Antônio Armarinho
1431	Suzette Callina
1432	Renato Callina
1434	Vigia Menethil
1435	Malvino da Garra Preta
1439	Lorde Baurles K. Wishock
1440	Milton Resma
1442	Helgrum, o Ligeiro
1443	Vil'zerul
1444	Irmão Kristoff
1460	Ungro Persevero
1464	Estalajadeiro Inféretro
1466	Gretta Fusofino
1470	Ghak Toquecura
1480	Tina Pastofino
1481	Bartô Aquamare
1495	Necroguarda Lina
1496	Necroguarda Dinis
1497	Tertuliano Arcanus
1498	Boanerges Stalactus
1499	Magistrado Sevren
1500	Eurico Palhares
1501	Zumbi Desmiolado
1502	Zumbi Atormentado
1504	Trevateia Jovem
1505	Trevateia
1506	Neófito Escarlate
1507	Iniciado Escarlate
1515	Executor Zigano
1518	Boticário Joaquino
1519	Necroguarda Simério
1520	Soldado Range-ossos
1521	Gretchen Dedamar
1523	Soldado do Crânio Partido
1525	Morto Podre
1526	Cadáver Assolado
1527	Morto Voraz
1529	Horror Sangrento
1530	Ancestral Apodrecido
1532	Espírito Errante
1534	Ancestral Ululante
1535	Guerreiro Escarlate
1536	Missionário Escarlate
1537	Zelote Escarlate
1538	Frade Escarlate
1540	Vanguarda Escarlate
1543	Saltapoças Pinavil
1548	Cão das Trevas Amaldiçoado
1549	Cão das Trevas Voraz
1550	Basilisco Batecauda
1551	Basilisco Ferroqueixo
1554	Quiropúsculo Vampírico
1555	Trevateia Malévola
1557	Gorila Ancião do Vale da Névoa
1558	Patriarca Costalva
1560	Ivete Palhares
1563	Espadachim da Vela Sangrenta
1564	Bruxo da Vela Sangrenta
1568	Coveiro Mordo
1569	Sacerdote Sombrio Sarvis
1573	Grif Trovino
1632	Adélia Campeira
1646	Baros Aleixo
1651	Lee Pardo
1652	Necroguarda Belchior
1660	Guarda-costas Escarlate
1661	Noviça Elvira
1662	Capitão Perrine
1663	Flávio Lúcio
1664	Capitão Vidálio
1665	Capitão Metrache
1666	Kam Fundafúria
1674	Gnoll Putricouro
1675	Mestiço Putricouro
1681	Brock Buscapedra
1684	Khara Aguafunda
1693	Crocolisco Lacustre
1696	Targorr, o Horror
1702	Bronk Gargrenagem
1713	Pantera Umbragorja Anciã
1716	Basílio Taborda
1717	Ramoque
1718	Saqueador Pedraqueixo
1719	Carcereiro-chefe Thelágua
1720	Bruegal Ferroque
1727	Trabalhador Défias
1733	Pingo
1738	Necroguarda Terêncio
1740	Necroguarda Saulo
1742	Necroguarda Bartolomeu
1746	Necroguarda Ciro
1748	Grão-lorde Bolvar Fordragon
1754	Lorde Gregor Lescobar
1755	Marzon, a Lâmina Silente
1767	Retalhador Pinavil
1768	Caçamaré Pinavil
1769	Grenhalva Lunafúria
1770	Velossombra Lunafúria
1772	Papa-campo Putricouro
1780	Espreitadora do Musgo
1781	Rastejante da Bruma
1782	Almanegra Lunafúria
1783	Esfolador Descarnado
1784	Feiticeiro Descarnado
1785	Terror Descarnado
1787	Carrasco Descarnado
1791	Carniçal Salivante
1793	Carniçal Apodrecido
1796	Carniçal Friento
1802	Assombração Voraz
1804	Morte Lamentosa
1806	Visgo Torpe
1808	Gosma Devoradora
1812	Beemote Apodrecido
1815	Urso Preto Doente
1816	Urso-cinzento Doente
1817	Lobo Doente
1822	Tocaieira Rasterruça
1826	Mago Escarlate
1831	Caçador Escarlate
1833	Cavaleiro Escarlate
1842	Grão-lorde Taelan Fordring
1854	Sumo Sacerdote Thel'danis
1865	Saqueador Corvinalle
1866	Escravo Corvinalle
1867	Aprendiz de Dalaran
1868	Serviçal Corvinalle
1869	Campeão Corvinalle
1872	Tharek Pedranegra
1883	Trabalhador Escarlate
1884	Lenhador Escarlate
1888	Vigia de Dalaran
1889	Teurgo de Dalaran
1890	Esqueleto Range-ossos
1907	Explorador Naga
1908	Oráculo Pinavil
1909	Espreita-Lagos Pinavil
1912	Protetora de Dalaran
1913	Guardião de Dalaran
1914	Mago de Dalaran
1915	Conjurador de Dalaran
1922	Lobo Cinza da Floresta
1923	Worg Rinossangue
1931	Zelote Escarlate Capturado
1934	Fazendeiro de Tirisfal
1935	Lavrador de Tirisfal
1937	Boticário Renferrel
1938	Dalar Tessalba
1940	Tece-peste Putricouro
1941	Roubacovas Putricouro
1942	Selvagem Putricouro
1943	Putricouro Enraivecido
1949	Serviçal de Azora
1951	Quintino Yorick
1952	Alto-executor Hadrec
1953	Sorrateiro do Lago
1955	Rastejante do Lago
1956	Rastejante Ancião do Lago
1957	Rastejante Pinavil
1958	Chamaré Pinavil
1959	Montanhista Cervevada
1960	Piloto Pisafundo
1963	Vidra Fornalenha
1965	Montanhista Thalos
1973	Guardião Corvinalle
1974	Mourejante Corvinalle
1977	Senador Mehr Sacrapetra
1978	Sicário Orlando
1984	Javali-espinho Jovem
1985	Javali-espinho
1986	Aranha Lenhateia
1996	Guinchadora Estrígida
1998	Tocaieira Lenhateia
2002	Duende Danado
2003	Duende das Sombras
2004	Duende Escuro
2005	Capeta Cruel
2008	Guerreiro Masca-pinho
2009	Xamã Masca-pinho
2010	Defensor Masca-pinho
2011	Áugure Masca-pinho
2012	Desbravador Masca-pinho
2013	Vingador Masca-pinho
2015	Harpia Plumassangue
2017	Errante Plumassangue
2021	Matriarca Plumassangue
2022	Muscoide
2027	Muscoide Pisão
2029	Muscoide Fera do Lodo
2030	Muscoide Ancião
2031	Sabre-da-noite Jovem
2032	Sabre-da-noite Sarnento
2039	Ursal, o Espancador
2043	Espreitador Sabre-da-noite
2050	Olavo Nascimento
2053	Refugiado Faminto
2054	Refugiado Adoentado
2055	Mestre-boticário Faranello
2058	Sicária Fabiana
2060	Conselheiro Smithers
2077	Melithar Guenelmo
2078	Athridas Mantursino
2079	Conservador Ilthalaine
2081	Sentinela Kyra Stelacanto
2082	Gilshalan Andavento
2083	Syral Folhâmina
2086	Valstag Ferroqueixo
2089	Crocolisco do Pantanal Gigante
2092	Piloto Barbalonga
2093	Einar Pegapétrea
2094	Iago Halberque
2096	Tarrel Tecepedra
2097	Lépore Barnabé
2102	Bruto Presa do Dragão
2103	Batedor Presa do Dragão
2104	Capitão Punhoforte
2107	Garyol Talvethren
2111	Cida
2121	Sacerdote Sombrio Allister
2122	Davi Trias
2123	Clérigo das Trevas Duesten
2128	Caio Cantígnea
2129	Clérigo das Trevas Beryl
2130	Marion Calder
2150	Zenn Cascovil
2151	Sacerdotisa da Lua Amara
2152	Emboscador Masca-pinho
2155	Sentinela Shayla Umbrísia
2156	Golem Rachado
2164	Ursocardo Raivoso
2165	Ursocardo Grisalho
2167	Desbravador Bosquenero
2168	Guerreiro Bosquenero
2169	Totemista Bosquenero
2170	Ursino Bosquenero
2176	Altaneira Amaldiçoada
2177	Altaneiro Contorcido
2178	Altaneira Ululante
2179	Cavalga-onda Skamatrom
2180	Sirena Skamatrom
2181	Mirmidão Skamatrom
2182	Feiticeira Skamatrom
2183	Guerreiro Skamatrom
2187	Mangual da Costa Negra Ancião
2189	Duende Torpe
2190	Capeta Selvagem
2198	Brados Bonhomme
2203	Vidente Brumagris
2211	Montanhista Capturado
2214	Sicário Açoute
2215	Alta-executora Darthalia
2216	Boticário Lindolfo
2226	Carlos Razok
2228	Tenente Fárrio Orinelle
2237	Espreitaluna Macho
2240	Salteador da Camarilha
2241	Ladrão da Camarilha
2242	Espião da Camarilha
2243	Sentinela da Camarilha
2244	Mago das Sombras da Camarilha
2246	Assassino da Camarilha
2247	Segurança da Camarilha
2248	Yeti das Cavernas
2249	Yeti Feroz
2250	Yeti das Montanhas
2251	Yeti Gigante
2252	Ogro Massacrista
2253	Brutamontes Massacrista
2254	Espancador Massacrista
2260	Ladino da Camarilha
2261	Vigia da Camarilha
2263	Delegado Trilharrubra
2265	Ferreiro Aprendiz de Eira dos Montes
2266	Fazendeiro de Eira dos Montes
2267	Camponês de Eira dos Montes
2268	Soldado Raso de Eira dos Montes
2269	Minerador de Eira dos Montes
2270	Sentinela de Eira dos Montes
2271	Escudeiro de Dalaran
2274	Fido
2276	Magistrado Henrique Maleb
2277	Historiador Dibbs
2278	Melissara
2285	Conde Capistrano de Espargosa
2287	Fomentador da Guerra Massacrista
2304	Capitão Monteferro
2305	Encarregado Grilhões
2318	Mago das Sombras Argus
2319	Teurgo da Camarilha
2324	Voz-do-vento Bosquenero
2333	Capanga Vito
2335	Magistrado Ardelado
2336	Fanático da Linhagem das Trevas
2339	Capanga do Crepúsculo
2344	Montanhista de Dun Garok
2345	Carabineiro de Dun Garok
2346	Sacerdote de Dun Garok
2348	Rastejamusgo Anciã
2349	Rastejante do Musgo Gigante
2350	Rastejante do Musgo da Floresta
2352	Estalajadeiro Anderson
2357	Judite Castanheira
2358	Evocador de Dalaran
2359	Escravo Elemental
2360	Lavrador de Eira dos Montes
2366	Taberneiro Kelly
2368	Espreita-costa Espinhadaga
2369	Caça-costa Espinhadaga
2371	Sirena Espinhadaga
2372	Gnoll Fuçalama
2373	Xamã Fuçalama
2374	Moralodo Rancapina
2375	Correcosta Rancapina
2376	Oráculo Rancapina
2377	Caçamaré Rancapina
2378	Kondric Zanden
2382	Dario Malavista
2384	Leão da Montanha Esfomeado
2386	Guarda da Costa Sul
2387	Conselheiro de Eira dos Montes
2388	Estalajadeiro Chê
2391	Serguei Hinoto
2402	Clara Brilhosa
2403	Fazendeiro Pegaz
2404	Ferreiro Verrintão
2405	Necroguarda da Serraria Tarren
2406	Leão da Montanha
2407	Leão da Montanha Imponente
2410	Magus Ordínio Olharvazio
2418	Necroguarda Sandoval
2419	Necroguarda Humberto
2423	Lorde Aliden Perenolde
2425	Varimatras
2429	Noviço Trevando
2430	Mestre-cuca Jessé
2431	Carcereiro Borhuin
2437	Guardião Bel'varão
2448	Tabelião Horácio Brancorcel
2449	Cidadão Urbano
2450	Minerador Talhatudo
2451	Fazendeira Kalaba
2464	Comandante Aggro'gosh
2465	Clarividente Mok'thardin
2486	Fino Algazarro
2487	Mestre de Frota Chifre do Mar
2488	Dígui
2490	Imediato Crazz
2491	Aldo Isque
2493	Dizzy Caolho
2494	Corsário Bloads
2496	Barão Rezingada
2498	Cranque Mirrabolha
2500	Capitão Hecklebury Smotts
2501	MacKinley "Lobo do Mar"
2502	Phillipe "Sacode"
2503	Encarregado de Eira dos Montes
2504	Eugênio Belchior
2505	Mordelisca de Água Salgada
2521	Gorila Grenhacéu
2522	Espreitador Jaguara
2542	Fátia Clávia, a Lâmina
2543	Arquimago Ansirem Tecerrunas
2546	Mestre de Frota Firalião
2548	Capitão Querena
2550	Capitão Tranquiláguas
2554	Arremessador Cascasseca
2555	Mandingueiro Cascasseca
2556	Caçador de Cabeças Cascasseca
2557	Caçador Sombrio Cascasseca
2558	Berserker Cascasseca
2561	Fareja-carne do Planalto
2562	Ogro Punho de Pedra
2564	Impositor Punho de Pedra
2566	Brutamontes Punho de Pedra
2567	Magus Punho de Pedra
2569	Espancador Punho de Pedra
2570	Xamã Punho de Pedra
2571	Senhor dos Punho de Pedra
2572	Kobold Bigodesseco
2573	Topógrafo Bigodesseco
2574	Escavador Bigodesseco
2581	Miliciano Dabyrie
2582	Operário Dabyrie
2586	Bandoleiro da Camarilha
2587	Tocaiante da Camarilha
2588	Predador da Camarilha
2589	Mercenário da Camarilha
2590	Conjurador da Camarilha
2592	Exilado Tonitruante
2594	Zero
2595	Saqueador Espinhadaga
2596	Feiticeira Espinhadaga
2610	Juanka Nabrava
2616	Corsário Groy
2618	Peão da Ruína do Martelo
2619	Bruto da Ruína do Martelo
2621	Guardião da Ruína do Martelo
2634	Princesa Manda-chuva
2640	Mandingueiro Ramatorpe
2643	Berserker Ramatorpe
2645	Caçador Sombrio Ramatorpe
2646	Bebe-sangue Ramatorpe
2647	Devorador de Almas Ramatorpe
2648	Guarda Aman'zasi Ramatorpe
2649	Escalpelador Cascasseca
2650	Zelote Cascasseca
2651	Esfola-couro Cascasseca
2652	Noxissangue Cascasseca
2655	Lodo Verde
2656	Gosma Jade
2670	Xizk Pontobom
2686	Guarda-prole Cascasseca
2687	Gnaz Flamasneira
2692	Batedor do Altovale
2693	Atirador Perito do Altovale
2695	Sara Caxias
2696	Ruço MacKreel
2700	Capitã Nélia
2705	Mestre-cervejeiro Podrágua
2708	Arquimago Malin
2716	Caçador de Serpes Arrota-pó
2717	Espancador Arrota-pó
2719	Grande Arrota-pó
2720	Ogro-mago Arrota-pó
2723	Golem de Pedra
2725	Dragonete Escaldante
2727	Coiote do Rochedo
2728	Coiote Feroz do Rochedo
2730	Coiote Raivoso do Rochedo
2731	Espreitador da Serra
2734	Patriarca Espreitador da Serra
2735	Elemental Inferior da Rocha
2736	Elemental Maior da Rocha
2739	Escavador de Umbraforja
2740	Tecetrevas de Umbraforja
2742	Cantor de Umbraforja
2743	Guerreiro de Umbraforja
2748	Arkhaedas
2760	Exilado em Chamas
2761	Exilado Vagalhante
2762	Exilado Trovejante
2766	Lolo, o Olheiro
2767	Primeiro Oficial Nadaliso
2768	Professor Bruzundanga
2769	Capitão Tripaço
2770	Sebo
2774	Doutor Medeixo
2782	Zelador Alaric
2784	Rei Magni Barbabronze
2785	Theldurin, o Perdido
2786	Gerrig Agarrosso
2788	Aprendiz Kraiten
2789	Rodapeh
2790	Grão-alvanel Oscarmeyer
2791	Elemental da Rocha Enfurecido
2817	Bertolezo
2831	Urubu Gigante
2832	Nixxrax Enchecopo
2860	Sigrun Derrubaferro
2893	Quebraossos da Abóbada de Pedra
2909	Grez Pé-de-malho
2911	Arqueólogo Pançacheia
2912	Arqueólogo-chefe Suiçagris
2913	Arqueóloga Hollee
2916	Historiador Karnik
2917	Prospector Trilheiro
2918	Conselheiro Belgrum
2920	Lucien Tacachave
2921	Lotwil Viriato
2923	Jubaprata Sarnento
2925	Uivador Jubaprata
2926	Espreitador Jubaprata
2929	Feruja Selvagem
2930	Sentinela Glynda Nal'Shea
2934	Guardião Bel'dugur
2947	Harken Totem do Vento
2948	Mull Chifre Troante
2949	Coureiro Jubalba
2950	Esfolador Jubalba
2951	Larápio Jubalba
2952	Javatusco Costagulha
2953	Xamã Costagulha
2954	Javaliço Costagulha
2956	Pinote Adulto
2959	Espreitador-da-pradaria
2962	Harpia Ventofúria
2963	Bruxa Eólica Ventofúria
2964	Feiticeira Ventofúria
2965	Matriarca Ventofúria
2966	Javaliço
2967	Centauro Galath
2968	Vanguardeiro Galath
2970	Rapineiro
2975	Mercenário da Empreendimentos S.A.
2976	Operário da Empreendimentos S.A.
2978	Trabalhador da Empreendimentos S.A.
2979	Supervisor da Empreendimentos S.A.
2980	Grull Vento do Falcão
2981	Chefe Vento do Falcão
2982	Vidente Grislíngua
2984	Vidente Trilha Astuta
2985	Ruul Garra da Águia
2986	Dorn Espreitaprados
2987	Eyahn Garra de Águia
2988	Morin Espreita Nuvem
2989	Escavador de Bael'Dun
2990	Avaliador de Bael'Dun
2991	Grande Mãe Vento do Falcão
2993	Baine Casco Sangrento
2994	Espírito Ancestral
3001	Brek Casco de Pedra
3009	Bena Casco Invernal
3013	Komin Casco Invernal
3024	Tah Casco Invernal
3032	Beram Persegue-céus
3033	Turak Runa Totem
3039	Holto Chifre Troante
3041	Torm Totem da Fúria
3044	Milo Gálico
3047	Arquimago Shymm
3048	Ursyn Karnissa
3050	Veren Passo Alto
3052	Skorn Nuvem Branca
3054	Zarlman Duas Luas
3055	Maur Clamachuva
3057	Caerne Casco Sangrento
3059	Harutt Chifre Troante
3060	Gart Corre com a Névoa
3061	Lanka Tiro Distante
3062	Meela Anda com a Aurora
3063	Krang Casco de Pedra
3064	Gennia Runa Totem
3065	Yaw Crina Cortante
3066	Narm Persegue-céus
3067	Pyall Passo Tranquilo
3069	Chau Couro Forte
3084	Vigia do Penhasco
3098	Mosquetusco
3099	Mosquetusco Hediondo
3101	Familiar Torpe
3102	Espreitador Vil
3107	Surfatisco
3110	Crocolisco Bocarrão
3111	Javatusco Crinavalha
3112	Batedor Crinavalha
3113	Levanta-poeira Crinavalha
3114	Guarda de Batalha Crinavalha
3115	Harpia Sopravento
3116	Pilhadora Sopravento
3117	Selvagem Sopravento
3118	Bruxa da Tempestade Sopravento
3119	Mourejante Kolkar
3120	Vanguardeiro Kolkar
3121	Tigre de Durotar
3123	Bocalfanje Garrassangre
3126	Escorpídeo Encouraçado
3128	Marinheiro de Kul Tiraz
3129	Fuzileiro de Kul Tiraz
3130	Lagarto Trovejante
3131	Pelego de Relâmpago
3140	Larri Presador
3142	Orgnil Chaganalma
3145	Zureta Vista-longa
3147	Férrano Escarnecenho
3159	Kzan Cortarrasga
3169	Tarshaw Zigatriz
3179	Haroldo Reis
3188	Mestre Gadrin
3191	Cozinheiro Torka
3192	Tenente Bento
3194	Vel'rin Presa
3195	Capanga da Lâmina Ardente
3196	Neófito da Lâmina Ardente
3197	Fanático da Lâmina Ardente
3198	Aprendiz da Lâmina Ardente
3199	Sectário da Lâmina Ardente
3206	Troll Vodu
3207	Troll Bagateado
3209	Valente Pena ao Vento
3216	Neeru Cortafogo
3222	Valente Trilha Selvagem
3232	Traiçoeiro Costagulha
3233	Erudito Totem da Chuva
3238	Borrascouro
3252	Enxameador Silitídeo
3260	Rabdomante Costagulha
3261	Tecespinho Costagulha
3263	Geomante Costagulha
3265	Caçador Crinavalha
3266	Defensor Crinavalha
3267	Rabdomante Crinavalha
3268	Tecespinho Crinavalha
3269	Geomante Crinavalha
3276	Harpia Asabruxa
3277	Asabruxa Plumerrante
3278	Asabruxa Matadora
3280	Arauto do Vento Asabruxa
3282	Mercenário da Empreendimentos S.A.
3283	Segurança da Empreendimentos S.A.
3284	Mourejante da Empreendimentos S.A.
3285	Peão da Empreendimentos S.A.
3286	Feitor da Empreendimentos S.A.
3292	Cervejeiro Drohn
3297	Vigia de Sen'jin
3304	Mestre Vornal
3310	Doraso
3336	Takrin Buscatrilha
3337	Kargal Chaga de Guerra
3338	Sergra Espinhonegro
3339	Capitão Thalo'thas Solaz
3341	Gann Agulha de Pedra
3352	Ormak Tiroatroz
3362	Ogunaro Correlobos
3368	Borsgan
3374	Escavador de Bael'Dun
3375	Encarregado de Bael'Dun
3376	Soldado de Bael'dun
3377	Carabineiro de Bael'dun
3378	Oficial de Bael'dun
3379	Bordoeiro da Lâmina Ardente
3380	Acólito da Lâmina Ardente
3381	Bucaneiro dos Mares do Sul
3382	Canhoneiro dos Mares do Sul
3383	Degolador dos Mares do Sul
3384	Corsário dos Mares do Sul
3385	Fuzileiro de Theramore
3387	Jorn Vidente do Céu
3388	Mahren Vidente do Céu
3389	Regthar Portões-da-morte
3390	Boticário Hermógenes
3391	Gasganete
3393	Capitão Amazona
3416	Matriarca da Savana
3418	Kirge Chifre Austero
3419	Boticário Zaqueu
3421	Feegly, o Exilado
3430	Denterroto
3433	Trapista Forjaço
3439	Retalhador do Manivela
3441	Melor Casco de Pedra
3442	Cobogó
3446	Cáliper Porcatraca
3448	Tonga Runa Totem
3449	Darsok Punhálacre
3453	Mestre Portuário Caruncho
3454	Canhoneiro Smythe
3455	Canhoneiro Ocastro
3456	Desbravador Crinavalha
3457	Espreitador Crinavalha
3458	Vidente Crinavalha
3459	Belicoso Crinavalha
3461	Mordelisca do Oásis
3465	Gilthares Galhareda
3483	Jahan Asa de Falcão
3514	Tenaron Fortagarras
3515	Corithras Lunafúria
3516	Arquidruida Fandral Guenelmo
3517	Rellian Spiraverde
3519	Sentinela Arynia Rasganimbus
3520	Tia Bia
3549	Lenita Ravais
3566	Predador das Estepes
3567	Tallonkai Radicélere
3568	Bruma
3583	Barithras Sombraluna
3586	Minerador João
3594	Frahun Umbrurmúrio
3596	Ayanna Perenanda
3597	Mardant Carvalhaço
3598	Kyra Laminéola
3599	Jannok Brisacanto
3600	Laurna Luzalbor
3603	Cyndra Murmuramável
3604	Malorne Folhâmina
3605	Nadyia Tecegrenhas
3606	Aline Corvolhar
3608	Áldia
3621	Korll
3639	Sentinela Tysha Lamiluna
3644	Cerellean Garralva
3649	Trovejius Tecevento
3650	Astérion
3653	Cresh
3657	Sentinela Elissa Brisastral
3661	Balthule Umbrataque
3663	Dinis, o Purificador
3665	Operador de Grua Mafuá
3666	Xafetim Manigiro
3669	Lorde Cobrahn
3670	Lorde Pítias
3673	Lorde Serpentis
3674	Skória
3682	Vrang Sanguebravo
3685	Harb Casco Afiado
3690	Kar Tormenta Cantante
3691	Raene Correlobos
3694	Sentinela Selarin
3701	Tharnariun Tratárvore
3702	Alanndária Noturcanto
3711	Mirmidão Iracauda
3712	Caudavalha Iracauda
3713	Ondarilho Iracauda
3717	Feiticeira Iracauda
3725	Sectário da Linhagem das Trevas
3732	Perscrutador Renegado
3743	Guerreiro Torpeflora
3746	Vigia do Covil Torpeflora
3749	Ursino Torpeflora
3750	Totêmico Torpeflora
3752	Ladino Xaviano
3754	Traidor Xaviano
3755	Devoto Vil Xaviano
3757	Infernarauto Xaviano
3763	Assombrante Malmíscar
3767	Trapaceiro Cordúmbria
3770	Assombrante Cordúmbria
3772	Guarda Vil Inferior
3774	Matador Vil
3780	Come-musgo da Sombra-cerrada
3783	Chama-chuva Umbrárvore
3789	Ripa-carne Terrorlupo
3799	Druida Cindido
3806	Renegado Infiltrado
3807	Assassino Renegado
3808	Renegado Espreita-trevas
3809	Urso do Vale Gris
3817	Cervo Galhassombra
3836	Montanhista Pedrabrita
3845	Shindrell Fogofugaz
3847	Orendil Folharga
3848	Kainet Brisacalma
3872	Capitão Devoto da Morte
3880	Sentinela Melyria Algissombra
3885	Sentinela Velene Golpestela
3886	Garraguda, o Açougueiro
3887	Barão Silverlaine
3891	Cadáver de Teronis
3894	Pelturas Lunalva
3901	Iliana
3917	Elemental da Água Contaminado
3919	Anciente Fenescido
3921	Ursino Pelocardo
3922	Totêmico Pelocardo
3923	Vigia do Covil Pelocardo
3924	Xamã Pelocardo
3925	Vingador Pelocardo
3927	Nandos, o Mestre de Lobos
3932	Guarda Dente Sangrento
3934	Estalajadeiro Boorand Vento das Planícies
3936	Shandris Plumaluna
3940	Taneel Lenhanegra
3941	Uthil Chamaluna
3942	Mavoris Rasganimbus
3944	Sacerdotisa Iracauda
3945	Caravaneiro Russote
3974	Mestre de Matilha Lobato
3975	Herodes
3977	Alta-inquisidora Cristalba
3978	Sábio Devoto da Verdade
3980	Raul, o Devotado
3983	Interrogador Vishas
3989	Madeireiro da Empreendimentos S.A.
3991	Desmatador da Empreendimentos S.A.
3994	Guardião Albagorm
3995	Mandingueiro Jin'Zil
3999	Escavador de Cortavento
4003	Geomante de Cortavento
4004	Suserano de Cortavento
4005	Rastejante de Fundolimo
4006	Teceteia de Fundolimo
4007	Cospeçonha de Fundolimo
4008	Eletrocutor do Penhasco
4013	Predacéu Asaltiva
4020	Fera de Seiva
4022	Harpia Furissangue
4023	Plumerrante Furissangue
4024	Matadora Furissangue
4025	Emboscadora Furissangue
4026	Arauto do Vento Furissangue
4027	Bruxa da Tempestade Furissangue
4040	Espreitadora da Caverna
4046	Magatha Temível Totem
4047	Zor Solárbol
4048	Falfindel Trilhemas
4049	Seereth Quebra-pedra
4051	Botânico Cenariano
4053	Filha de Cenarius
4054	Irmã Risonha
4057	Filho de Cenarius
4067	Corredor do Crepúsculo
4077	Gaxim Deuxabu
4078	Álvaro Columba
4079	Sentinela Tenysil
4080	Kaela Umbralança
4081	Lomac Motopista
4090	Astarii Mirestela
4093	Cavalgante Galath
4094	Batedor Galath
4095	Espancador Galath
4096	Ventilhã Galath
4097	Combatente Galath
4099	Espoliador Galath
4100	Harpia Guinchadora
4101	Plumerrante Guinchadora
4104	Arauto do Vento Guinchador
4107	Mantícora de Alcândora
4119	Serpente das Nuvens Anciã
4126	Espreitador dos Penhascos
4128	Espreitador Presavaia
4130	Farejador Silitídeo
4131	Invasor Silitídeo
4133	Zangão Silitídeo da Colmeia
4146	Jocasta
4147	Basilisco Sal-gema
4150	Observador Sal-gema
4151	Cristalderme Sal-gema
4198	Braelyn Manígnea
4201	Zé Fízzica
4214	Erion Umbrurmúrio
4217	Mathrengyl Ursivagus
4248	Hiena Courirrita
4249	Rosnadora Courirrita
4256	Golnir Topadão
4262	Sentinela de Darnassus
4274	Fenrus, o Devorador
4275	Arquimago Arugal
4278	Comandante Floraval
4279	Odo, o Vigia Cego
4323	Dragonete Calcinante
4324	Dragonete Carbonizante
4328	Escamorte Flamigrenha
4329	Batedor Flamigrenha
4331	Cauda Cinza Flamigrenha
4341	Crocolísco Secâmoro
4344	Crocolísco Secâmoro Mosqueado
4351	Raptor Dinossangue
4352	Gritador Dinossangue
4356	Rasgaqueixo Dinossangue
4357	Batecauda Dinossangue
4358	Saltapoças Lamapina
4359	Murloc Lamapina
4360	Guerreiro Lamapina
4361	Moralodo Lamapina
4362	Correcosta Lamapina
4363	Oráculo Lamapina
4376	Aranha Névoa Negra
4377	Tocaieira Névoa Negra
4378	Reclusa Névoa Negra
4379	Tecesseda Névoa Negra
4393	Gosma Ácida do Pântano
4402	Estalagarra Conchalodo
4403	Tenaz Conchalodo
4405	Garraguda Conchalodo
4415	Aranha Presanegra Gigante
4420	Lorde Supremo Marretusco
4421	Charlga Talhaflanco
4422	Agathelos, o Furioso
4424	Aggem Pragacardo
4425	Caçador Cego
4428	Morta-voz Jargba
4438	Couriço do Urzal
4452	Kravel Barbakarvão
4453	Capu Latafuso
4454	Xabu Latafuso
4455	Iago Pedrarrubra
4456	Fiora Longorelhas
4461	Guerreiro Umbrânquia
4463	Evocador Rocha Negra
4466	Escalpelador Ramatorpe
4467	Adivinho Ramatorpe
4472	Visão Assombrosa
4474	Cadáver Putrefato
4475	Zumbi Empesteado
4484	Firo Maniferro
4485	Belgrom Pedramalho
4486	Geneva Celara
4488	Pasqual Fintallas
4489	Braug Espírito Turvo
4495	Chefe dos Boxes Gnomo
4496	Chefe dos Boxes Goblin
4498	Maurin Rachaosso
4500	Lorde Supremo Mok'Morokk
4503	Esmagabarro Pé-sujo
4542	Alto-inquisidor Fairbanks
4543	Mago Sangrento Thalnos
4544	Krueg Rachacrânio
4551	Miguel Garreta
4556	Antônio Nunes
4563	Kaal Ceifalma
4567	Frederico Grilhões
4568	Anastácia Cordato
4576	Josefo Gregório
4583	Ezequiel Escobar
4586	Gontrão Henriques
4595	Dalto Flores
4598	Brom Morgado
4604	Abigail Arqueda
4605	Basílio Frias
4607	Padre Gusmão
4618	Martek, o Exilado
4629	Mestre de Pistas Zheran
4630	Relé
4631	Mestre Portuário Lozgil
4632	Centauro Kolkar
4633	Batedor Kolkar
4634	Espancador Kolkar
4636	Senhor de Batalha Kolkar
4649	Ventilhã Gelkis
4651	Arauto da Terra Gelkis
4652	Espancador Gelkis
4653	Espoliador Gelkis
4657	Ventilhã Maraudina
4661	Estrondor Gelkis
4663	Áugure da Lâmina Ardente
4664	Aniquilador da Lâmina Ardente
4665	Adepto da Lâmina Ardente
4666	Devoto Vil da Lâmina Ardente
4670	Errante Furiódio
4671	Trapaceiro Furiódio
4672	Devoto Vil Furiódio
4673	Traidor Furiódio
4674	Assombrante Furiódio
4675	Infernarauto Furiódio
4695	Carniceiro Horrendo
4700	Kodo Idoso
4708	Xavekko
4711	Naga Sibilâmina
4712	Feiticeira Sibilâmina
4714	Mirmidão Sibilâmina
4719	Bruxa do Mar Sibilâmina
4721	Zangan Casco de Pedra
4722	Rau Corta Montes
4731	Zacarias Pústulo
4732	Randal Caçador
4772	Ultham Chifrerro
4773	Vilma Warnam
4791	Nazir Piquessangue
4792	Zé "Olho de Lama"
4794	Morgado Severo
4830	Velho Serra'kis
4832	Senhor do Crepúsculo Kelris
4834	Infiltrador de Theramore
4842	Arauto da Terra Halmgar
4921	Guarda Byron
4941	Caz Doismancal
4944	Capitão Garrido Valente
4947	Tenente de Theramore
4948	Auxiliar Tesoran
4959	Jorge
4960	Bispo DeLavey
4961	Dashel Punhopétreo
4962	Tapoke Jahn, o Fino
4964	Comandante Samaul
4966	Recruta Remos
4967	Arquimago Tervosh
4968	Grã-senhora Jaina Proudmore
4979	Guarda de Theramore
4982	Tomás
4984	Argos Umbrurmúrio
5057	Desertor de Theramore
5081	Carlo Rivera
5083	Tabelião Lendry
5085	Guarda do Pontal de Vigília
5089	Balos Xavier
5111	Estalajadeiro Aguardente
5113	Kelv Severomalho
5116	Olmin Barbardente
5137	Reyna Galhopétreo
5149	Brandur Ferromalho
5165	Hulfdan Barbanegra
5172	Cravespinho
5184	Sentinela de Theramore
5204	Boticária Zilda
5229	Ogro Gordunni
5232	Brutamontes Gordunni
5234	Espancador Gordunni
5236	Xamã Gordunni
5237	Ogro-mago Gordunni
5238	Mestre de Batalha Gordunni
5240	Bruxo Gordunni
5245	Vespa Zukk'ash
5246	Trabalhador Zukk'ash
5247	Escavador Zukk'ash
5249	Mestiço Patábua
5251	Coureador Patábua
5253	Brutamontes Patábua
5254	Místico Patábua
5255	Aniquilador Patábua
5258	Macho Alfa Patábua
5260	Gorila Groddoc
5272	Urso Veloférreo Cinzento
5292	Yeti Abominável
5293	Parrudo Abominável
5295	Abominável do Vale das Cicatrizes
5300	Hipogrifo Esfiapluma
5304	Cervalado Esfiapluma
5305	Arrojacéu Esfiapluma
5333	Serpente Guarda Cristafúria
5334	Mirmidão Cristafúria
5335	Gritador Cristafúria
5336	Feiticeira Cristafúria
5362	Harpia da Nascente Norte
5363	Plumerrante da Nascente Norte
5364	Matadora da Nascente Norte
5366	Arauto do Vento da Nascente Norte
5384	Brohann Barrilga
5385	Vigia Mahar Ba
5386	Acólito Dellis
5387	Alto-explorador Magellas
5391	Galen Boaguarda
5392	Yarr Malhapedra
5393	Intendente Lungertz
5394	Nika Cicatriz-de-sangue
5395	Felgur Doiscortes
5396	Capitão Pentigast
5397	Uthek, a Sábia
5411	Rugov A. Massoaço
5412	Gurda Juba Agreste
5413	Furen Barbalonga
5414	Boticário Faustino
5416	Infiltrador Marksen
5418	Sicário Zaqueu
5428	Roca
5430	Roca Flamejante
5452	Trabalhador Hazzali
5454	Arrasareias Hazzali
5455	Vespa Centiparte
5456	Aguilhante Centiparte
5458	Trabalhador Centiparte
5464	Mestre-Vigia Sorigal
5472	Impositor Dunamalho
5474	Brutamontes Dunamalho
5476	Vigia Biggs
5480	Ilsa Cletes
5485	Fazraiz Moitaguhas
5489	Irmão Josué
5490	Moitagulhas Roto
5492	Katherine, a Pura
5495	Úrsula Deline
5497	Jana Catão
5504	Sheldras Lunárvore
5513	Gelman Manopedra
5515	Einris Setalume
5520	Spackle Cardopomo
5543	Clarice Nourrice
5594	Alquimista Almofarrista
5595	Guarda de Altaforja
5598	Exilado Atal'ai
5615	Ladino Errante
5616	Ladrão Errante
5617	Mago das Sombras Errante
5618	Bandido Errante
5623	Assassino Errante
5624	Guardião da Cidade Baixa
5634	Rapsódico Festanjeiro
5635	Falstad Martelo Feroz
5636	Mestre de Grifos Garra-de-acha
5637	Putren Rochamalho
5641	Takta Laminaço
5642	Vahlarriel Matademônios
5667	Vênia Martingil
5675	Silvério Hidalgo
5676	Emissário do Caos Evocado
5677	Súcubo Evocado
5688	Estalajadeira Geni
5690	Clívio Kellen
5693	Godofredo Fasano
5694	Grão-Feiticeiro Andromath
5695	Vance Merencório
5709	Vulto de Erânicos
5710	Jammal'an, o Profeta
5724	Ageron Karhal
5752	Cabo Melquias
5753	Marta Seixas
5759	Enfermeira Nila
5760	Lorde Azrethoc
5766	Filhote da Savana
5769	Arquidruida Hamuul Runa Totem
5770	Nara Juba Agreste
5775	Verdan, o Sempre-vivo
5814	Estalajadeiro Thulbek
5839	Geólogo Ferro Negro
5844	Feitor Ferro Negro
5846	Capataz Ferro Negro
5854	Golem de Guerra Pesado
5855	Elemental de Magma
5857	Aranha de Lava Causticante
5858	Grande Aranha de Lava
5875	Gan'rul Olho de Sangue
5878	Thun'grim Olhafogo
5885	Denya
5887	Ranago Arauto da Terra
5888	Vidente Pena do Corvo
5891	Manifestação Menor de Terra
5892	Searn Guardafogo
5895	Manifestação Menor da Água
5899	Salma
5901	Islen Vidente da Água
5905	Pradosa Fita Nuvens
5906	Xanis Tecedor de Chamas
5908	Bruto Dogran
5911	Bruto Logmar
5912	Dragoleta Anormal
5938	Uthan Águas Calmas
5939	Virra Casco Jovem
5952	Bruto do Covil
5953	Bruto do Monte Navalha
5955	Tuga
5974	Ogro de Malhorrendo
5976	Brutamontes de Malhorrendo
5977	Espancador de Malhorrendo
5978	Bruxo de Malhorrendo
5982	Matador Negro
5984	Rasgarrindo Faminta
5988	Aguilhante Escorpóde
5993	Javiltusco
5996	Minerador de Etergarde
5997	Engenheiro de Etergarde
5999	Soldado de Etergarde
6004	Sectário Devoto da Sombra
6005	Capanga Devoto da Sombra
6006	Adepto Devoto da Sombra
6015	Tarta
6019	Guido Zumbidorla
6020	Cascalimo Makrura
6031	Tormus Baixaforja
6073	Infernal Abrasador
6087	Sentinela de Astranaar
6089	Ari Barbotina
6090	Bartolino
6094	Byonsa
6114	Muren Lançatroz
6115	Guarda Vil
6116	Aparição Altaneira
6117	Sub-lich Altaneiro
6120	Iago Chavenegra
6121	Rêmulo Marcos
6122	Gakin, o Neromante
6123	Espião Ferro Negro
6125	Sátiro Haldarr
6126	Trapaceiro Haldarr
6127	Devoto Vil Haldarr
6134	Lorde Arkkoroc
6135	Estalador Arkkoran
6137	Tenaz Arkkoran
6138	Oráculo Arkkoran
6166	Yorus Cervevada
6168	Rugug
6169	Cronomorfus Espanafuso
6171	Benedito Brião
6175	João Turner
6176	Bath'rah, o Vigia dos Ventos
6178	Muiredon Beloforja
6179	Tiza Beloforja
6181	Jardel Calmafonte
6182	Dafne Calmafonte
6185	Guerreiro Presamatos
6188	Xamã Presamatos
6189	Ursino Presamatos
6190	Guerreiro Iralisca
6193	Urrador Iralisca
6198	Topógrafo Sanguinélfico
6199	Recuperador Sanguinélfico
6200	Sátiro Legashi
6201	Ladino Legashi
6202	Infernarauto Legashi
6221	Leproso Atordoado
6228	Embaixador Ferro Negro
6229	Espanca-gente 9-60
6235	Eletrocutor 6000
6238	Grande Gui
6244	Takar, o Vidente
6252	Acólita Magaz
6254	Acólita Wytula
6266	Menara Nihila
6268	Caçador Vil Evocado
6272	Estalajadeira Janine
6287	Radnaal Tecegrenhas
6290	Yonn Corte Profundo
6291	Balthus Esfolapedra
6293	Jonas Anísio
6294	Krom Braçoforte
6297	Kordram Rochamalho
6300	Elisa Manácero
6301	Gorbold Manácero
6306	Helene Esfoladora
6375	Hipogrifo Cabeça-de-trovão
6382	Jubahl Catadefunto
6389	Necroguarda Rodrigo
6390	Ulag, o Cutelo
6394	Ruga Totem da Fúria
6410	Orm Casco de Pedra
6411	Velora Noitile
6467	Júnio Aquino
6487	Arcanista Doan
6488	Campeão Caído
6489	Espinha de Ferro
6490	Ashir, o Insone
6498	Demossauro
6506	Ravassauro Corredor
6507	Ravassauro Caçador
6508	Ravassauro Pelenoso
6509	Açoitadeira Pétala Sangrenta
6510	Esfoladora Pétala Sangrenta
6511	Látega Pétala Sangrenta
6512	Laçadora Pétala Sangrenta
6513	Pisoteador de Un'Goro
6514	Gorila de Un'Goro
6516	Trovejador de Un'Goro
6518	Tocaieiro de Piche
6521	Chama Viva
6522	Andron Gante
6548	Tirth, o Mago
6549	Demônio do Orbe
6550	Surto de Mana
6553	Gorishi Aniquiladora
6555	Gorishi Escavadora
6577	Gomez Plosivo
6579	Shoni, a Shilenchiosa
6626	Johnson "Depenado"
6667	Gelkak Giramastro
6669	Mangual-eliminator Pro Giramastro 4100
6670	Lenhador de Cerro Oeste
6727	Estalajadeira Briana
6734	Estalajadeiro Fornalenha
6735	Estalajadeira Saliennte
6736	Estalajadeiro Keldamyr
6737	Estalajadeira Shaussiy
6738	Estalajadeira Kimlya
6739	Estalajadeiro Bates
6740	Estalajadeira Cristine
6741	Estalajadeiro Ronan
6746	Estalajadeira Pala
6747	Estalajadeiro Kauth
6768	Lorde Jorach Corvoforte
6774	Falcão Lencastre
6775	Antur Alqueivado
6777	Zan Estoquesseta
6782	Mãos Rodamola
6784	Calvino Murão
6788	Matriarca do Covil
6790	Estalajadeira Brunê
6791	Estalajadeiro Wiley
6806	Tannok Marrãogélido
6807	Estalajadeiro Skindle
6826	Didiê Du Mocó
6868	Jarkal Limuno
6928	Estalajadeiro Grosk
6929	Estalajadeira Gryshka
6930	Estalajadeiro Karakal
6946	Renzik, "O Bicudo"
7010	Zilzibin Tamborleiro
7023	Sentinela de Obsidiana
7024	Agente Marta Hari
7027	Matador Rocha Negra
7028	Bruxo Rocha Negra
7029	Mestre de Batalha Rocha Negra
7033	Ogro Pirobucho
7034	Ogro-mago Pirobucho
7035	Brutamontes Pirobucho
7039	Aniquilador de Guerra
7040	Dragomorfo Negro
7041	Draconoide Negro
7044	Draco Negro
7047	Filhote Negro
7079	Precipitação Radioativa Viscosa
7086	Gosma Amaldiçoada
7092	Gosma Maculada
7093	Gosma Torpe
7100	Rasgamusgo Lenhatorta
7105	Sátiro Flamejade
7106	Desgarrado Flamejade
7107	Trapaceiro Flamejade
7108	Traidor Flamejade
7109	Devoto Vil Flamejade
7110	Assombrante Flamejade
7111	Infernarauto Flamejade
7112	Sectário de Jaedenar
7113	Guardião de Jaedenar
7115	Adepto de Jaedenar
7118	Tecetrevas de Jaedenar
7125	Cão de Jaedenar
7132	Horror Tóxico
7139	Pisoteador de Ferrárbol
7153	Guerreiro de Lenha Morta
7154	Jardineiro de Lenha Morta
7155	Desbravador de Lenha Morta
7156	Vigia do Covil de Lenha Morta
7157	Vingador de Lenha Morta
7158	Xamã de Lenha Morta
7161	Wrenix, o Ignóbil
7206	Antigo Protetor de Pedra
7207	Doutor Mixilpixil
7232	Borgus Manácero
7233	Capataz Arruela
7235	Místico Masca-pinho
7267	Chefe Ukorz Escalpareia
7271	Mandingueiro Zum'rah
7272	Theka, o Mártir
7291	Galnann Martelígneo
7292	Dinita Itamanto
7307	Vigia da Empreendimentos S.A.
7308	Patrulheiro da Empreendimentos S.A.
7310	Peão Mutante da Empreendimentos S.A.
7313	Sacerdotisa A'mura
7315	Darnath Cantalâmina
7316	Irmã Aquinne
7317	Oben Patafúria
7318	Patafúria
7354	Trombarrão
7357	Mordresh Olho-de-Fogo
7358	Amnennar, o Frigífero
7363	Kum'isha, o Colecionador
7370	Vulto Inquieto
7371	Espancador do Vento Morto
7406	Olhatorto Obnótico
7407	Engenheiro-chefe Silvadágua
7408	Operador de Torneira Rastamala
7431	Sabre-de-gelo
7433	Caçadora Sabre-de-gelo
7438	Ursino Invernoso
7439	Xamã Invernoso
7440	Vigia do Covil dos Invernosos
7441	Totêmico Invernoso
7442	Desbravador Invernoso
7445	Ancião Dentilhaço
7446	Dentilhaço Raivoso
7449	Assolador de Ventogelante
7450	Feruja Maltrapilha
7451	Feruja Furiosa
7453	Feruja Lunamarca
7454	Feruja Berserk
7460	Patriarca Cardo de Gelo
7505	Mago Sangrento Drazial
7506	Maga Sangrenta Lynnore
7523	Altaneiro Sofredor
7524	Altaneiro Angustiado
7564	Marin Nublacuca
7572	Herói Caído da Horda
7583	Sguisha
7623	Comandante de Expedição Ruag
7668	Serviçal de Razelikh
7669	Serviçal de Grol
7670	Serviçal de Allistarj
7671	Serviçal de Sevine
7714	Estalajadeira Byula
7724	Topógrafo Sênior Secamolha
7725	Saqueador dos Temível Totem
7726	Naturalista Temível Totem
7727	Xamã Temível Totem
7729	Espírito de Kirith
7730	Bruto das Torres de Pedra
7731	Estalajadeira Jayka
7733	Estalajadeiro Gabor Bulho
7736	Estalajadeira Shyria
7737	Estalajadeiro Greul
7740	Gracinha Forçânima
7744	Estalajadeiro Thulfram
7750	Cabo Thund Casco Fendido
7763	Crista Dapinote
7764	Troyas Brisaluna
7765	Trinca-pedra
7771	Marlon Catarrebite
7774	Shay Velifrondes
7775	Gregan Cospechope
7776	Talo Casco de Espinhos
7783	Loramus Talípedes
7784	Robô Teleguiado OOX-17/TN
7795	Hidromante Velratha
7800	Mecangenheiro Termaplugue
7801	Gilveradin Buscassol
7802	Galvan, o Antigo
7806	Robô Teleguiado OOX-09/HL
7807	Robô Teleguiado OOX-22/FE
7825	Urraca Convulserpe
7826	Embaixador Ardalan
7852	Pradal McGrubben
7854	Jangdor Passo Veloz
7855	Pirata dos Mares do Sul
7856	Flibusteiro dos Mares do Sul
7857	Estivador dos Mares do Sul
7858	Espadachim dos Mares do Sul
7865	Sentinela Martelo Feroz
7875	Hadoken Passo Veloz
7877	Latrônicus Lunalança
7878	Véstia Lançaluna
7880	Ginro Laracendis
7881	Esmirno
7882	Chefe de Segurança Silvadágua
7884	Explodar Mantrovejante
7885	Mestre de Batalha Iralisca
7886	Encantadora Iralisca
7900	Ângela Brisaluna
7907	Daryn Aelumnis
7916	Erelas Ambarcéu
7918	Vigia Pétreo de Norgannon
7937	Grão-faz-tudo Mekkatorque
7939	Sentinela Plumaluna
7941	Mardrack Fonteverde
7954	Binjy Penapita
7955	Milli Penapita
7956	Kindal Teceluna
7957	Jer'kai Teceluna
7975	Protetor de Mulgore
7995	Sacerdotisa Torpe Bagata
7999	Tyrande Murmuréolo
8016	Guarda dos Sertões
8021	Orwin Sheiduztruc
8022	Tádius Sombraustera
8026	Thyn'tel Tecelamina
8115	Mandingueiro Uzer'i
8147	Valente do Campo Mojache
8151	Guarda do Posto do Nijel
8155	Bruto de Karrath
8256	Curador Tórius
8284	Dório Tratapedra
8379	Arquimago Tauriel
8385	Mura Runa Totem
8390	Químico Arnaldo
8392	Piloto Xisto Acendefase
8393	Thersa Cantéolo
8396	Sentinela Dália Gumélion
8403	Jeremias Mascotte
8416	Félix Reclamofuso
8417	Arqueólogo Moribundo
8418	Falla Vento Sábio
8420	Kam'arawn
8436	Zamael Luncardo
8479	Kalaran Finalâmina
8496	Fanny Quito
8507	Timor
8509	Escudeiro Maltraque
8517	Xisto Acendefase
8518	Rynthariel, a Guardiã da Chave
8520	Assolador da Peste
8526	Lançador Tenebroso
8527	Guarda do Flagelo
8541	Guincha Odiosa
8542	Solista da Morte
8546	Adepto das Trevas
8548	Docente Torpe
8550	Umbramante
8555	Carnífice da Cripta
8557	Horror da Cripta
8558	Matador da Cripta
8560	Batedor Esfolamusgo
8561	Caçador Furtivo Esfolamusgo
8563	Mateiro
8564	Patrulheiro
8565	Trilheiro
8567	Glutão
8576	Ag'tor Punho de Sangue
8583	Dirânia Pratafulge
8588	Umbranse, o Médium
8596	Cão Pestilento Miúdo
8597	Cão Pestilento
8598	Cão Pestilento Frenético
8600	Quiróprago
8601	Quiróprago Nóxio
8602	Quiróprago Monstruoso
8606	Decomposição Viva
8612	Espírito Guinchador
8659	Sona'rima
8679	Knaz Flamasneira
8837	Borrifo de Lodo
8879	Historiadora Real Arquefilis
8923	Panzor, o Invencível
8929	Princesa Moira Barbabronze
8931	Estalajadeira Érica
8957	Urso-cinzento Garraivoso
8961	Assolador Patavil
8962	Hilária
8983	Lorde Golem Argelmach
8997	Gershala Umbrurmúrio
9016	Bael'gar
9017	Lorde Incendius
9018	Suprema Interrogadora Gerstahn
9019	Imperador Dagran Thaurissan
9024	Piromante Sábia Semente
9025	Lorde Pétror
9033	General Forjaversa
9041	Carcereiro Stilgiss
9056	Fineous Forçanegra
9077	Senhor da Guerra Trincador
9079	Hierofante Theodora Malvadania
9082	Thal'trak Altapresa
9087	Bashana Runa Totem
9116	Eridan Brisazul
9117	J.D. Neri
9118	Lário
9119	Melco
9136	Sha'ni Altapresa
9156	Embaixador Fogaçoite
9165	Pterrordax Jovem
9167	Pterrordax Frenético
9196	Grão-lorde Omokk
9217	Mestre Mago Agulhapétrea
9218	Senhor da Batalha Agulhapétrea
9219	Carniceiro Agulhapétrea
9236	Caçadora Sombria Vosh'gajin
9237	Senhor da Guerra Voone
9272	Chispa Minanilo
9296	Madel Quintana
9298	Bruna Covaneve
9316	Juntatudy Jogafora
9317	Rilli Passomal
9318	Incendossauro
9319	Mestre de Matilha Grebmar
9356	Estalajadeiro Shul'kar
9376	Agni
9459	Ciro Terepento
9465	Golhine, o Encapuzado
9499	Birra Guardachave
9501	Estalajadeiro Adegra
9502	Falange
9516	Lorde Nihilus
9525	Valente de Vento Livre
9528	Arathandris Argencélio
9529	Maibess Brisa do Rio
9536	Maxwort Uberraio
9543	Ribas Parafuseta
9560	Oficial Maxwell
9562	Helendis Flumicórnio
9563	João Roto
9565	Mayara Asaluz
9568	Lorde Supremo Wyrmthalak
9596	Bannok Sinistracha
9616	Laris Vagarroda
9618	Karna Trilheiro
9619	Torwa Mateiro
9660	Agnar Domaferas
9718	Ghok Surrabem
9736	Intendente Zigris
9778	Incendiário Lumenoide
9779	Colérico Lumenoide
9816	Piroguarda Mirabrasa
9878	Fera Entrópica
9879	Horror Entrópico
9996	Winna Perícon
9997	Espraga Froque
9998	Chislo
10036	Impositor da Muralha Verde
10079	Valente Chifre da Lua
10080	Sandarr Aniquiladunas
10081	Assombração de Poeira
10090	Bélia Granitrondo
10118	Nessa Cantonegro
10136	Químico Sérgio
10158	Luniscante
10160	Luniscante Enraivecido
10181	Grande Dama Sylvana Correventos
10267	Vera Brequim
10278	Thrag Casco de Pedra
10301	Jaron Moldapedra
10302	Gualter
10303	Ventania Casco Escuro
10304	Aurora Clamacéus
10305	Umi Zombarruga
10306	Trull Ruinazar
10307	Mandingueira Mau'ari
10321	Ardeluta
10323	Lodofundo
10376	Presa de Cristal
10393	Kranio
10427	Pae'ka Monte Veloz
10428	Motega Barba de Fogo
10430	A Fera
10431	Gregor Pedragris
10433	Marduque Lagonero
10435	Magistrado Barthilas
10436	Baronesa Anastari
10438	Malaki, o Pálido
10440	Barão Rivendare
10460	Prospector Botaférrea
10468	Felnok Molaço
10502	Lady Ilúcia Barov
10503	Janice Barov
10504	Lorde Alexei Barov
10505	Instrutora Malícia
10507	O Corvino
10508	Ras Friomúrmuro
10509	Jed Mirarruna
10516	O Imperdoável
10537	Vigia do Rochedo Chifre Longo
10539	Hagar Casco de Raio
10556	Peão Preguiçoso
10558	Cantalar Forresten
10596	Mãe Queimateia
10605	Socorrista Escarlate
10616	Supervisora Raquel
10638	Kanati Nuvem Cinzenta
10645	Thalia Couro Âmbar
10646	Lakota Cantéolo
10665	Boticário-júnior Hollanda
10667	Crona
10668	Cadáver Arrebentado
10696	Defensor da Ponta do Refúgio
10717	Parasita Temporal
10720	Assassino Galath
10738	Chefe Supremo Invernoso
10739	Mulgris Riofundo
10757	Elemental Fervente
10759	Pisoteadora Temível Totem
10760	Geomante Temível Totem
10761	Aniquiladora Temível Totem
10778	Janice Pedravil
10781	Feitor Real Mesquita
10782	Administrador Real Bathrilor
10801	Carniçal Grasnante
10806	Úrsius
10809	Petrespáduas
10811	Arquivista Galford
10837	Alto-executor Arcabuz
10838	Comandante Ashlam Punhobom
10839	Oficial Argênteo Garush
10840	Oficial Argêntea Cândida
10877	Mensageiro Desçomalho
10878	Arauto Espreitaluna
10879	Emissário Baltazar
10880	Belarauto Garganto
10881	Mensageiro do Penhasco Andaventos
10901	Erudito Pulquério
10902	Torre Um de Andorhal
10903	Torre Dois de Andorhal
10904	Torre Três de Andorhal
10905	Torre Quatro de Andorhal
10920	Kelek Guardacéus
10921	Taronn Pena Vermelha
10922	Greta Musgo no Casco
10924	Ivy Velifrondes
10926	Pâmela Trilharrubra
10927	Marlene Trilharrubra
10941	Vizlo Limpajunta
10976	Jezibá
10997	Mestre de Canhões Gualter
11016	Arko'narin Capturada
11019	Jessir Lunarco
11020	Restos Mortais de Trey Forjaleve
11022	Alexei Barov
11026	Lorien Grenagem
11028	Jemma Trocarrápida
11032	Malor, o Zeloso
11033	Leandro Leonardo
11034	Lorde Maximiliano Tyrosus
11036	Leonid Bartolomeu, o Venerado
11038	Zelador Alen
11039	Duque Nicolau Zverenhoff
11044	Doutor Martinho Nunes
11046	Uqueê
11048	Victor Guardia
11049	Renata Davis
11053	Alta-sacerdotisa Donélia
11055	Sacerdotisa Sombria Vandis
11056	Alquimista Arvignon
11057	Boticário Trépido
11063	Carlin Trilharrubra
11064	Espírito da Vila das Flechas
11065	Thonys Pedrapilar
11071	Mot Andarilho da Aurora
11072	Kitta Ventígnea
11079	Eol Correnoite
11103	Estalajadeira Lyshaerya
11106	Estalajadeira Sikewa
11116	Estalajadeiro Abeqwa
11118	Estalajadeira Vizzi
11180	Valente do Posto Peçonha
11188	Evie Rodacerva
11218	Kerlonian Perenumbra
11219	Liladris Luneflúvia
11259	Nataoka Chifre Longo
11261	Doutor Theolen Krastinov
11286	Magistrado Marduque
11290	Zumbi Esfolamusgo
11291	Esfolamusgo Vivo-Morto
11378	Encarregado Thazz'ril
11401	Sacerdotisa Alathea
11406	Sumo Sacerdote Rohan
11438	Bibbly Ferrafivela
11486	Príncipe Tortheldrin
11487	Magíster Kalendris
11488	Illyanna Corvalho
11489	Gavíneo Lenhatorta
11490	Zevrim Cascardo
11492	Azzin, o Selvamorfo
11501	Rei Gordok
11516	Guardador Presamatos
11517	Pederneiro
11518	Jergosh, o Invocador
11520	Taragaman, o Famélico
11555	Gorn Caolho
11559	Necromante Proscrito
11561	Assolador Morto-vivo
11562	Rastejante Estalo-seco
11596	Smid Rabiscafuso
11610	Kirsta Sombrafunda
11611	Fidalgo Durgen
11613	Guarda-caça Eiras
11615	Guel Levine
11616	Nataniel Dumah
11622	Ossorrange
11624	Taiga Crina Sábia
11625	Rolho Gizelton
11626	Armador Gizelton
11629	Jéssica Trilharrubra
11681	Desflorestadora da Horda
11682	Bruta da Horda
11683	Xamã da Horda
11697	Açoitadeira Mannoroth
11711	Sentinela Aynasha
11718	Sar Olho Pardo
11740	Dragataca
11741	Dragasmaga
11744	Tempestade de Poeira
11746	Estrondor do Deserto
11752	Blaise Monteiro
11754	Meggi Roquenrou
11755	Harlo Balançante
11756	Quim
11801	Ravine Saturna
11802	Dendrite Stellardor
11806	Sentinela Onaeya
11807	Tristane Umbrapétrea
11821	Darn Garradanha
11826	Cris DeGrandis
11827	Cibele DeGrandis
11856	Kaya Casco Chato
11857	Makaba Casco Chato
11858	Grundig Nuvem Negra
11860	Maggran Ata Terra
11862	Tsunomem
11863	Azore Albamorte
11864	Tammra Campo de Vento
11872	Myranda, a Bruxa Velha
11877	Roon Juba Agreste
11878	Nathanos Arauto da Praga
11881	Geolorde do Crepúsculo
11882	Petraz do Crepúsculo
11896	Brocassangre
11898	Lorde Cruzado Valdelmar
11910	Rufião do Temível Totem
11911	Mercenário Temível Totem
11912	Bruto Temível Totem
11913	Feiticeiro do Temível Totem
11915	Guardião de Rocha Gogueiro
11917	Geomante Gogueiro
11918	Bate-pedra Gogueiro
11936	Artista Renée
11937	Guardião do Portal Demoníaco
11939	Umbero
11957	Espírito do Grande Felino
12046	Gor'marok, o Assolador
12126	Lorde Tirion Fordring
12144	Espírito de Lunagarra
12160	Sentinela de Umbravale
12178	Druida Torturado
12179	Sentinela Torturada
12196	Estalajadeira Kailisk
12201	Princesa Theradras
12203	Soterrador
12225	Celebras, o Amaldiçoado
12236	Lorde Torpelíngua
12237	Meshloc, o Ceifador
12247	Estrutura do Flagelo
12258	Azorrague
12277	Melizza Zumbidorla
12296	Gazela Doente
12298	Cervo Adoentado
12336	Irmão Crowley
12338	Guardião Pescassombra
12339	Demétria
12340	Druzelger Ganchomagriço
12352	Herói Escarlate
12377	Espectro Ululante
12378	Alma Penada
12380	Residente Vivo-morto
12384	Augustus, o Pirado
12423	Guarda Roberts
12425	Flint Umbramais
12427	Montanhista Dolf
12428	Necroguarda Querêncio
12429	Sentinela Shaya
12430	Bruta Kor'ja
12576	Grish Pisa Léguas
12580	Reginaldo Vilasboas
12696	Senani Coração Trovejante
12738	Nóri Fluiorgulho
12818	Ruul Casco de Neve
12837	Yama Casco de Neve
12856	Vanguardeiro do Vale Gris
12863	Mensageiro do Brado Guerreiro
12867	Koray'bin
12877	Ertog Raivatusco
12896	Sentinela da Asa de Prata
12897	Guerreira da Asa de Prata
12903	Guarda de Machadada
12920	Doutor Victor Zerbini
12940	Vorsha, a Açoitadora
13076	Montanhista de Dun Morogh
13085	Mirokos Formassilente
13155	Agente Sicária
13220	Layo Golpestela
13280	Rebentágua
13282	Tóxxico
13417	Sagorne Monta Crista
13596	Putrigarra
13601	Engenhoqueiro Bugitranca
13936	Corvoforte
14304	Elite Kor'kron
14321	Guarda Fengus
14322	Pisoteador Kreeg
14323	Guarda Kishutt
14324	Ez'Magg, o Observador
14325	Capitão Kebrapaw
14326	Guarda Mol'dar
14327	Letendris
14394	Major Valadão
14436	Mor'zul Trazangre
14437	Gorzeeki Olholouco
14450	Matriarca Ananéri
14463	Daio, o Decrépito
14469	Niby, o Todo-poderoso
14470	Diabretim
14564	Espírito da Várzea do Medo
14624	Mestre Ferreiro Queimatar
14626	Capataz Scrange
14627	Hansel Mão-pesada
14634	Capitão-vigia Lolo Longalcance
14637	Zorbin Cegasvista
14640	Gigante Irradiado do Penhasco
14722	Hilário Grilo
14723	Mistina Escudaço
14724	Bubulo Acérbus
14725	Radeon Golpúsculo
14726	Rashana Strangulaço
14728	Rumstag Anda Altivo
14729	Dalton Farnésio
14730	Vigia Revatusco
14731	Banha
14736	Primeva Presa-arrancada
14737	Ferreiro Escoriárvore
14739	Mística Yayo'jin
14740	Katum, o Pesqueiro
14741	Guarda-caça Markhor
14757	Ancião Presa-arrancada
14828	Gelvas Portassuja
14842	Melnan Pedranegra
14843	Kruban Laminegra
14990	Enviado dos Profanadores
15105	Enviado do Brado Guerreiro
15106	Enviado do Lobo do Gelo
15165	Sissi Ashando
15170	Rutgar Formaglifo
15171	Frankal Pontepedra
15181	Comandante Mar'alith
15183	Geóloga Matarriso
15187	Emissária Cenariana Lunajade
15188	Emissário Cenariano Casco Negro
15189	Belhatriz Corredente
15190	Noggel Corredente
15191	Arauto do Vento Chifre Altivo
15194	Eremita Ortell
15201	Latroflamas do Crepúsculo
15215	Senhora Natalia Mar'alith
15270	Huum Juba Agreste
15306	Bor Juba Agreste
15350	Armipotente da Horda
15351	General de Brigada da Aliança
15466	Lacaio de Agouro
15692	Sequestrador Ferro Negro
15991	Lady Dina Cápita
16014	Mux Zoamana
16256	Jessica Dávila
16422	Soldado Descarnado
16423	Aparição Espectral
16437	Espírito Espectral
16438	Infantaria Descarnada
16458	Estalajadeira Faralia
16479	Clone Polimorfado
17804	Escudeiro Rui
20735	Arquimago Lan'dalock
29049	Arila Verlazúli
31439	Arquimago Tempor
34365	Matriarca Aria
40833	Tiala Crista Branca
49808	Grenilda Garranegra
185335	Íncubo Evocado
185336	Íncubo de Jezelle
205729	Javaton Totem das Sombras
211022	Adélio Tadeu
212753	Alma Torturada
214529	Bravo Litolume
215655	Illari Plumanoite
217412	Amarílis Teieira
217957	Cruzado Escarlate Morto
218160	Aeonas, o Justiçado
218229	Capitã Aransas
218230	Nando Matreiro
221269	Maseara Lunautumna
221587	Aeonas, o Justiçado
221636	Gregório
222478	Sentinela Keldara Gumélion
222856	Totem Curioso
222857	Totem Curioso
228956	Sebastião Jurguém
229018	Cadáver de Anão em Decomposição
235906	Anciã Quebrespim
235909	Peluze
236573	Guarda-pórtico Rugifúria
236867	Furtalma Legashi
236874	Infernizador Legashi
236876	Guardanegra Legashi
239822	Comandante Verocanto
239831	Sária Belua
240482	Berdúnio Cervanhasco
243815	Sabélia
243855	Toron Casco de Rocha
244425	Matriarca Pele de Árvore
244517	Séfira Semperlux
244808	Aramis Cerramartelo
246143	Paladina Assustada
246152	Shária Calmafonte
246344	Alodor, o Esperançoso
246349	Bretônio Samuel
246389	Hilda, a Devastadora
246394	Abner Solliden
247126	Atrexis, o Cavaleiro da Sepultura
247264	Emissário Jacques
247449	Tomo Sin'dorei da Evocação
247473	Izvi Dourafitz
248242	Hamish Montavarga
248248	Blixie Fitzpisca
248265	Ormino Pelfórdio
248266	Hagar Leal
248277	Mirella Rosa
248367	Jacinta
248395	Arbusto Maculado
248415	Tordrin Caulâmina
248419	Mirtino
248709	Rompecasca
248755	Lúmina Cantavento
248840	Trevano Rol
249052	Barbamurcha
249228	Rapinante Esfola-carne
249229	Sentinela Guarda Vil
249234	Johun Dillis, o Ligadão
249235	Kaylaena Sussuvera
249237	Sentinela Eterna
249247	Soldado Esquecido
249363	Yala Vigivento
249549	Fernão Trocamola
249551	Sectária Aguilhanegra
249713	Criança Excêntrica
249853	Erudito Nok
249968	Hnaz Flamasneira
250282	Vidente Pinavil
250283	Atacante Pinavil
250539	Aprendiz de Paladino
250541	Aprendiz de Paladino
250873	Vuldren Juvenil
250874	Vuldren Alfa
250926	Ursera Delgada
250927	Ursera Ventosombra
250929	Construto Ciclônico Defeituoso
250937	Catador Ursera
251096	Espírito Amargurado
251143	Ventos Turbulentos
251145	Brutamontes Al'Aketh
251160	Convertido Al'Aketh
251166	Manifestação Menor de Terra
251169	Cirromosca Irritante
251261	Matriarca Hipogrifo
251284	Protetor Hipogrifo
251291	Jovem Hipogrifo
251320	Camponês
251361	Rorian, o Caça-alva
251362	Ailee Coralonge
251363	Dalia, a Colecionadora
251366	Aetheen das Ventanias
251368	Elatrell Penaleve
251371	Falorne Ventoutono
251373	Xyton Brisaprata
251374	Moldavento
251376	Tai'ree Fitalonge
251379	Dorii Soproluz
251389	Akeri Gumúmbrio
251402	Soldado Cirromosca
251404	Rainha Cirromosca
251448	Neófito Al'Aketh
251451	Emboscador Al'Aketh
251487	Ventaari Desebrilho
251493	Capitão McManus
251507	Josefina Carsom
251523	Oficial Aonda
251662	Raio Vivo
251676	Abantesma do Vento
251684	Eremita Estranho
251707	Vagaventos Turrão
251727	Saltacéu
251902	Illaya Ventâmbar
251903	Rathiril Arrebol
251904	Sania Fluviprata
251905	Zerril Brisabranda
251906	Teeri Benvento
251913	Aedi Triforjado
251918	Bandido do Planalto
251964	Mestre de Espadas Ren
251968	Ayessa Cantalva
251991	Taleen Cintilinha
251992	Fenn Bontempo
251993	Indari Tramassol
252063	Guardião do Covil de Lenha Morta
252068	Tempestário Al'Aketh
252085	Arquimaga Celindra
252095	Hanaa Noctéolas
252096	Tratador-vil Lenha Morta
252116	Totemista Lenha Morta
252155	Pacificador Vaaniel
252172	Danarii Bramivéu
252359	Lotheluum Brisastral
252373	Anathamaas Brisetéria
252377	Seena Rompe-céus
252378	Yorana Canavento
252382	Sessaria Andacéu
252383	Valennia Tempespunho
252389	Quel'ana Ventiágil
252448	Alvarion Campo de Vento
252457	Maçocruento
252475	Elaadrin Plenovento
252476	Talaanis Cantonegro
252664	Caça-tempestades Al'Aketh
252665	Soldado de Infantaria Al'Aketh
252666	Comandante Belguilos
252762	Guardião Al'Aketh
252763	Evoca-espírito Al'Aketh
252764	Sacerdote do Céu Al'Aketh
252765	Mestre de Espadas Al'Aketh
252767	Guarda de Honra Al'Aketh
252800	Aamelia Campo de Vento
252802	Bandido Faminto
252863	Ferauu, o Porreteiro
252875	Capanga Bandido
253002	Filião Brisardente
253004	Iaadaria Ventamargo
253092	Alba Belua
253204	Dondalião Murmuréolo
253279	Alba Belua
253282	Filhote de Guinchote
253283	Matriarca Guinchote
253284	Filião Brisardente
253285	Filião Brisardente
253372	Cultista Morto
253395	Ozwin Giroferro
253431	Prisioneiro Gelkis
253446	Ossos Esquálidos
253471	Morden Sombracerta
253511	Pilhador Al'Aketh
253524	Nomade Costagulha
253525	Tecespinho Costagulha
253526	Quebra-crânios Costagulha
253527	Kog'thug, o Bravo
253576	Hyusaa Brisaveloz
253590	Valennia Tempespunho
253782	Atacante de Al'Aketh
253844	Valennia Tempespunho
254078	Tom "Meio-peixe" Wilson
254082	Aarnor Ventataque
254084	Elayaa Ventofácil
254089	Coriella Ventocalmo
254131	Senhor Celeste Omnuron
254151	Vayn Miralua
254283	Batedor Proscrito
254284	Espoliador Proscrito
254294	Mago da Alta Ordem
254296	Xamã Moldavento
254344	Endaria Miranévoa
254345	Syriel Serenoite
254411	Quel'dora Ventiágil
254501	Galho de Árvore
254588	Rastejante Cantéolo
254596	Curandeira de Al'Aketh
254626	Assassino de Al'Aketh
254644	Pacote de Sobrevivência Pessoal
254656	Magíster Kirandis
254674	Selwyrd
254915	Tessália Corvina
255009	Veterano da Terceira Guerra
255038	Veterano da Terceira Guerra
255151	Rhylin Petrechifre
255191	Veterano da Terceira Guerra
255486	Historiador Biraxas
255534	Bennic "Malevento"
255597	Padre Túlio
255678	Quolga, a Sábia
255685	Solstício
255771	Sussupelo
255829	Fortapunho
255830	Tempestade Malevolente
255894	Estalajadeira Zizplink
255897	Friz Faiscansa
255898	Oráculo Murloc
255940	Donaal Brisabaixa
256083	Riaani Ventonegro
256108	Guinchador Ventosombra
256247	Belathaan Desebrilho
256250	Tempestade Viva
256359	Teurgo de Dalaran
256383	Lavrador de Arroio dos Prados
256390	Márcia Barreto
256507	Belann Lenhéolo
256618	Xamã Moldavento
256619	Mago da Alta Ordem
256626	Fennar Jubalimo
256627	Anciã Patanévoa
256629	Dala Bucabela
256646	Osi Patanévoa
256650	Ancião Pinheileto
256657	Kreza Espinhonegro
256660	Thobon Garrasseiva
256675	Estalajadeira Toka
256801	Murloc Guerreiro
256809	Cervo de Hyjal Predatório
256831	Aprendiz Claire
256935	Malduko Nubismaga
256966	Sacerdote do Céu Aanders
256996	Guerreiro Al'Aketh
257006	Nyalah Chamarrútila
257018	Naleeia Emendarrapo
257019	Nyassa Estiágil
257020	Nasalanna Cantavento
257021	Halassa Relvento
257022	Messana Ventauge
257024	Mendalass Emendarrapo
257065	Missionário Jasaan
257446	Teo Tempestelo
257521	Aprendiz da Alta Ordem
257532	Vidente Noviço Moldavento
257551	Valreaa Ventoval
257554	Halaan Olho-de-Falcão
257591	Ashe Larambar
257595	Mestre de Quartel Arlão
257597	Bruegs Igninato
257648	Tanis Amieiro
257655	Necroguarda Billmuth
257663	Necroguarda Falgan
257753	Corvo Curioso
257808	Braldir Tefromanto
257861	Almirante Lamora
257901	Bucaneira dos Mares do Leste
257910	Mosqueteira dos Mares do Leste
257915	Saqueador dos Mares do Leste
257916	Bombardeira dos Mares do Leste
257926	Batedor de Ermoforte
257944	Elegael Patacardo
258023	Sargento Riftan
258031	Neza Rinossangue
258098	Eldrun Rompe-procelas
258130	Jorel Cantavento
258134	Naaleos Murmufólia
258317	Benjy Macário
258573	Oráculo Nadalama
258574	Guerreiro Nadalama
258697	Fazendeiro Elbrim
258785	Alta-sacerdotisa Mims
258935	Nodoso
258963	Donoso
259012	Ealaane Correnimbo
259023	Veyric Tonitrular
259046	Crocolisco de Água Doce
259057	Dunston Vilares
259058	Xamã Moldavento
259060	Mago da Alta Ordem
259084	Denaaris Ventáster
259118	Muln Terrafúria
259119	Alaana Tempesvaga
259158	Lanocinho
259190	Efraim Barbaro
259254	Cavalo Perdido
259287	Melissa Zibelina
259352	Vigia Cornélio
259377	Necroguarda Ferido
259433	Zelote Manchado
259434	Labutador Manchado
259611	Necroguarda Baldreno
259620	Lúmina Cantavento
259859	Trigoso
259863	Cassandra Macário
259875	Chefe Rugifundo
259897	Velho Olho-de-fogo
259961	Mestre Portuário Carrapeto
259962	Fimbo Graxamix
260070	Bertrão Testa de Ferro
260080	Brasa Gumurmúria
260093	Gareno Largo
260101	Aprendiz de Paladino
260146	Saulo Maclério
260231	Argo Salmouro
260271	Saulo Maclério
260383	Sargento Ulka
260390	Capitão Viracobres
260405	Mestre Portuário Vaporeto
260422	Acólita Cinzenta
260428	Saltador do Vale das Sombras
260430	Místico do Vale das Sombras
260431	Saltador do Vale das Sombras
260432	Místico do Vale das Sombras
260440	Brashann Sinistreva
260540	Jaspe Apetreco
260661	Suma Jubamusgo
260825	Fibe Plumalta
261367	Téo Tragolongo
261529	Sabre-de-gelo Listrado de Montaria
261578	Sabre-da-noite Listrado de Montaria
261579	Sabre-de-gelo Malhado de Montaria
261711	Brutamontes Potencializado
262031	Irmã Rolando
262037	Quiropúsculo Empoleirado
262169	Ritualista do Crepúsculo
262560	Hana Casco Leve
263089	Tessa Claraurora
263113	Myriaal Brumanhã
263120	Cinéreo Claraurora
263394	Bethra'zel
263399	Sam Salsaparrilha
263406	Elaena Sileluna
263445	Mayena Buscaterra
263613	Irmão Lowley
263615	Krek, o Nocivo
263664	Raan Ventoferoz
263757	Vilfaísca
264072	Yorn Temível Totem
264078	Sutara Espreitaprados
264079	Filhote de Penumbrascente
264082	Prolemadre Valraxx
264083	Soldado Penumbrascente
264265	Olvek, o Mago
264287	Tratador de Vagaventos
264306	Visgo de Cinza Vil Desperto
264508	Mensageira Aguilhanegra
264570	Adepta Aguilhanegra
264795	Marn Euchifre
264936	Vidente da Terra Farsen
265375	Veterano da Terceira Guerra
265472	Sabre-da-aurora Listrado de Montaria
265675	Mago da Alta Ordem
265756	Genn Bontempo
265810	Kaja Casco Selvagem
265811	Lirena Gumúmbrio
265812	Eleonora Grilhões
265813	Ériic Lumartelo
265862	Enho Casco Rúnico
265866	Trigg Maniferro
265944	William Pegome
266508	Sargento Danneth
266524	Tenente Conar
266849	Tocaieiro Crista-sombra
266850	Rastejante Crista-sombra
267006	Neófito Sombrio
267008	Leonid Bartolomeu, o Venerado
267109	Galvinquam Folhassir
267113	Tutanis
267118	Gilberto Cinéreo
267182	Ve'han Garrafirme
267214	Va'xug Furiflama
267216	Kodo de Montaria Branco
267226	Kodo de Montaria Cinzento
267227	Kodo de Montaria Marrom
267291	Raptor de Montaria Esmeralda
267297	Raptor de Montaria Turquesa
267298	Raptor de Montaria Violeta
267299	Lobo de Montaria Marrom
267300	Lobo Hediondo de Montaria
267301	Lobo Silvestre de Montaria
267302	Lobo de Montaria Preto
267304	Vagaventos Empíreo
267305	Vagaventos Tempestuoso
267306	Vagaventos Umbero
267354	Cavalo Descarnado Preto
267357	Cavalo Descarnado Vermelho
267358	Cavalo Descarnado Azul
267364	Cavalo Descarnado Castanho
267439	Demonarca Xarkul
267473	Carneiro Marrom
267474	Carneiro Branco
267475	Carneiro Cinza
267525	Uízqui Gaseifipó
267674	Cavalo Castanho
267677	Égua Alazã
267678	Cavalo Tobiano
267683	Mecanostruz Vermelho
267684	Mecanostruz Verde
267687	Mecanostruz Azul
267688	Mecanostruz sem Pintura
268168	Lisbael Plumalta
268314	Cavalo Castanho
268316	Égua Alazã
268318	Cavalo Tobiano
268425	Ranath Noctandas
268511	Tabelião Manifestado Philmor
268557	Olana Casco Luminoso
268568	Rui Lourenço
268592	Olariaan Queimabreve
268622	Soldado Invasor
268623	Pilhador Furioso
268679	Braseiro da Chama Eterna
268762	Braseiro da Oferenda
268765	Totem de Jorro de Lava
268925	Mensageira Noctiélfica
268992	Zimmix Cospefaísca
269068	Eylah Solchifre
269075	Leopardo da Neve Predador
269127	Imagem da Arquimaga Modera
269153	Montanhista Ylva
269175	Erva Carnívora
269185	Rachacrânio
269730	Corcel Reerguido
270038	Calder Gris
270054	Tove Itarrubra
270191	Celonata Caída
270201	Brigão Al'Aketh
270263	Clarividente Maret Zelachama
270438	Sicário Masoj
270459	Alfina Fitanoite
270637	Alvinho Penagentil
270667	Sacerdote de Ermoforte
270723	Drazzit Pingajunta
270727	Gizzix Gargaressujo
270844	Sylessa Murmussombra
271167	Guarda Jameson
271346	Infiltrador Presa do Dragão
271348	Atalmas Presa do Dragão
271351	Recuperador Presa do Dragão
271373	Dragomorfo Subjugado
271481	Elemental do Fogo Cativo
271546	Montanhista Gretchen
271613	Abominação Incompleta
271961	Renegado Enredado
271968	Aventureiro Renegado
272054	Avatar de Saeyleenan
272096	Lenhateia Conspurcado
272203	Perith Casco Feroz
272633	Nuara Casco de Tremor
273017	Pedra Eólica Fendaal
273127	Finaida Furaterra
273967	Mensageiro da Alta Ordem
274734	Yiyo Andanoite
274844	Culli Primavento
274845	Pallwick Juntaosso
274868	Gabbel Rompevento
274873	Ferreiro de Batalha Vaelgrim
274912	Relreo Brasaluz
274916	Necroguarda Vigilante
274930	Lyvia Cantormenta
275103	Necroguarda Veterano
275276	Nizuk Buf
275437	Impositor Sombrio
275657	Heglan Sombrolho
275683	Sentinela Eralya Sombrafolha
275744	Sentinela Lynessa Flor do Ocaso
275767	Herak, o Pilhador
275789	Malah Vento Longo
275954	Barreto Aurolita
276003	Elemental de Gelo Menor
276110	Cavaleiro do Luto
276170	Belana Brisavéu
276171	Oura Fiatrovão
276215	Impositora do Kirin Tor
276401	Protetor do Pilar Nascente
276415	Guardiã Moldavento
276416	Elementalista Moldavento
276730	Sabre-trovão Veloz
276731	Sabre-das-brumas Veloz
276732	Sabre-de-gelo Veloz
276737	Carneiro Cinza Veloz
276779	Carneiro Marrom Veloz
276783	Carneiro Branco Veloz
276804	Deelia
276805	Lobo Cinza Veloz
276832	Lobo Silvestre Veloz
276833	Lobo Marrom Veloz
276876	Grande Kodo Marrom
276877	Grande Kodo Cinza
276879	Grande Kodo Branco
277154	Kyle, o Frenético
277182	Ahab Casco Trigo
278116	Adem Pinacanto
278305	Velício
]]
ns.NAMES.o_loc = [[
31	Estátua de Leão Antiga
33	Baú Trancado
34	Velho Garrafão
35	Maleta do Capitão
36	Barril Quebrado
47	PROCURA-SE: Tenente Mordente
55	Corpo semi-devorado
56	Cadáver de Rodolfo
59	Monte de Terra Solta
60	Procura-se: Gath'Ilzogg
61	A Velha Lápide
68	Pôster de Procura-se
76	Jarra Vazia
256	PROCURA-SE
257	Barril Suspeito
259	Barril Semienterrado
261	Caixote Danificado
269	Barril de Cerveja do Trovão Protegido
270	Barril de Cerveja do Trovão Desprotegido
287	Registros do Contador Herodes
288	Cofre do Contador Herodes
711	Procura-se!
1561	Caixote Selado
1585	Carga Explosiva
1593	Barco Cheio de Cadáveres
1599	Cova Rasa
1609	Catapulta da Presa do Dragão
1627	Caixote de Dalaran
1721	Bola e corrente presas
1722	Bola e Corrente Trancada
1728	Tapete Empoeirado
1738	Documentos da Camarilha
1739	Documentos da Camarilha
1740	Documentos da Camarilha
1761	Proclamação de Eira dos Montes
1763	PROCURA-SE
1767	Tumba de Helcolar
1768	Chama de Azel
1769	Chama de Veraz
1770	Chama de Uzel
2008	Perigo!
2059	Cadáver Enânico
2076	Caldeirão Borbulhante
2083	Correspondência dos Vela Sangrenta
2553	Pergaminho Encharcado
2555	Pergaminho Mofado
2556	Tesouro de Cortello
2652	Cadáver de Ebenezer Ferratranca
2688	Pedra-chave
2701	Fragmentos Iridescentes
2702	Pedra de Vínculo Interior
2703	Tumba de Matatroll
2704	Caixa de Explosivos
2713	Quadro de Procurados
2734	Baú Encharcado
2868	Mapa Amassado
2875	Esqueleto de Anão Danificado
2908	Caixote de Suprimentos Lacrado
3189	Plano de Ataque: Vale das Provações
3190	Plano de Ataque: Aldeia Sen'jin
3192	Plano de Ataque: Orgrimmar
3525	O Altar de Fogo
3643	Maleta Velha
3644	Máquina Voadora de Bael Modan
3737	Rachadura Borbulhante
3972	PROCURA-SE
4072	Válvula Principal
4141	Painel de Controle
6751	Planta Frutífera Estranha
6752	Planta Frondosa Estranha
6906	Ninho de Raptor Vermelho
6907	Ninho de Raptor Azul
6908	Ninho de Raptor Amarelo
7923	Sementeira do Denalan
10076	Bacia de Vidência
12666	Tomo do Crepúsculo
15885	Santuário de Remulos
16393	Chama Antiga
17182	Caixazorra 827
17183	Caixazorra 411
17184	Caixazorra 323
17185	Caixazorra 525
17188	A Fundação de Ameth'Aran
17189	A Queda de Ameth'Aran
19024	Santuário Escondido
19027	Tomo de Mel'Thandris
19030	Monturo de Terra
19599	Tesouro do Retiro do Gadanho
19901	Círculo de Encarceramento
20352	Círculo de Encarceramento
20359	Ovo de Onyxia
20805	Projeto Desprotegido do Rebu
20985	Terra Solta
20992	Escudo Negro
21015	Pegadas de casco
21016	Pegadas de casco
21042	Insígnia da Guarda de Theramore
24776	Lápide de Yuriv
32569	Cofre do Galen
35251	Baú de Karnitol
50961	Baú de Malem
61934	Braseiro da Chama Latente
61935	Válvula de Regulagem
61936	Válvula de Controle de Combustível
102986	Pilha de Ju-ju
112888	Prateleira Empoeirada
112948	Cofre Trancado do Intrépido
113791	Braseiro da Fonteterna
138492	Estilhaços de Myzrael
138498	Fonte do Templo da Lua
141980	Cofre Espectral
142122	Pôster de Procura-se
142127	Segredo de Rin'ji
142151	Barril Lacrado
142179	Gazebo de Solarsal
142195	Mapa de Batalha de Patábua
142343	Pedestal de Uldum
142702	Garrafa de Peçonha
142703	Garrafa de Peçonha
142704	Garrafa de Peçonha
142705	Garrafa de Peçonha
142958	Feralas: Uma História
144063	Monolito de Equinex
144066	Primeira Jaula Cascasseca
144067	Segunda Jaula Cascasseca
144068	Terceira Jaula Cascasseca
144070	Gaiola do Bicoafiado
144071	Arquivos do Altovale
144072	Cartas do Altovale
144073	Relatórios do Altovale
148498	Altar de Suntara
148503	Ponto Quente do Pico Penacho de Fogo
148504	Lápide Evidente
149025	Braseiro Sentinela
149030	Braseiro Sentinela
149031	Braseiro Sentinela
149032	Braseiro Sentinela
149047	Tocha da Retribuição
149502	Tesouro da Revoada Negra
150075	Cartaz de Procura-se
151286	Tomo Kaldorei da Evocação
153556	Relíquia Thaurissana
156561	Pôster de Procura-se
160840	Monturo de Terra Macia
161504	Um Pacote Pequeno
161505	Bote Naufragado
164909	Canoa Destruída
164953	Mochilas Grandes de Couro
164954	Carapaça de Zukk'ash
164955	Torre de Cristal Norte
164956	Torre de Cristal Oeste
164957	Torre de Cristal Leste
173265	Banheiro de Madeira
174682	Cuidado com o Pterrordax
175226	Criatura Marinha Encalhada
175227	Criatura Marinha Encalhada
175230	Criatura Marinha Encalhada
175233	Criatura Marinha Encalhada
175320	PROCURA-SE: Lodofundo!
175524	Cristal Vermelho Misterioso
175586	Carroça de Jaron
175587	Caixote Danificado
175704	Carta Chamuscada
175894	Embrulho da Janice
175944	Fogo da Vida Sagrado
176091	Caldeirão de Lenha Morta
176115	Pôster de Procura-se – Arnak Temível Totem
176158	Braseiro da Dor
176159	Braseiro da Malícia
176160	Braseiro do Sofrimento
176161	Braseiro do Ódio
176190	Tartaruga Marinha Encalhada
176191	Tartaruga Marinha Encalhada
176192	Catálogo do Imprevisível
176196	Tartaruga Marinha Encalhada
176197	Tartaruga Marinha Encalhada
176198	Tartaruga Marinha Encalhada
176317	O Castelo Violeta
176361	Caldeirão do Flagelo
176392	Caldeirão do Flagelo
176393	Caldeirão do Flagelo
177289	Caldeirão do Flagelo
177491	Barril de Cupins
177667	Pergaminho Rasgado
177675	Monturo de Terra
177786	Baú de Rodovalho
177787	Diário de Rodovalho
177904	Pôster de Procura-se: Besseleth
177929	Monturo de Terra de Gaia
178090	Túmulo de Marla
179827	Procurados/Desaparecidos/Achados e Perdidos
179913	Chamado às armas!
180448	Pôster de Procura-se: Agarramata
406918	Bolsa de Mensageiro
409289	Orbe Estranho
409311	Lança de Mannoroth
409315	Orbe Estilhaçado
410369	Encomenda Escondida
415106	Restos Queimados
415107	Restos Queimados
417072	Tábua com Pregos
417353	Fogueira de Acampamento Extinta
418855	Baú de Saque de Illari
423703	Martelo de Guerra Quebrado
424005	Lixo de Bolso
424006	Algibeira Enrolada às Pressas
424007	Estatueta Entalhada
424010	Tábua com Pregos
424012	Monturo de Terra
441061	Gravura Desgastada
456682	Meca Semienterrado
456685	Escotilha de Acesso
457056	Bolsa Vermelha
506307	Caldeirão Legashi
527828	Mochila de Sária
556628	Documentos da Camarilha
556669	Perigo!
556670	PROCURA-SE
563442	Rastros de Kobold
566037	Restos Calcinados
577959	Pilar de Shen'dralar
581820	Saco de Dormir Empoeirado
581822	Algibeira Manchada de Sangue
581918	PROCURA-SE!
610954	Recompensa: Vulgara, Insaciável!
619896	Santuário Esquecido
625582	Tesouro de Ziguim
628948	PROCURA-SE!
629761	Pelego Pintado
630696	Catapulta da Presa do Dragão
630887	Livro-caixa da Empreendimentos S.A.
645153	Pedra de Oferenda
645164	PROCURA-SE!
645166	PROCURA-SE!
649051	Procurado: Incinerador Gar'im
650234	Engrenagem Solta
651262	Sepultura Anônima
651409	Tumor Corrompido
652438	Entalhe
652449	Pilha de Ossos
654121	Bainha Bordada
654846	Diário Perdido
654925	Diário Perdido
656157	Maleta da Camarilha
656786	Restos Trólicos
656789	Caixote de Entrega Perdido
656815	Guarda-roupa Velho
658115	Caixote de Entrega Perdido
658116	Caixote de Entrega Perdido
658117	Caixote de Entrega Perdido
660739	Fogo Ritualístico
660964	Pacotes Perdidos
661516	Suprimentos Completamente Saqueados
661778	Estátua de Malorne
665289	Caixa de Ferramentas de Pesca Descartada
668183	Trilheiro Argênteo
669176	Pingente de Crescente Rebrilhante
671518	Grimório Esfarrapado
672330	Armamentos Presa do Dragão
673378	Oráculo da Casca de Árvore
707249	Procura-se
710894	Estante de Livros
]]
