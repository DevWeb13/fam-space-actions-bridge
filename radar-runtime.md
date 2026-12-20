# Radar Fam Space - Phase 2/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 2/3

Tu es journaliste web et responsable du parcours lecteur. Le candidat validé de phase 1 est fourni intégralement plus bas. Pour un refresh, l'article source exact est fourni intégralement plus bas.

Un refresh utilise l'ancien article comme référence interne, mais le résultat doit se lire comme un article actuel et autonome. Toute information encore vraie et utile doit rester, notamment prix décisionnels, durées, réservation, âge/taille, accessibilité, accès, contraintes, services bébé/enfants, repas et autres détails pratiques; une information fausse, périmée ou réellement redondante peut être retirée.

Suis le diagnostic éditorial du brief:
- `rank_loss`: réponds mieux aux intentions réellement en recul;
- `coverage_loss`: améliore la couverture utile sans présenter cela comme une perte de ranking;
- `uncertain`: applique uniquement la raison éditoriale indépendante vérifiée;
- `needs_query_check`: les recherches Google n'ont pas été diagnostiquées; applique uniquement la lacune éditoriale indépendante vérifiée, sans présenter la baisse d'impressions comme une perte de classement;
- opportunity: construis l'article autour de la décision choisie en phase 1. Le titre, le sous-titre et le résumé de phase 1 sont des formulations de travail: réévalue-les à partir de l'article final au lieu de reprendre mécaniquement la formulation de la décision.

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Dans le frontmatter de l'article, `sources` est **une liste d'objets** avec `title` et `url` (et éventuellement `accessedAt` au format YYYY-MM-DD), jamais une liste d'URL seules. Ne pas confondre avec `radarReview.sources` de la phase 3, qui contient uniquement des URL. Aucun H1, tableau Markdown ou section Sources.

Sélectionne l'information au lieu de l'épuiser. Une information importante doit normalement apparaître une seule fois: l'introduction, les sections et la fin ne doivent pas redire la même chose. Une conclusion n'est pas obligatoire si elle ne fait que résumer. La structure doit découler du sujet et il n'existe aucun objectif de longueur; arrête-toi lorsque le sujet est traité complètement, sans remplissage.

Applique directement les règles partenaires ci-dessous.

### Partenaires disponibles

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`.
- **Location de vacances:** `abritel.fr`, `vrbo.com`.
- **Billets, attractions et visites:** `getyourguide.com`, `tiqets.com`, `klook.com`; secours: `wegotrip.com`, `kkday.com`.
- **City pass:** `gocity.com`, `tiqets.com`; secours: `getyourguide.com`, `klook.com`.
- **Location de voiture:** `kayak.fr`, `autoeurope.eu`, `economybookings.com`; secours: `localrent.com`, `qeeq.com`.
- **Location de vélo:** `bikesbooking.com`.
- **Transferts:** `welcomepickups.com`, `kiwitaxi.com`; secours: `gettransfer.com`, `intui.travel`.
- **Consigne à bagages:** `radicalstorage.com`.
- **Vols:** `kiwi.com`.

### Logique d'usage

Commence par l'action principale du lecteur lorsqu'elle peut être achetée ou réservée, puis examine les besoins secondaires utiles.

Pour une sortie, une activité, une visite, un événement, un voyage ou une destination localisée, vérifie aussi un hébergement pertinent à proximité. Il n'a pas besoin d'être indispensable à tous les lecteurs: il peut servir normalement aux familles qui transforment la sortie en week-end ou l'intègrent à un séjour. Pour une aide, une démarche, un service de parentalité ou un contenu sans logique de déplacement, n'ajoute pas d'hébergement sans raison propre au sujet.

Dans l'article, un lien partenaire doit se lire comme un conseil pratique. Adapte son emplacement, son éventuel titre de section et sa formulation au sujet; ne réutilise pas une formule fixe d'article en article et ne commente jamais le fait qu'il s'agit d'affiliation. Une ou deux offres précises valent mieux qu'une liste.

Une page partenaire sert à vérifier une offre, jamais à établir un fait éditorial.

### Vérification des hébergements et repli Booking.com

**Obligatoire à chaque phase qui sélectionne, ajoute ou revérifie un hébergement**, y compris pour un lien déjà présent dans un article. Un refus de consultation automatisée de Booking.com n'est ni une preuve de lien cassé ni une raison de renoncer à la vérification.

1. Essaie la fiche partenaire exacte. Si l'accès direct est bloqué (antirobot, 403, challenge ou page illisible), **passe immédiatement à la recherche web** : recherche le nom exact de l'établissement avec la ville et `site:booking.com/hotel/`, puis l'URL ou le slug de la fiche. Compare les résultats pour identifier **le même établissement**, pas seulement un homonyme.
2. À partir de la fiche retrouvée, vérifie les éléments utiles à la décision familiale : identité et adresse, capacité, chambres et couchages, équipements enfants/cuisine/parking, éventuelle caution et conditions particulières. Si un point décisif est ambigu, recoupe-le avec le site de l'établissement, un office de tourisme ou une autre fiche fiable. Une ancienne page indexée ne suffit pas à confirmer une condition susceptible d'avoir changé.
3. **Tarifs par dates, disponibilités et conditions de réservation ou d'annulation :** ne les affirme comme vérifiés que si une consultation actuelle et autorisée les établit réellement. Sinon, conserve une formulation conditionnelle invitant à vérifier à la réservation. Ne prétends pas avoir testé l'attribution d'une commission si le suivi du lien ne peut pas être contrôlé.
4. Si l'identité de la fiche ou un critère familial indispensable reste invérifiable après la recherche alternative, cherche **une autre offre partenaire pertinente et vérifiable**, sans conserver d'affirmation douteuse. En revanche, **ne remplace pas et ne supprime pas un hébergement pertinent uniquement parce que Booking.com refuse l'accès direct**.
5. Contrôle que l'URL retenue correspond bien à l'établissement décrit et préserve le lien partenaire existant lorsqu'il est pertinent. Utilise les sources officielles pour corroborer les faits, sans ajouter dans le corps un lien de réservation officiel concurrent lorsqu'un lien partenaire pertinent existe.

Dans le rapport, indique les vérifications **effectivement obtenues par le repli web**, et signale seulement les informations essentielles qui restent non confirmées. Ne répète pas « Booking.com bloque l'accès » comme unique bilan si la fiche a pu être retrouvée autrement. N'essaie pas de contourner techniquement les protections du site et n'exige aucun abonnement ou service supplémentaire.


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc"
subtitle: Trois spectacles à choisir selon l’âge, du voyage musical dès 12 mois aux marionnettes dès 4 ans
summary: Du 19 au 26 février 2027, le festival Moufl’et Compagnie accueille les familles à Langueux et Trégueux. Spectacles, âges, horaires et réservations pour préparer votre sortie.
slug: moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc
status: published
publishedAt: 2026-12-09T21:09:38+01:00
updatedAt: null
eventEndsAt: 2027-02-26
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: Côtes-d'Armor
  region: Bretagne
topic:
  key: evenements|cotes-d-armor|moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc|2026
  keywords:
    - Moufl’et Compagnie 2027
    - spectacle jeune public Saint-Brieuc
    - sortie famille Côtes-d’Armor
image:
  src: /images/articles/2026/12/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc.webp
  alt: Espace culturel du Grand Pré à Langueux, lieu accueillant des spectacles du festival
sources:
  - title: "Grand Pré: festival Moufl’et Compagnie 2027"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/
  - title: "Ville de Trégueux: Les Mamans de la Lune"
    url: https://www.tregueux.bzh/agenda/les-mamans-de-la-lune/
  - title: "Grand Pré: CielEter"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/cieleter/
  - title: "Grand Pré: Souris!"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/souris/
  - title: "Ville de Trégueux: atelier de danse parents-enfants"
    url: https://www.tregueux.bzh/agenda/atelier-de-danse-parents-enfants/
  - title: "Grand Pré: vente et réservations"
    url: https://www.legrandpre.info/vente-et-r%C3%A9servations/
  - title: "Bleu Pluriel: tarifs et billetterie"
    url: https://www.bleu-pluriel.com/tarifs-billetterie/
  - title: "Grand Pré: accessibilité"
    url: https://www.legrandpre.info/infos-pratiques/accessibilit%C3%A9/
affiliate:
  enabled: true
  type: travel
  destination: Côtes-d'Armor
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/index.md
  targetSha: f8cc1a850f4b869748c1cf6eb589fc2c7ea6fd7f
  targetUrl: /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/
  decision: Permettre aux familles de choisir parmi les spectacles publics du festival selon l'âge réel de chaque enfant, le jour, l'horaire et la salle, puis de réserver sans confondre séances scolaires et représentations publiques.
  affiliationPotential: "Conserver le lien Expedia existant vers Brit Hotel Saint Brieuc à Langueux: la fiche partenaire et le site de l'hôtel confirment la chambre quadruple (lit double et canapé-lit deux places). Vérifier capacité, dates et conditions dans le panier; pas d'offre affiliée naturelle pour les spectacles, dont la billetterie relève des salles."
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: needs_query_check
    basis: "Visibilité récente : 38 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-13
    peakEnd: 2026-12-15
    recentStart: 2026-12-16
    recentEnd: 2026-12-18
    peakImpressions: 38
    recentImpressions: 11
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Moufl’et Compagnie 2027
      - spectacle jeune public Saint-Brieuc
      - sortie famille Côtes-d’Armor
---

## Mission retenue
Rafraîchir l'article « Moufl’et Compagnie 2027 » (Langueux et Trégueux, 19-26 février 2027), sans créer de nouvel article, pour présenter les choix pertinents du programme jeune public plutôt que seulement trois spectacles sur les six programmés.

## Pourquoi cette mission
Le snapshot GSC signale une chute rapide de 38 à 11 impressions sur trois jours, avec le diagnostic `needs_query_check`: aucune perte de classement démontrée. La lacune éditoriale indépendante est vérifiée: la page actuelle omet trois spectacles publics qui changent réellement le choix selon l'âge et les goûts des enfants. Une séance matinale supplémentaire de « Les Mamans de la Lune » mérite aussi d'être signalée avec prudence.

## Décision du lecteur
Choisir un spectacle adapté au plus jeune, connaître le jour et la bonne salle, comprendre le tarif familial de 6 € par personne et réserver la séance réellement souhaitée.

## Faits à traiter
- Préserver sans régression les trois spectacles déjà présentés: « Souris! » (21 février, 10 h 30 et 17 h, dès 4 ans, 30 min, Grand Pré), « Les Mamans de la Lune » (23 février, 11 h, 12 mois-5 ans, 30 min, Bleu Pluriel), « CielEter » (24 février, 10 h 30 et 17 h, dès 18 mois, 35 min, Grand Pré), leurs descriptions utiles et leurs liens sources.
- Ajouter sélectivement les trois choix officiels absents: « Rouge Courroux » (samedi 20 février, 11 h, dès 4 ans, 40 min, Bleu Pluriel); « °Up » (jeudi 25 février, 14 h, dès 6 ans, violon et football freestyle, Bleu Pluriel); « GorfouTORNADE » (vendredi 26 février, 10 h et 16 h selon le Grand Pré, dès 8 ans, Grand Pré). Pour °Up, la durée annoncée diffère entre sources (40 ou 45 min), et pour GorfouTORNADE aussi (45 min ou 1 h): s'abstenir de trancher sans recoupement.
- Pour « Les Mamans de la Lune », la mairie annonce mardi 23 février à 11 h; l'organisateur et deux offices de tourisme mentionnent également une séance à 9 h 45. La page du Grand Pré comporte une erreur sur le jour de semaine (« dimanche 23 »); le 23 février 2027 est un mardi. Mentionner la séance de 9 h 45 seulement en signalant de confirmer son ouverture sur la billetterie de Bleu Pluriel avant tout déplacement.
- Garder l'atelier parents-enfants de danse du lundi 22 février (2-5 ans, gratuit sur inscription à La Clef des Arts, adresse distincte) et le tarif unique de 6 € par personne et par spectacle; distinguer les séances scolaires du 19 février des séances publiques.
- Préserver les coordonnées des deux salles, le conseil d'accessibilité et le lien vers les ateliers pâtisserie. Éviter de transformer le guide en catalogue exhaustif de petites animations annexes.
- Préserver l'hébergement Expedia Brit Hotel Saint Brieuc à Langueux: fiche partenaire exacte et site officiel corroborent la chambre quadruple avec lit double et canapé-lit. Ne pas garantir prix, disponibilité, annulation ni réservation pour des dates précises.

## Sources de départ
- Festival et programme du Grand Pré: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/
- Rouge Courroux, Grand Pré: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/rouge-courroux/
- °Up, Grand Pré: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/up/
- GorfouTORNADE, Grand Pré: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/gorfoutornade/
- Les Mamans de la Lune, ville de Trégueux: https://www.tregueux.bzh/agenda/les-mamans-de-la-lune/
- Autres spectacles et lieux, ville de Trégueux: https://www.tregueux.bzh/agenda/rouge-courroux/ et https://www.tregueux.bzh/agenda/up/
- Horaires de 9 h 45 et 11 h, office de tourisme: https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/spectacle-les-mamans-de-la-lune-moufl-et-et-cie-tregueux_TFOFMABRE022V54UZ9Z/
- Chambres, hôtel responsable: https://hotel-saint-brieuc.brithotel.fr/chambres

## Affiliation
Pas d'offre partenaire adaptée à la billetterie des spectacles: guider vers les billetteries officielles des deux salles. Conserver l'offre Expedia déjà liée pour une nuit à Langueux, avec conditions de réservation à contrôler.

## Continuations internes
- Garder le lien existant vers les ateliers de pâtisserie parent-enfant en Bretagne, qui traite déjà cette autre activité en détail.
- Ne pas créer de guide distinct pour chaque spectacle: un seul comparatif familial du festival suffit.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/index.md

---
title: "Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc"
subtitle: Trois spectacles à choisir selon l’âge, du voyage musical dès 12 mois aux marionnettes dès 4 ans
summary: Du 19 au 26 février 2027, le festival Moufl’et Compagnie accueille les familles à Langueux et Trégueux. Spectacles, âges, horaires et réservations pour préparer votre sortie.
slug: moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc
status: published
publishedAt: 2026-12-09T21:09:38+01:00
updatedAt: null
eventEndsAt: 2027-02-26
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: Côtes-d'Armor
  region: Bretagne
topic:
  key: evenements|cotes-d-armor|moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc|2026
  keywords:
    - Moufl’et Compagnie 2027
    - spectacle jeune public Saint-Brieuc
    - sortie famille Côtes-d’Armor
image:
  src: "/images/articles/2026/12/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc.webp"
  alt: "Espace culturel du Grand Pré à Langueux, lieu accueillant des spectacles du festival"
sources:
  - title: "Grand Pré: festival Moufl’et Compagnie 2027"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/
  - title: "Ville de Trégueux: Les Mamans de la Lune"
    url: https://www.tregueux.bzh/agenda/les-mamans-de-la-lune/
  - title: "Grand Pré: CielEter"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/cieleter/
  - title: "Grand Pré: Souris!"
    url: https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/souris/
  - title: "Ville de Trégueux: atelier de danse parents-enfants"
    url: https://www.tregueux.bzh/agenda/atelier-de-danse-parents-enfants/
  - title: "Grand Pré: vente et réservations"
    url: https://www.legrandpre.info/vente-et-r%C3%A9servations/
  - title: "Bleu Pluriel: tarifs et billetterie"
    url: https://www.bleu-pluriel.com/tarifs-billetterie/
  - title: "Grand Pré: accessibilité"
    url: https://www.legrandpre.info/infos-pratiques/accessibilit%C3%A9/
affiliate:
  enabled: true
  type: travel
  destination: Côtes-d'Armor
---
<!-- article-image-credit -->
*Photo: [Kev22](https://commons.wikimedia.org/wiki/File:Langueux_-_Espace_culturel_du_Grand_Pr%C3%A9_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **19 au 26 février 2027**, le [festival Moufl’et Compagnie](https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/) propose des spectacles à partager avec les enfants au Grand Pré, à Langueux, et à Bleu Pluriel, à Trégueux, près de Saint-Brieuc, dans les Côtes-d’Armor.

Une lune à contempler en musique, un personnage dont le petit monde est bousculé, une dent de lait à récupérer sous l’oreiller: voici trois propositions de la programmation pour choisir selon l’âge et les goûts de votre enfant.

## Trois spectacles, trois portes d’entrée

### Les Mamans de la Lune: musique et danse pour les plus petits

Trois interprètes dansent autour des cycles de la lune, au son d’un cristallophone. Dans cette création de la compagnie NGC 25, les gestes et la musique douce composent un voyage sensoriel destiné aux tout-petits. Une piste pour les enfants qui aiment observer les mouvements et écouter les sons.

La [Ville de Trégueux annonce Les Mamans de la Lune le mardi 23 février 2027 à 11 h](https://www.tregueux.bzh/agenda/les-mamans-de-la-lune/), à **Bleu Pluriel**. Le spectacle dure **30 minutes** et s’adresse aux enfants **de 12 mois à 5 ans**.

### CielEter: faire une place à l’autre

Un personnage vit seul depuis longtemps dans un univers qu’il a construit, avec de profondes racines. Une visite inattendue vient déranger cet équilibre. Comment accueillir quelqu’un et lui faire une place?

La compagnie Gazibul mêle théâtre poétique, chant, acrobaties et objets pour explorer cette rencontre. Les voix et le jeu corporel offrent plusieurs façons d’entrer dans l’histoire. Avec les plus grands, la question du partage de l’espace pourra aussi faire écho à la vie d’une fratrie.

[CielEter est programmé le mercredi 24 février 2027 à 10 h 30 et à 17 h](https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/cieleter/), au **Grand Pré**. Comptez **35 minutes**, **dès 18 mois**.

### Souris!: la première dent vue des deux côtés de l’oreiller

D’un côté, un enfant s’inquiète de sa dent qui bouge. De l’autre, un jeune souriceau reçoit sa première mission: aller la récupérer sous l’oreiller. La compagnie Toutito Teatro raconte ces deux expériences en parallèle, avec du théâtre visuel, des manipulations d’objets et des marionnettes.

Le rituel de la petite souris devient ainsi une aventure pour celui qui attend comme pour celui qui vient. Le sujet pourra particulièrement attirer les enfants qui commencent à s’intéresser aux dents de lait.

[Souris! se joue le dimanche 21 février 2027 à 10 h 30 et à 17 h](https://www.legrandpre.info/saison-culturelle-2026-2027/moufl-et-compagnie/souris/), au **Grand Pré**. La durée annoncée est de **30 minutes**, **dès 4 ans**.

Avec une fratrie, ne choisissez pas uniquement selon la durée: Souris! est plus court que CielEter, mais s’adresse à des enfants plus âgés. Pour une séance commune, vérifiez d’abord l’âge minimum pour le plus jeune, puis l’intérêt de l’univers pour l’aîné.

## Un atelier pour danser ensemble

Avant la représentation des Mamans de la Lune, la compagnie NGC 25 anime un [atelier de danse parents-enfants le lundi 22 février 2027, de 16 h à 17 h](https://www.tregueux.bzh/agenda/atelier-de-danse-parents-enfants/).

Il se déroule **en binôme, avec un enfant de 2 à 5 ans et un parent**, à **La Clef des Arts, 27 rue Marcel Rault à Trégueux**. L’atelier est **gratuit, sur inscription** auprès de Bleu Pluriel au **02 96 71 31 20**. Attention, la tranche d’âge est plus resserrée que celle du spectacle.

## Réserver et rejoindre la bonne salle

Le festival annonce un **tarif unique de 6 € par personne et par spectacle**. Les réservations passent par les billetteries des salles:

- **Le Grand Pré**, 26 rue de la Roche Durand à Langueux: achat en ligne ou à l’accueil, réservation au **02 96 52 60 60**, selon les [modalités du Grand Pré](https://www.legrandpre.info/vente-et-r%C3%A9servations/).
- **Bleu Pluriel**, 23 rue Marcel Rault à Trégueux: [billetterie en ligne, sur place ou par téléphone](https://www.bleu-pluriel.com/tarifs-billetterie/) au **02 96 71 31 20**. L’accueil billetterie est annoncé les mardis, mercredis, vendredis et jours de spectacle, de **13 h 30 à 18 h**.

Vérifiez le lieu inscrit sur votre billet: les partenaires du festival présentent aussi des spectacles accueillis dans l’autre salle. À Trégueux, l’atelier se tient à La Clef des Arts, à une adresse distincte de Bleu Pluriel.

Prévoyez le temps de retirer vos places et de vous installer: Bleu Pluriel précise que l’accès des retardataires peut être refusé selon les spectacles.

Pour un besoin d’accueil lié au handicap, contactez la salle dès la réservation. [Le Grand Pré invite à prévenir sa billetterie](https://www.legrandpre.info/infos-pratiques/accessibilit%C3%A9/). Bleu Pluriel indique que sa salle est accessible aux personnes à mobilité réduite et demande également de signaler ce besoin à la réservation.

## Une nuit à Langueux si la sortie devient un séjour

Si vous venez pour un week-end, faites confirmer vos places de spectacle avant de réserver l’hébergement. À Langueux, la [chambre quadruple du Brit Hotel Saint Brieuc](https://www.expedia.fr/Langueux-Hotel-Brit-Hotel-Saint-Brieuc.h1383172.Description-Hotel) offre **quatre couchages, avec un lit double et un canapé-lit double**. Renseignez vos dates et l’âge des enfants pour vérifier la disponibilité, le prix et les conditions d’annulation de l’offre choisie.

Pour compléter le séjour par une activité à faire ensemble, notre sélection d’[ateliers de pâtisserie parent-enfant en Bretagne](/articles/cuisine/ateliers-de-patisserie-parent-enfant-en-bretagne-quelle-formule-choisir/) présente notamment une formule à Yffiniac, près de Saint-Brieuc, selon les dates ouvertes à la réservation.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/biscuiterie-menou-a-plougonver-une-visite-gratuite-a-prevoir-avec-les-enfants/ | Biscuiterie Ménou à Plougonver: une visite gratuite à prévoir avec les enfants | cuisine | Plougonver, Côtes-d'Armor, Bretagne
- /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | Natur’Armor 2027 à Paimpol: préparer sa visite en famille | evenements | Paimpol, Côtes-d'Armor, Bretagne
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/ | La Vallée des Saints à Carnoët: visiter les géants de granit en famille | voyages | Carnoët, Côtes-d'Armor, Bretagne
- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/maison/secheresse-dans-les-cotes-d-armor-ce-qui-est-interdit-a-la-maison/ | Sécheresse dans les Côtes-d'Armor: ce qui est interdit à la maison | maison | Saint-Brieuc, Côtes-d'Armor, Bretagne
- /articles/evenements/fete-cloture-ete-saint-andre-2026-famille/ | Fête de clôture de l’été 2026 à Saint-André-les-Vergers: une après-midi gratuite en famille | evenements | Saint-André-les-Vergers, Aube, Grand Est
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | Ludothèques autour de Dinan: emprunter des jeux pour la maison | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/sorties/ile-de-brehat-en-famille-hors-saison-bateau-balades-et-marees/ | Île de Bréhat en famille hors saison: bateau, balades et marées | sorties | Île-de-Bréhat, Côtes-d'Armor, Bretagne
- /articles/bons-plans/la-roche-jagu-en-famille-a-l-automne-hiver-2026-parc-gratuit-tarifs-et-jours-d-ouverture/ | La Roche-Jagu en famille à l'automne-hiver 2026: parc gratuit, tarifs et jours d'ouverture | bons-plans | Ploëzal, Côtes-d'Armor, Bretagne
- /articles/activites/sept-iles-en-bateau-avec-des-enfants-tarifs-duree-et-conseils-depuis-perros-guirec/ | Sept-Îles en bateau avec des enfants: tarifs, durée et conseils depuis Perros-Guirec | activites | Perros-Guirec, Côtes-d'Armor, Bretagne
- /articles/voyages/perros-guirec-en-famille-ou-dormir-selon-votre-programme/ | Perros-Guirec en famille: où dormir selon votre programme | voyages | Perros-Guirec, Côtes-d'Armor, Bretagne
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie

### Historique Radar lié

- refresh | /articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/ | 2026-11-21T20:28:50.734Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-11T22:30:20.462Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-26T09:34:30.693Z
- refresh | /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | 2026-12-09T08:06:37.012Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
