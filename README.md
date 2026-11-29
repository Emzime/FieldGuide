# FieldGuide

**Gathering field guide.** Skill requirements in tooltips, a searchable guide of every herb, ore, skin and fish with their zones, recipe vendors for every crafting profession, progression and alerts for Herbalism, Mining, Skinning and Fishing.

![FieldGuide](.github/images/fishing.png)

[Français](#français) · [English](#english)

---

## Français

Addon autonome (sans dépendance) pour les quatre métiers de récolte : **Herboristerie**, **Minage**, **Dépeçage** et **Pêche**, avec en plus les recettes des métiers d'artisanat et où les acheter.

### Info-bulles

- Sur les herbes, les gisements et les monstres, la ligne de métier du jeu est complétée par la compétence requise, en couleur selon la difficulté : « Herboristerie (Req : 235) ». Pas de ligne en double.
- Votre niveau actuel, le gain de points ou les points manquants. Pour le dépeçage, le niveau maximum de bête que vous pouvez dépecer.
- Les bonus d'équipement comptent (canne et leurre, couteau, gants enchantés…).
- Mention « Composants nécessaires : » sur la ligne des composants dans les info-bulles de recettes.

![Info-bulles](.github/images/tooltips.png)

### Fenêtre du guide

- Toutes les **herbes**, les **gisements**, les **tranches de bêtes** et les **poissons**, triés par niveau puis par ordre alphabétique, avec une recherche.
- **Filtres** : métier, continent (Est, Kalimdor), « Récoltable », « Sans le gris », « Ma zone », faction des marchands (Alliance, Horde). Ils sont gardés d'une session à l'autre, par personnage.
- **Fiche détaillée** : compétence requise, votre niveau, gain de points, ce que ça donne (herbes, minerais, pierres, gemmes, cuirs, plat cuisiné pour les poissons) et les zones où la trouver.
- **Points sur la carte** : dans la fiche d'une herbe, d'un minerai, d'un poisson ou d'une tranche de bêtes, chaque zone indique son nombre de points ; un clic sur la zone affiche ces points sur la carte du monde, pour cette zone seulement. Pour une herbe ou un minerai, ce sont les points d'apparition ; pour un poisson, les lieux où il a été pêché ; pour le dépeçage, les endroits où vous avez dépecé. Un nouveau clic sur la zone, le bouton FieldGuide en haut à gauche de la carte (sous les boutons déjà présents), le bouton « Masquer les points » en bas de la fenêtre ou un clic milieu sur l'icône de la minicarte les retirent pour retrouver une carte vide. Les points viennent de la base fournie avec l'addon (qui contient toute la base WoW Forever de GatherLite, sans avoir besoin de l'installer) et de vos propres récoltes. Si GatherLite ou GatherMate2 est encore installé, les nœuds que vous y avez enregistrés sont importés automatiquement dans FieldGuide à la connexion : vous pouvez ensuite désinstaller ces addons.
- **Recettes et où les obtenir** : tous les vendeurs, classés selon votre faction, avec leur position ; un clic pose un repère sur la carte, avec son nom dans l'info-bulle du repère.
- **Métiers d'artisanat** : un onglet par métier (Cuisine, Alchimie, Forge, Couture, Enchantement, Ingénierie, Travail du cuir, Secourisme), même si vous ne l'avez pas appris. Les recettes sont groupées « Chez les marchands » et « Butin et objets dans le monde ». Chaque fiche indique si vous la connaissez, la compétence requise et les marchands qui la vendent (votre faction d'abord), avec prix, stock limité et date de votre dernière visite.
- **Où trouver chaque recette, dès l'installation** : marchands (avec position, faction et stock limité), quêtes qui la donnent (titre, PNJ, niveau), monstres qui la lâchent (taux, niveaux) ou butin mondial, et coffres. Chaque ligne pose un repère sur la carte.
- **Catalogue des recettes** : toutes les recettes des 8 métiers sont présentes dès le départ, avec la compétence requise, leurs sources (marchand, butin, quête, coffre…) et leurs composants ; les composants récoltables renvoient à leur fiche.
- **Apprentissage en jeu** : en ouvrant un marchand, FieldGuide note les recettes, patrons, plans et formules qu'il vend (nom, zone, position, faction, prix, stock, compétence requise). En ouvrant vos fenêtres de métier, il note les composants de vos recettes. Il note aussi les quêtes qui offrent une recette (titre, PNJ, position) et les monstres ou coffres sur lesquels vous en ramassez une.
- **Liens entre les onglets** : la recette d'un poisson ouvre sa fiche dans Cuisine, qui renvoie au poisson à pêcher ; une herbe, un minerai ou un cuir affiche « Utilisée par vos métiers » avec un lien vers l'onglet du métier.
- **Pêche** : moment de la journée, saison, leurre conseillé, et explication des zones à 330 (compétence 300 + bonus de canne et de leurre).
- **Cuirs et écailles spéciaux** : cuir de diablosaure, de sabre-de-givre, de chimère, écailles de dragon, carapaces silithides… ainsi que les dépeçages de raid au-delà de 300 (cuir du Magma, écaille d'Onyxia, écaille de rêve…), avec les bonus disponibles sur Forever.
- **Quête de Nat Pagle** : les quatre poissons de la quête Artisan avec leur point de pêche, le statut de la quête, les poissons déjà attrapés et une alerte en entrant dans la bonne zone.
- **Trois thèmes** dans les options : « Barre latérale » (par défaut : navigation et session à gauche, filtres en haut), « Deux barres latérales » (filtres dans une colonne à droite) et « Classique » (barre d'outils en haut, couleurs orange). Le thème change immédiatement, sans recharger l'interface.
- Fenêtre redimensionnable par l'angle, colonne de liste réglable à la souris, mise en page qui s'adapte à la largeur.

![Dépeçage : cuirs spéciaux et dépeçages de raid](.github/images/skinning.png)

![Quête de Nat Pagle](.github/images/quest.png)

### Progression et alertes

- Une carte par métier appris (récolte puis artisanat) : **prochaine cible** conseillée et la zone où la trouver ; un clic ouvre sa fiche et affiche ses points dans cette zone. Pour un métier d'artisanat, la prochaine recette utile à acheter (jamais une recette déjà grise) et son marchand ; au plafond de compétence, le maître ou la quête du rang Artisan, avec un repère sur la carte.
- **Rappel des paliers** : maître de votre capitale, livre de pêche Expert ou quête de Nat Pagle, cliquables pour poser un repère sur la carte.
- **Alertes** : nouveau nœud récoltable, nœud passé en gris, outil manquant, palier suivant, poisson de quête dans la zone.
- **Session** : récoltes, points gagnés et valeur estimée (prix d'Auctionator s'il est installé, sinon prix marchand).

### Installation

1. Téléchargez `FieldGuide-x.y.z.zip` dans [Releases](../../releases).
2. Décompressez-le dans `Interface\AddOns` (par exemple `_forever_\Interface\AddOns`) : vous devez obtenir le dossier `AddOns\FieldGuide`.

### Utilisation

- `/fg` ou `/fieldguide` : ouvre ou ferme la fenêtre.
- `/fg options` : ouvre les options (info-bulles, alertes, minicarte, fenêtre et thème, réinitialisation).
- `/fg reset` : remet les statistiques de session à zéro.
- Icône de la minicarte : **clic gauche** = fenêtre, **clic droit** = options, **clic milieu** ou **Maj+clic** = masquer ou réafficher les points d'apparition, **glisser** = déplacer l'icône.

### Compatibilité

WoW Forever, Classic Era, TBC et Mists (Classic). Thèmes inspirés d'ElvUI, et police d'ElvUI utilisée s'il est installé. Traduit dans les 11 langues officielles du jeu.

---

## English

Standalone addon (no dependency) for the four gathering professions: **Herbalism**, **Mining**, **Skinning** and **Fishing**, plus the recipes of the crafting professions and where to buy them.

### Tooltips

- On herbs, ore veins and creatures, the game's profession line gets the required skill, coloured by difficulty: "Herbalism (Req: 235)". No duplicate line.
- Your current skill, the skill gain or the missing points. For Skinning, the highest creature level you can skin.
- Equipment bonuses count (fishing pole and lure, knife, enchanted gloves…).
- "Reagents needed:" label on the reagent line of recipe tooltips.

![Tooltips](.github/images/tooltips.png)

### Guide window

- Every **herb**, **ore vein**, **creature level range** and **fish**, sorted by level then alphabetically, with a search box.
- **Filters**: profession, continent (East, Kalimdor), "Harvestable", "No grey", "My zone", vendor faction (Alliance, Horde). They are kept between sessions, per character.
- **Detail panel**: required skill, your skill, skill gain, what it gives (herbs, ores, stones, gems, leather, cooked dish for fish) and the zones where to find it.
- **Points on the map**: in the sheet of a herb, an ore, a fish or a beast level range, each zone shows its number of points; clicking the zone shows these points on the world map, for that zone only. For a herb or an ore these are spawn points; for a fish, the places where it was caught; for Skinning, the places where you skinned. Clicking the zone again, the FieldGuide button in the top-left corner of the map (under the buttons already there), the "Hide the spawn points" button at the bottom of the window or a middle-click on the minimap icon removes them for an empty map. Points come from the bundled database (which contains GatherLite's whole WoW Forever database, no need to install it) and your own gathering. If GatherLite or GatherMate2 is still installed, the nodes you recorded with it are imported automatically into FieldGuide at login: you can then uninstall these addons.
- **Recipes and where to get them**: every vendor, sorted by your faction, with their position; a click drops a pin on the map, with its name in the pin tooltip.
- **Crafting professions**: one tab per profession (Cooking, Alchemy, Blacksmithing, Tailoring, Enchanting, Engineering, Leatherworking, First Aid), even when you have not learned it. Recipes are grouped "At vendors" and "Loot and world objects". Each sheet shows whether you know it, the required skill and the vendors who sell it (your faction first), with price, limited stock and the date of your last visit.
- **Where to find each recipe, from the start**: vendors (with position, faction and limited stock), quests that give it (title, NPC, level), monsters that drop it (rate, levels) or world drop, and chests. Each line drops a pin on the map.
- **Recipe catalogue**: every recipe of the 8 professions is there from the start, with the required skill, its sources (vendor, drop, quest, chest…) and its reagents; gathered reagents link to their sheet.
- **Learned in game**: when you open a vendor, FieldGuide records the recipes, patterns, plans and formulas it sells (name, zone, position, faction, price, stock, required skill). When you open your profession windows, it records the reagents of your recipes. It also records the quests that offer a recipe (title, NPC, position) and the monsters or chests you loot one from.
- **Links between tabs**: a fish's recipe opens its sheet in Cooking, which links back to the fish to catch; a herb, an ore or a leather shows "Used by your professions" with a link to that profession's tab.
- **Fishing**: time of day, season, recommended lure, and an explanation of the 330 zones (skill 300 + pole and lure bonuses).
- **Special leathers and scales**: Devilsaur, Frostsaber and Chimera leather, dragonscales, silithid carapaces… plus the raid skins above 300 (Core Leather, Scale of Onyxia, Dreamscale…), with the bonuses available in Forever.
- **Nat Pagle quest**: the four fish of the Artisan quest with their fishing spot, the quest status, the fish already caught and an alert when you enter the right zone.
- **Three themes** in the options: "Sidebar" (default: navigation and session on the left, filters at the top), "Two sidebars" (filters in a right-hand column) and "Classic" (toolbar at the top, orange colours). The theme changes at once, without reloading the interface.
- Window resizable from its corner, list column width adjustable with the mouse, layout that adapts to the width.

![Skinning: special leathers and raid skins](.github/images/skinning.png)

![Nat Pagle quest](.github/images/quest.png)

### Progression and alerts

- One card per learned profession (gathering, then crafting): recommended **next target** and the zone where to find it; a click opens its sheet and shows its points in that zone. For a crafting profession, the next useful recipe to buy (never one already grey) and its vendor; at the skill cap, the Artisan trainer or quest, with a map pin.
- **Skill tier reminder**: the trainer in your capital, the Expert Fishing book or Nat Pagle's quest, clickable to drop a pin on the map.
- **Alerts**: new harvestable node, node turned grey, missing tool, next skill tier, quest fish in this zone.
- **Session**: gathers, skill points and estimated value (Auctionator prices when installed, vendor price otherwise).

### Installation

1. Download `FieldGuide-x.y.z.zip` from [Releases](../../releases).
2. Extract it into `Interface\AddOns` (for example `_forever_\Interface\AddOns`): you should get the folder `AddOns\FieldGuide`.

### Usage

- `/fg` or `/fieldguide`: open or close the window.
- `/fg options`: open the options (tooltips, alerts, minimap, window and theme, reset).
- `/fg reset`: reset the session statistics.
- Minimap icon: **left click** = window, **right click** = options, **middle click** or **Shift-click** = hide or show the spawn points, **drag** = move the icon.

### Compatibility

WoW Forever, Classic Era, TBC and Mists (Classic). ElvUI-inspired themes, and ElvUI's font is used when ElvUI is installed. Translated into the 11 official game languages.

---

## Credits

Built with the [Ace3](https://www.wowace.com/projects/ace3) libraries. Map pins use [HereBeDragons](https://github.com/Nevcairiel/HereBeDragons) (BSD). The spawn point database comes from [GatherLite](https://github.com/wuild/gatherlite) (MIT, see `FieldGuide/LICENSE-GatherLite.txt`). The recipe catalogue comes from [LibCrafts-1.0](https://github.com/refaim/LibCrafts-1.0) (MIT, see `FieldGuide/LICENSE-LibCrafts.txt`). The WoW Forever recipe list and required skills come from Blizzard's World of Warcraft Game Data API. The skill-up colours, reagents and crafted items of the recipes come from the WoW Forever client tables (Blizzard game data, exported by [wago.tools](https://wago.tools)). The vendors, quests, drops and chests of the recipes cross two sources: [cMaNGOS classic-db](https://github.com/cmangos/classic-db) (GPL-3.0) and [QuestieDB](https://github.com/Questie/QuestieDB) (WoW Forever data and the names in the game's languages, used under the GPLv3 terms its team allows).

## License

Copyright (C) 2026 Emzime

FieldGuide is free software, released under the [GNU General Public License v3.0](LICENSE) (GPL-3.0): you may use, copy, modify and share it; any modified version you distribute must stay under the GPL-3.0, with its source.
