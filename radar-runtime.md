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
title: Où rencontrer d’autres parents avec un tout-petit à Limoges ?
subtitle: Trois lieux de rencontre où venir avec son enfant, sans chercher de mode de garde
summary: À Limoges, deux lieux d’accueil enfants-parents et l’Espace PMI permettent de jouer et d’échanger. Adresses, âges, horaires et conditions pour choisir.
slug: ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges
status: published
publishedAt: 2026-12-13T13:59:54+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: Limoges
  department: Haute-Vienne
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|limoges|ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges|2026
  keywords:
    - lieu accueil enfants parents Limoges
    - LAEP Limoges
    - rencontrer autres parents Limoges
    - Espace PMI Limoges
image:
  src: /images/articles/2026/12/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges.webp
  alt: Vue générale de Limoges en 2006, avec la gare des Bénédictins et la cathédrale Saint-Étienne; illustration de la ville, non d'un lieu d'accueil parents-enfants.
sources:
  - title: Ville de Limoges - Graine de Familles et centre social de La Bastide
    url: https://www.limoges.fr/citoyenne/centre-social-bastide-beaubreuil-et-animations-de-quartier
  - title: PEP 87-24 - L’Espace Familles, Maison de la Petite Enfance et Espace Ressource
    url: https://lespep87-24.fr/accompagnements/lespace-familles/
  - title: Département de la Haute-Vienne - Annuaire Espace PMI
    url: https://www.haute-vienne.fr/tous-les-annuaires/espace-pmi
  - title: Département de la Haute-Vienne - Lieux d’accueil parents-enfants
    url: https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants
  - title: Département de la Haute-Vienne - L’Espace PMI à Limoges
    url: https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants/lespace-pmi-a-limoges
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/index.md
  targetSha: 2f0dbe94f3acfb7ca425fa27c482b3e4c27686f5
  targetUrl: /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/
  decision: Choisir à Limoges le lieu d'accueil enfants-parents adapté à l'âge de l'enfant, au jour disponible et au quartier, parmi les trois LAEP de la ville et l'Espace PMI
  affiliationPotential: Absence d'affiliation naturelle pour ces accueils gratuits de parentalité; aucun hébergement ni billet partenaire
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: needs_query_check
    basis: "Visibilité récente : 20 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-15
    peakEnd: 2026-12-17
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 20
    recentImpressions: 3
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - lieu accueil enfants parents Limoges
      - LAEP Limoges
      - rencontrer autres parents Limoges
      - Espace PMI Limoges
---

## Mission retenue
Refresh de l'article sur les lieux où rencontrer d'autres parents avec un tout-petit à Limoges, publié le 13 décembre 2026. Ajouter le LAEP municipal de la Ville de Limoges, absent de l'article, et corriger le comptage des lieux, sans supprimer ce qui reste vrai sur Graine de Familles, la Maison de la Petite Enfance et l'Espace PMI.

## Pourquoi cette mission
Le signal Search Console est une chute rapide de cause non établie, avec 20 impressions du 15 au 17 décembre puis 3 du 24 au 26 décembre; il ne justifie rien à lui seul. La lacune indépendante est vérifiée: l'article annonce « deux LAEP » et « trois lieux », alors que la carte des LAEP de la Caf de la Haute-Vienne (septembre 2026) recense trois LAEP à Limoges même, dont le LAEP Ville de Limoges, 11 rue de New-York, ouvert le lundi et le mercredi, que l'article ne mentionne pas. Une famille disponible le lundi après-midi ou le mercredi matin n'a donc pas l'adresse qui lui convient. Les candidats classés avant lui ont été écartés pour ce passage: Strasbourg déjà rafraîchi le 11 décembre, Guyane actualisé le 27 décembre, Mayotte le 28 décembre, Pass'Alsace le 26 décembre, Yonne et Landes déjà à jour sur janvier 2027, et Amiens publié le 20 décembre avec des horaires conformes à la page de l'Udaf 80 relue ce jour.

## Décision du lecteur
Un parent de tout-petit à Limoges doit pouvoir choisir, selon l'âge de son enfant et le jour où il est libre, entre les trois LAEP de la ville et l'Espace PMI, savoir lequel est ouvert le lundi ou le mercredi, et ne pas se déplacer pendant une fermeture de petites vacances.

## Faits à traiter
- Ajouter le LAEP Ville de Limoges, 11 rue de New-York, 87100 Limoges, à la même adresse que le Relais Petite Enfance: accès libre, anonyme et gratuit, sans inscription, ouvert le lundi de 14 h à 17 h et le mercredi de 9 h à 12 h, fermé les petites vacances scolaires et ouvert en juillet, selon la page Petite enfance de la Ville relue le 28 décembre 2026. Contact: 05 55 10 30 80; le guide petite enfance de la Ville donne aussi laep@limoges.fr, à revérifier avant publication.
- Âge d'accueil de ce LAEP: la page Petite enfance de la Ville parle d'un espace aménagé pour l'enfant de la naissance à 4 ans, tandis que la carte Caf présente les LAEP pour les enfants de 0 à 6 ans. Ne pas trancher sans source qui explique l'écart: attribuer chaque borne à sa source ou formuler prudemment, car un parent d'enfant de 5 ans ne doit pas se déplacer pour rien.
- Corriger le comptage partout où il apparaît: le sous-titre annonce « trois lieux » et l'introduction « deux LAEP »; après ajout, ce sont trois LAEP plus l'Espace PMI, soit quatre lieux de rencontre, et le résumé doit rester cohérent avec ce total.
- Graine de Familles, 5 rue Georges-Braque: la Ville, opérateur, confirme mardi 14 h à 17 h et jeudi 8 h 30 à 12 h, une semaine sur deux pendant les petites vacances et des temps en juillet, pour les enfants de la naissance à 6 ans. La carte Caf de septembre 2026 indique jeudi jusqu'à 11 h 30 et un numéro direct, 06 78 00 36 38, différent du 05 55 38 92 13 du centre social de La Bastide cité dans l'article. Signaler l'écart d'horaire du jeudi sans l'écraser, et distinguer les deux numéros si les deux sont gardés.
- À préserver: la Maison de la Petite Enfance des PEP 87-24, 11 rue des Filles-de-Notre-Dame, ses créneaux du lundi au jeudi, le temps du jeudi de 14 h à 15 h 30 réservé aux enfants avant la marche, l'antenne de l'Interval le mercredi de 14 h à 17 h 30, et la distinction entre accueil libre du LAEP et ateliers de l'Espace Ressource sur inscription; l'Espace PMI, 15 rue Encombe-Vineuse, accueil libre des 0-3 ans du lundi au vendredi de 9 h à 11 h 30 et le lundi de 14 h à 16 h 30, accompagnement individuel le mardi sur rendez-vous, ateliers éveil sensoriel et psychomoteur sur inscription, avec l'écart d'horaires déjà signalé entre la page générale du Département et sa fiche dédiée.
- Garder l'avertissement sur les vacances scolaires et jours fériés, en précisant désormais quel lieu ferme les petites vacances (LAEP Ville de Limoges) et lequel fonctionne une semaine sur deux (Graine de Familles), au lieu d'une phrase générale.

## Sources de départ
- Ville de Limoges, Petite enfance, LAEP municipal rue de New-York, horaires, âge et fermeture des petites vacances: https://www.limoges.fr/pratique/petite-enfance
- Caf de la Haute-Vienne, carte des LAEP de septembre 2026, trois LAEP à Limoges, horaires et numéros: https://caf.fr/sites/default/files/medias/871/Partenaires/LAP/Carte%20LAEP%2025-09-26.pdf
- Ville de Limoges, centre social de La Bastide et Graine de Familles, horaires et âge: https://www.limoges.fr/citoyenne/centre-social-bastide-beaubreuil-et-animations-de-quartier
- PEP 87-24, Espace Familles et Maison de la Petite Enfance, déjà citée dans l'article: https://lespep87-24.fr/accompagnements/lespace-familles/
- Département de la Haute-Vienne, Espace PMI à Limoges et page générale des lieux d'accueil parents-enfants, déjà citées dans l'article, à rouvrir pour les horaires en vigueur.

## Affiliation
Aucune affiliation naturelle: ce sont des accueils gratuits de parentalité, sans billet ni séjour à réserver. Ne pas ajouter d'hébergement.

## Continuations internes
- Les autres articles LAEP du catalogue (Nantes, Grenoble, Rennes, Val-d'Oise) traitent d'autres villes: ne pas les redévelopper, un lien interne n'est utile que si le lecteur cherche un LAEP ailleurs qu'à Limoges.
- La ludothèque municipale citée par la Ville, la Cité des jeux, 18 boulevard de la Cité, relève d'un autre sujet: ne l'ajouter que si un article Fam Space la couvre déjà, sans créer de nouvel article dans ce refresh.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/index.md

---
title: Où rencontrer d’autres parents avec un tout-petit à Limoges ?
subtitle: Trois lieux de rencontre où venir avec son enfant, sans chercher de mode de garde
summary: À Limoges, deux lieux d’accueil enfants-parents et l’Espace PMI permettent de jouer et d’échanger. Adresses, âges, horaires et conditions pour choisir.
slug: ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges
status: published
publishedAt: 2026-12-13T13:59:54+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: Limoges
  department: Haute-Vienne
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|limoges|ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges|2026
  keywords:
    - lieu accueil enfants parents Limoges
    - LAEP Limoges
    - rencontrer autres parents Limoges
    - Espace PMI Limoges
image:
  src: "/images/articles/2026/12/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges.webp"
  alt: "Vue générale de Limoges en 2006, avec la gare des Bénédictins et la cathédrale Saint-Étienne; illustration de la ville, non d'un lieu d'accueil parents-enfants."
sources:
  - title: Ville de Limoges - Graine de Familles et centre social de La Bastide
    url: https://www.limoges.fr/citoyenne/centre-social-bastide-beaubreuil-et-animations-de-quartier
  - title: PEP 87-24 - L’Espace Familles, Maison de la Petite Enfance et Espace Ressource
    url: https://lespep87-24.fr/accompagnements/lespace-familles/
  - title: Département de la Haute-Vienne - Annuaire Espace PMI
    url: https://www.haute-vienne.fr/tous-les-annuaires/espace-pmi
  - title: Département de la Haute-Vienne - Lieux d’accueil parents-enfants
    url: https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants
  - title: Département de la Haute-Vienne - L’Espace PMI à Limoges
    url: https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants/lespace-pmi-a-limoges
---

À Limoges, plusieurs lieux accueillent les parents avec leur bébé ou leur jeune enfant pour jouer, rencontrer d’autres familles et parler du quotidien. Il n’est pas nécessaire d’avoir une difficulté particulière à résoudre pour pousser la porte.

Un **lieu d’accueil enfants-parents (LAEP)** n’est ni une crèche ni une garderie: l’enfant y vient avec un parent ou un adulte référent, qui reste sur place. Deux LAEP et un espace de rencontres animé par des professionnelles de la petite enfance permettent de choisir selon son quartier, l’âge de son enfant et ses disponibilités.

## Graine de Familles: un accueil de quartier à La Bastide

Au **5 rue Georges-Braque**, dans le quartier de La Bastide, le LAEP municipal **Graine de Familles** reçoit les enfants de la naissance à **6 ans** avec leur parent ou un adulte référent.

L’entrée est **libre, anonyme, gratuite et sans inscription**. Les créneaux annoncés par la [Ville de Limoges](https://www.limoges.fr/citoyenne/centre-social-bastide-beaubreuil-et-animations-de-quartier) sont:

- **Mardi: 14 h à 17 h.**
- **Jeudi: 8 h 30 à 12 h.**

Attention aux vacances: pendant les petites vacances scolaires, l’accueil fonctionne une semaine sur deux, et des temps sont également prévus en juillet. Il faut donc vérifier les dates avant de venir.

**Contact: 05 55 38 92 13** (centre social municipal de La Bastide). L’accueil du LAEP se trouve rue Georges-Braque; le secrétariat du centre social est installé à une autre adresse, au 34 rue Degas.

## Maison de la Petite Enfance: plusieurs créneaux et un temps pour les bébés

La **Maison de la Petite Enfance**, gérée par les **PEP 87-24**, est également un LAEP gratuit, anonyme et sans inscription. Elle accueille les futurs parents ainsi que les enfants **de la naissance à la fin de l’école maternelle**, toujours accompagnés d’un adulte référent.

Son intérêt est la variété des horaires, y compris un temps spécialement réservé aux enfants qui ne marchent pas encore. D’après les [PEP 87-24](https://lespep87-24.fr/accompagnements/lespace-familles/), l’accueil principal, situé **11 rue des Filles-de-Notre-Dame**, fonctionne:

- **Lundi et mercredi: 8 h 30 à 12 h.**
- **Mardi: 14 h à 18 h.**
- **Jeudi: 8 h 30 à 12 h, puis 15 h 30 à 18 h.**
- **Jeudi de 14 h à 15 h 30:** temps réservé aux enfants avant la marche.

Une **antenne à l’Interval**, **1 bis rue du Maréchal-Juin**, propose un accueil le **mercredi de 14 h à 17 h 30**.

**Contact: 05 55 87 89 29.**

### Accueil libre ou atelier: ne pas confondre

Les PEP gèrent aussi l’**Espace Ressource**, qui organise des ateliers parents-enfants et des cafés de parents. Ces activités sont **gratuites mais sur inscription**, contrairement à l’accueil spontané du LAEP. Les thèmes et les dates figurent dans le programme mensuel publié par l’association: il faut regarder le programme avant de choisir un atelier.

## Espace PMI: rencontres jusqu’à 3 ans et ateliers d’éveil

La **Protection maternelle et infantile (PMI)** ne se limite pas aux consultations de santé. À Limoges, son espace d’accueil de la **Résidence de la Manufacture Royale, 15 rue Encombe-Vineuse**, propose aussi aux futurs parents, aux parents et aux enfants jusqu’à **3 ans** des temps de jeux et d’échanges avec des éducatrices de jeunes enfants.

Pour l’**accueil libre des 0-3 ans**, le [Département de la Haute-Vienne](https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants/lespace-pmi-a-limoges) indique:

- **Du lundi au vendredi: 9 h à 11 h 30.**
- **Lundi également: 14 h à 16 h 30.**

Ce temps de rencontres est différent de l’**accompagnement parental individuel**, proposé **le mardi de 14 h à 16 h 30 sur rendez-vous**.

L’espace propose par ailleurs des ateliers adaptés aux tout-petits: **éveil sensoriel par le toucher de 1 à 6 mois le jeudi après-midi**, et **éveil psychomoteur de 3 mois jusqu’à la marche le vendredi après-midi**. Les deux ateliers sont annoncés de 14 h à 16 h 30, sur inscription. Les horaires d’accueil libre diffèrent sur la [page générale du Département](https://www.haute-vienne.fr/nos-actions/enfance-et-famille/vous-etes-parents/dun-enfant-de-0-a-6-ans/lieux-daccueil-parents-enfants): ceux indiqués ci-dessus sont ceux de la fiche dédiée et de [l’annuaire départemental](https://www.haute-vienne.fr/tous-les-annuaires/espace-pmi). Confirmez le créneau par téléphone avant de venir.

**Contact: 05 55 79 72 34.**

Les horaires peuvent changer pendant les vacances scolaires et les jours fériés. Si vous avez besoin d’un accès adapté ou souhaitez venir avec une poussette, renseignez-vous auprès du lieu choisi avant votre déplacement.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/maison/encombrants-a-limoges-donner-faire-enlever-ou-deposer-ses-meubles/ | Encombrants à Limoges: donner, faire enlever ou déposer ses meubles | maison | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/vie-pratique/trouver-un-mode-de-garde-a-limoges-par-ou-commencer/ | Trouver un mode de garde à Limoges: par où commencer | vie-pratique | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/evenements/noel-a-limoges-2026-en-famille-marche-animations-et-idees-pour-un-week-end/ | Noël à Limoges 2026 en famille: marché, animations et idées pour un week-end | evenements | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/sorties/safari-ville-limoges-enfants-2026/ | Safari en ville à Limoges: l'édition 2026 pour les 4 à 6 ans est terminée | sorties | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/cuisine/madeleines-de-saint-yrieix-une-recette-a-faire-avec-les-enfants/ | Madeleines de Saint-Yrieix: une recette à faire avec les enfants | cuisine | Saint-Yrieix-la-Perche, Haute-Vienne, Nouvelle-Aquitaine
- /articles/activites/parc-zoo-du-reynou-avec-des-enfants-billet-date-poussette-ou-journee-complete/ | Parc Zoo du Reynou avec des enfants: billet daté, poussette ou journée complète? | activites | Le Vigen, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France

### Historique Radar lié

- refresh | /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | 2026-12-27T06:22:51.721Z
- refresh | /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | 2026-12-27T03:22:12.862Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T17:24:32.028Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T14:23:18.771Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/maison/encombrants-a-limoges-donner-faire-enlever-ou-deposer-ses-meubles/ | 2026-11-13T01:33:28.483Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
