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
- /articles/sorties/chateau-de-coraboeuf-en-famille-un-donjon-un-parc-et-une-visite-libre-a-petit-prix-pres-de-beaune/ | Château de Corabœuf en famille: un donjon, un parc et une visite libre à petit prix près de Beaune | sorties | Val-Mont, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/deux-phares-a-gravir-a-penmarc-h-en-famille-eckmuhl-et-le-vieux-phare/ | Deux phares à gravir à Penmarc'h en famille: Eckmühl et le Vieux Phare | sorties | Penmarc'h, Finistère, Bretagne
- /articles/activites/croisiere-sur-la-saone-a-lyon-en-famille-cap-presqu-ile-ou-cap-ile-barbe-que-choisir/ | Croisière sur la Saône à Lyon en famille: Cap Presqu'île ou Cap Île Barbe, que choisir ? | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/cuisine/cresson-de-l-oise-le-legume-d-hiver-a-cuisiner-en-famille-de-la-soupe-au-beurre-compose/ | Cresson de l'Oise: le légume d'hiver à cuisiner en famille, de la soupe au beurre composé | cuisine | Oise, Hauts-de-France
- /articles/voyages/briancon-en-famille-en-hiver-la-cite-vauban-sous-la-neige-entre-visites-guidees-raquettes-et-ski-a-serre-chevalier/ | Briançon en famille en hiver: la Cité Vauban sous la neige, entre visites guidées, raquettes et ski à Serre Chevalier | voyages | Briançon, Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/parentalite/laep-dans-le-doubs-ces-lieux-gratuits-ou-venir-jouer-avec-son-enfant-de-moins-de-6-ans-sans-rendez-vous/ | LAEP dans le Doubs: ces lieux gratuits où venir jouer avec son enfant de moins de 6 ans, sans rendez-vous | parentalite | Doubs, Bourgogne-Franche-Comté
- /articles/sorties/abbaye-royale-de-fontevraud-en-famille-gisants-des-plantagenet-cuisines-romanes-et-musee-d-art-moderne/ | Abbaye royale de Fontevraud en famille: gisants des Plantagenêt, cuisines romanes et musée d'Art moderne | sorties | Fontevraud-l'Abbaye, Maine-et-Loire, Pays de la Loire
- /articles/cuisine/halles-du-boulingrin-a-reims-en-famille-quel-jour-venir-et-quoi-rapporter-pour-cuisiner/ | Halles du Boulingrin à Reims en famille: quel jour venir et quoi rapporter pour cuisiner | cuisine | Reims, Marne, Grand Est
- /articles/activites/arenes-de-nimes-en-famille-l-amphitheatre-a-hauteur-d-enfant-des-gradins-a-la-maison-carree/ | Arènes de Nîmes en famille: l'amphithéâtre à hauteur d'enfant, des gradins à la Maison Carrée | activites | Nîmes, Gard, Occitanie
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

- Branche: automation/publication-region-20270101-1854-dinan-en-famille-une-journee-dans-la-cite-medievale-entre-remparts-rue
- HEAD: publication: phase 4 region-20270101-1854-dinan-en-famille-une-journee-dans-la-cite-medievale-entre-remparts-rue

---
category: "sorties"
title: "Dinan en famille: remparts, Jerzual et visite immersive au XVe siècle dès 8 ans"
subtitle: "Une journée dans la cité médiévale des Côtes-d'Armor, du château au port sur la Rance"
summary: "Une journée à Dinan avec des enfants: remparts, rue du Jerzual jusqu'au port, château saisonnier et visite immersive dès 8 ans."
keywords:
  - "Dinan en famille"
  - "visiter Dinan avec des enfants"
  - "rue du Jerzual"
  - "château de Dinan"
location:
  city: "Dinan"
  department: "Côtes-d'Armor"
  region: "Bretagne"
reviewAt: "2027-04-01"
sources:
  - title: "Office de tourisme Dinan-Cap Fréhel, page du château de Dinan"
    url: "https://www.dinan-capfrehel.com/en/our-essentials/dinan-castle/"
  - title: "Office de tourisme Dinan-Cap Fréhel, brochure groupes 2026-2027"
    url: "https://www.dinan-capfrehel.com/wp-content/uploads/2026/01/brochure-groupes-2026-2027-dinan-cap-frehel-tourisme.pdf"
  - title: "GetYourGuide, visite immersive au XVe siècle à Dinan"
    url: "https://www.getyourguide.com/en-gb/dinan-l148723/immerse-yourself-in-the-15th-century-in-dinan-t476506/"
  - title: "GetYourGuide, activités à Dinan"
    url: "https://www.getyourguide.com/en-gb/dinan-l148723/"
  - title: "Accor, Mercure Dinan Port Le Jerzual"
    url: "https://all.accor.com/hotel/A011/index.fr.shtml"
---

Dinan se visite comme un livre d'images, à condition d'y aller dans le bon sens. La cité médiévale des Côtes-d'Armor domine la Rance de 75 mètres, ceinte de remparts, et tout y est proche: le château, les maisons à pans de bois, la rue pavée qui descend au port. Avec des enfants, le piège n'est pas la distance, c'est la pente. Une journée bien construite descend plus qu'elle ne monte, et garde les visites payantes pour le moment où elles ont vraiment du sens.

## Commencer en haut, près du château

Le point de départ le plus simple est le haut de la ville, près du château. Trois parkings payants sont signalés par [l'office de tourisme Dinan-Cap Fréhel](https://www.dinan-capfrehel.com/en/our-essentials/dinan-castle/): DuGuesclin à 110 mètres, Centre Historique à 500 mètres et Hôtel de Ville à 650 mètres. Dinan se situe à environ 45 minutes de route de Saint-Malo comme de Rennes, ce qui en fait une excursion facile depuis les deux villes.

De là, un premier tour dans la vieille ville donne le ton: places bordées de maisons anciennes, basilique Saint-Sauveur, où repose le cœur de Bertrand du Guesclin, et jardin Anglais, une pause verte bienvenue avant d'attaquer les pavés. Les enfants repèrent vite ce qui fera la journée: des tours, des portes, des escaliers partout.

## Les remparts, la balade qui structure la journée

L'enceinte de Dinan court sur environ 2,7 kilomètres, avec 10 tours et 4 portes conservées, selon la [brochure de l'office de tourisme](https://www.dinan-capfrehel.com/wp-content/uploads/2026/01/brochure-groupes-2026-2027-dinan-cap-frehel-tourisme.pdf). Inutile de vouloir tout faire avec de jeunes enfants: choisissez un tronçon, par exemple du côté de la porte Saint-Malo, et gardez le reste pour une autre visite.

Le circuit des remparts proposé par l'office dure environ 2 heures, celui du Vieux Dinan entre 1 h 30 et 2 heures. En famille, comptez plutôt des morceaux de 30 à 45 minutes entrecoupés de pauses. La balade est libre et gratuite, et les points de vue sur la Rance et les toits de la ville suffisent souvent à occuper les enfants, à condition de prévoir de bonnes chaussures: les pavés et les escaliers sont nombreux.

## Descendre le Jerzual plutôt que le remonter

La rue du Jerzual est la rue emblème de Dinan. Artère médiévale, elle relie la ville haute au port, prolongée par la rue du Petit-Fort. Elle descend de 75 mètres, par endroits très raide, entre ateliers d'artisans d'art et maisons anciennes. La descendre est un plaisir; la remonter avec un enfant fatigué et une poussette l'est beaucoup moins.

Deux conseils pratiques. D'abord, faites la descente le matin ou en début d'après-midi, quand les jambes sont fraîches, et prévoyez la remontée par petites étapes, ou en acceptant qu'elle prenne du temps. Ensuite, pour un bébé, le porte-bébé est nettement plus adapté que la poussette: pavés irréguliers et pente forte rendent la poussette pénible dans les deux sens. En bas, le port offre la récompense: quais tranquilles au bord de la Rance, terrasses, et la vue sur le viaduc et la ville haute d'où l'on vient de descendre.

## La visite immersive: le XVe siècle raconté aux enfants dès 8 ans

Si vous ne réservez qu'une activité, c'est celle-ci qui donne un fil à la journée. La [visite guidée immersive « Immerse yourself in the 15th century in Dinan »](https://www.getyourguide.com/en-gb/dinan-l148723/immerse-yourself-in-the-15th-century-in-dinan-t476506/) fait découvrir la ville et ses remparts avec Barbe, fille de maître maçon, en tenue d'époque. Elle explique comment on construisait les remparts et les maisons au XVe siècle, montre les techniques et les outils, et passe par les abords de la tour ducale, les petites douves, la place Saint-Sauveur et la basilique.

La visite se fait en français et elle est adaptée aux enfants dès 8 ans. En dessous de cet âge, l'attention risque de décrocher: la visite comporte des temps d'écoute debout. La fiche affiche une note de 4,75 sur 5 sur 25 avis, et les prochaines dates sont ponctuelles, la suivante étant affichée au 7 février 2027 au moment de notre vérification: réservez en amont plutôt que d'espérer une place sur place.

Pour les plus grands, un escape game extérieur, « Medieval Investigation », se joue par équipe de 1 à 4 personnes, en environ 2 h 30 à 3 heures, au départ de la place Duguesclin. Il est accessible dès 12 ans accompagné d'un adulte. C'est une bonne option pour des adolescents qui trouveraient la balade libre trop sage.

## Le château: très bien, mais pas toute l'année

Le château de Dinan, donjon construit dans les années 1380 pour le duc Jean IV, se visite en 1 heure à 1 h 30 selon l'office de tourisme. Le parcours traverse la tour d'artillerie et son arsenal, le souterrain dit de Mercoeur, puis les niveaux de la tour ducale: cuisine, salle de banquet, chambres, jusqu'à la terrasse panoramique. Les enfants peuvent y essayer casques, gantelets et armes d'époque, et une enquête autour du meurtre de Jean de Beaumanoir anime la visite.

Les tarifs affichés sont de 8 euros par adulte, 5 euros en tarif réduit, notamment pour les moins de 18 ans, et gratuit pour les enfants de moins de 6 ans. L'office prévient: le château compte de nombreux escaliers, prévoyez de bonnes chaussures et une forme correcte. Là aussi, la poussette n'est pas l'alliée idéale.

Le point à retenir avant de partir: le château n'ouvre pas toute l'année. Sa saison 2026 s'est achevée le 3 janvier 2027 et, à notre vérification, les dates de réouverture au printemps n'étaient pas encore publiées. En plein hiver, ne le mettez donc pas au programme sans avoir vérifié son calendrier. La tour de l'Horloge, beffroi de la fin du XVe siècle, suit la même logique saisonnière: elle se contemple depuis la rue hors saison. Ce n'est pas un problème pour la journée: remparts, Jerzual, port et visite immersive, quand elle est programmée, suffisent largement.

## Prolonger en week-end au bord du port

Dinan mérite mieux qu'un aller-retour pressé, surtout si vous voulez refaire le Jerzual au calme le matin. Au port, côté Lanvallay, le [Mercure Dinan Port Le Jerzual](https://fr.trip.com/hotels/dinan-hotel-detail-2535690/htel-mercure-dinan-port-le-jerzual/) convient bien à ce prolongement: 26 rue du Quai du Talard, 52 chambres, chambres Privilège avec canapé-lit, chambres communicantes, parking privé gratuit et piscine extérieure chauffée en saison, de début avril à début octobre. Les prix et disponibilités se vérifient au moment de la réservation.

Le lendemain, la balade le long de la Rance vers Léhon, son abbaye et ses jardins, prolonge la journée sans reprendre la voiture. Et si vos enfants ont plus de 8 ans, gardez la visite immersive pour ce deuxième jour: ils auront déjà vu les lieux libres, et les explications de Barbe prendront tout leur sens.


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
