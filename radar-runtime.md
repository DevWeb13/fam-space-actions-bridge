# Radar Fam Space - Phase 1/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 1/3

Tu es rédacteur en chef. Ta seule responsabilité est de choisir la meilleure mission du passage et de préparer un brief éditorial court. **Ne fais aucune plomberie Git et ne reconstruis aucune donnée GSC structurée.**

Le snapshot GSC du jour est déjà prêt lorsque cette phase commence. Utilise le catalogue compact et l'historique du bridge fournis dans ce runtime, puis utilise le contexte des travaux en cours fourni dans ce runtime. Contrôle seulement les articles nécessaires sur `master`, sans relire tout le catalogue fichier par fichier.

Examine **en premier** les articles `refresh`, en commençant par ceux marqués `rapidDrop: true`. Ils ont gagné des impressions, puis leur visibilité a fortement diminué en quelques jours. Les articles récents ne doivent pas être pénalisés par leur âge. Les autres pertes significatives viennent ensuite.

Lis l'article source complet, ses sources et les requêtes GSC lorsqu'elles ont été diagnostiquées :
- `rank_loss` : vérifier les intentions dont les positions ont réellement reculé ;
- `coverage_loss` : examiner les recherches dont l'exposition diminue ;
- `uncertain` ou `needs_query_check` : une chute d'impressions ne prouve pas la cause. Seule une lacune indépendante et vérifiée peut justifier une amélioration ;
- `search_potential` : vérifier que la réponse et le titre correspondent réellement à l'intention.

**Ne choisis pas un refresh pour changer une date ou forcer un `updatedAt`.** Identifie ce qui serait concrètement meilleur pour la famille, tout en conservant ce qui fonctionne déjà.

**Seulement si aucun article existant n'est réellement améliorable**, cherche un événement exceptionnel avec un fort potentiel d'intérêt et éventuellement d'affiliation. Vérifie ses sources officielles et recherche les doublons de sujet sur `master`, en complément des articles proches déjà listés, ainsi que les contenus Publication/Destination en cours. Ne multiplie pas les nouveaux articles sur de petits événements gratuits.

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


Le brief doit rester court et contenir uniquement ce qui aidera la rédaction:

## Mission retenue
Le sujet et ce que c'est réellement.

## Pourquoi cette mission
Pourquoi elle mérite une amélioration maintenant, ou pourquoi aucun article existant n'était utilement améliorable avant de retenir cet événement.

## Décision du lecteur
Ce que la page doit permettre au lecteur de comprendre ou de choisir. Formule un résultat pour le lecteur, pas un titre ni un plan. Les consignes de maillage, d'anti-doublon ou d'organisation entre articles appartiennent à `Continuations internes`, pas à la décision.

## Faits à traiter
Les informations décisives à vérifier, actualiser ou ajouter, et les informations existantes importantes à préserver pour un refresh.

## Sources de départ
Les meilleures sources officielles ou directement responsables.

## Affiliation
Les pistes réellement vérifiées, ou l'absence d'affiliation naturelle.

## Continuations internes
Deux ou trois pistes seulement si elles sont réellement utiles. Indique quand une page existante doit prendre le relais sur un sous-sujet afin d'éviter de le redévelopper dans le nouvel article.

Ensuite, soumets cette décision via le format `action: start` fourni plus bas dans ce runtime. Le modèle ne renseigne jamais le nom de branche, le SHA, `targetPath`, le slug technique d'une opportunity ni les métriques GSC détaillées déjà présentes dans le snapshot.

## Catégories éditoriales autorisées

- sorties — Sorties: Des idées de sorties à partager en famille, près de chez vous.
- voyages — Voyages: Des conseils et inspirations pour voyager sereinement en famille.
- evenements — Événements: Les événements à découvrir et à préparer avec les enfants.
- activites — Activités: Des activités simples et enrichissantes pour tous les âges.
- vie-pratique — Vie pratique: Des repères concrets pour faciliter le quotidien des familles.
- maison — Maison: Des solutions pratiques pour une maison familiale agréable.
- cuisine — Cuisine: Des idées et conseils pour cuisiner simplement en famille.
- parentalite — Parentalité: Des ressources bienveillantes pour accompagner la vie de famille.
- bons-plans — Bons plans: Réductions, gratuités, pass et aides pratiques pour économiser en famille.

## Snapshot GSC préparé

{
  "schemaVersion": 1,
  "generatedAt": "2026-12-30T13:22:46.173Z",
  "dataThrough": "2026-12-28",
  "from": "2026-12-01",
  "refresh": [
    {
      "url": "/articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/",
      "title": "Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille",
      "category": "cuisine",
      "publishedAt": "2026-12-04T14:00:07+01:00",
      "location": {
        "city": "",
        "department": "Drôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 26,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-26",
      "recentEnd": "2026-12-28",
      "peakImpressions": 312,
      "recentImpressions": 58,
      "score": 762,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 312 impressions sur trois jours, puis 58 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.087), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": 0.318,
      "impressionRatio": 0.087,
      "focusQueries": [
        "ravioles du dauphiné",
        "ravioles du dauphine",
        "les ravioles",
        "ravioles de dauphiné",
        "combien de plaques de ravioles par personne"
      ]
    },
    {
      "url": "/articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/",
      "title": "Tsingoni en famille: découvrir Mayotte au temps des sultans",
      "category": "sorties",
      "publishedAt": "2026-12-18T15:32:06+01:00",
      "location": {
        "city": "Tsingoni",
        "department": "Mayotte",
        "region": "Mayotte"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-22",
      "peakEnd": "2026-12-24",
      "recentStart": "2026-12-26",
      "recentEnd": "2026-12-28",
      "peakImpressions": 34,
      "recentImpressions": 10,
      "score": 72,
      "signal": "uncertain",
      "basis": "Visibilité récente : 34 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 1 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 1,
      "positionDelta": 1.079,
      "impressionRatio": 0.476,
      "focusQueries": [
        "tsingoni",
        "tsingoni mayotte"
      ]
    },
    {
      "url": "/articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/",
      "title": "Le lagon de Mayotte en famille: choisir sa journée en bateau",
      "category": "activites",
      "publishedAt": "2026-12-13T08:11:24+01:00",
      "location": {
        "city": "",
        "department": "",
        "region": "Mayotte"
      },
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-12-18",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-26",
      "recentEnd": "2026-12-28",
      "peakImpressions": 30,
      "recentImpressions": 9,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 30 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.333,
      "focusQueries": [
        "sortie bateau mayotte",
        "oui",
        "le lagon de mayotte",
        "mayotte lagon"
      ]
    },
    {
      "url": "/articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/",
      "title": "Composter en Charente-Maritime: quelles solutions avec ou sans jardin ?",
      "category": "maison",
      "publishedAt": "2026-12-03T07:59:49+01:00",
      "location": {
        "city": "",
        "department": "Charente-Maritime",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-26",
      "recentEnd": "2026-12-28",
      "peakImpressions": 23,
      "recentImpressions": 2,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "compostage",
        "composteur"
      ]
    },
    {
      "url": "/articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/",
      "title": "Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans?",
      "category": "vie-pratique",
      "publishedAt": "2026-12-14T12:03:27+01:00",
      "location": {
        "city": "",
        "department": "Yonne",
        "region": "Bourgogne-Franche-Comté"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-26",
      "recentEnd": "2026-12-28",
      "peakImpressions": 23,
      "recentImpressions": 5,
      "score": 54,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep auxerre"
      ]
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "publishedAt": "2026-10-20T22:29:05.320Z",
      "location": {
        "city": "Maincy",
        "department": "Seine-et-Marne",
        "region": "Île-de-France"
      },
      "ageDays": 71,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 1172,
      "recentImpressions": 179,
      "score": 993,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Grand Noël Vaux-le-Vicomte 2026 famille",
        "Vaux-le-Vicomte Noël 2026 billet enfant offert",
        "Grand Noël Maincy patinoire Odyssée Nordique"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-villandry-spectacles-et-ateliers-a-choisir-selon-l-age/",
      "title": "Noël 2026 à Villandry: décors, spectacle d'ombres et ateliers en famille",
      "category": "evenements",
      "publishedAt": "2026-10-27T10:35:41.159Z",
      "location": {
        "city": "Villandry",
        "department": "Indre-et-Loire",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 64,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 532,
      "recentImpressions": 166,
      "score": 366,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël Villandry 2026",
        "spectacle La Plume bleue Villandry",
        "Noël au Pays des Châteaux Villandry enfants"
      ]
    },
    {
      "url": "/articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/",
      "title": "Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026",
      "category": "maison",
      "publishedAt": "2026-09-10T02:02:32+02:00",
      "location": {
        "city": "Caen",
        "department": "Calvados",
        "region": "Normandie"
      },
      "ageDays": 111,
      "rapidDrop": false,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 325,
      "recentImpressions": 139,
      "score": 186,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "déchèterie Caen la mer",
        "QR code déchèterie Caen"
      ]
    },
    {
      "url": "/articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/",
      "title": "Noël à Brive 2026 en famille: animations, dates et parcours",
      "category": "evenements",
      "publishedAt": "2026-11-19T20:05:17+01:00",
      "location": {
        "city": "Brive-la-Gaillarde",
        "department": "Corrèze",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 41,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 305,
      "recentImpressions": 152,
      "score": 153,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël Brive 2026 famille",
        "animations Noël Brive-la-Gaillarde",
        "forêt enchantée Brive"
      ]
    },
    {
      "url": "/articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/",
      "title": "Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait",
      "category": "vie-pratique",
      "publishedAt": "2026-10-01T04:01:15+02:00",
      "location": {
        "city": "Strasbourg",
        "department": "Bas-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 90,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 441,
      "recentImpressions": 289,
      "score": 152,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "parking relais Strasbourg famille",
        "P+R Strasbourg tarif"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/",
      "title": "Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges",
      "category": "evenements",
      "publishedAt": "2026-10-29T08:29:37.657Z",
      "location": {
        "city": "Montpellier",
        "department": "Hérault",
        "region": "Occitanie"
      },
      "ageDays": 62,
      "rapidDrop": false,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 81,
      "recentImpressions": 79,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Montpellier 2026",
        "marché de Noël Peyrou enfants",
        "horaires marché Noël Montpellier",
        "marché Noël Montpellier jours fermés"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/",
      "title": "Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès",
      "category": "evenements",
      "publishedAt": "2026-10-28T18:37:08.909Z",
      "location": {
        "city": "Saint-Étienne",
        "department": "Loire",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 63,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 321,
      "recentImpressions": 326,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 326 impressions, 2 clics et une position moyenne de 6.77 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Saint-Étienne 2026",
        "marché de Noël Saint-Étienne horaires",
        "Noël à Sainté avec enfants"
      ]
    },
    {
      "url": "/articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/",
      "title": "Marchés de Noël de Tours 2026 en famille: horaires, animations et budget",
      "category": "evenements",
      "publishedAt": "2026-10-28T21:29:25.946Z",
      "location": {
        "city": "Tours",
        "department": "Indre-et-Loire",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 63,
      "rapidDrop": false,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 46,
      "recentImpressions": 34,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Tours 2026",
        "Village Gourmand Tours 2026",
        "grande roue Tours Noël 2026",
        "patinoire roller Tours",
        "Noël Tours en famille"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/",
      "title": "Noël 2026 à Chambéry en famille: marchés, Père Noël et ateliers",
      "category": "evenements",
      "publishedAt": "2026-11-01T09:37:48.682Z",
      "location": {
        "city": "Chambéry",
        "department": "Savoie",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 59,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 166,
      "recentImpressions": 81,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël Chambéry 2026 famille",
        "marché de Noël Chambéry 2026 horaires",
        "parade Père Noël Chambéry 27 novembre 2026",
        "village de Noël Palais de Justice Chambéry",
        "Fabrique de Noël Rubanox 12 décembre 2026"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/",
      "title": "Noël 2026 à Toulon en famille: marché, patinoire et horaires",
      "category": "evenements",
      "publishedAt": "2026-10-31T10:28:17.323Z",
      "location": {
        "city": "Toulon",
        "department": "Var",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 60,
      "rapidDrop": false,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-28",
      "peakImpressions": 218,
      "recentImpressions": 212,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 212 impressions, 0 clics et une position moyenne de 6.976 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël Toulon 2026 famille",
        "marché de Noël Toulon place de la Liberté",
        "Village des Enfants Toulon place d'Armes",
        "patinoire Toulon Noël 2026"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 488,
      "recentClicks": 28,
      "recentPosition": 2.74,
      "retention": 1.312
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 1108,
      "recentClicks": 21,
      "recentPosition": 8.578,
      "retention": 1.166
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 477,
      "recentClicks": 9,
      "recentPosition": 5.983,
      "retention": 3.878
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 160,
      "recentClicks": 8,
      "recentPosition": 6.113,
      "retention": 1.151
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 5002,
      "recentClicks": 7,
      "recentPosition": 8.081,
      "retention": 1.774
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 422,
      "recentClicks": 7,
      "recentPosition": 8.393,
      "retention": 1.022
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 650,
      "recentClicks": 6,
      "recentPosition": 8.518,
      "retention": 0.529
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier",
      "category": "evenements",
      "recentImpressions": 346,
      "recentClicks": 6,
      "recentPosition": 7.006,
      "retention": 1.267
    },
    {
      "url": "/articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/",
      "title": "Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir?",
      "category": "cuisine",
      "recentImpressions": 1017,
      "recentClicks": 5,
      "recentPosition": 7.851,
      "retention": 2.922
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 611,
      "recentClicks": 5,
      "recentPosition": 7.794,
      "retention": 1.239
    }
  ],
  "excluded": {
    "expired": 258,
    "cooling": 84
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/activites/jardin-d-imany-a-mayotte-demi-journee-ou-journee-complete-avec-des-enfants/ | Jardin d'Imany à Mayotte: demi-journée ou journée complète avec des enfants ? | activites | Combani, Mayotte, Mayotte
- /articles/maison/saison-des-pluies-a-mayotte-preparer-sa-maison-en-famille/ | Saison des pluies à Mayotte: préparer sa maison en famille | maison | Mayotte, Mayotte
- /articles/vie-pratique/per-de-coconi-en-famille-jardin-ecomusee-et-marche-paysan/ | PER de Coconi en famille: jardin, écomusée et marché paysan | vie-pratique | Ouangani, Mayotte, Mayotte
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/sorties/safari-de-peaugres-avec-enfants-quel-billet-choisir-et-comment-organiser-la-journee/ | Safari de Peaugres avec enfants: quel billet choisir et comment organiser la journée | sorties | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/iles-de-lerins-en-famille-quelle-ile-choisir-et-comment-organiser-la-traversee/ | Îles de Lérins en famille: quelle île choisir et comment organiser la traversée ? | voyages | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/petite-terre-en-famille-iguanes-balade-et-lagon/ | Petite-Terre en famille: iguanes, balade et lagon | sorties | La Désirade, Guadeloupe, Guadeloupe
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/maison/composter-en-ardeche-ou-obtenir-un-composteur-et-comment-bien-demarrer/ | Composter en Ardèche: où obtenir un composteur et comment bien démarrer | maison | Privas, Ardèche, Auvergne-Rhône-Alpes
- /articles/maison/a-venaco-composter-en-famille-avec-ou-sans-jardin/ | À Venaco, composter en famille avec ou sans jardin | maison | Venaco, Haute-Corse, Corse
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-2026-a-villandry-spectacles-et-ateliers-a-choisir-selon-l-age/ | Noël 2026 à Villandry: décors, spectacle d'ombres et ateliers en famille | evenements | Villandry, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/villandry-en-famille-jardins-seuls-ou-chateau-et-jardins/ | Villandry en famille: jardins seuls ou château et jardins ? | sorties | Villandry, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-a-chenonceau-quel-jour-decouvrir-les-decors-en-famille/ | Noël à Chenonceau 2026: décors, nocturnes et tarifs en famille | evenements | Chenonceaux, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | Noël au château d'Amboise 2026: animations, nocturnes et tarifs en famille | evenements | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/journees-europeennes-du-patrimoine-2026-en-famille-dates-programme-et-conseils/ | Journées européennes du patrimoine 2026 en famille: dates, programme et conseils | evenements
- /articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/ | Noël à Brive 2026 en famille: animations, dates et parcours | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/foire-du-livre-de-brive-2026-en-famille-quel-jour-venir-avec-les-enfants/ | Foire du livre de Brive 2026 en famille: dates, auteurs jeunesse et conseils de visite | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/le-vaisseau-a-strasbourg-quel-billet-choisir-pour-une-sortie-avec-des-enfants/ | Le Vaisseau à Strasbourg: quel billet choisir pour une sortie avec des enfants | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/ | Montpellier ou Sète sans voiture avec des enfants: où poser ses valises ? | voyages | Montpellier, Hérault, Occitanie
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/bons-plans/pass-4-musees-a-saint-etienne-est-il-interessant-pour-une-famille/ | Pass 4 musées à Saint-Étienne: est-il intéressant pour une famille? | bons-plans | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | Noël 2026 à Chambéry en famille: marchés, Père Noël et ateliers | evenements | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/ | Gare de Toulon avec des enfants: bagages, parking et correspondances | vie-pratique | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-matisse-nice-famille-aout-2026/ | Ateliers Matisse à Nice: sept matinées créatives pour les 4 à 7 ans en août | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/maison/renovation-energetique-dans-les-alpes-maritimes-jusqu-a-25-400-d-aide/ | Rénovation énergétique dans les Alpes-Maritimes: jusqu'à 25 400 € d'aide | maison | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/ | Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir? | cuisine | Le Touquet-Paris-Plage, Pas-de-Calais, Hauts-de-France
- /articles/sorties/cite-nature-a-arras-en-famille-quelles-expositions-choisir-cet-automne/ | Cité Nature à Arras en famille: quelles expositions choisir cet automne? | sorties | Arras, Pas-de-Calais, Hauts-de-France
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/maison/lens-lievin-jusqu-a-240-pour-recuperer-l-eau-de-pluie/ | Lens-Liévin: jusqu'à 240 € pour récupérer l'eau de pluie | maison | Lens, Pas-de-Calais, Hauts-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/cuisine/confiserie-florian-aux-gorges-du-loup-en-famille-visite-gratuite-degustation-et-douceurs-aux-fleurs/ | Confiserie Florian aux Gorges du Loup en famille: visite gratuite, dégustation et douceurs aux fleurs | cuisine | Tourrettes-sur-Loup, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/chutes-du-carbet-en-famille-quelle-chute-choisir-et-comment-y-aller-sans-se-tromper/ | Chutes du Carbet en famille: quelle chute choisir, et comment y aller sans se tromper | activites | Capesterre-Belle-Eau, Guadeloupe, Guadeloupe
- /articles/voyages/kelonia-en-famille-ce-que-l-on-voit-vraiment-a-l-observatoire-des-tortues-de-saint-leu/ | Kélonia en famille: ce que l'on voit vraiment à l'observatoire des tortues de Saint-Leu | voyages | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/parc-locagonfle-2027-a-colmar-en-famille-onze-jours-de-jeux-gonflables-du-19-fevrier-au-1er-mars/ | Parc Locagonfle 2027 à Colmar en famille: onze jours de jeux gonflables, du 19 février au 1er mars | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/sorties/pole-des-etoiles-a-nancay-en-famille-planetarium-radiotelescope-et-expositions/ | Pôle des Étoiles à Nançay en famille: planétarium, radiotélescope et expositions | sorties | Nançay, Cher, Centre-Val de Loire
- /articles/voyages/maison-bonaparte-a-ajaccio-en-famille-la-maison-natale-de-napoleon-sans-se-tromper-d-horaire/ | Maison Bonaparte à Ajaccio en famille: la maison natale de Napoléon sans se tromper d'horaire | voyages | Ajaccio, Corse-du-Sud, Corse
- /articles/bons-plans/en-guadeloupe-trois-visites-culturelles-gratuites-en-famille-les-sites-departementaux-en-entree-libre/ | En Guadeloupe, trois visites culturelles gratuites en famille: les sites départementaux en entrée libre | bons-plans | Guadeloupe, Guadeloupe
- /articles/sorties/musee-de-la-prehistoire-du-grand-pressigny-en-famille-ateliers-silex-et-voyage-de-100-000-ans/ | Musée de la Préhistoire du Grand-Pressigny en famille: ateliers, silex et voyage de 100 000 ans | sorties | Le Grand-Pressigny, Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/accueils-de-loisirs-a-mayotte-comprendre-les-acm-avant-d-inscrire-son-enfant/ | Accueils de loisirs à Mayotte: comprendre les ACM avant d'inscrire son enfant | parentalite | Mayotte, Mayotte
- /articles/activites/ile-aux-moines-en-famille-navette-de-5-minutes-ou-croisiere-dans-le-golfe/ | Île aux Moines en famille: navette de 5 minutes ou croisière dans le golfe ? | activites | Île-aux-Moines, Morbihan, Bretagne
- /articles/parentalite/ateliers-futurs-parents-en-charente-maritime-en-2027-en-salle-ou-en-ligne/ | Ateliers futurs parents en Charente-Maritime en 2027: en salle ou en ligne ? | parentalite | Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/hospices-de-beaune-en-famille-le-polyptyque-bouge-a-nouveau-le-week-end/ | Hospices de Beaune en famille: le polyptyque bouge à nouveau le week-end | activites | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/aude-en-famille-sans-voiture-train-a-1-cars-lio-et-formules-jeunes/ | Aude en famille sans voiture: train à 1 €, cars liO et formules jeunes | vie-pratique | Aude, Occitanie
- /articles/evenements/experimenta-2027-a-grenoble-en-famille-des-expositions-gratuites-a-la-bastille-et-au-museum/ | EXPERIMENTA 2027 à Grenoble en famille: des expositions gratuites à la Bastille et au Muséum | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/maison/maison-froide-dans-les-cotes-d-armor-le-conseil-gratuit-a-demander-avant-un-devis-de-renovation/ | Maison froide dans les Côtes-d'Armor: le conseil gratuit à demander avant un devis de rénovation | maison | Côtes-d'Armor, Bretagne
- /articles/sorties/musee-de-l-illusion-a-marseille-en-famille-pack-famille-ou-billets-a-l-unite-et-combien-de-temps-prevoir/ | Musée de l'Illusion à Marseille en famille: pack famille ou billets à l'unité, et combien de temps prévoir ? | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/transvilles-redevient-payant-le-1er-janvier-le-titre-a-choisir-pour-chaque-membre-de-la-famille/ | Transvilles redevient payant le 1er janvier: le titre à choisir pour chaque membre de la famille | bons-plans | Valenciennes, Nord, Hauts-de-France
- /articles/activites/chateau-d-angers-en-famille-remparts-jardins-et-tapisserie-de-l-apocalypse/ | Château d'Angers en famille: remparts, jardins et tapisserie de l'Apocalypse | activites | Angers, Maine-et-Loire, Pays de la Loire
- /articles/voyages/murat-en-famille-le-village-du-cantal-distingue-par-l-onu-tourisme/ | Murat en famille: le village du Cantal distingué par l'ONU Tourisme | voyages | Murat, Cantal, Auvergne-Rhône-Alpes
- /articles/evenements/dinos-alive-a-portet-sur-garonne-en-famille-dinosaures-grandeur-nature-et-billets/ | Dinos Alive à Portet-sur-Garonne en famille: dinosaures grandeur nature et billets | evenements | Portet-sur-Garonne, Haute-Garonne, Occitanie
- /articles/cuisine/brocciu-frais-ou-passu-en-corse-du-sud-le-choisir-et-le-cuisiner-en-famille/ | Brocciu frais ou passu en Corse-du-Sud: le choisir et le cuisiner en famille | cuisine | Corse-du-Sud, Corse
- /articles/voyages/jardins-d-eyrignac-en-famille-topiaires-et-sentiers-pres-de-sarlat/ | Jardins d'Eyrignac en famille: topiaires et sentiers près de Sarlat | voyages | Salignac-Eyvigues, Dordogne, Nouvelle-Aquitaine
- /articles/maison/demenager-a-dijon-en-famille-camion-ecole-et-prime-caf/ | Déménager à Dijon en famille: camion, école et prime CAF | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/historial-jeanne-d-arc-a-rouen-en-famille-parcours-age-des-enfants-et-billet-ou-rouen-pass/ | Historial Jeanne d'Arc à Rouen en famille: parcours, âge des enfants et billet ou Rouen Pass | sorties | Rouen, Seine-Maritime, Normandie
- /articles/vie-pratique/cars-nomad-dans-le-calvados-en-famille-lignes-utiles-billets-et-limites-a-connaitre/ | Cars Nomad dans le Calvados en famille: lignes utiles, billets et limites à connaître | vie-pratique | Calvados, Normandie
- /articles/activites/saziley-en-famille-marcher-jusqu-aux-plages-ou-pondent-les-tortues-de-mayotte/ | Saziley en famille: marcher jusqu'aux plages où pondent les tortues de Mayotte | activites | Bandrélé, Mayotte, Mayotte
- /articles/cuisine/marche-de-saint-girons-le-samedi-en-famille-quoi-gouter-quoi-rapporter/ | Marché de Saint-Girons le samedi en famille: quoi goûter, quoi rapporter | cuisine | Saint-Girons, Ariège, Occitanie
- /articles/activites/baignoire-de-josephine-en-famille-se-baigner-sur-les-fonds-blancs-du-francois/ | Baignoire de Joséphine en famille: se baigner sur les fonds blancs du François | activites | Le François, Martinique, Martinique
- /articles/sorties/sentier-des-ocres-de-roussillon-en-famille-court-ou-long-que-choisir-avec-les-enfants/ | Sentier des Ocres de Roussillon en famille: court ou long, que choisir avec les enfants ? | sorties | Roussillon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/bapteme-de-parapente-a-saint-leu-en-famille-age-formules-et-atterrissage-sur-la-plage/ | Baptême de parapente à Saint-Leu en famille: âge, formules et atterrissage sur la plage | evenements | Saint-Leu, La Réunion, La Réunion

### Historique Radar lié

- refresh | /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | 2026-12-27T18:22:01.199Z
- refresh | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-12-26T05:22:51.950Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-12-24T08:23:34.448Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-12-24T05:26:27.791Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-12-23T04:22:31.360Z
- refresh | /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | 2026-12-20T12:22:38.316Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-12-16T13:46:25.456Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T21:36:25.780Z
- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T09:53:45.649Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-12-01T18:35:36.741Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-12-01T04:34:37.966Z
- refresh | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-11-30T17:33:30.388Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z
- refresh | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-11-28T09:34:30.839Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- refresh | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-11-23T13:28:43.287Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-17T01:29:09.873Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261230-1414-salon-international-de-l-agriculture-2027-a-paris-en-famille-preparer-
- HEAD: publication: phase 1 salon-international-de-l-agriculture-2027-a-paris-en-famille-preparer-

## Sujet retenu
Salon international de l'Agriculture 2027 à Paris en famille : préparer sa visite avec des enfants.
Titre de travail : « Salon de l'Agriculture 2027 à Paris en famille : animaux, billets et parcours selon l'âge des enfants »
Angle principal : transformer une visite immense et fatigante en parcours réaliste pour une famille, en s'appuyant sur le retour des bovins en 2027 et sur Séraffine, la vache Ferrandaise égérie de l'édition.
Le sujet est réel : c'est le grand salon agricole annuel de Paris, organisé à Paris Expo Porte de Versailles (1 place de la Porte de Versailles, 75015 Paris), autour de quatre univers : élevage, cultures et végétal, produits et saveurs des régions et du monde, services et métiers agricoles. L'édition 2027 se tient du samedi 27 février au dimanche 7 mars 2027, soit plus de 30 jours après le choix du sujet, ce qui laisse le temps de préparer la visite.

## Besoin du lecteur
Comprendre ce que les enfants y voient vraiment selon leur âge, choisir le bon jour et le bon moment pour éviter le pire de la foule, savoir quels billets prévoir et pour qui l'entrée est gratuite, organiser un parcours par pavillon sans vouloir tout faire, et anticiper les points pratiques d'une longue journée : accès à la Porte de Versailles, repas et dégustations, pauses, poussette et fatigue des plus petits.

## Valeur éditoriale
- Le retour des bovins en 2027, après leur absence à l'édition 2026, est l'information neuve de cette édition, confirmée par la page officielle consacrée aux animaux ; Séraffine, Ferrandaise du Puy-de-Dôme, en est l'égérie.
- La matière enfant est précise côté officiel : ferme pédagogique, chiens et chats au pavillon 7.3, poneys et activités pour les enfants, 4 000 animaux annoncés sur la page d'accueil officielle.
- Fam Space peut apporter ce que la page officielle ne fait pas : un ordre de visite par âge, les jours à privilégier en semaine pendant les vacances d'hiver, et une lecture honnête des tarifs. Point de vigilance pour la rédaction : la FAQ officielle indique encore une billetterie fermée et présente les tarifs de l'édition 2026 (17 € plein tarif, 9 € pour les 6-12 ans, gratuit pour les moins de 6 ans) ; ne pas présenter ces montants comme les tarifs 2027 tant que la billetterie 2027 n'est pas confirmée sur le site officiel.
- Le sujet n'est pas un doublon : aucun article récent de la liste fournie ne traite du Salon de l'Agriculture.

## Affiliation
- Billets du Salon : aucune offre vérifiée chez les partenaires listés (getyourguide.com, tiqets.com, klook.com et secours) pour cet événement ; la vente passe par la billetterie officielle. Ne pas inventer de lien partenaire pour les billets.
- Hébergement secondaire, pour les familles qui transforment la sortie en week-end : partenaire trip.com (secours hébergement), Hôtel Oceania Paris Porte de Versailles, 52 rue d'Oradour-sur-Glane, 75015 Paris, à quelques minutes à pied du parc des expositions. Fiche vérifiée par la recherche web : 250 chambres dont des chambres familiales et des suites, piscine intérieure chauffée, arrivée à partir de 15 h et départ jusqu'à 12 h, enfants bienvenus. URL exacte : https://uk.trip.com/hotels/paris-hotel-detail-730038/oceania-paris-porte-de-versailles/
- Le même établissement et le Mercure Paris Vaugirard Porte de Versailles (69 boulevard Victor, 75015 Paris, face au parc des expositions, suites familiales) apparaissent aussi dans les résultats Booking.com retrouvés par la recherche web, mais aucune URL exacte de fiche Booking.com n'a été retournée lors de ce passage : ne retenir que la piste Trip.com ci-dessus, et formuler les prix et disponibilités de façon conditionnelle, à vérifier à la réservation.

## Sources de départ
- Site officiel du Salon, page d'accueil (dates 2027, Séraffine, quatre univers, adresse) : https://www.salon-agriculture.com/en
- Site officiel, page « Je veux voir les animaux » (retour des bovins en 2027, ferme pédagogique, pavillon 7.3, poneys) : https://www.salon-agriculture.com/fr-FR/a-voir/parcours-de-visite/parcours-animaux
- Site officiel, FAQ visiteurs (dates, horaires 9 h à 19 h, état de la billetterie et tarifs présentés) : https://www.salon-agriculture.com/en/pratical-information/visitor-faq
- Site officiel, accessibilité (tarif réduit, achat en ligne ou aux caisses pour 2027) : https://www.salon-agriculture.com/fr-FR/infos-pratiques/accessibilite-pmr-rse
- Office de tourisme de Paris, agenda de février 2027 (contexte des vacances et des autres rendez-vous) : https://parisjetaime.com/article/que-faire-a-paris-en-fevrier-a1036


### Publication en cours

- Branche: automation/publication-region-20261230-0454-sujet-une-journee-guidee-sur-la-riviere-comte-au-depart-de-roura-entre
- HEAD: publication: phase 4 region-20261230-0454-sujet-une-journee-guidee-sur-la-riviere-comte-au-depart-de-roura-entre

---
category: "sorties"
title: "La Comté en canoë depuis Roura en famille: crique Gabriel, cascades Fourgassier et village de Favard"
subtitle: "Une journée complète en forêt amazonienne, à juger d'abord selon le niveau de l'eau et l'aisance de vos enfants en bateau"
summary: "Depuis Roura, une journée guidée sur la Comté entre crique Gabriel, cascades Fourgassier et village de Favard, avec repas inclus et baignade selon le niveau de l'eau."
keywords:
  - "Comté Roura famille"
  - "crique Gabriel cascades Fourgassier"
  - "village Favard Guyane"
location:
  city: "Roura"
  department: "Guyane"
  region: "Guyane"
reviewAt: "2026-06-30"
sources:
  - title: "KKday, From Roura: Canoe, Fourgassier Waterfalls and Lunch Included"
    url: "https://www.kkday.com/en-id/product/777638"
  - title: "Guyane Évasion, Cap sur la crique Gabriel / cascade Fourgassie"
    url: "https://www.guyane-evasion.com/wp-content/uploads/2019/06/Crique-Gabriel-GE-2019.pdf"
  - title: "Communauté d'agglomération du Centre Littoral, études pour l'aménagement du site Fourgassier au bourg de Roura"
    url: "https://www.cacl-guyane.fr/wp-content/uploads/2024/07/Annexe-2-Rap-AP-n%C2%B0-110-Fiche-descriptive_ETUDES_AMNGMT_FOURGASSIER.pdf"
---

La Comté est la rivière qui passe près de Roura, à l'est de Cayenne, avant de rejoindre l'Oyac puis le Mahury. On ne la découvre pas vraiment depuis la route: c'est en bateau, sous la forêt qui borde les berges, que la journée prend son sens. L'excursion guidée au départ du dégrad de Roura enchaîne trois temps très différents, la navigation et la crique Gabriel, les cascades Fourgassier, puis le village amérindien Wayam Favard. C'est une journée complète, environ 8 heures, et c'est justement sa longueur qu'il faut regarder en premier avec des enfants.

## Le départ à Roura, sans transport inclus

Le rendez-vous se fait à Roura, au départ standard entre 8 h et 9 h. Le transport jusqu'à Roura n'est pas inclus: il faut venir par vos propres moyens, prévoir la route le matin et présenter le bon électronique sur place. C'est [cette journée guidée sur la Comté au départ de Roura](https://www.kkday.com/en-id/product/777638) qui se réserve à l'avance. La confirmation est immédiate à la réservation et l'annulation est gratuite jusqu'à 2 jours avant, ce qui laisse une marge si la météo annoncée vous fait hésiter.

Sur l'eau, vous êtes accompagnés par un guide local, en sortie partagée. Le déjeuner et les boissons sont inclus, ainsi que les gilets de baignade. Cela ne supprime pas l'essentiel à prévoir de votre côté: des vêtements qui peuvent être mouillés, un sac étanche pour les affaires, un antimoustique, une crème solaire, une serviette et un change complet. La fiche de l'excursion le rappelle simplement, et sur une rivière guyanaise, ce n'est pas un détail.

## La crique Gabriel, le temps lent de la journée

Une crique, en Guyane, est un petit cours d'eau. Celle de Gabriel serpente dans une végétation très dense, caractéristique des étendues amazoniennes. Le document de [Guyane Évasion, opérateur local](https://www.guyane-evasion.com/wp-content/uploads/2019/06/Crique-Gabriel-GE-2019.pdf) y décrit une navigation en pirogue motorisée au milieu d'une végétation ripicole, c'est-à-dire celle des berges, avec la possibilité d'apercevoir des morphos, ces grands papillons bleus, et des vestiges d'anciennes plantations de cacao et de bois de rose.

Pour une famille, c'est le moment le plus calme de la journée: on observe, on écoute le guide, on ne cherche pas la performance. Un enfant qui aime regarder la nature y trouvera son compte. Un enfant qui s'impatiente vite en bateau, en revanche, doit être prévenu que la navigation fait partie de l'expérience, pas seulement du trajet.

## Les cascades Fourgassier, et la question du niveau de l'eau

Vous verrez le nom écrit Fourgassier sur la fiche de réservation, et Fourgassie ou Fourgassié dans des sources locales. Il s'agit du même secteur de cascades près de Roura, un ensemble de chutes et de roches que la collectivité présente comme particulièrement attractif pour les familles, dans une [fiche d'aménagement du site portée par la Communauté d'agglomération du Centre Littoral](https://www.cacl-guyane.fr/wp-content/uploads/2024/07/Annexe-2-Rap-AP-n%C2%B0-110-Fiche-descriptive_ETUDES_AMNGMT_FOURGASSIER.pdf). Attention à ne pas confondre: cette halte en bateau pendant l'excursion n'est pas l'accès libre à la cascade par la route de Kaw.

Tout dépend ici du niveau de l'eau, et c'est le point qui évite les déceptions. En saison des pluies, le débit sert les cascades: l'eau est plus présente, les baignades dans les vasques ont plus d'intérêt. En saison sèche, approximativement de mi-juillet à fin décembre selon le document de Guyane Évasion, le banc de sable peut apparaître et offrir une pause baignade en pente douce. Entre les deux, le guide peut ajuster l'itinéraire selon la météo et le niveau de l'eau, pour des raisons de sécurité.

La baignade aux cascades et l'arrêt sur le banc de sable ne sont donc jamais garantis. Et une baignade en cascade n'est pas une baignade surveillée: même avec un gilet fourni, un enfant doit rester sous votre surveillance directe, près des berges et des zones calmes que le guide indique.

## Favard, un village qui se visite, pas un décor

La journée se poursuit au village amérindien Wayam Favard, sur la commune de Roura. Wayam signifie petite tortue en langue palikur, selon Guyane Évasion. La halte permet de découvrir le village et son artisanat, dans un lieu de vie habité, pas dans un site reconstitué pour les visiteurs.

Avec des enfants, préparez ce moment comme une visite chez des habitants: on regarde, on écoute, on demande avant de photographier. C'est souvent ce temps, plus que la baignade, qui laisse un souvenir durable d'une première approche de la Guyane amérindienne.

## Pour quelles familles cette journée convient, et pour lesquelles non

Elle convient aux familles dont les enfants sont à l'aise dans un bateau pendant plusieurs heures, à l'aise dans l'eau, et capables de tenir une journée qui commence tôt et dure environ 8 heures. La fiche de réservation ne donne pas d'âge minimum: ne déduisez pas qu'un tout-petit y sera forcément bien, jugez selon son sommeil, sa patience en navigation et votre capacité à le porter et le changer sur place.

Elle ne convient pas aux personnes en fauteuil roulant, l'activité étant indiquée comme non adaptée. Elle convient mal aussi si vous comptez sur une baignade précise à une date précise: saison, pluie des jours précédents et niveau de la rivière décident à votre place. Si vous acceptez cette part d'incertitude, et si vous cherchez une journée qui montre la forêt amazonienne par la rivière plutôt qu'un simple point de baignade, la Comté depuis Roura est une sortie cohérente, complète et honnête dans ce qu'elle promet.

## Dormir à Cayenne la veille du départ matinal

Le rendez-vous à Roura entre 8 h et 9 h, sans transport inclus, rend la nuit précédente à Cayenne pratique si vous venez de plus loin. Face à la place des Palmistes, au 12 avenue du Général de Gaulle, [l'Hôtel des Palmistes](https://www.booking.com/hotel/gf/des-palmistes.fr.html) propose des chambres familiales, un restaurant et un parking gratuit, utile pour partir tôt vers Roura sans chercher où garer la voiture. Vérifiez les couchages et les conditions à la réservation selon la composition de votre famille.

Si vous restez plusieurs jours dans le secteur, la route de Roura mène aussi vers Kaw: notre guide des [marais de Kaw en famille](https://www.fam-space.fr/articles/activites/marais-de-kaw-en-famille-sortie-de-jour-ou-nuit-des-caimans/) prolonge naturellement cette première journée sur les rivières guyanaises.


### Destination en cours

- Branche: automation/destination-20261010-0720-vincennes
- HEAD: content: destination candidate Vincennes

---
result: enriched
kind: city
name: "Vincennes"
url: "/destinations/ile-de-france/val-de-marne/vincennes/"
intro:
  - "Vincennes est une base pratique pour visiter l'est parisien sans voiture : le château et le Parc floral se combinent à pied, tandis que le zoo de Paris mérite une sortie distincte."
sections:
  - title: "Une journée sur place : associer le château au Parc floral"
    paragraphs:
      - "Pour une journée mêlant découverte et temps de jeu, commencez par le château, puis rejoignez le Parc floral par l'esplanade du château. Comptez environ 1 h 30 à 2 h pour le monument avant de laisser les enfants profiter des aires de jeux du parc. Les pique-niques ne sont pas autorisés dans l'enceinte du château, mais le Parc floral dispose de tables de pique-nique, de points d'eau et de toilettes avec table à langer."
      - "Avec de jeunes enfants qui supportent mal les visites intérieures, faites plutôt du Parc floral la sortie principale : ses jeux et ses jardins évitent de construire la journée autour du donjon et de ses escaliers. L'accès au Parc floral est gratuit d'octobre à mars et payant d'avril à septembre ; le château est un site distinct avec son propre billet."
  - title: "Sur deux jours, garder le zoo pour une autre sortie"
    paragraphs:
      - "Le Parc zoologique de Paris se trouve du côté de la Porte Dorée, dans le 12e arrondissement, et non à côté du château ou à l'intérieur du Parc floral. Depuis le terminus Château de Vincennes du métro 1, le bus 46 permet de le rejoindre. Le zoo recommande au minimum deux heures de visite : avec le trajet et les pauses, mieux vaut lui réserver une seconde journée plutôt que de l'ajouter à la visite du château et du Parc floral."
      - "Pour un séjour d'une seule journée, choisissez donc entre le duo château et Parc floral, facile à enchaîner à pied, et une visite du zoo avec trajet dédié. Ce choix évite de traverser inutilement le bois avec des enfants fatigués."
  - title: "Métro ou RER avec une poussette : deux arrivées différentes"
    paragraphs:
      - "La ligne 1 arrive au pied du château, mais la station Château de Vincennes comporte de nombreuses marches entre les quais et la rue. La gare Vincennes du RER A est équipée d'un ascenseur et d'escalators ; elle se situe à environ dix minutes à pied du château. Avec une poussette lourde ou des difficultés à emprunter les escaliers, le RER A peut donc être plus pratique malgré la marche supplémentaire. Vérifiez l'état des équipements avant de partir."
accommodation:
  title: "Où dormir selon les sorties prévues ?"
  paragraphs:
    - "Si votre programme privilégie le château, le Parc floral et le départ du bus 46 vers le zoo, cherchez un hébergement vers l'avenue de Paris et le terminus Château de Vincennes. Si vous prévoyez aussi plusieurs allers-retours vers le centre de Paris, la proximité de la gare Vincennes du RER A est un autre choix pratique. Avec une poussette, comparez surtout la distance réelle à pied jusqu'à la gare ou au métro plutôt que de réserver simplement un logement annoncé à Vincennes."
sources:
  - title: "Fam Space - Destination Vincennes et ses deux articles"
    url: "https://www.fam-space.fr/destinations/ile-de-france/val-de-marne/vincennes/"
    accessedAt: "2026-10-10"
  - title: "Fam Space - Château de Vincennes en famille"
    url: "https://www.fam-space.fr/articles/sorties/chateau-de-vincennes-en-famille-tarifs-parcours-et-conseils-de-visite/"
    accessedAt: "2026-10-10"
  - title: "Fam Space - Monument jeu d'enfant 2026 au château de Vincennes"
    url: "https://www.fam-space.fr/articles/evenements/monument-jeu-d-enfant-2026-au-chateau-de-vincennes-quel-atelier-choisir/"
    accessedAt: "2026-10-10"
  - title: "Ville de Paris - Parc floral de Paris"
    url: "https://www.paris.fr/lieux/parc-floral-de-paris-1"
    accessedAt: "2026-10-10"
  - title: "Château de Vincennes - Informations pratiques"
    url: "https://www.chateau-de-vincennes.fr/visiter/informations-pratiques"
    accessedAt: "2026-10-10"
  - title: "Château de Vincennes - Offre adaptée aux visiteurs en mobilité réduite"
    url: "https://www.chateau-de-vincennes.fr/visiter/visiteurs-en-situation-de-handicap/offre-adaptee-aux-visiteurs-en-mobilite-reduite"
    accessedAt: "2026-10-10"
  - title: "Parc zoologique de Paris - Tarifs, horaires et accès"
    url: "https://www.parczoologiquedeparis.fr/fr/tarifs-horaires-acces"
    accessedAt: "2026-10-10"
  - title: "Parc zoologique de Paris - Services et conseils de visite"
    url: "https://www.parczoologiquedeparis.fr/fr/services-conseils-de-visite"
    accessedAt: "2026-10-10"
---

### Destination en cours

- Branche: automation/destination-20261013-0112-haut-rhin
- HEAD: content: destination Haut-Rhin enrichment candidate

---
result: enriched
kind: department
name: "Haut-Rhin"
url: "/destinations/grand-est/haut-rhin/"
intro:
  - "Colmar, Mulhouse et Ungersheim ne se visitent pas de la même manière en famille. Le choix de la base dépend des musées, des villages et de la possibilité de se déplacer sans voiture."
sections:
  - title: "Colmar pour les villages, Mulhouse pour les musées"
    paragraphs:
      - "Colmar convient à une journée dans le centre suivie d'une sortie vers Turckheim ou Munster, accessibles sur la ligne de train vers Metzeral. Pour Riquewihr, Kaysersberg ou Eguisheim, cette ligne ne suffit pas : il faut vérifier les bus ou prévoir une voiture."
      - "Mulhouse est une meilleure base pour les musées techniques : la Cité du Train et Electropolis sont desservis par le tram 3, et le Musée national de l'Automobile par le tram 1. Si ces visites sont prioritaires, dormir à Mulhouse évite de revenir chaque soir depuis Colmar."
  - title: "Deux parcs à Ungersheim : prévoir deux journées"
    paragraphs:
      - "Le Parc du Petit Prince et l'Écomusée d'Alsace sont proches, mais le premier recommande déjà cinq à sept heures de visite. Une famille qui souhaite découvrir les deux aura plus de temps pour profiter de chaque site en leur réservant une journée distincte."
      - "Sans voiture, le train rejoint Bollwiller, puis il faut prévoir une navette à la demande vers les sites. Le Parc du Petit Prince indique le service Filéa ; l'Écomusée annonce une navette Soléa ou trente minutes de marche. Réservez et vérifiez le retour avant d'acheter les billets."
  - title: "Ne pas confondre train et bus touristique"
    paragraphs:
      - "Le Kut'zig dessert en saison plusieurs villages viticoles depuis Colmar, mais ne circule pas toute l'année : sa saison 2026 s'est achevée le 11 octobre. Hors saison, la ligne ferroviaire vers Turckheim et Munster offre un autre choix de sortie, sous réserve des horaires du jour."
accommodation:
  title: "Où se baser dans le Haut-Rhin ?"
  paragraphs:
    - "Choisissez Colmar pour le centre historique, les villages et la vallée de Munster ; choisissez Mulhouse pour les musées et une excursion vers Ungersheim via Bollwiller. Si le séjour combine plusieurs jours dans chaque secteur, deux hébergements peuvent éviter des allers-retours répétés avec les enfants."
sources:
  - title: "Fam Space - Haut-Rhin"
    url: "https://www.fam-space.fr/destinations/grand-est/haut-rhin/"
    accessedAt: "2026-10-13"
  - title: "Mulhouse Tourisme - Transports en commun"
    url: "https://www.tourisme-mulhouse.com/en/what-to-do-in-mulhouse/getting-around-mulhouse-by-public-transport/"
    accessedAt: "2026-10-13"
  - title: "Parc du Petit Prince - Informations pratiques"
    url: "https://parcdupetitprince.com/infos-pratiques"
    accessedAt: "2026-10-13"
  - title: "Écomusée d'Alsace - Accès"
    url: "https://www.ecomusee.alsace/preparez-votre-visite/acces/"
    accessedAt: "2026-10-13"
  - title: "Ville de Turckheim - Accès"
    url: "https://www.turckheim.fr/acces-et-plan/"
    accessedAt: "2026-10-13"
  - title: "Office de tourisme de Colmar - Kut'zig"
    url: "https://www.tourisme-colmar.com/fr/pratique/se-deplacer/kut-zig-le-bus-touristique-cabriolet"
    accessedAt: "2026-10-13"
---

### Destination en cours

- Branche: automation/destination-20261228-2101-peaugres
- HEAD: content: destination candidate Peaugres

---
result: enriched
kind: city
name: "Peaugres"
url: "/destinations/auvergne-rhone-alpes/ardeche/peaugres/"
intro:
  - "Sur les hauteurs du nord de l'Ardèche, entre le bassin d'Annonay et la vallée du Rhône, Peaugres associe un village de pierre, des chemins boisés et un vaste parc animalier. On y vient surtout pour le safari, mais la commune se découvre aussi à pied, et le parc prolonge la visite en hiver à la tombée de la nuit ou le temps d'une nuit au plus près des animaux."
sections:
  - title: "Le village et son petit patrimoine de l'eau"
    paragraphs:
      - "Autour de la place de l'église, les fontaines, les anciens lavoirs et le pont des Chèvres racontent la place de l'eau dans la vie quotidienne du village. Une promenade dans le bourg permet de repérer ces éléments à un rythme tranquille, indépendamment de la visite du parc animalier, par exemple avant une randonnée ou en fin de journée."
  - title: "Les bois de Bégut et les balcons du Rhône"
    paragraphs:
      - "Depuis la place de l'église, la randonnée du Bois de Bégut traverse les bois de Bégut et de Chapellan. Les points de vue s'ouvrent vers le bassin annonéen, les monts du Vivarais, la vallée du Rhône et, par temps clair, les Alpes. Un détour vers les vestiges de l'église de Saint-Julien-en-Goye offre un autre panorama sur le bassin d'Annonay."
      - "La boucle fait 9,1 kilomètres, environ trois heures de marche et 272 mètres de montée cumulée. Elle convient davantage aux enfants habitués à marcher qu'aux tout-petits en poussette. Pour une sortie courte, mieux vaut choisir une portion aller-retour et télécharger le tracé avant le départ. Un point d'eau et des toilettes publiques sont signalés au point de départ, place de l'église."
  - title: "Le safari, deux façons de découvrir les animaux"
    paragraphs:
      - "Ouvert en 1974, le Wow Safari Peaugres s'étend sur 80 hectares et présente plus de 1 200 animaux. Le circuit en voiture, dans son propre véhicule, dure environ trois quarts d'heure à une heure. Le circuit à pied demande trois à quatre heures au minimum, avec des enclos d'immersion, des observatoires et des aires de jeux. Cette différence de rythme fait tout l'intérêt de la visite: les grands espaces d'abord ou ensuite, puis l'observation rapprochée."
      - "Consacrez une journée entière au parc plutôt que de prévoir une randonnée complète ensuite. Les jours de forte affluence, le parc conseille de commencer par le circuit à pied et de garder le safari voiture pour l'après-midi; son entrée ferme une heure avant la fermeture du parc. Le parc à pied est accessible en poussette, sauf dans les enclos d'immersion et les Souterrains du Manoir: un porte-bébé complète utilement la poussette. L'entrée est gratuite pour les moins de 3 ans, et un billet deux jours consécutifs permet aux familles venues de loin de visiter sans courir."
      - "Depuis mars 2026, un observatoire près de la mini-ferme permet aussi d'observer des ratons laveurs. Le parc s'en sert pour expliquer ce qu'est une espèce exotique envahissante et ses effets sur la biodiversité locale, un sujet qui parle bien aux enfants curieux du vivant."
  - title: "En hiver, le parc s'illumine à la nuit tombée"
    paragraphs:
      - "Du 17 octobre 2026 au 28 mars 2027, la sixième édition du Festival Lumières Sauvages transforme le circuit à pied en parcours nocturne de 3 000 lanternes lumineuses, autour des animaux des milieux extrêmes: déserts, hautes montagnes, régions polaires et profondeurs abyssales. Le billet d'entrée de la journée comprend le festival les jours où il est proposé; un billet spécifique permet aussi de venir uniquement en soirée."
      - "Pour en profiter avec des enfants, arrivez assez tôt pour visiter le parc avant la nuit: une arrivée en fin d'après-midi ne suffit pas pour tout voir. Les horaires varient selon les dates et l'entrée est impossible pendant la fermeture temporaire du portail en fin de journée, donc vérifiez le calendrier du jour choisi avant de partir et prévoyez une couche chaude pour le parcours du soir."
  - title: "Prolonger le séjour dans le bassin d'Annonay"
    paragraphs:
      - "Pour une deuxième journée, Annonay offre un contraste avec les paysages ruraux de Peaugres. C'est là, place des Cordeliers, que les frères Montgolfier ont fait s'élever le premier aérostat en toile et papier le 4 juin 1783. À Davézieux, le musée des Papeteries Canson et Montgolfier, installé dans la maison natale des frères Montgolfier, raconte l'histoire de la fabrication du papier. Vérifiez les jours d'ouverture du musée avant de choisir votre programme, car ils sont limités hors saison."
  - title: "Venir sans voiture personnelle pour le safari"
    paragraphs:
      - "Le circuit motorisé se fait normalement dans son propre véhicule, et les décapotables, cabriolets à toit souple et deux-roues n'y sont pas acceptés. Si vous arrivez sans voiture adaptée, le Camion Brousse électrique du parc propose une visite guidée du circuit d'environ une heure, en supplément du billet d'entrée, à organiser à l'avance. Prévoyez donc séparément le transport jusqu'au site et le moyen de parcourir le safari."
accommodation:
  title: "Dormir dans le parc, à Peaugres ou dans le bassin d'Annonay"
  paragraphs:
    - "Le parc propose ses propres nuits au plus près des animaux: cabanes perchées au-dessus des ours et des loups arctiques, huttes face aux guépards et, depuis 2026, cinq lodges face aux ratons laveurs, pensés pour accueillir jusqu'à cinq personnes. Ces séjours comprennent l'accès au parc sur deux jours, le dîner, le petit déjeuner et une activité encadrée par un soigneur. C'est l'option à réserver tôt si la nuit insolite est le coeur du séjour."
    - "Sinon, Peaugres est une base logique pour une journée consacrée aux animaux et une promenade dans le village. Annonay ou Davézieux offrent une autre organisation pour un séjour mêlant patrimoine, papier et safari. Sans voiture, comparez les correspondances et les trajets en taxi plutôt que la seule distance à vol d'oiseau."
sources:
  - title: "Fam Space - Guide actuel de Peaugres"
    url: "https://www.fam-space.fr/destinations/auvergne-rhone-alpes/ardeche/peaugres/"
    accessedAt: "2026-12-28"
  - title: "Rando Ardèche Grand Air - Bois de Bégut"
    url: "https://rando.ardechegrandair.com/fr/trek/35131-Le-Bois-de-Begut"
    accessedAt: "2026-12-28"
  - title: "Vivop - Balade patrimoniale au fil de l'eau, données de l'office de tourisme"
    url: "https://www.vivop.fr/ville/peaugres-07172/evenement/balade-au-fil-de-leau/apidae-7920099"
    accessedAt: "2026-12-28"
  - title: "Wow Safari Peaugres - Sortie en famille"
    url: "https://www.safari-peaugres.com/sortie-famille-rhone-alpes/"
    accessedAt: "2026-12-28"
  - title: "Wow Safari Peaugres - Questions fréquentes"
    url: "https://www.safari-peaugres.com/faq/"
    accessedAt: "2026-12-28"
  - title: "Wow Safari Peaugres - Tarifs"
    url: "https://www.safari-peaugres.com/tarifs/"
    accessedAt: "2026-12-28"
  - title: "Wow Safari Peaugres - Festival Lumières Sauvages 2026-2027"
    url: "https://www.safari-peaugres.com/actualites/festival-lumieres-sauvages-2026-2027-safari-peaugres/"
    accessedAt: "2026-12-28"
  - title: "Wow Safari Peaugres - Les ratons laveurs et les lodges"
    url: "https://www.safari-peaugres.com/actualites/une-nouvelle-espece-a-observer-les-ratons-laveurs/"
    accessedAt: "2026-12-28"
  - title: "Ardèche Grand Air - Magazine Annonay, Lalouvesc, Peaugres 2025-2026"
    url: "https://www.ardechegrandair.com/wp-content/uploads/2025/02/magazine-ardeche-grand-air-2025-web.pdf"
    accessedAt: "2026-12-28"
---

### Phase 1 - refresh

Écris `radar-request.md` avec seulement la décision éditoriale:

```yaml
---
action: start
mode: refresh
targetUrl: "/articles/categorie/slug/"
decision: "Décision précise du lecteur à mieux servir"
affiliationPotential: "Offre existante à conserver, nouvelle action naturelle à vérifier, ou absence d'affiliation naturelle"
---

Brief éditorial court demandé par la phase 1.
```

Ne fournis ni branche, ni SHA, ni `targetPath`, ni `commonQueries`, ni `positionDelta`, ni `impressionRatio`, ni `focusQueries`. Le script les prend dans Git et dans le snapshot.

### Phase 1 - opportunity

Écris le minimum éditorial nécessaire au futur article:

```yaml
---
action: start
mode: opportunity
title: "Titre de travail"
subtitle: "Sous-titre utile"
summary: "Résumé"
category: sorties
location:
  city: "Ville"
  department: "Département"
  region: "Région"
keywords:
  - "mot-clé utile"
sources:
  - title: "Source officielle"
    url: "https://..."
gscSignal: strong_page
gscSourceUrl: "/articles/categorie/page-forte/"
decision: "Décision précise du lecteur"
affiliationPotential: "Piste commerciale réellement vérifiée ou absence naturelle"
---

Brief éditorial court demandé par la phase 1.
```

Le slug, la branche, le SHA et la provenance technique sont générés par le script. Pour `seasonal_opportunity`, utilise `gscSignal: seasonal_opportunity` et omets `gscSourceUrl`: la source officielle du frontmatter sert de preuve. Pour `strong_page`, `gscSourceUrl` reste obligatoire et doit correspondre à une page réellement présente dans `strongPages`.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
