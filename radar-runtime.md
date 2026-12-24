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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`. Lien Expedia toujours en `expedia.fr`, jamais `expedia.com` ni `expedia.net`.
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
title: "Packs Ariège 2026: jusqu'à cinq sites au prix de trois"
subtitle: Tarifs, réservations et budget famille pour choisir la formule la plus adaptée
summary: Comparez les packs 2026 des Sites Touristiques de l'Ariège, leurs tarifs famille et les règles de réservation des grottes avant d'organiser votre séjour.
slug: packs-sites-touristiques-ariege-2026
status: published
publishedAt: 2026-07-27T10:55:26+02:00
updatedAt: 2026-09-03T20:22:28+02:00
reviewAt: 2026-11-02
category: bons-plans
readingTime: 5
location:
  city: Tarascon-sur-Ariège
  department: Ariège
  region: Occitanie
topic:
  key: bons-plans|tarascon-sur-ariege|packs-sites-touristiques|2026
  keywords:
    - packs sites touristiques Ariège
    - visites famille Ariège
    - tarifs réduits Ariège 2026
image:
  src: /images/articles/2026/07/packs-sites-touristiques-ariege-2026.webp
  alt: Entrée de la grotte de Niaux en Ariège
affiliate:
  enabled: true
  type: travel
  destination: Tarascon-sur-Ariège
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(07)/packs-sites-touristiques-ariege-2026/index.md
  targetSha: b4d5d9572483ac56a5b7757307e437448ede43f6
  targetUrl: /articles/bons-plans/packs-sites-touristiques-ariege-2026/
  decision: Choisir le pack Ariège adapté à un séjour pendant les vacances de Noël, en distinguant les promos temporaires des packs annuels
  affiliationPotential: "Hébergement existant Manoir d'Agnès à Tarascon-sur-Ariège à conserver : identité, chambres familiales et parking gratuit confirmés par repli web le 24 décembre 2026 ; tarifs et disponibilités à vérifier à la réservation"
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-25
    peakEnd: 2026-12-01
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 0
    recentImpressions: 0
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - packs sites touristiques Ariège
      - visites famille Ariège
      - tarifs réduits Ariège 2026
---

## Mission retenue
Refresh de l'article des packs des Sites Touristiques de l'Ariège, centré sur les promos de Noël officielles en cours, sans supprimer le comparatif annuel encore utile.

## Pourquoi cette mission
Les chutes rapides du snapshot (Sainte-Chapelle rafraîchie le 9 décembre, Moriani et LAEP Yonne publiés les 10 et 14 décembre, Moissac rafraîchi le 24 décembre) ne montrent pas de lacune indépendante justifiant une réécriture. La Fête de la Truffe de Sarlat et les Médiévales de Provins attendent encore leur programme détaillé officiel. En revanche, l'organisateur ariégeois publie des promos de Noël absentes de l'article, valables uniquement du 19 décembre 2026 au 3 janvier 2027 : c'est une amélioration précise et utile immédiatement pour les familles en vacances.

## Décision du lecteur
Savoir quel pack acheter pour visiter l'Ariège pendant les vacances de Noël, à quel prix famille, et quels sites réserver en premier.

## Faits à traiter
- Ajouter les promos officielles : pack 4 sites (Château de Foix, Palais des Évêques, grotte de Niaux, grotte du Mas-d'Azil), pack Palais des Évêques + Mas-d'Azil, pack Château de Foix + Niaux, et Talcaneô une entrée offerte pour une achetée avec le code NOEL26. Achat en ligne uniquement quand l'organisateur l'indique, billets valables du 19 décembre 2026 au 3 janvier 2027.
- Vérifier dans la billetterie officielle les prix adulte et enfant de chaque promo et calculer le budget 2 adultes + 2 enfants de 5 à 17 ans ; ne pas inventer un prix non affiché.
- Vérifier les jours et horaires d'ouverture de chaque site concerné pendant la période, fermetures des 25 décembre et 1er janvier comprises, ainsi que la réservation obligatoire ou conseillée des grottes de Niaux et du Mas-d'Azil.
- Signaler la fermeture hivernale du Parc de la Préhistoire (rendez-vous en avril selon l'organisateur) pour éviter de promettre les packs annuels qui l'incluent pendant Noël.
- Préserver le comparatif des packs annuels, les règles de réservation des grottes et le conseil d'hébergement existants.

## Sources de départ
- Sites Touristiques de l'Ariège, page officielle des promos de Noël : https://www.sites-touristiques-ariege.fr/promos-de-noel/
- Sites Touristiques de l'Ariège, page du Parc de la Préhistoire (fermeture hivernale) : https://www.sites-touristiques-ariege.fr/parc-de-la-prehistoire/
- Billetterie officielle des Sites Touristiques de l'Ariège, déjà citée dans l'article, pour les prix et créneaux.

## Affiliation
Conserver l'hébergement existant Manoir d'Agnès à Tarascon-sur-Ariège : identité (2 rue Saint-Roch), chambres familiales et parking gratuit confirmés par repli web le 24 décembre 2026. Tarifs, disponibilités et conditions d'annulation à vérifier à la réservation, sans les affirmer. Aucun lien de réservation officiel concurrent dans le corps.

## Continuations internes
- L'article Sarlat sans voiture et les guides des grottes ariégeoises existants prennent le relais sur l'accès détaillé ; ne pas les redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(07)/packs-sites-touristiques-ariege-2026/index.md

---
title: "Packs Ariège 2026: jusqu'à cinq sites au prix de trois"
subtitle: "Tarifs, réservations et budget famille pour choisir la formule la plus adaptée"
summary: "Comparez les packs 2026 des Sites Touristiques de l'Ariège, leurs tarifs famille et les règles de réservation des grottes avant d'organiser votre séjour."
slug: "packs-sites-touristiques-ariege-2026"
status: "published"
publishedAt: "2026-07-27T10:55:26+02:00"
updatedAt: 2026-09-03T20:22:28+02:00
reviewAt: "2026-11-02"
category: "bons-plans"
readingTime: 5
location:
  city: "Tarascon-sur-Ariège"
  department: "Ariège"
  region: "Occitanie"
topic:
  key: "bons-plans|tarascon-sur-ariege|packs-sites-touristiques|2026"
  keywords:
    - "packs sites touristiques Ariège"
    - "visites famille Ariège"
    - "tarifs réduits Ariège 2026"
image:
  src: "/images/articles/2026/07/packs-sites-touristiques-ariege-2026.webp"
  alt: "Entrée de la grotte de Niaux en Ariège"
affiliate:
  enabled: true
  type: "travel"
  destination: "Tarascon-sur-Ariège"
---
<!-- article-image-credit -->
*Photo: [Pinpin](https://commons.wikimedia.org/wiki/File:Entr%C3%A9e_Grotte_de_Niaux.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les familles qui prévoient plusieurs visites en Ariège peuvent réduire le coût total grâce aux [packs officiels des Sites Touristiques de l'Ariège](https://www.sites-touristiques-ariege.fr/reserver/nos-packs/). Les formules regroupent deux à cinq sites et permettent d'étaler les visites pendant le séjour.

Pour comparer facilement, voici le budget pour une famille de **2 adultes et 2 enfants de 5 à 17 ans**:

| Pack | Sites | Budget famille 2026 |
| --- | --- | ---: |
| Ariège Préhistorique | 5 sites | **132 €** |
| Les Incontournables | 2 sites | **70 €** en haute saison |
| Découverte | 2 sites au choix | **63 €** |
| Vallées Ingénieuses | 2 sites | **58,80 €** |

Ces montants correspondent aux tarifs publiés par l'organisateur au 15 août 2026. Les conditions et disponibilités peuvent évoluer, surtout pour les grottes à capacité limitée.

## Le pack Ariège Préhistorique pour cinq sites

Le pack le plus complet réunit le Parc de la Préhistoire et les grottes de Niaux, Bédeilhac, La Vache et du Mas-d'Azil. L'organisateur le présente comme **cinq sites pour le prix de trois**.

Le tarif est de **39 € par adulte**, **27 € pour les 5 à 17 ans** et **13 € pour les moins de 5 ans**. Pour 2 adultes et 2 enfants de 5 à 17 ans, comptez donc **132 €**.

Cette formule est surtout intéressante si la Préhistoire constitue le fil conducteur du séjour. Les sites sont dispersés et certaines grottes imposent un créneau précis, donc mieux vaut construire l'itinéraire avant l'achat.

## Les Incontournables pour Foix et le Parc de la Préhistoire

<!-- article-image-body:01 -->

![Château de Foix dominant la vallée de l'Ariège](/images/articles/2026/07/packs-sites-touristiques-ariege-2026-body-01.webp)

*Photo: [Pat42570](https://commons.wikimedia.org/wiki/File:Chateau_de_Foix_depuis_la_berge_de_l%27Ari%C3%A8ge.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le pack Les Incontournables associe le Château de Foix et le Parc de la Préhistoire. Du 28 mars au 1er novembre 2026, le tarif publié est de **20,50 € par adulte** et **14,50 € par enfant**, avec gratuité pour les moins de 5 ans.

Pour 2 adultes et 2 enfants de 5 à 17 ans, le total est de **70 €**. C'est la formule la plus simple si vous voulez combiner deux grands sites sans multiplier les réservations de grottes.

En basse saison, du 5 janvier au 27 mars puis du 2 novembre au 1er janvier 2027, le tarif descend à 19,50 € par adulte et 13,50 € par enfant.

## Le pack Découverte pour choisir deux visites

<!-- article-image-body:02 -->

![Grotte du Mas-d'Azil en Ariège](/images/articles/2026/07/packs-sites-touristiques-ariege-2026-body-02.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Grotte_du_Mas-d%27Azil_126.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le pack Découverte permet de choisir d'abord le Château de Foix ou le Parc de la Préhistoire, puis un second site parmi la grotte du Mas-d'Azil, la grotte de Bédeilhac et le Palais des Évêques.

Il coûte **18,50 € par adulte** et **13 € par enfant**, avec gratuité pour les moins de 5 ans. Pour notre famille de référence, le budget est donc de **63 €**.

Cette formule est particulièrement intéressante lorsque les deux lieux s'intègrent naturellement à votre parcours. Avant d'acheter, vérifiez les temps de route entre les sites et les horaires disponibles pour la grotte choisie.

## Vallées Ingénieuses pour Talcaneô et Mountaneô

Le pack Vallées Ingénieuses combine Talcaneô et Mountaneô. Le tarif affiché est de **17,50 € par adulte** et **11,90 € par enfant**, avec gratuité pour les moins de 5 ans.

Pour 2 adultes et 2 enfants de 5 à 17 ans, comptez **58,80 €**. C'est le pack le moins cher de ce comparatif et une bonne option pour une famille qui préfère les visites scientifiques, industrielles et ludiques aux monuments historiques.

## Réserver les grottes avant de construire le planning

La [billetterie officielle](https://www.sites-touristiques-ariege.fr/reserver/billetterie/) distingue clairement les sites selon leur mode d'accès:

- la réservation est **obligatoire** pour les grottes de Niaux et de La Vache ainsi que pour la visite guidée de la carrière de talc de Trimouns;
- elle est **fortement conseillée** pour les grottes du Mas-d'Azil et de Bédeilhac;
- elle n'est pas obligatoire pour le Parc de la Préhistoire, le Château de Foix, le Palais des Évêques, l'espace muséographique de Talcaneô et Mountaneô.

Si votre pack comprend Niaux ou La Vache, choisissez donc d'abord les créneaux de ces grottes, puis organisez les autres visites autour. C'est plus sûr que d'acheter le pack puis de découvrir qu'aucun horaire adapté n'est disponible pendant votre séjour.

## Quel pack choisir en famille?

Pour un séjour court, le pack Découverte ou Les Incontournables limite les trajets et les contraintes. Pour plusieurs jours consacrés à la Préhistoire, Ariège Préhistorique devient plus cohérent malgré son budget plus élevé. Pour une sortie tournée vers la montagne, les sciences et l'industrie, Vallées Ingénieuses est la formule la moins chère.

Avec un enfant de moins de 5 ans, vérifiez aussi la règle propre au pack choisi. Les moins de 5 ans sont gratuits dans plusieurs formules, mais le pack Ariège Préhistorique affiche un tarif spécifique de 13 € pour cette tranche d'âge.

## Où dormir si vous répartissez les visites sur plusieurs jours?

Tarascon-sur-Ariège constitue une base pratique pour plusieurs sites préhistoriques. Le [Manoir d'Agnès](https://www.booking.com/hotel/fr/le-manoir-d-agnes.fr.html) propose des chambres familiales et un parking privé gratuit; l'établissement indique aussi la proximité des grottes de Niaux, Lombrives et Bédeilhac.

Avant de réserver, comparez le prix final à vos dates, la capacité réelle de la chambre pour les enfants et les conditions d'annulation. Si votre programme se concentre plutôt sur Foix ou une autre vallée, choisissez l'hébergement en fonction des visites réellement prévues plutôt que seulement de la proximité de Tarascon-sur-Ariège.

En résumé, commencez par vérifier les créneaux obligatoires ou fortement conseillés, choisissez ensuite le pack correspondant à votre itinéraire, puis seulement l'hébergement. Cette méthode évite de payer une formule avantageuse sur le papier mais difficile à utiliser dans le temps disponible.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/tarascon-sur-ariege-en-famille-niaux-parc-de-la-prehistoire-ou-les-deux-quel-budget-prevoir/ | Tarascon-sur-Ariège en famille: Niaux, Parc de la Préhistoire ou les deux, quel budget prévoir | voyages | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/foix-comme-camp-de-base-en-ariege-chateau-labouiche-et-ax-les-thermes/ | Foix comme camp de base en Ariège: château, Labouiche et Ax-les-Thermes | voyages | Foix, Ariège, Occitanie
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/sorties/ete-actif-en-charente-2026-des-sorties-familiales-a-petit-prix-jusqu-au-29-aout/ | Été actif en Charente 2026: des sorties familiales à petit prix jusqu'au 29 août | sorties | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/sorties/insectes-compagnie-perpignan-famille-2026/ | Insectes et compagnie à Perpignan: trois visites ludiques en famille en août | sorties | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/bons-plans/packs-sites-touristiques-ariege-2026/ | Packs Ariège 2026: jusqu'à cinq sites au prix de trois | bons-plans | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/activites/grotte-de-niaux-en-famille-decouvrir-les-animaux-du-salon-noir/ | Grotte de Niaux en famille: découvrir les animaux du Salon Noir | activites | Niaux, Ariège, Occitanie
- /articles/activites/parc-animalier-de-lapenne-en-famille-a-pied-ou-avec-la-visite-en-tracteur/ | Parc animalier de Lapenne en famille: à pied ou avec la visite en tracteur ? | activites | Lapenne, Ariège, Occitanie
- /articles/evenements/foire-de-la-barguillere-a-foix-samedi-ou-dimanche-avec-des-enfants/ | Foire de la Barguillère à Foix: samedi ou dimanche avec des enfants ? | evenements | Foix, Ariège, Occitanie
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/musees-et-bibliotheques-gratuits-a-nimes-ce-que-les-familles-paient-vraiment/ | Musées et bibliothèques gratuits à Nîmes: ce que les familles paient vraiment | bons-plans | Nîmes, Gard, Occitanie
- /articles/bons-plans/bus-gratuits-le-week-end-a-quimper-comment-en-profiter-en-famille/ | Bus gratuits le week-end à Quimper: comment en profiter en famille | bons-plans | Quimper, Finistère, Bretagne
- /articles/bons-plans/activite-sport-ou-culture-dans-l-orne-jusqu-a-80-d-aide-caf-par-enfant/ | Activité sport ou culture dans l'Orne: jusqu'à 80 € d'aide Caf par enfant | bons-plans | Orne, Normandie
- /articles/bons-plans/coutances-en-famille-a-petit-prix-jardin-des-plantes-cathedrale-et-balade-gratuite/ | Coutances en famille à petit prix: jardin des plantes, cathédrale et balade gratuite | bons-plans | Coutances, Manche, Normandie
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | 2026-10-24T03:31:56.628Z
- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-11-30T08:37:37.808Z
- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-12-15T12:49:46.041Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
