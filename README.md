# FieldGuide

**Profession field guide for WoW Forever.** Every gathering node, fish and skinnable creature with its zones and spawn points, every recipe of the eight crafting professions with where to get it, skill-up colours and chances, progression cards, alerts and skill tooltips. No other addon needed.

[Français](#français) · [English](#english)

---

## Français

Addon autonome (sans dépendance) qui couvre **les douze métiers** :

- **Récolte** : Herboristerie, Minage, Dépeçage et Pêche.
- **Artisanat** : Cuisine, Alchimie, Forge, Couture, Enchantement, Ingénierie, Travail du cuir et Secourisme.

### Info-bulles

- Sur les herbes, les gisements et les monstres, la ligne de métier du jeu est complétée par la compétence requise, en couleur selon la difficulté : « Herboristerie (Req : 235) ». Pas de ligne en double.
- Votre niveau actuel, le gain de points ou les points manquants (seulement pour les métiers que vous connaissez). Pour le dépeçage, le niveau maximum de bête que vous pouvez dépecer.
- Les bonus d'équipement comptent (canne et leurre, couteau, gants enchantés…).
- Mention « Composants nécessaires : » sur la ligne des composants dans les info-bulles de recettes.

### Métiers de récolte

- Toutes les **herbes**, les **gisements**, les **tranches de bêtes** et les **poissons**, triés par niveau puis par ordre alphabétique, y compris les nœuds propres à Forever (Gisement de fer froid, Filon d'astrargent, Racine-de-lune, Lotus étoilé, Silphium d'Hyjal, morceaux d'ambre…).
- **Fiche détaillée** : compétence requise, votre niveau, gain de points, ce que ça donne (herbes, minerais, pierres, gemmes, cuirs, plat cuisiné pour les poissons) et les zones où la trouver.
- **Points sur la carte** : chaque zone indique son nombre de points ; un clic les affiche sur la carte du monde, pour cette zone seulement. Pour une herbe ou un minerai, ce sont les points d'apparition ; pour un poisson, les lieux où il a été pêché ; pour le dépeçage, les endroits où vous avez dépecé. Un nouveau clic, le bouton FieldGuide en haut à gauche de la carte, le bouton « Masquer les points » ou un clic milieu sur l'icône de la minicarte les retirent.
- **Base de points intégrée** : toute la base WoW Forever de GatherLite est fournie avec l'addon, sans avoir besoin de l'installer, et vos propres récoltes s'y ajoutent. Si GatherLite ou GatherMate2 est encore installé, les nœuds que vous y avez enregistrés sont importés automatiquement à la connexion : vous pouvez ensuite désinstaller ces addons.
- **Pêche** : moment de la journée, saison, leurre conseillé, et explication des zones à 330 (compétence 300 + bonus de canne et de leurre).
- **Cuirs et écailles spéciaux** : cuir de diablosaure, de sabre-de-givre, de chimère, écailles de dragon, carapaces silithides… ainsi que les dépeçages de raid au-delà de 300 (cuir du Magma, écaille d'Onyxia, écaille de rêve…), avec les bonus disponibles sur Forever.
- **Quête de Nat Pagle** : les quatre poissons de la quête Artisan avec leur point de pêche, le statut de la quête, les poissons déjà attrapés et une alerte en entrant dans la bonne zone.

![Herboristerie : liste, fiche, métiers qui l'utilisent et zones de récolte](.github/images/gathering-fr.png)

### Métiers d'artisanat

- **Un onglet par métier**, même si vous ne l'avez pas appris, avec toutes ses recettes dès l'installation, y compris celles propres à Forever. Les noms sont en couleur selon la qualité de l'objet.
- **Couleurs de difficulté du jeu** (orange, jaune, vert, gris) pour votre niveau, avec les seuils exacts du client Forever. Pour une recette que vous connaissez, la **chance de gagner un point**.
- **Recettes connues** reconnues sans ouvrir la fenêtre du métier ; la lecture de la fenêtre de métier complète ce qui manque.
- **Recettes des maîtres de métier** dans la liste aussi, avec les maîtres qui les enseignent, le plus proche en premier, et un repère sur la carte.
- **Où trouver chaque recette** : marchands (position, faction, prix, stock limité), quêtes qui la donnent (titre, PNJ, niveau), monstres qui la lâchent (taux, niveaux) ou butin mondial, et coffres. Chaque ligne pose un repère sur la carte.
- **D'où vient chaque composant** : un composant récoltable ouvre sa fiche (herbe, minerai, cuir, poisson) ; un composant fabriqué indique le métier et ce qu'il faut (par exemple Acide sulfurique en Alchimie, Barre de bronze par la fonte en Minage) avec un lien ; un composant vendu indique le marchand le plus proche, avec un repère sur la carte ; sinon les monstres qui le lâchent ou le désenchantement. Une recette de poisson renvoie au poisson à pêcher, et une herbe ou un minerai affiche les recettes de vos métiers qui l'utilisent.
- **Apprentissage en jeu** : en ouvrant un marchand, FieldGuide note les recettes, patrons, plans et formules qu'il vend (zone, position, faction, prix, stock, compétence requise). Il note aussi les quêtes qui offrent une recette et les monstres ou coffres sur lesquels vous en ramassez une.

![Alchimie : recettes, chance de gagner un point, marchands et composants](.github/images/crafting-fr.png)

### Recherche

- La recherche porte sur le nom, mais aussi sur ce que l'objet donne, les composants et les recettes qui l'utilisent : « bottes » trouve aussi les cuirs et étoffes qui servent à en fabriquer.
- Les accents et les majuscules sont ignorés : « baton des ames » trouve « Bâton des âmes ».
- **Filtres** : métier, continent (Est, Kalimdor), « Récoltable », « Sans le gris », « Ma zone », faction des marchands (Alliance, Horde). Ils sont gardés d'une session à l'autre, par personnage.

### Progression et alertes

- **Une carte par métier appris**, toujours dans le même ordre :
  1. **Prochain rang** (Expert, Artisan…) quand vous approchez du plafond de compétence, ou quand la recette suivante le demande ;
  2. **le maître ou le donneur de quête** de ce rang, ou le marchand de la recette, avec sa zone ;
  3. **prochaine recette** (artisanat : celle qui fait gagner des points à coup sûr, jamais une recette déjà grise) ou **prochaine cible** (récolte).
- **Clics sur une carte** : la ligne de la recette ou de la cible ouvre sa fiche dans l'addon ; la ligne avec l'icône de carte pose un repère sur la carte du monde (ou affiche les points d'apparition de la cible dans sa zone). Le nombre de recettes connues est dans l'info-bulle de la carte.
- **Alertes** : nouveau nœud récoltable, nœud passé en gris, outil manquant, palier suivant, poisson de quête dans la zone.
- **Session** : récoltes, points gagnés dans tous les métiers et valeur estimée (prix d'Auctionator s'il est installé, sinon prix marchand), en Po, Pa, Pc.

![Cartes de progression et Premiers soins : prochain rang, maître, prochaine recette](.github/images/firstaid-fr.png)

### Fenêtre et options

- **Options dans la fenêtre** : l'engrenage ouvre les paramètres à la place de la liste, et chaque option est expliquée dans son info-bulle.
- **Trois thèmes** : « Barre latérale » (par défaut : navigation et session à gauche, filtres en haut), « Deux barres latérales » (filtres dans une colonne à droite) et « Classique » (barre d'outils en haut, couleurs orange). Le thème change immédiatement, sans recharger l'interface.
- Fenêtre redimensionnable par l'angle, colonne de liste réglable à la souris, mise en page qui s'adapte à la largeur, barre de défilement que l'on peut faire glisser.

### Installation

1. Téléchargez `FieldGuide-x.y.z.zip` dans [Releases](../../releases).
2. Décompressez-le dans `Interface\AddOns` (par exemple `_forever_\Interface\AddOns`) : vous devez obtenir le dossier `AddOns\FieldGuide`.

### Utilisation

- `/fg` ou `/fieldguide` : ouvre ou ferme la fenêtre.
- `/fg options` : ouvre les options dans la fenêtre (info-bulles, alertes, minicarte, fenêtre et thème, points sur la carte, réinitialisation).
- `/fg reset` : remet les statistiques de session à zéro.
- Icône de la minicarte : **clic gauche** = fenêtre, **clic droit** = options, **clic milieu** ou **Maj+clic** = masquer ou réafficher les points d'apparition, **glisser** = déplacer l'icône.

### Partager vos découvertes

Vous avez trouvé une recette, un marchand ou un butin qui manque dans FieldGuide ? FieldGuide l'enregistre dans le fichier `WTF\Account\<VOTRE_COMPTE>\SavedVariables\FieldGuide.lua`. Faites un `/reload` (ou déconnectez-vous), puis joignez ce fichier à une [issue](../../issues) : vos découvertes seront ajoutées à l'addon pour tout le monde. Le fichier ne contient que les données de FieldGuide.

### Compatibilité

Conçu pour **WoW Forever** uniquement : les nœuds, recettes, marchands et seuils de compétence sont ceux de Forever. Thèmes inspirés d'ElvUI, et police d'ElvUI utilisée s'il est installé. Traduit dans les 11 langues du jeu ; les noms d'objets, de PNJ, de zones et de métiers sont ceux du jeu.

---

## English

Standalone addon (no dependency) covering **all twelve professions**:

- **Gathering**: Herbalism, Mining, Skinning and Fishing.
- **Crafting**: Cooking, Alchemy, Blacksmithing, Tailoring, Enchanting, Engineering, Leatherworking and First Aid.

### Tooltips

- On herbs, ore veins and creatures, the game's profession line gets the required skill, coloured by difficulty: "Herbalism (Req: 235)". No duplicate line.
- Your current skill, the skill gain or the missing points (only for the professions you know). For Skinning, the highest creature level you can skin.
- Equipment bonuses count (fishing pole and lure, knife, enchanted gloves…).
- "Reagents needed:" label on the reagent line of recipe tooltips.

### Gathering professions

- Every **herb**, **ore vein**, **creature level range** and **fish**, sorted by level then alphabetically, including the nodes specific to Forever (Cold Iron Deposit, Starsilver Vein, Moonroot, Star Lotus, Hyjal Silphium, amber chunks…).
- **Detail panel**: required skill, your skill, skill gain, what it gives (herbs, ores, stones, gems, leather, cooked dish for fish) and the zones where to find it.
- **Points on the map**: each zone shows its number of points; a click shows them on the world map, for that zone only. For a herb or an ore these are spawn points; for a fish, the places where it was caught; for Skinning, the places where you skinned. Clicking again, the FieldGuide button in the top-left corner of the map, the "Hide the spawn points" button or a middle-click on the minimap icon removes them.
- **Bundled spawn database**: GatherLite's whole WoW Forever database ships with the addon, no need to install it, and your own gathering is added to it. If GatherLite or GatherMate2 is still installed, the nodes you recorded with it are imported automatically at login: you can then uninstall these addons.
- **Fishing**: time of day, season, recommended lure, and an explanation of the 330 zones (skill 300 + pole and lure bonuses).
- **Special leathers and scales**: Devilsaur, Frostsaber and Chimera leather, dragonscales, silithid carapaces… plus the raid skins above 300 (Core Leather, Scale of Onyxia, Dreamscale…), with the bonuses available in Forever.
- **Nat Pagle quest**: the four fish of the Artisan quest with their fishing spot, the quest status, the fish already caught and an alert when you enter the right zone.

![Herbalism: list, sheet, professions using it and gathering zones](.github/images/gathering-en.png)

### Crafting professions

- **One tab per profession**, even when you have not learned it, with all its recipes from the start, Forever ones included. Names are coloured by item quality.
- **The game's difficulty colours** (orange, yellow, green, grey) for your skill, with the exact thresholds of the Forever client. For a recipe you know, the **chance of a skill-up**.
- **Known recipes** detected without opening the profession window; reading the profession window fills in the rest.
- **Recipes taught by profession trainers** are listed too, with the trainers teaching them, nearest first, and a map pin.
- **Where to find each recipe**: vendors (position, faction, price, limited stock), quests that give it (title, NPC, level), monsters that drop it (rate, levels) or world drop, and chests. Each line drops a pin on the map.
- **Where each reagent comes from**: a gathered reagent opens its sheet (herb, ore, leather, fish); a crafted one shows the profession and what it takes (for example Sulfuric Acid in Alchemy, Bronze Bar by smelting in Mining) with a link; a vendor item shows the nearest vendor, with a map pin; otherwise the monsters that drop it or disenchanting. A fish recipe links back to the fish to catch, and a herb or an ore lists the recipes of your professions that use it.
- **Learned in game**: when you open a vendor, FieldGuide records the recipes, patterns, plans and formulas it sells (zone, position, faction, price, stock, required skill). It also records the quests that offer a recipe and the monsters or chests you loot one from.

![Alchemy: recipes, chance of a skill-up, vendors and reagents](.github/images/crafting-en.png)

### Search

- The search covers the name, but also what the item gives, its reagents and the recipes that use it: "boots" also finds the leathers and cloths used to make some.
- Accents and case are ignored: "baton des ames" finds "Bâton des âmes".
- **Filters**: profession, continent (East, Kalimdor), "Harvestable", "No grey", "My zone", vendor faction (Alliance, Horde). They are kept between sessions, per character.

### Progression and alerts

- **One card per learned profession**, always in the same order:
  1. **Next rank** (Expert, Artisan…) when you are close to the skill cap, or when the next recipe needs it;
  2. **the trainer or quest giver** of that rank, or the vendor of the recipe, with its zone;
  3. **next recipe** (crafting: the one that gives a skill point for sure, never an already grey one) or **next target** (gathering).
- **Clicks on a card**: the recipe or target line opens its sheet in the addon; the line with the map icon drops a pin on the world map (or shows the target's spawn points in its zone). The number of known recipes is in the card tooltip.
- **Alerts**: new harvestable node, node turned grey, missing tool, next skill tier, quest fish in this zone.
- **Session**: gathers, skill points in every profession and estimated value (Auctionator prices when installed, vendor price otherwise).

![Progression cards and First Aid: next rank, trainer, next recipe](.github/images/firstaid-en.png)

### Window and options

- **Options inside the window**: the gear button shows the settings in place of the list, and every option is explained in its tooltip.
- **Three themes**: "Sidebar" (default: navigation and session on the left, filters at the top), "Two sidebars" (filters in a right-hand column) and "Classic" (toolbar at the top, orange colours). The theme changes at once, without reloading the interface.
- Window resizable from its corner, list column width adjustable with the mouse, layout that adapts to the width, draggable scrollbar.

### Installation

1. Download `FieldGuide-x.y.z.zip` from [Releases](../../releases).
2. Extract it into `Interface\AddOns` (for example `_forever_\Interface\AddOns`): you should get the folder `AddOns\FieldGuide`.

### Usage

- `/fg` or `/fieldguide`: open or close the window.
- `/fg options`: show the options in the window (tooltips, alerts, minimap, window and theme, map points, reset).
- `/fg reset`: reset the session statistics.
- Minimap icon: **left click** = window, **right click** = options, **middle click** or **Shift-click** = hide or show the spawn points, **drag** = move the icon.

### Share your discoveries

Found a recipe, a vendor or a drop missing from FieldGuide? FieldGuide records it in `WTF\Account\<YOUR_ACCOUNT>\SavedVariables\FieldGuide.lua`. Type `/reload` (or log out), then attach this file to an [issue](../../issues): your discoveries will be added to the addon for everyone. The file only holds FieldGuide's data.

### Compatibility

Made for **WoW Forever** only: nodes, recipes, vendors and skill thresholds are Forever's. ElvUI-inspired themes, and ElvUI's font is used when ElvUI is installed. Translated into the 11 game languages; item, NPC, zone and profession names are the game's own.

---

## Credits

- Libraries: [Ace3](https://www.wowace.com/projects/ace3); map pins use [HereBeDragons](https://github.com/Nevcairiel/HereBeDragons) (BSD).
- Spawn points: [GatherLite](https://github.com/wuild/gatherlite) (MIT, see `FieldGuide/LICENSE-GatherLite.txt`).
- Recipe catalogue: [LibCrafts-1.0](https://github.com/refaim/LibCrafts-1.0) (MIT, see `FieldGuide/LICENSE-LibCrafts.txt`), completed with the WoW Forever recipe list and required skills from Blizzard's World of Warcraft Game Data API.
- Skill-up colours, reagents, crafted items and profession names: WoW Forever client tables (Blizzard game data, exported by [wago.tools](https://wago.tools)).
- Vendors, trainers, quests, drops and chests of the recipes: [QuestieDB](https://github.com/Questie/QuestieDB) (WoW Forever database, its in-game corrections and the names in the game's languages, used under the GPLv3 terms its team allows) and [cMaNGOS classic-db](https://github.com/cmangos/classic-db) (GPL-3.0), plus discoveries shared by players.

## License

Copyright (C) 2026 Emzime

FieldGuide is free software, released under the [GNU General Public License v3.0](LICENSE) (GPL-3.0): you may use, copy, modify and share it; any modified version you distribute must stay under the GPL-3.0, with its source.
