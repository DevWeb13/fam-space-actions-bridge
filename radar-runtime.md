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
  "generatedAt": "2027-01-01T04:22:43.392Z",
  "dataThrough": "2026-12-30",
  "from": "2026-12-03",
  "refresh": [
    {
      "url": "/articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/",
      "title": "Poires tapées de Rivarennes: deux recettes familiales sans alcool",
      "category": "cuisine",
      "publishedAt": "2026-12-15T12:02:06+01:00",
      "location": {
        "city": "Rivarennes",
        "department": "Indre-et-Loire",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-12-19",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 98,
      "recentImpressions": 20,
      "score": 234,
      "signal": "uncertain",
      "basis": "Visibilité récente : 98 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.273,
      "focusQueries": [
        "recette poires tapées de rivarennes",
        "poires tapées recette",
        "recette poires tapées",
        "recette sans alcool",
        "poire taper"
      ]
    },
    {
      "url": "/articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/",
      "title": "Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir?",
      "category": "cuisine",
      "publishedAt": "2026-09-02T23:59:47+02:00",
      "location": {
        "city": "Vannes",
        "department": "Morbihan",
        "region": "Bretagne"
      },
      "ageDays": 121,
      "rapidDrop": true,
      "peakStart": "2026-12-19",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 44,
      "recentImpressions": 5,
      "score": 117,
      "signal": "uncertain",
      "basis": "Visibilité récente : 44 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.1,
      "focusQueries": [
        "gouter vannes",
        "biscuiterie vannes"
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
      "ageDays": 14,
      "rapidDrop": true,
      "peakStart": "2026-12-22",
      "peakEnd": "2026-12-24",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 34,
      "recentImpressions": 2,
      "score": 96,
      "signal": "uncertain",
      "basis": "Visibilité récente : 34 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "tsingoni"
      ]
    },
    {
      "url": "/articles/voyages/a-bouillante-rejoindre-les-ilets-pigeon-en-kayak-avec-ses-enfants/",
      "title": "À Bouillante, rejoindre les îlets Pigeon en kayak avec ses enfants",
      "category": "voyages",
      "publishedAt": "2026-12-05T13:40:29+01:00",
      "location": {
        "city": "Bouillante",
        "department": "Guadeloupe",
        "region": "Guadeloupe"
      },
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-12-21",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 39,
      "recentImpressions": 9,
      "score": 90,
      "signal": "uncertain",
      "basis": "Visibilité récente : 39 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.188,
      "focusQueries": [
        "ilets pigeons",
        "pigeon bouillante guadeloupe",
        "comment aller sur l'ilet pigeon",
        "ilet pigeon",
        "ilets pigeon"
      ]
    },
    {
      "url": "/articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/",
      "title": "Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ?",
      "category": "bons-plans",
      "publishedAt": "2026-12-11T08:04:06+01:00",
      "location": {
        "city": "",
        "department": "Haut-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 21,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 28,
      "recentImpressions": 3,
      "score": 75,
      "signal": "uncertain",
      "basis": "Visibilité récente : 28 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "pass alsace 2026"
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
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-12-18",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 30,
      "recentImpressions": 7,
      "score": 69,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 30 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "lagon de Mayotte en famille",
        "sortie bateau Mayotte",
        "excursion avec enfants"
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
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 23,
      "recentImpressions": 3,
      "score": 60,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "compostage Charente-Maritime",
        "composteur gratuit",
        "tri des biodéchets",
        "compostage partagé"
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
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-28",
      "recentEnd": "2026-12-30",
      "peakImpressions": 23,
      "recentImpressions": 5,
      "score": 54,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "LAEP Yonne",
        "lieu accueil enfants parents Yonne",
        "LAEP Auxerre",
        "Espaces Parenthèses Yonne Nord"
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
      "ageDays": 73,
      "rapidDrop": false,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 1197,
      "recentImpressions": 121,
      "score": 1076,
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
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "publishedAt": "2026-09-24T05:57:30+02:00",
      "location": {
        "city": "Saint-Goazec",
        "department": "Finistère",
        "region": "Bretagne"
      },
      "ageDays": 99,
      "rapidDrop": false,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 1228,
      "recentImpressions": 693,
      "score": 535,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël à Trévarez 2026",
        "Trévarez en famille"
      ]
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "publishedAt": "2026-08-29T00:00:45+02:00",
      "location": {
        "city": "Paris",
        "department": "Paris",
        "region": "Île-de-France"
      },
      "ageDays": 125,
      "rapidDrop": false,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 3590,
      "recentImpressions": 5002,
      "score": 420.2,
      "signal": "search_potential",
      "basis": "Page visible avec 5002 impressions, 8 clics et une position moyenne de 8.061 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "transport Paris avec enfants",
        "Paris Visite ou Navigo famille"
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
      "ageDays": 66,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 532,
      "recentImpressions": 162,
      "score": 370,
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
      "url": "/articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/",
      "title": "Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait",
      "category": "vie-pratique",
      "publishedAt": "2026-10-01T04:01:15+02:00",
      "location": {
        "city": "Strasbourg",
        "department": "Bas-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 92,
      "rapidDrop": false,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 538,
      "recentImpressions": 186,
      "score": 352,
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
      "url": "/articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/",
      "title": "Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille?",
      "category": "vie-pratique",
      "publishedAt": "2026-11-29T23:05:18+01:00",
      "location": {
        "city": "",
        "department": "Pas-de-Calais",
        "region": "Hauts-de-France"
      },
      "ageDays": 33,
      "rapidDrop": false,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 454,
      "recentImpressions": 198,
      "score": 256,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Tadao gratuit 2026",
        "bus gratuits Lens Béthune",
        "TER gratuit Tadao Pass Pass",
        "transport scolaire Pas-de-Calais"
      ]
    },
    {
      "url": "/articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/",
      "title": "LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans?",
      "category": "parentalite",
      "publishedAt": "2026-11-11T22:03:01+01:00",
      "location": {
        "city": "Toulouse",
        "department": "Haute-Garonne",
        "region": "Occitanie"
      },
      "ageDays": 51,
      "rapidDrop": false,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-23",
      "recentStart": "2026-12-24",
      "recentEnd": "2026-12-30",
      "peakImpressions": 302,
      "recentImpressions": 99,
      "score": 203,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "LAEP Toulouse",
        "lieux accueil enfants parents Toulouse",
        "sortie gratuite bébé Toulouse"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 541,
      "recentClicks": 27,
      "recentPosition": 2.726,
      "retention": 1.454
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 1413,
      "recentClicks": 21,
      "recentPosition": 8.738,
      "retention": 1.487
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 493,
      "recentClicks": 14,
      "recentPosition": 6.511,
      "retention": 0.528
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 5002,
      "recentClicks": 8,
      "recentPosition": 8.061,
      "retention": 1.393
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 501,
      "recentClicks": 7,
      "recentPosition": 8.435,
      "retention": 1.213
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 403,
      "recentClicks": 7,
      "recentPosition": 6.124,
      "retention": 1.326
    },
    {
      "url": "/articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/",
      "title": "Garbure landaise: la recette familiale traditionnelle",
      "category": "cuisine",
      "recentImpressions": 152,
      "recentClicks": 7,
      "recentPosition": 8.947,
      "retention": 0.688
    },
    {
      "url": "/articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/",
      "title": "Noël à Pau 2026 en famille: marchés, village et illuminations",
      "category": "evenements",
      "recentImpressions": 414,
      "recentClicks": 6,
      "recentPosition": 6.2,
      "retention": 2.226
    },
    {
      "url": "/articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/",
      "title": "Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille",
      "category": "evenements",
      "recentImpressions": 212,
      "recentClicks": 6,
      "recentPosition": 6.906,
      "retention": 0.782
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 693,
      "recentClicks": 5,
      "recentPosition": 8.403,
      "retention": 0.564
    }
  ],
  "excluded": {
    "expired": 269,
    "cooling": 74
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/halles-de-tours-en-famille-un-panier-d-automne-deux-repas-simples/ | Halles de Tours en famille: un panier d’automne, deux repas simples | cuisine | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/3-recettes-de-l-isere-faciles-a-preparer-en-famille/ | 3 recettes de l'Isère faciles à préparer en famille | cuisine | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/ | Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir? | cuisine | Vannes, Morbihan, Bretagne
- /articles/parentalite/mode-de-garde-a-vannes-quand-contacter-le-relais-petite-enfance/ | Mode de garde à Vannes: quand contacter le Relais Petite Enfance ? | parentalite | Vannes, Morbihan, Bretagne
- /articles/cuisine/dejeuner-aux-halles-de-troyes-avec-des-enfants-comment-ca-marche/ | Déjeuner aux Halles de Troyes avec des enfants: comment ça marche? | cuisine | Troyes, Aube, Grand Est
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/sorties/lac-karihani-en-famille-une-balade-facile-pour-observer-les-oiseaux-de-mayotte/ | Lac Karihani en famille: une balade facile pour observer les oiseaux de Mayotte | sorties | Tsingoni, Mayotte, Mayotte
- /articles/activites/jardin-d-imany-a-mayotte-demi-journee-ou-journee-complete-avec-des-enfants/ | Jardin d'Imany à Mayotte: demi-journée ou journée complète avec des enfants ? | activites | Combani, Mayotte, Mayotte
- /articles/maison/saison-des-pluies-a-mayotte-preparer-sa-maison-en-famille/ | Saison des pluies à Mayotte: préparer sa maison en famille | maison | Mayotte, Mayotte
- /articles/voyages/a-bouillante-rejoindre-les-ilets-pigeon-en-kayak-avec-ses-enfants/ | À Bouillante, rejoindre les îlets Pigeon en kayak avec ses enfants | voyages | Bouillante, Guadeloupe, Guadeloupe
- /articles/voyages/gerardmer-ou-la-bresse-ou-poser-ses-valises-avec-des-enfants-dans-les-vosges/ | Gérardmer ou La Bresse: où poser ses valises avec des enfants dans les Vosges? | voyages | Gérardmer, Vosges, Grand Est
- /articles/evenements/course-des-chateaux-d-ottrott-2026-quelles-epreuves-choisir-pour-les-enfants/ | Course des Châteaux d'Ottrott 2026: quelles épreuves choisir pour les enfants? | evenements | Ottrott, Bas-Rhin, Grand Est
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/ | Mulhouse: trois musées gratuits pour une journée culturelle avec des enfants | bons-plans | Mulhouse, Haut-Rhin, Grand Est
- /articles/bons-plans/pass-strasbourg-et-nord-alsace-en-famille-quand-est-il-vraiment-rentable/ | Pass Strasbourg et Nord Alsace en famille: quand est-il vraiment rentable? | bons-plans | Strasbourg, Bas-Rhin, Grand Est
- /articles/cuisine/atelier-chocolat-a-colmar-avec-des-enfants-fabriquer-sa-tablette-chez-choco-story/ | Atelier chocolat à Colmar avec des enfants: fabriquer sa tablette chez Choco-Story | cuisine | Colmar, Haut-Rhin, Grand Est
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
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/noel-2026-a-villandry-spectacles-et-ateliers-a-choisir-selon-l-age/ | Noël 2026 à Villandry: décors, spectacle d'ombres et ateliers en famille | evenements | Villandry, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/villandry-en-famille-jardins-seuls-ou-chateau-et-jardins/ | Villandry en famille: jardins seuls ou château et jardins ? | sorties | Villandry, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-a-chenonceau-quel-jour-decouvrir-les-decors-en-famille/ | Noël à Chenonceau 2026: décors, nocturnes et tarifs en famille | evenements | Chenonceaux, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | Noël au château d'Amboise 2026: animations, nocturnes et tarifs en famille | evenements | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/le-vaisseau-a-strasbourg-quel-billet-choisir-pour-une-sortie-avec-des-enfants/ | Le Vaisseau à Strasbourg: quel billet choisir pour une sortie avec des enfants | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/cantine-au-college-dans-le-pas-de-calais-les-tarifs-2026-et-les-reductions-pour-les-boursiers/ | Cantine au collège dans le Pas-de-Calais: les tarifs 2027 reconduits et les réductions pour les boursiers | vie-pratique | Hénin-Beaumont, Pas-de-Calais, Hauts-de-France
- /articles/maison/lens-lievin-jusqu-a-240-pour-recuperer-l-eau-de-pluie/ | Lens-Liévin: jusqu'à 240 € pour récupérer l'eau de pluie | maison | Lens, Pas-de-Calais, Hauts-de-France
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-matisse-nice-famille-aout-2026/ | Ateliers Matisse à Nice: sept matinées créatives pour les 4 à 7 ans en août | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/maison/renovation-energetique-dans-les-alpes-maritimes-jusqu-a-25-400-d-aide/ | Rénovation énergétique dans les Alpes-Maritimes: jusqu'à 25 400 € d'aide | maison | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/basket-landes-avec-des-enfants-quel-match-choisir-a-mont-de-marsan/ | Basket Landes avec des enfants: quel match choisir à Mont-de-Marsan ? | evenements | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/louer-une-maison-dans-les-landes-en-famille-ocean-lac-ou-foret/ | Louer une maison dans les Landes en famille: océan, lac ou forêt? | maison | Landes, Nouvelle-Aquitaine
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/foire-aux-plaisirs-de-bordeaux-2027-en-famille-dates-maneges-selon-l-age-et-budget-a-prevoir/ | Foire aux Plaisirs de Bordeaux 2027 en famille: dates, manèges selon l'âge et budget à prévoir | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/vie-pratique/chalmazel-en-famille-cet-hiver-ce-qui-est-vraiment-ouvert-pour-skier-avec-des-enfants/ | Chalmazel en famille cet hiver: ce qui est vraiment ouvert pour skier avec des enfants | vie-pratique | Chalmazel-Jeansagnière, Loire, Auvergne-Rhône-Alpes
- /articles/voyages/zoo-de-cerza-en-famille-pres-de-lisieux-circuits-safari-train-et-reouverture-du-1er-fevrier-2027/ | Zoo de Cerza en famille, près de Lisieux: circuits, Safari Train et réouverture du 1er février 2027 | voyages | Hermival-les-Vaux, Calvados, Normandie
- /articles/sorties/grotte-de-la-salamandre-en-famille-visite-guidee-belvedere-ou-grand-rappel-que-choisir-selon-l-age/ | Grotte de la Salamandre en famille: visite guidée, belvédère ou grand rappel, que choisir selon l'âge ? | sorties | Méjannes-le-Clap, Gard, Occitanie
- /articles/evenements/salon-du-tourisme-et-des-loisirs-de-guyane-2027-en-famille-que-preparer-avant-d-aller-a-matoury/ | Salon du Tourisme et des Loisirs de Guyane 2027 en famille: que préparer avant d'aller à Matoury | evenements | Matoury, Guyane, Guyane
- /articles/sorties/saint-pierre-en-famille-le-memorial-de-1902-et-les-ruines-a-parcourir-a-pied/ | Saint-Pierre en famille: le Mémorial de 1902 et les ruines à parcourir à pied | sorties | Saint-Pierre, Martinique, Martinique
- /articles/voyages/sentier-des-douaniers-en-famille-choisir-son-troncon-au-cap-corse/ | Sentier des Douaniers en famille: choisir son tronçon au Cap Corse | voyages | Haute-Corse, Corse
- /articles/sorties/angers-iceparc-en-famille-patiner-avec-des-enfants-du-jardin-des-oursons-au-karting-sur-glace/ | Angers IceParc en famille: patiner avec des enfants, du Jardin des Oursons au karting sur glace | sorties | Angers, Maine-et-Loire, Pays de la Loire
- /articles/activites/bapteme-de-plongee-a-saint-gilles-en-famille-des-8-ans-comment-se-passe-la-premiere-immersion/ | Baptême de plongée à Saint-Gilles en famille: dès 8 ans, comment se passe la première immersion | activites | Saint-Gilles-les-Bains, La Réunion, La Réunion
- /articles/bons-plans/aides-vacances-de-la-caf-d-eure-et-loir-partir-en-famille-ou-en-colo-sans-payer-plein-tarif/ | Aides vacances de la Caf d'Eure-et-Loir: partir en famille ou en colo sans payer plein tarif | bons-plans | Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/grand-marche-de-fort-de-france-en-famille-epices-fruits-pays-et-cuisine-creole-a-rapporter-au-gite/ | Grand Marché de Fort-de-France en famille: épices, fruits pays et cuisine créole à rapporter au gîte | cuisine | Fort-de-France, Martinique, Martinique
- /articles/voyages/villa-cavrois-en-famille-visiter-le-chateau-moderne-de-mallet-stevens-avec-des-enfants/ | Villa Cavrois en famille: visiter le château moderne de Mallet-Stevens avec des enfants | voyages | Croix, Nord, Hauts-de-France
- /articles/evenements/salon-de-l-agriculture-2027-a-paris-en-famille-animaux-billets-et-parcours-selon-l-age-des-enfants/ | Salon de l'Agriculture 2027 à Paris en famille: animaux, billets et parcours selon l'âge des enfants | evenements | Paris, Paris, Île-de-France
- /articles/sorties/la-comte-en-canoe-depuis-roura-en-famille-crique-gabriel-cascades-fourgassier-et-village-de-favard/ | La Comté en canoë depuis Roura en famille: crique Gabriel, cascades Fourgassier et village de Favard | sorties | Roura, Guyane, Guyane
- /articles/voyages/jardins-de-marqueyssac-en-famille-buis-tailles-belvedere-sur-la-dordogne-et-via-ferrata-des-8-ans/ | Jardins de Marqueyssac en famille: buis taillés, belvédère sur la Dordogne et via ferrata, âge et taille à confirmer | voyages | Vézac, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/grignan-montelimar-suze-la-rousse-les-trois-chateaux-de-la-drome-en-famille-sans-payer-plein-tarif-a-chaque-fois/ | Grignan, Montélimar, Suze-la-Rousse: les trois châteaux de la Drôme en famille sans payer plein tarif à chaque fois | bons-plans | Drôme, Auvergne-Rhône-Alpes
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

### Historique Radar lié

- refresh | /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | 2026-12-27T18:22:01.199Z
- refresh | /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | 2026-12-27T03:22:12.862Z
- refresh | /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | 2026-12-26T20:22:19.606Z
- refresh | /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | 2026-12-26T01:22:15.010Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-12-25T13:22:03.443Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | 2026-12-16T16:34:43.635Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-12-16T13:46:25.456Z
- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | 2026-11-14T15:26:52.936Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/evenements/noel-2026-a-chenonceau-quel-jour-decouvrir-les-decors-en-famille/ | 2026-11-13T22:32:33.388Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20270101-0413-les-lieux-d-accueil-enfants-parents-laep-dans-le-doubs-ou-jouer-echang
- HEAD: publication: phase 2 20270101-0413-les-lieux-d-accueil-enfants-parents-laep-dans-le-doubs-ou-jouer-echang

---
category: "parentalite"
title: "LAEP dans le Doubs: ces lieux gratuits où venir jouer avec son enfant de moins de 6 ans, sans rendez-vous"
subtitle: "Ni crèche, ni mode de garde: un accueil libre pour jouer, rencontrer d'autres enfants et échanger entre parents"
summary: "Gratuits, sans inscription et anonymes, les LAEP du Doubs accueillent les moins de 6 ans et leurs parents pour jouer et échanger."
keywords:
  - "LAEP Doubs"
  - "lieu d'accueil enfants parents"
  - "parentalité Besançon"
location:
  department: "Doubs"
  region: "Bourgogne-Franche-Comté"
reviewAt: "2027-06-30"
sources:
  - title: "Caf, Lieu d'accueil enfants-parents (Laep)"
    url: "https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep"
  - title: "Ville de Montbéliard, règlement intérieur du pôle parentalité-animation La Marelle"
    url: "https://www.montbeliard.fr/content/uploads/2024/10/Mise_en_place_reglement_interieur_applicable_a_la_Marelle.pdf"
  - title: "Communauté de communes des Portes du Haut-Doubs, guide famille"
    url: "https://www.portes-haut-doubs.com/sites/portes-haut-doubs.com/files/_ccphd-guide_famille_sagrandit-a5-web.pdf"
  - title: "Mission Locale de Besançon, dépliant parentalité février 2026"
    url: "https://www.missionlocale-besancon.fr/wp-content/uploads/2026/01/Depliant-Parentalite-Fevrier-2026.pdf"
  - title: "Commune d'École-Valentin, flyer LAEP 1 2 3 Soleil"
    url: "https://www.ecole-valentin.fr/content/uploads/2026/01/Flyer-LAEP.pdf"
---

Vous pouvez y entrer un matin, rester le temps que votre enfant en a envie, repartir sans avoir rempli de dossier. Un lieu d'accueil enfants-parents, ou LAEP, est un espace de jeu pour les enfants de moins de 6 ans accompagnés d'un parent ou d'un adulte familier, et un lieu de parole pour les adultes. Dans le Doubs, on en trouve à Besançon, à Montbéliard, autour de Valdahon et à École-Valentin, sous des formes très différentes.

## Ce qui se passe vraiment dans un LAEP

L'enfant joue librement, avec des jeux adaptés à son âge, et rencontre d'autres enfants sans être séparé de l'adulte qui l'accompagne. Le parent reste présent tout le temps: ce n'est pas un mode de garde, personne ne confie son enfant pour partir faire autre chose.

Des accueillants formés à l'écoute sont là pour recevoir les familles, sans jugement et sans dossier. Ce qui se dit sur place reste confidentiel. Pour beaucoup d'enfants, c'est une première expérience de vie en petit groupe, utile pour préparer en douceur les premières séparations, comme l'entrée à la crèche ou à l'école maternelle. Pour les parents, c'est aussi un moyen de rompre l'isolement des premiers mois, d'échanger sur le sommeil, l'alimentation ou les colères, avec d'autres parents qui vivent la même période.

La [Caf présente les LAEP](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep) comme des espaces conviviaux, anonymes, confidentiels, gratuits et sans inscription, ouverts aux enfants de moins de 6 ans et aux futurs parents. L'accès est libre pendant les horaires d'ouverture, sans limite de durée imposée sur place. Dans la plupart des lieux, l'accueil est gratuit; une participation symbolique peut parfois être demandée, par exemple pour un goûter ou une adhésion associative en cas de fréquentation régulière. Elle renvoie vers monenfant.fr pour repérer un lieu près de chez soi et vérifier ses horaires à jour.

## Ne pas confondre avec une crèche, un relais ou une ludothèque

La crèche accueille l'enfant sans son parent, sur inscription, avec une place attribuée et un tarif. Le LAEP fait l'inverse: pas de place à demander, pas d'engagement, et l'adulte reste.

Le relais petite enfance informe sur les modes de garde et accompagne surtout les parents employeurs et les assistantes maternelles, même s'il propose aussi des temps d'éveil. Le LAEP n'oriente pas vers un mode de garde et ne gère aucune liste d'attente.

La ludothèque prête des jeux et accueille tous les publics, souvent au delà de 6 ans. Un LAEP peut partager un lieu avec elle, mais son accueil vise spécifiquement les moins de 6 ans accompagnés, avec des accueillants dédiés à ce temps parent enfant.

## À Besançon, un réseau de quartiers

À Besançon, les Espaces Parent Enfant fonctionnent dans plusieurs quartiers, dont Montrapon, Planoise et la Grette, avec aussi un accueil lié à la ludothèque de Palente. Le principe reste le même d'un quartier à l'autre: venir sans rendez-vous pendant les créneaux d'ouverture, jouer sur place et échanger avec les accueillants et les autres familles.

Les jours et horaires changent selon le lieu et la période, notamment pendant les vacances scolaires. Le [dépliant parentalité de la Mission Locale de Besançon](https://www.missionlocale-besancon.fr/wp-content/uploads/2026/01/Depliant-Parentalite-Fevrier-2026.pdf) récapitule les adresses et les créneaux par quartier: c'est le document à consulter avant de se déplacer, plutôt que de se fier à un horaire noté plusieurs mois plus tôt.

## À Montbéliard, La Marelle réunit LAEP et ludothèque

À Montbéliard, le pôle parentalité et animation La Marelle réunit sur un même site un LAEP pour les enfants de moins de 6 ans et leurs parents, et une ludothèque ouverte à tous les publics. La structure est née en 2017 du rapprochement entre l'ancien lieu d'accueil La Courte Échelle et la ludothèque.

Le [règlement intérieur publié par la Ville de Montbéliard](https://www.montbeliard.fr/content/uploads/2024/10/Mise_en_place_reglement_interieur_applicable_a_la_Marelle.pdf) décrit La Marelle comme un espace de rencontre où l'enfant peut vivre un premier lieu de sociabilité, et où les parents trouvent des jeux sur place, des ateliers parent enfant, ainsi que le prêt de livres et de jeux selon les conditions de la structure. C'est un bon exemple de la frontière à comprendre: le même bâtiment, mais deux usages. Le temps LAEP concerne les moins de 6 ans accompagnés; la ludothèque, elle, continue après 6 ans.

## Dans les Portes du Haut-Doubs, un LAEP qui se déplace

En zone rurale, le lieu ne peut pas toujours être à quelques rues. La communauté de communes des Portes du Haut-Doubs a donc choisi un LAEP itinérant, « Bulle d'air », qui tourne entre plusieurs communes du territoire autour de Valdahon, notamment Loray, Vercel, Étalans et Les Premiers Sapins selon le calendrier en cours.

Le [guide famille des Portes du Haut-Doubs](https://www.portes-haut-doubs.com/sites/portes-haut-doubs.com/files/_ccphd-guide_famille_sagrandit-a5-web.pdf) le présente comme un espace convivial et ludique pour les enfants de 0 à 6 ans accompagnés d'un parent, en accès libre et sans inscription, quel que soit le lieu d'habitation. Il sert, selon la même source, à préparer les premières séparations, socialiser l'enfant en douceur, partager des moments de jeu et échanger sur ses préoccupations de parent, dans un cadre sans jugement. Le service est basé à Valdahon et joignable au 07 86 80 03 37 et à laep@portes-haut-doubs.fr. Pour un lieu itinérant, vérifier la commune et le créneau de la semaine est indispensable avant de partir.

## À École-Valentin, « 1 2 3 Soleil » le mercredi matin

À École-Valentin, aux portes de Besançon, l'accueil « 1 2 3 Soleil » est porté par l'Antenne Petite Enfance, association créée en 1984 qui propose un espace d'accueil, de rencontres et d'accompagnement des enfants et des familles.

Le [flyer publié par la commune d'École-Valentin](https://www.ecole-valentin.fr/content/uploads/2026/01/Flyer-LAEP.pdf) annonce un accès libre et gratuit pour les enfants de 0 à 6 ans, les mercredis de 9 h à 12 h au centre d'activités et de loisirs, 1 rue de Franche-Comté, mais seulement certains mercredis selon un calendrier publié à l'avance. Là encore, la date précise se vérifie sur le calendrier en cours avant de se déplacer.

## Comment trouver le lieu le plus proche et oser y aller

Le plus simple est de partir de monenfant.fr, cité par la Caf, ou du service petite enfance de votre commune ou intercommunalité, puis de confirmer trois points: l'âge accueilli sur place, car certains lieux s'arrêtent à 4 ans; le jour et l'horaire de la semaine en cours, surtout pour les accueils itinérants ou bimensuels; et l'éventuelle participation demandée sur place.

Pour une première visite, rien de particulier n'est à préparer. Venez pendant un créneau d'ouverture, avec votre enfant, et restez le temps qui vous convient. Si l'enfant est fatigué au bout de vingt minutes, repartir est normal. Si au contraire il s'installe dans le jeu et que la discussion s'engage avec d'autres parents, c'est exactement à cela que le lieu sert.


### Publication en cours

- Branche: automation/publication-region-20270101-0254-abbaye-royale-de-fontevraud-en-famille-visiter-la-cite-monastique-et-l
- HEAD: publication: phase 3 region-20270101-0254-abbaye-royale-de-fontevraud-en-famille-visiter-la-cite-monastique-et-l

---
category: "sorties"
title: "Abbaye royale de Fontevraud en famille: gisants des Plantagenêt, cuisines romanes et musée d'Art moderne"
subtitle: "Une demi-journée de visite dans la plus vaste cité monastique d'Europe, à 15 minutes de Saumur"
summary: "Gisants des Plantagenêt, cuisines romanes et musée d'Art moderne à Fontevraud: durée, billets, jours à éviter et conseils avec des enfants."
keywords:
  - "Abbaye royale de Fontevraud en famille"
  - "Fontevraud avec des enfants"
  - "gisants des Plantagenêt"
location:
  city: "Fontevraud-l'Abbaye"
  department: "Maine-et-Loire"
  region: "Pays de la Loire"
reviewAt: "2027-05-21"
sources:
  - title: "Fontevraud, Informations pratiques"
    url: "https://www.fontevraud.fr/informations-pratiques/"
  - title: "Fontevraud, Henri II Plantagenêt, roi d'Angleterre et figure historique incontournable"
    url: "https://www.fontevraud.fr/henri-ii-plantagenet-roi-dangleterre-et-figure-historique-incontournable/"
  - title: "Fontevraud, Museum of Modern Art"
    url: "https://www.fontevraud.fr/en/fontevraud-museum-of-modern-art/"
  - title: "Fontevraud, Hotel of Fontevraud L'Ermitage"
    url: "https://www.fontevraud.fr/en/fontevraud-lermitage/hotel-of-fontevraud-lermitage/"
---

À Fontevraud-l'Abbaye, en Maine-et-Loire, à 15 minutes de route de Saumur, on ne visite pas une simple église. Le site officiel présente Fontevraud comme la plus vaste cité monastique d'Europe: une église abbatiale, un cloître, des cuisines romanes, des jardins, et, dans la même enceinte, un musée d'Art moderne ouvert en 2021. Pour une famille, l'intérêt est là: on peut tenir une vraie demi-journée sans courir, à condition de choisir le bon jour, le bon billet et un ordre de visite adapté à l'âge des enfants.

Le site recommande 3 heures de visite. Ce n'est pas un chiffre gonflé. Entre l'abbatiale, le cloître et les cuisines, puis le musée si vous le prenez, une visite écourtée laisse surtout un goût d'inachevé.

## Ce que l'on voit vraiment, dans un ordre qui marche avec des enfants

Commencez par l'église abbatiale, tant que les enfants sont frais. C'est là que reposent les gisants polychromes des Plantagenêt: Henri II, son épouse Aliénor d'Aquitaine, leur fils Richard Coeur de Lion et Isabelle d'Angoulême, épouse de Jean sans Terre. Le [récit officiel consacré à Henri II](https://www.fontevraud.fr/henri-ii-plantagenet-roi-dangleterre-et-figure-historique-incontournable/) rappelle que Fontevraud est devenue, sous l'impulsion d'Aliénor, la nécropole dynastique des Plantagenêt, un peu comme Saint-Denis pour les rois de France. Pour un enfant qui a déjà croisé Richard Coeur de Lion dans un livre ou un film, mettre un lieu et des statues couchées en pierre peinte sur ces noms change tout. Aliénor, elle, est représentée un livre à la main, détail facile à faire chercher aux plus jeunes.

Gardez ensuite les cuisines romanes pour le moment où l'attention baisse. Leur forme surprend même sans connaissances en histoire: un bâtiment de pierre pensé pour nourrir une grande communauté, avec ses cheminées multiples. C'est concret, on imagine les feux, les marmites et le travail, là où une salle capitulaire parle moins spontanément à un enfant de 7 ans.

Le cloître et les grandes salles conventuelles servent de respiration entre les deux. On y marche, on y regarde les volumes, on ne cherche pas à tout lire. Avec un petit enfant, c'est aussi le moment de la pause, avant de décider si le musée vaut le coup pour votre famille, ce jour-là.

## Le musée d'Art moderne: le vrai choix de la visite

Le musée est installé dans l'ancienne Fannerie, à l'entrée du site, dans la cour d'honneur. Il présente la collection donnée par Martine et Léon Cligman: plus d'une centaine de peintures des XIXe et XXe siècles, près de 300 dessins, des sculptures, 88 verreries de Maurice Marinot et des objets antiques et extra-européens. Parmi les artistes, Toulouse-Lautrec, Camille Corot, Robert Delaunay, Juan Gris, Georges Rouault, Chaïm Soutine ou Bernard Buffet, et un ensemble remarqué de 14 oeuvres de Germaine Richier. La [présentation officielle du musée](https://www.fontevraud.fr/en/fontevraud-museum-of-modern-art/) insiste sur ce mélange: peintures, dessins, sculptures, verreries et objets sont présentés ensemble, plutôt que rangés sagement par époque.

En pratique, avec un adolescent ou un enfant déjà curieux d'images, le musée prolonge bien la visite et évite l'impression d'un lieu tourné uniquement vers le Moyen Âge. Avec un enfant de moins de 6 ans fatigué après l'abbaye, il peut au contraire être la partie de trop. Tranchez avant d'entrer, pas au milieu: c'est ce choix qui commande le billet.

Attention sur place: les sacs, la nourriture et les boissons sont interdits dans le musée. Des casiers sont à disposition à l'entrée de l'abbaye.

## Quel billet prendre

La page [Informations pratiques de Fontevraud](https://www.fontevraud.fr/informations-pratiques/) juxtapose plusieurs périodes, avec des grilles différentes selon la saison. Il faut donc lire la grille qui correspond à votre date, et non un tarif unique valable toute l'année.

Dans la grille basse affichée, l'abbaye seule est à 13 euros en plein tarif, le musée seul à 8 euros en plein tarif et 5 euros en tarif réduit, et le billet combiné abbaye et musée à 17 euros en plein tarif et 10,50 euros en tarif réduit. Les grilles des périodes suivantes montent ensuite: 17 euros en plein tarif et 13 euros en tarif réduit pour le billet d'entrée, puis 19,50 euros en plein tarif et 15 euros en tarif réduit en haute saison. Le billet est échangeable mais non remboursable.

La gratuité la plus utile pour une famille est claire dans la grille: les enfants de moins de 12 ans entrent gratuitement. D'autres gratuités et réductions existent selon les périodes et les situations, par exemple pour les jeunes et les étudiants, les demandeurs d'emploi ou les visiteurs venus en mobilité douce, mais les listes varient d'une période à l'autre sur la page officielle. Si vos enfants ont entre 12 et 18 ans, vérifiez ce point précis pour votre date avant de partir, plutôt que de le découvrir à la billetterie.

Le calcul utile est simple: si vous êtes sûrs de faire le musée, le combiné coûte moins cher que l'abbaye et le musée pris séparément. Si vous hésitez pour de jeunes enfants, l'abbaye seule suffit largement pour une première découverte.

La visite guidée de l'abbaye dure 1 heure à 1 heure 15 et coûte 5 euros en supplément dans la grille basse, le supplément pouvant passer à 8 euros pour une formule combinée dans les grilles suivantes. Elle a du sens avec des enfants à partir de 8 ou 10 ans, qui accrochent mieux à une histoire racontée qu'à des panneaux. Avec des plus petits, la visite libre, à votre rythme, reste plus confortable.

## Jour et heure: les deux pièges à éviter

Premier piège, le mardi. Pendant les vacances de Noël, le site est ouvert tous les jours, mais sur la période qui suit, l'abbaye et le musée ferment le mardi, avec un horaire de 10 heures à 18 heures les autres jours. Le site est aussi fermé le 1er janvier, comme il l'était le 25 décembre.

Deuxième piège, l'arrivée tardive. L'achat des billets et l'entrée ne sont plus possibles une heure avant la fermeture. Pour une visite recommandée de 3 heures, arriver en milieu de matinée ou en tout début d'après-midi laisse la marge nécessaire, surtout si vous ajoutez le musée. En hiver, quand les jardins ne sont pas l'attraction principale, la visite reste intéressante: l'essentiel de ce que l'on vient voir, abbatiale, cloître, cuisines et musée, est en intérieur ou en espaces couverts.

## Venir et se repérer sur place

En voiture, le site officiel donne 15 minutes depuis Saumur, 55 minutes depuis Tours, 1 heure depuis Angers, 1 heure 55 depuis Nantes et 3 heures 15 depuis Paris. Des bornes de recharge sont signalées sur le parking de la place du 8 mai 1945, dans le village.

Sans voiture, l'accès passe par Saumur, en train puis en bus avec le réseau Ogalo depuis Saumur. Bon point pour le budget: venir en train, en bus, à vélo ou en covoiturage peut ouvrir droit au tarif réduit sur présentation d'un justificatif, selon les conditions affichées sur la page pratique. Des stationnements vélos et des consignes à bagages sont prévus.

Sur place, des tables à langer sont signalées. L'accessibilité demande en revanche d'anticiper: le musée et l'hôtel sont accessibles aux personnes à mobilité réduite, mais l'abbaye ne l'est que partiellement. Un fauteuil roulant peut être prêté sur réservation, et des livrets d'aide à la visite en facile à lire et à comprendre sont disponibles sur demande. Les animaux de compagnie ne sont pas admis, hors chiens guides et d'assistance.

## Prolonger en week-end dans le Saumurois

Fontevraud se combine bien avec une journée dans le secteur de Saumur, sans multiplier les kilomètres avec des enfants. L'idée raisonnable est de consacrer une demi-journée pleine à Fontevraud, puis de garder le reste pour Saumur ou pour un autre château du secteur, plutôt que d'enchaîner deux grandes visites patrimoniales le même jour.

Pour ceux qui veulent transformer la sortie en week-end, l'hôtel Fontevraud L'Ermitage est installé dans le prieuré Saint-Lazare, dans l'enceinte même de l'abbaye. Il propose un Duplex familial pour 4 personnes au maximum. Détail qui compte vraiment pour les hôtes: l'entrée de l'abbaye leur est offerte avec le séjour et le site leur reste accessible jusqu'à 0 h 30, ce qui permet de revoir l'abbatiale le soir, au calme. L'accès au musée, lui, n'est pas inclus pour les hôtes et s'achète à la billetterie. C'est une option coûteuse par nature, à réserver aux familles qui veulent ce moment du soir, pas un simple hébergement de passage. Vous pouvez [vérifier le Duplex familial de Fontevraud L'Ermitage et ses conditions pour vos dates](https://www.hotels.com/ho486172/fontevraud-l-hotel-fontevraud-l-abbaye-france/) avant de décider, les tarifs et les conditions d'annulation se confirmant à la réservation.

Au final, Fontevraud convient particulièrement aux familles avec des enfants à partir de 7 ou 8 ans, capables de profiter des gisants et des cuisines, et aux parents qui cherchent une grande visite patrimoniale qui ne se résume pas à un château de plus. Avec un tout-petit, la visite reste possible en poussette sur une partie du site, mais prévoyez plus court, ciblez l'abbatiale et les cuisines, et gardez le musée pour une prochaine fois.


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
