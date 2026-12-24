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
title: "Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations"
subtitle: "Place de l'Horloge: dates, accès et animations à choisir avec les enfants"
summary: Du 27 novembre 2026 au 2 janvier 2027, le marché de Noël d'Avignon est gratuit place de l'Horloge. Horaires, Père Noël, jeux en bois, autres animations et accès.
category: evenements
location:
  city: Avignon
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces.webp
  alt: Chalets du marché de Noël sur la place de l'Horloge à Avignon, photographiés en 2010
sources:
  - title: Avignon Tourisme - Le marché de Noël 2026
    url: https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/
  - title: Ville d'Avignon - Avignon fête Noël
    url: https://www.avignon.fr/toutes-les-actualites/actualite/avignon-fete-noel-le-marche-retrouve-la-place-de-lhorloge
  - title: Ville d'Avignon - Noël des enfants
    url: https://www.avignon.fr/noel-a-avignon/noel-des-enfants
  - title: Ville d'Avignon - Programme de Noël
    url: https://www.avignon.fr/noel-a-avignon
  - title: Avignon Tourisme - Où se garer à Avignon
    url: https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/
  - title: Avignon Tourisme - Gare Avignon Centre
    url: https://avignon-tourisme.com/offres/avignon-gare-centre-avignon-fr-4254665/
  - title: Avignon Tourisme - Parade de Noël
    url: https://avignon-tourisme.com/offres/parade-de-noel-avignon-fr-5277102/
eventEndsAt: 2027-01-02
reviewAt: 2026-11-25
topic:
  key: evenements|avignon|marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces|2026
  keywords:
    - marché de Noël Avignon 2026
    - Noël Avignon place de l'Horloge
    - marché de Noël des commerçants Avignon horaires
slug: marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces
status: published
publishedAt: 2026-10-28T15:29:23.280Z
updatedAt: 2026-11-17T22:37:09.427Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Avignon
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/index.md
  targetSha: d6ebad9ba92a68aebe0a84332ad21a5cb28279b8
  targetUrl: /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/
  decision: Savoir ce qui reste à faire au marché de Noël d'Avignon entre le 24 décembre et le 2 janvier, quels jours venir avec des enfants et ce qui est encore ouvert les jours fériés
  affiliationPotential: Conserver l'hébergement Booking.com existant ApartHotel Sainte-Marthe après revérification de la fiche (identité, capacités, kitchenette, caution et parking à confirmer), sans prix affirmé
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-09
    peakEnd: 2026-12-15
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 139
    recentImpressions: 247
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - marché de Noël Avignon 2026
      - Noël Avignon place de l'Horloge
      - marché de Noël des commerçants Avignon horaires
---

## Mission retenue
Refresh de l'article sur le marché de Noël d'Avignon 2026, place de l'Horloge, ouvert jusqu'au 2 janvier 2027. L'article, mis à jour le 17 novembre, liste surtout des animations déjà passées (2, 9, 16, 19 et 23 décembre, parade du 19, petit train des 9 au 19). Il faut le recentrer sur la fin de saison.

## Pourquoi cette mission
Les chutes rapides du snapshot ne donnaient pas de lacune indépendante vérifiée : Sainte-Chapelle déjà revérifiée le 9 décembre avec tarifs et gratuités complets, Moriani et LAEP Yonne récents et complets, Moissac rafraîchi ce matin même. La Fête de la Truffe de Sarlat reste sans programme 2027 publié au 24 décembre, refresh prématuré. Avignon, en revanche, est en pleine période de recherche, le marché court encore neuf jours et le contenu daté est devenu trompeur pour qui arrive maintenant.

## Décision du lecteur
Choisir le bon jour entre le 24 décembre et le 2 janvier : ce qui reste comme animations, quand voir le Père Noël pendant les vacances scolaires, et ce qui est ouvert les 25 décembre et 1er janvier à proximité immédiate.

## Faits à traiter
- Retirer ou reléguer les rendez-vous passés ; garder l'historique utile sans le présenter comme à venir.
- Agenda officiel Avignon Tourisme revérifié le 24 décembre : démonstration de verre filé le jeudi 24 décembre de 15 h à 17 h, La Peña del Fuego Bagnolaise le mercredi 30 décembre de 14 h à 20 h, deux photobooths tous les jours, Père Noël les mercredis, samedis, dimanches et pendant toutes les vacances scolaires, photo souvenir, heures de présence non précisées.
- Horaires du marché confirmés par la Ville et Avignon Tourisme : 11 h à 20 h du dimanche au jeudi, 11 h à 21 h les vendredis et samedis, jusqu'au 2 janvier. Aucune fermeture les 25 décembre et 1er janvier n'est annoncée dans les sources officielles consultées : ne pas affirmer une ouverture garantie de tous les chalets ces jours-là, inviter à vérifier avant de partir.
- Ajouter les horaires exceptionnels officiels des Halles d'Avignon, place Pie, utiles en complément : 24 décembre 6 h à 19 h, 25 décembre et 1er janvier 8 h à 14 h, 30 décembre 6 h à 16 h, 31 décembre 6 h à 19 h.
- Préserver les informations encore vraies : entrée gratuite, chalets et restauration, accès Avignon-Centre à pied, parking du Palais des Papes 1,90 m, P+R Italiens et Piot avec navettes gratuites, poussette dans le centre ancien, Palais des Glaces et Place Pie en folie jusqu'au 3 janvier avec tarifs à revérifier, crèche provençale place des Corps-Saints.
- Revérifier avant rédaction : tarifs et horaires du Palais des Glaces, dates exactes de la crèche des Célestins et sa fermeture éventuelle le 25 décembre, horaires des navettes P+R les jours fériés.

## Sources de départ
- Avignon Tourisme, fiche du marché et agenda des animations : https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/
- Ville d'Avignon, retour du marché place de l'Horloge : https://www.avignon.fr/toutes-les-actualites/actualite/avignon-fete-noel-le-marche-retrouve-la-place-de-lhorloge
- Ville d'Avignon, Noël aux Halles et horaires des fêtes : https://www.avignon.fr/toutes-les-actualites/actualite/noel-aux-halles-davignon-les-animations-et-les-horaires-des-fetes
- Ville d'Avignon, programme Noël des enfants déjà cité dans l'article.

## Affiliation
Conserver le lien Booking.com existant vers l'ApartHotel Sainte-Marthe, 6 route de Lyon, face aux remparts, à environ 15 minutes à pied du centre historique, logements avec kitchenette, réfrigérateur et micro-ondes, capacités jusqu'à six personnes selon les fiches consultées le 24 décembre. Revérifier la fiche partenaire exacte, la caution éventuelle, le parking payant et les équipements bébé ; si l'accès direct est bloqué, passer par la recherche web du nom exact avec la ville. Aucun prix ni disponibilité affirmés, formulation conditionnelle à la réservation. Aucun lien de réservation officiel concurrent dans le corps.

## Continuations internes
- Le guide du premier week-end à Avignon avec un bébé prend le relais sur les contraintes poussette au Palais des Papes, ne pas les redévelopper.
- Le guide de gratuité du Palais des Papes et du pont pour les Avignonnais reste la référence pour les justificatifs.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/index.md

---
title: "Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations"
subtitle: "Place de l'Horloge: dates, accès et animations à choisir avec les enfants"
summary: Du 27 novembre 2026 au 2 janvier 2027, le marché de Noël d'Avignon est gratuit place de l'Horloge. Horaires, Père Noël, jeux en bois, autres animations et accès.
category: evenements
location:
  city: Avignon
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces.webp
  alt: Chalets du marché de Noël sur la place de l'Horloge à Avignon, photographiés en 2010
sources:
  - title: Avignon Tourisme - Le marché de Noël 2026
    url: https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/
  - title: Ville d'Avignon - Avignon fête Noël
    url: https://www.avignon.fr/toutes-les-actualites/actualite/avignon-fete-noel-le-marche-retrouve-la-place-de-lhorloge
  - title: Ville d'Avignon - Noël des enfants
    url: https://www.avignon.fr/noel-a-avignon/noel-des-enfants
  - title: Ville d'Avignon - Programme de Noël
    url: https://www.avignon.fr/noel-a-avignon
  - title: Avignon Tourisme - Où se garer à Avignon
    url: https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/
  - title: Avignon Tourisme - Gare Avignon Centre
    url: https://avignon-tourisme.com/offres/avignon-gare-centre-avignon-fr-4254665/
  - title: Avignon Tourisme - Parade de Noël
    url: https://avignon-tourisme.com/offres/parade-de-noel-avignon-fr-5277102/
eventEndsAt: 2027-01-02
reviewAt: 2026-11-25
topic:
  key: evenements|avignon|marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces|2026
  keywords:
    - marché de Noël Avignon 2026
    - Noël Avignon place de l'Horloge
    - marché de Noël des commerçants Avignon horaires
slug: marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces
status: published
publishedAt: 2026-10-28T15:29:23.280Z
updatedAt: 2026-11-17T22:37:09.427Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Avignon
---

Le **marché de Noël d'Avignon** revient **place de l'Horloge du vendredi 27 novembre 2026 au samedi 2 janvier 2027**. L'entrée est gratuite: les familles peuvent parcourir les chalets sans billet. Le Père Noël et plusieurs animations sont annoncés sur place; d'autres attractions se déroulent ailleurs dans le centre-ville.

## Dates et horaires du marché

Le **vendredi 27 novembre**, ouverture exceptionnelle **de 17 h à 21 h**. Du **28 novembre au 2 janvier**, les chalets ouvrent **de 11 h à 20 h du dimanche au jeudi** et **de 11 h à 21 h les vendredis et samedis**, selon [Avignon Tourisme](https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/).

La Ville lance ses festivités le **28 novembre**, avec les illuminations à **18 h**. Son programme se poursuit jusqu'au **3 janvier 2027**, soit un jour après la fermeture du marché. Les horaires du marché étant annoncés sous réserve, revérifiez-les avant de partir, notamment les jours fériés.

## Chalets, Père Noël et jeux en bois place de l'Horloge

Organisé par les commerçants et artisans, le marché rassemble des **chalets en bois**, des produits régionaux, des spécialités gourmandes, des bijoux, des tissus et des jouets en bois. Un espace de restauration permet de manger sur place.

Le **Père Noël accueille les enfants dans son chalet les mercredis, samedis et dimanches ainsi que pendant les vacances scolaires**. Une photo souvenir est proposée, mais les heures précises de présence ne sont pas indiquées.

Les **mercredis 9, 16 et 23 décembre, de 15 h à 17 h 30**, des **jeux en bois avec animateur** sont prévus: puissance 4 géant, mikado, dominos et autres jeux. Le **2 décembre, de 15 h à 17 h 30**, un artiste en roller et une artiste échassière sont annoncés. Des musiciens et des démonstrations artisanales complètent le programme à certaines dates. Retrouvez les rendez-vous dans [l'agenda du marché](https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/).

## Les autres animations de Noël à Avignon

Le **samedi 19 décembre à 17 h 30**, une **parade de Noël gratuite** part du **cours Jean-Jaurès** et traverse le centre-ville. Ce rendez-vous municipal ne se limite pas aux chalets de la place de l'Horloge.

Le [programme de Noël de la Ville](https://www.avignon.fr/noel-a-avignon/noel-des-enfants) propose aussi:

- **Place du Palais des Papes:** le Palais des Glaces, du 28 novembre au 3 janvier, présente un parcours de sculptures de glace. Ce n'est pas une activité gratuite du marché; vérifiez les conditions et les tarifs.
- **Places Pie et Saint-Jean-le-Vieux:** « Place Pie en folie » réunit manèges et attractions, susceptibles d'être payants. Des tickets de réduction sont annoncés chez les commerçants participants.
- **Place des Corps-Saints et église des Célestins:** crèche provençale de plus de 600 santons, ateliers créatifs gratuits et mini-ferme.
- **Les 9, 12, 16 et 19 décembre:** un **petit train de Noël gratuit** dessert plusieurs places du centre-ville. Consultez le programme municipal pour son circuit et ses horaires.

## Rejoindre la place de l'Horloge

<!-- article-image-body:01 -->

![Façade de la gare d'Avignon-Centre photographiée en avril 2008](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-01.webp)

<!-- /article-image-body:01 -->

**En train:** descendez à **Avignon-Centre**, boulevard Saint-Roch, et non à Avignon TGV. La gare Centre est au bord du centre historique. Passez par la porte de la République et remontez la rue de la République vers la place de l'Horloge. Le trajet se fait à pied; prévoyez une marge avec de jeunes enfants.

**En voiture, au plus près:** le **parking du Palais des Papes** est payant, ouvert 24 h/24 et limité aux véhicules de **1,90 m de hauteur**. Il se trouve près de la place de l'Horloge. Avec une poussette, utilisez la sortie piétonne **de plain-pied rue de la Juiverie**; la sortie place du Palais comporte des escaliers ou des ascenseurs. Les tarifs figurent dans le [guide officiel du stationnement](https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/).

**Pour stationner gratuitement:** le **P+R Italiens**, avenue des Italiens, est desservi par la navette gratuite CityZen Italiens. Le **P+R Piot**, route de l'Islon, est relié gratuitement à la porte de l'Oulle par la navette P1. Dans les deux cas, il reste une marche jusqu'au marché. Vérifiez les horaires de la navette pour le retour, particulièrement après la tombée de la nuit.

## Visiter le marché avec une poussette

<!-- article-image-body:02 -->

![Place de l'Horloge à Avignon avec la mairie et l'opéra, photographiée hors marché de Noël en janvier 2010](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-02.webp)

<!-- /article-image-body:02 -->

La visite se fait à pied dans le centre ancien. Autour des chalets, l'affluence peut ralentir la circulation avec une poussette: prévoyez la possibilité de vous éloigner pour une pause.

**La fiche du marché ne garantit ni espace de change ni équipement pour réchauffer un repas ou un biberon.** Si vous ajoutez une visite du Palais des Papes, notre [guide d'Avignon avec un bébé](https://www.fam-space.fr/articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/) détaille les contraintes de poussette dans ce monument.

Les habitants d'Avignon et de Montfavet peuvent aussi consulter notre [guide de la gratuité du Palais des Papes et du pont d'Avignon le week-end](https://www.fam-space.fr/articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/), avec les justificatifs nécessaires.

## Dormir à Avignon pour le week-end

Pour prolonger la sortie, l'[ApartHotel Sainte-Marthe sur Booking.com](https://www.booking.com/hotel/fr/ra-c-sidence-sainte-marthe.fr.html) propose des logements de plusieurs capacités, avec kitchenette, réfrigérateur et micro-ondes, utiles pour les repas des enfants. L'établissement est proche du centre historique, mais pas directement sur la place de l'Horloge. Vérifiez la capacité, le trajet avec une poussette, les équipements bébé et les conditions de réservation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Avignon avec un bébé: poussette, Palais des Papes et où dormir | parentalite | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-a-avignon-une-visite-familiale-pour-decouvrir-l-archeologie-funeraire/ | Halloween à Avignon: un atelier familial pour découvrir l'archéologie funéraire | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/ | Avignonnais: Palais des Papes et Pont gratuits le week-end | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/palais-roure-avignon-famille-2026/ | Palais du Roure à Avignon en famille: retour sur les rendez-vous gratuits d'août 2026 | sorties | Avignon, Vaucluse, Provence-Alpes-Côte d'Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/maison/logement-mal-isole-dans-le-vaucluse-comment-gagner-en-confort-ete-comme-hiver/ | Logement mal isolé dans le Vaucluse: comment gagner en confort été comme hiver ? | maison | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/veloroute-du-calavon-avec-des-enfants-quelle-balade-choisir/ | Véloroute du Calavon avec des enfants: quelle balade choisir ? | vie-pratique | Apt, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
