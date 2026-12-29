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
  "generatedAt": "2026-12-29T01:23:06.673Z",
  "dataThrough": "2026-12-27",
  "from": "2026-11-30",
  "refresh": [
    {
      "url": "/articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/",
      "title": "Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores",
      "category": "sorties",
      "publishedAt": "2026-12-16T23:55:01+01:00",
      "location": {
        "city": "Macouria",
        "department": "Guyane",
        "region": "Guyane"
      },
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-12-19",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 49,
      "recentImpressions": 16,
      "score": 99,
      "signal": "uncertain",
      "basis": "Visibilité récente : 49 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.059,
      "focusQueries": [
        "vanille guyane",
        "maison de la vanille guyane",
        "maison de la vanille macouria",
        "jardin botanique macouria",
        "orquidee"
      ]
    },
    {
      "url": "/articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/",
      "title": "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal",
      "category": "sorties",
      "publishedAt": "2026-12-02T14:00:57+01:00",
      "location": {
        "city": "Aurillac",
        "department": "Cantal",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 31,
      "recentImpressions": 4,
      "score": 81,
      "signal": "uncertain",
      "basis": "Visibilité récente : 31 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "musée aurillac",
        "exposition aurillac",
        "musée d'art et d'archéologie d'aurillac"
      ]
    },
    {
      "url": "/articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/",
      "title": "Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien",
      "category": "parentalite",
      "publishedAt": "2026-12-06T11:03:32+01:00",
      "location": {
        "city": "",
        "department": "Gard",
        "region": "Occitanie"
      },
      "ageDays": 23,
      "rapidDrop": true,
      "peakStart": "2026-12-22",
      "peakEnd": "2026-12-24",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 36,
      "recentImpressions": 12,
      "score": 72,
      "signal": "uncertain",
      "basis": "Visibilité récente : 36 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.25,
      "focusQueries": [
        "réunions familiales gard",
        "laep (lieux d'accueil enfants parents)",
        "accueil parent enfant",
        "lieu accueil parent enfant",
        "lieu d accueil parents enfants"
      ]
    },
    {
      "url": "/articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/",
      "title": "Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement",
      "category": "maison",
      "publishedAt": "2026-12-13T19:59:57+01:00",
      "location": {
        "city": "",
        "department": "Morbihan",
        "region": "Bretagne"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 25,
      "recentImpressions": 4,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 2,
      "focusQueries": [
        "don de compost",
        "compost gratuit autour de moi",
        "composteur gratuit mairie"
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
      "ageDays": 15,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 23,
      "recentImpressions": 4,
      "score": 57,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep auxerre"
      ]
    },
    {
      "url": "/articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/",
      "title": "Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents",
      "category": "parentalite",
      "publishedAt": "2026-12-20T21:14:44+01:00",
      "location": {
        "city": "Amiens",
        "department": "Somme",
        "region": "Hauts-de-France"
      },
      "ageDays": 9,
      "rapidDrop": true,
      "peakStart": "2026-12-21",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-25",
      "recentEnd": "2026-12-27",
      "peakImpressions": 24,
      "recentImpressions": 8,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 24 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Maison des premiers liens Amiens",
        "jeunes parents Somme",
        "1000 premiers jours"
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
      "ageDays": 70,
      "rapidDrop": false,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 1123,
      "recentImpressions": 240,
      "score": 883,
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
      "ageDays": 63,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 519,
      "recentImpressions": 237,
      "score": 282,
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
      "ageDays": 110,
      "rapidDrop": false,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 325,
      "recentImpressions": 148,
      "score": 177,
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
      "ageDays": 40,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 305,
      "recentImpressions": 148,
      "score": 157,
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
      "url": "/articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/",
      "title": "Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges",
      "category": "evenements",
      "publishedAt": "2026-10-29T08:29:37.657Z",
      "location": {
        "city": "Montpellier",
        "department": "Hérault",
        "region": "Occitanie"
      },
      "ageDays": 61,
      "rapidDrop": false,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 87,
      "recentImpressions": 76,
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
      "ageDays": 62,
      "rapidDrop": false,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 282,
      "recentImpressions": 341,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 341 impressions, 2 clics et une position moyenne de 6.748 sur sept jours; intention de recherche à examiner.",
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
      "ageDays": 62,
      "rapidDrop": false,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 46,
      "recentImpressions": 32,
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
      "ageDays": 58,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-27",
      "peakImpressions": 166,
      "recentImpressions": 102,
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
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 429,
      "recentClicks": 24,
      "recentPosition": 2.639,
      "retention": 1.153
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 987,
      "recentClicks": 17,
      "recentPosition": 8.519,
      "retention": 1.039
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 474,
      "recentClicks": 10,
      "recentPosition": 5.882,
      "retention": 9.875
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 161,
      "recentClicks": 9,
      "recentPosition": 5.969,
      "retention": 1.158
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 396,
      "recentClicks": 6,
      "recentPosition": 8.399,
      "retention": 0.959
    },
    {
      "url": "/articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/",
      "title": "Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille",
      "category": "evenements",
      "recentImpressions": 246,
      "recentClicks": 6,
      "recentPosition": 7.134,
      "retention": 1.108
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 4707,
      "recentClicks": 5,
      "recentPosition": 8.046,
      "retention": 1.827
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier",
      "category": "evenements",
      "recentImpressions": 348,
      "recentClicks": 5,
      "recentPosition": 6.945,
      "retention": 1.513
    },
    {
      "url": "/articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/",
      "title": "Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille",
      "category": "evenements",
      "recentImpressions": 166,
      "recentClicks": 5,
      "recentPosition": 9.169,
      "retention": 0.865
    },
    {
      "url": "/articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/",
      "title": "Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir?",
      "category": "cuisine",
      "recentImpressions": 1036,
      "recentClicks": 4,
      "recentPosition": 7.862,
      "retention": 3.299
    }
  ],
  "excluded": {
    "expired": 256,
    "cooling": 89
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/voyages/jardin-botanique-de-deshaies-trois-decouvertes-a-faire-en-famille/ | Jardin botanique de Deshaies: trois découvertes à faire en famille | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal | sorties | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-dans-le-cantal-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP dans le Cantal: où aller avec un enfant de moins de 6 ans | parentalite | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/maison/diviser-son-terrain-ou-transformer-une-annexe-a-aurillac-le-coaching-gratuit-bimby-bunti/ | Diviser son terrain ou transformer une annexe à Aurillac: le coaching gratuit BIMBY-BUNTI | maison | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/maison/fsl-dans-le-morbihan-jusqu-a-1-200-pour-entrer-dans-un-logement/ | FSL dans le Morbihan: jusqu'à 1 200 € pour entrer dans un logement | maison | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maisons-des-1000-jours-dans-l-herault-ou-trouver-un-accompagnement-gratuit/ | Maisons des 1000 jours dans l'Hérault: où trouver un accompagnement gratuit | parentalite | Montpellier, Hérault, Occitanie
- /articles/parentalite/kaz-1000-jours-au-port-ateliers-gratuits-pour-les-futurs-et-jeunes-parents/ | Kaz’1000 jours au Port: ateliers gratuits pour les futurs et jeunes parents | parentalite | Le Port, La Réunion, La Réunion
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
- /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/ | Montpellier ou Sète sans voiture avec des enfants: où poser ses valises ? | voyages | Montpellier, Hérault, Occitanie
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/bons-plans/pass-4-musees-a-saint-etienne-est-il-interessant-pour-une-famille/ | Pass 4 musées à Saint-Étienne: est-il intéressant pour une famille? | bons-plans | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | Noël 2026 à Chambéry en famille: marchés, Père Noël et ateliers | evenements | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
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
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-matisse-nice-famille-aout-2026/ | Ateliers Matisse à Nice: sept matinées créatives pour les 4 à 7 ans en août | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/maison/renovation-energetique-dans-les-alpes-maritimes-jusqu-a-25-400-d-aide/ | Rénovation énergétique dans les Alpes-Maritimes: jusqu'à 25 400 € d'aide | maison | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille | evenements | Chantilly, Oise, Hauts-de-France
- /articles/sorties/halloween-2026-au-chateau-de-chantilly-quelle-activite-choisir-avec-des-enfants/ | Halloween 2026 au Château de Chantilly avec des enfants: ateliers, nocturnes et spectacle | sorties | Chantilly, Oise, Hauts-de-France
- /articles/cuisine/atelier-de-creme-chantilly-avec-des-enfants-a-partir-de-quel-age-et-comment-reserver/ | Atelier de crème Chantilly avec des enfants: à partir de quel âge et comment réserver | cuisine | Chantilly, Oise, Hauts-de-France
- /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | Noël de Casse-Noisette 2026 à Pierrefonds: visites, dates et tarifs en famille | evenements | Pierrefonds, Oise, Hauts-de-France
- /articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/ | Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir? | cuisine | Le Touquet-Paris-Plage, Pas-de-Calais, Hauts-de-France
- /articles/sorties/cite-nature-a-arras-en-famille-quelles-expositions-choisir-cet-automne/ | Cité Nature à Arras en famille: quelles expositions choisir cet automne? | sorties | Arras, Pas-de-Calais, Hauts-de-France
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/maison/lens-lievin-jusqu-a-240-pour-recuperer-l-eau-de-pluie/ | Lens-Liévin: jusqu'à 240 € pour récupérer l'eau de pluie | maison | Lens, Pas-de-Calais, Hauts-de-France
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
- /articles/maison/logement-froid-ou-factures-d-energie-trop-lourdes-dans-les-yvelines-qui-appeler-selon-votre-situation/ | Logement froid ou factures d'énergie trop lourdes dans les Yvelines: qui appeler selon votre situation ? | maison | Yvelines, Île-de-France
- /articles/voyages/croisiere-sur-la-seine-a-paris-en-famille-quelle-compagnie-choisir-selon-l-age-des-enfants/ | Croisière sur la Seine à Paris en famille: quelle compagnie choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/sorties/zoo-de-mulhouse-en-famille-organiser-la-visite-selon-l-age-et-la-saison/ | Zoo de Mulhouse en famille: organiser la visite selon l'âge et la saison | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/sorties/palais-des-beaux-arts-de-lille-en-famille-le-musee-des-enfants-gratuit-puis-les-collections-pendant-les-travaux/ | Palais des Beaux-Arts de Lille en famille: le Musée des enfants gratuit, puis les collections pendant les travaux | sorties | Lille, Nord, Hauts-de-France
- /articles/evenements/la-familia-dans-le-loir-et-cher-quels-spectacles-voir-en-famille-de-fevrier-a-mai-2027/ | La Familia dans le Loir-et-Cher: quels spectacles voir en famille de février à mai 2027 ? | evenements | Loir-et-Cher, Centre-Val de Loire
- /articles/activites/marais-de-kaw-en-famille-sortie-de-jour-ou-nuit-des-caimans/ | Marais de Kaw en famille: sortie de jour ou nuit des caïmans ? | activites | Guyane, Guyane
- /articles/voyages/saint-gilles-croix-de-vie-en-famille-meme-hors-saison/ | Saint-Gilles-Croix-de-Vie en famille, même hors saison | voyages | Saint-Gilles-Croix-de-Vie, Vendée, Pays de la Loire
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/voyages/biscuiterie-fossier-a-reims-en-famille-la-visite-du-biscuit-rose-en-semaine-seulement/ | Biscuiterie Fossier à Reims en famille: la visite du biscuit rose, en semaine seulement | voyages | Reims, Marne, Grand Est
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/sorties/bastia-en-famille-a-pied-du-vieux-port-a-la-citadelle-avec-ou-sans-guide/ | Bastia en famille à pied: du Vieux-Port à la citadelle, avec ou sans guide | sorties | Bastia, Haute-Corse, Corse
- /articles/cuisine/confiserie-du-tech-a-cabestany-en-famille-voir-naitre-rousquilles-tourons-et-chocolats/ | Confiserie du Tech à Cabestany en famille: voir naître rousquilles, tourons et chocolats | cuisine | Cabestany, Pyrénées-Orientales, Occitanie
- /articles/activites/chateau-de-langeais-en-famille-pont-levis-mariage-royal-et-parc-au-bord-de-la-loire/ | Château de Langeais en famille: pont-levis, mariage royal et parc au bord de la Loire | activites | Langeais, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/atelier-chocolat-a-arras-en-famille-deguster-ou-fabriquer-sa-tablette-aux-douceurs-de-louis/ | Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ? | cuisine | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/longueur-d-ondes-2027-a-brest-en-famille-atelier-micro-des-5-ans-ecoutes-3-6-ans-et-mineurs-gratuits/ | Longueur d'ondes 2027 à Brest en famille: atelier micro dès 5 ans, écoutes 3-6 ans et mineurs gratuits | evenements | Brest, Finistère, Bretagne
- /articles/activites/terre-de-dragons-a-civaux-en-famille-crocodiles-sous-dome-tropical-duree-et-budget/ | Terre de Dragons à Civaux en famille: crocodiles sous dôme tropical, durée et budget | activites | Civaux, Vienne, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | 2026-12-27T18:22:01.199Z
- refresh | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-12-26T05:22:51.950Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-12-24T05:26:27.791Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T17:24:32.028Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T14:23:18.771Z
- refresh | /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | 2026-12-20T12:22:38.316Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-12-16T13:46:25.456Z
- refresh | /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | 2026-12-14T18:32:32.936Z
- refresh | /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | 2026-12-12T14:33:58.421Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-12-01T18:35:36.741Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-12-01T04:34:37.966Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-28T11:29:58.641Z
- refresh | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-11-28T09:34:30.839Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- refresh | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-11-23T13:28:43.287Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-17T01:29:09.873Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-region-20261229-0254-hospices-de-beaune-en-famille-a-beaune-cote-d-or-bourgogne-franche-com
- HEAD: publication: phase 3 region-20261229-0254-hospices-de-beaune-en-famille-a-beaune-cote-d-or-bourgogne-franche-com

---
category: "activites"
title: "Hospices de Beaune en famille: le polyptyque bouge à nouveau le week-end"
subtitle: "Un fac-similé à taille réelle reprend place sur l'autel de la salle des Pôvres pendant la restauration de l'original"
summary: "À Beaune, visitez l'Hôtel-Dieu de 1443 avec vos enfants et voyez le fac-similé du polyptyque s'ouvrir le week-end, comme au temps des malades."
keywords:
  - "Hospices de Beaune en famille"
  - "Hôtel-Dieu de Beaune visite enfants"
  - "polyptyque Jugement dernier Beaune"
location:
  city: "Beaune"
  department: "Côte-d'Or"
  region: "Bourgogne-Franche-Comté"
reviewAt: "2027-07-01"
sources:
  - title: "Billetterie officielle de l'Hôtel-Dieu des Hospices Civils de Beaune"
    url: "https://reservation-hoteldieu.hospices-de-beaune.com/billetterie.html"
  - title: "Parcours commentés officiels de l'Hôtel-Dieu"
    url: "https://reservation-hoteldieu.hospices-de-beaune.com/composez-votre-parcours/parcours-commentes-1.html"
  - title: "Projet officiel de restauration du polyptyque avec le C2RMF"
    url: "https://musee.hospices-de-beaune.com/node/31"
  - title: "FAQ officielle de l'Hôtel-Dieu: horaires, tarifs 2027 et poussette"
    url: "https://reservation-hoteldieu.hospices-de-beaune.com/faq.html"
  - title: "Livret officiel Passion(s) 2027 de l'Hôtel-Dieu"
    url: "https://reservation-hoteldieu.hospices-de-beaune.com/medias/documents/HCB_HD_PASSIONS_2027_Livret_offres-programmation_DIGITAL.pdf"
---

À Beaune, en Côte-d'Or, les Hospices de Beaune ne sont pas seulement les toitures colorées que l'on photographie depuis la cour. L'Hôtel-Dieu, fondé en 1443 par Nicolas Rolin et Guigone de Salins, est un hôpital médiéval devenu musée. Il a accueilli des malades sans ressources jusqu'en 1971. Avec des enfants, la visite parle de lits alignés, de cuisine géante, de remèdes anciens et d'une grande peinture qui servait aussi à réconforter les malades.

## Ce qui change pendant la restauration du polyptyque

Le polyptyque du Jugement dernier, peint par Rogier van der Weyden entre 1443 et 1451, est l'œuvre la plus célèbre du lieu. Il ne faut pas venir en espérant voir l'original: il est en restauration dans les ateliers du Centre de recherche et de restauration des musées de France, le C2RMF, dans un projet prévu de 2025 à 2029. [Le projet officiel de restauration](https://musee.hospices-de-beaune.com/node/31) explique que l'œuvre a rejoint les locaux du C2RMF à partir de septembre 2026, après une première étude sur place.

À la place, un fac-similé à échelle 1 a repris place sur l'autel de la chapelle, au fond de la salle des Pôvres. C'est là que le retable avait été consacré le 31 décembre 1451 et où il est resté jusqu'à la Révolution. Pour une famille, ce retour à l'emplacement d'origine change beaucoup de choses: on comprend que les malades, depuis leurs lits, pouvaient regarder la peinture. Fermée, elle montrait les fondateurs et l'Annonciation. Ouverte, elle montrait le Jugement dernier.

## Le rendez-vous du week-end, en 20 minutes

Du samedi 2 janvier au mercredi 30 juin 2027, les samedi et dimanche à partir de 10 h, un Pop-Up Tour de 20 minutes est proposé autour de ce fac-similé, avec un Billet Découverte. Le médiateur ouvre et ferme les volets devant les visiteurs. [La page officielle des parcours commentés](https://reservation-hoteldieu.hospices-de-beaune.com/composez-votre-parcours/parcours-commentes-1.html) précise que ces panneaux sont imprimés en haute définition à partir de relevés 3D, avec des encadrements refaits pour retrouver le mouvement perdu lors de la restauration des années 1870.

Pour les enfants, ce geste vaut plus qu'un long discours. Ils voient une peinture se transformer, comprennent pourquoi elle avait des volets et pourquoi on ne l'ouvrait pas tous les jours. Vingt minutes, c'est aussi un format tenable pour un enfant qui décroche vite dans un musée. Pensez simplement à réserver ce créneau avant de caler le reste de la journée, car il ne se joue qu'une fois le matin, le week-end.

## Ce que les enfants retiennent dans le reste du parcours

La salle des Pôvres impressionne d'abord par sa taille et ses lits à rideaux rouges alignés le long des murs. On peut expliquer simplement qu'ici, on dormait, on mangeait et on se soignait dans la même grande pièce, sous le regard de la chapelle.

La cuisine, avec sa cheminée à double foyer, parle à tous les âges: il fallait préparer des repas pour des centaines de personnes. L'apothicairerie du XVIIIe siècle, avec ses pots en faïence et en verre, permet de parler des médicaments d'autrefois sans rester abstrait. La cour d'honneur et ses toitures en tuiles vernissées donnent le moment photo, et le jardin des simples montre les plantes utilisées pour soigner.

Le parcours libre « Sur les pas des fondateurs » dure environ 1 heure avec un audioguide inclus, en 10 langues pour les adultes et 4 langues pour les enfants, d'après [la FAQ officielle de l'Hôtel-Dieu](https://reservation-hoteldieu.hospices-de-beaune.com/faq.html). Avec le Pop-Up Tour du week-end, comptez plutôt une bonne heure et demie sur place, sans courir.

## Billets, horaires et poussette en 2027

En 2027, le Billet Hôtel-Dieu, pour le parcours libre, coûte 13 € en plein tarif, 6,50 € pour les 6 à 17 ans et il est gratuit pour les moins de 6 ans. Le Billet Découverte, celui du Pop-Up Tour de 20 minutes, coûte 15 € en plein tarif et 7,50 € pour les 6 à 17 ans, avec la même gratuité pour les moins de 6 ans. Un billet acheté donne accès à la prestation choisie et au site: il n'est pas nécessaire d'en acheter plusieurs. Le livret officiel 2027 annonce aussi un Pass Tribu à 32 € pour le Billet Hôtel-Dieu, pour 2 adultes et 1 à 3 jeunes de 6 à 17 ans. Comparez avant de réserver, car ce pass ne concerne pas le Billet Découverte.

L'Hôtel-Dieu est ouvert tous les jours. Du 1er janvier au 26 mars 2027, il ouvre de 9 h à 12 h 30 et de 14 h à 18 h 30, avec une billetterie qui ferme à 11 h 30 et 17 h 30 pour laisser 1 heure de visite. Du 27 mars au 21 novembre 2027, il ouvre en continu de 9 h à 19 h 30. Le 1er janvier et le 25 décembre, l'ouverture se fait seulement l'après-midi, de 14 h à 18 h 30.

La poussette peut circuler dans l'Hôtel-Dieu, avec une cour pavée mais praticable. Le site est aussi accessible aux personnes à mobilité réduite. En revanche, il n'y a ni consigne ni espace de restauration sur place, et les animaux ne sont pas admis, sauf les chiens d'assistance. Prévoyez donc le goûter ou le déjeuner dans le centre de Beaune, tout proche.

L'adresse est le 2 rue de l'Hôtel-Dieu, à Beaune. En voiture, la FAQ officielle indique les sorties 24.0 et 24.1 de l'autoroute A6. En train, la gare SNCF de Beaune dessert la ville en TER Bourgogne-Franche-Comté. Sur présentation d'un billet TER de moins de 48 heures vers Beaune, un Billet Hôtel-Dieu à tarif réduit est proposé pour l'achat d'un billet à plein tarif.

Réservez vos places sur [la billetterie officielle de l'Hôtel-Dieu](https://reservation-hoteldieu.hospices-de-beaune.com/billetterie.html), surtout si vous visez le Pop-Up Tour du samedi ou du dimanche matin. C'est ce rendez-vous court, avec les volets qui bougent devant les enfants, qui rend cette période particulière à Beaune.

## Rester le week-end à Beaune

Le Pop-Up Tour se joue le samedi ou le dimanche à 10 h: dormir sur place évite de courir le matin avec les enfants. [Le Novotel Beaune et ses chambres familiales](https://www.expedia.fr/Beaune-Hotel-Novotel-Beaune.h53403.Description-Hotel), au 25 avenue Charles de Gaulle, près de la sortie de l'A6, propose une chambre « Classique, famille » pouvant accueillir jusqu'à quatre personnes, avec un lit double et deux couchages sur canapé-lit, et un parking privé sur place. Vérifiez le tarif et les conditions pour vos dates au moment de réserver.

Pour compléter le week-end sans quitter Beaune, [notre guide de la Cité des Climats à Beaune en famille](https://www.fam-space.fr/articles/sorties/cite-des-climats-a-beaune-en-famille-tarifs-parcours-enfants-et-billets/) présente le parcours enfants, les tarifs et les horaires de l'autre grande visite de la ville.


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
