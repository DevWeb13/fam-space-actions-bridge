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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
  "generatedAt": "2026-12-23T01:22:45.054Z",
  "dataThrough": "2026-12-21",
  "from": "2026-11-24",
  "refresh": [
    {
      "url": "/articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/",
      "title": "À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents",
      "category": "sorties",
      "publishedAt": "2026-12-10T11:09:00+01:00",
      "location": {
        "city": "San-Nicolao",
        "department": "Haute-Corse",
        "region": "Corse"
      },
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 32,
      "recentImpressions": 4,
      "score": 84,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.077,
      "focusQueries": [
        "accrobranche moriani",
        "accrobranche haute-corse",
        "parc aventure moriani",
        "accrobranche haute corse",
        "accrobranche bastia"
      ]
    },
    {
      "url": "/articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/",
      "title": "Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses",
      "category": "cuisine",
      "publishedAt": "2026-08-21T15:09:08+02:00",
      "location": {
        "city": "Moissac",
        "department": "Tarn-et-Garonne",
        "region": "Occitanie"
      },
      "ageDays": 124,
      "rapidDrop": true,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-18",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 23,
      "recentImpressions": 0,
      "score": 69,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "moissac",
        "chocolatier moissac",
        "moissac aujourd'hui",
        "moissac centre ville",
        "moissac magasin"
      ]
    },
    {
      "url": "/articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/",
      "title": "Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit?",
      "category": "parentalite",
      "publishedAt": "2026-12-05T09:03:44+01:00",
      "location": {
        "city": "",
        "department": "Eure-et-Loir",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-10",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 32,
      "recentImpressions": 11,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.667,
      "focusQueries": [
        "laep dreux",
        "laep chartres",
        "maison des enfants",
        "lieu parent enfant"
      ]
    },
    {
      "url": "/articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/",
      "title": "Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial",
      "category": "parentalite",
      "publishedAt": "2026-12-01T03:06:21+01:00",
      "location": {
        "city": "Mulhouse",
        "department": "Haut-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 22,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 32,
      "recentImpressions": 11,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.2,
      "focusQueries": [
        "maison pour les parents mulhouse",
        "maison des parents mulhouse",
        "maison de la parentalité",
        "oui les deux svp",
        "расскажи про первый вариант"
      ]
    },
    {
      "url": "/articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/",
      "title": "Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles",
      "category": "vie-pratique",
      "publishedAt": "2026-09-02T22:01:45+02:00",
      "location": {
        "city": "Albi",
        "department": "Tarn",
        "region": "Occitanie"
      },
      "ageDays": 112,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 31,
      "recentImpressions": 10,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 31 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.182,
      "focusQueries": [
        "boutique lio albi",
        "lio 703",
        "tarn bus 703 horaires 2026",
        "703 albi castres",
        "bus lio 703 horaires"
      ]
    },
    {
      "url": "/articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/",
      "title": "Visiter le Théâtre antique d’Orange en famille",
      "category": "voyages",
      "publishedAt": "2026-11-27T20:15:01+01:00",
      "location": {
        "city": "Orange",
        "department": "Vaucluse",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 26,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-21",
      "peakImpressions": 20,
      "recentImpressions": 4,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 20 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Théâtre antique d’Orange en famille",
        "visite romaine avec enfants",
        "Orange en hiver"
      ]
    },
    {
      "url": "/articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/",
      "title": "Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ?",
      "category": "cuisine",
      "publishedAt": "2026-11-09T02:03:08+01:00",
      "location": {
        "city": "Sarlat-la-Canéda",
        "department": "Dordogne",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 44,
      "rapidDrop": false,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 315,
      "recentImpressions": 112,
      "score": 203,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Fête de la Truffe Sarlat 2027",
        "Sarlat en famille janvier",
        "truffe noire du Périgord"
      ]
    },
    {
      "url": "/articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/",
      "title": "Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons",
      "category": "cuisine",
      "publishedAt": "2026-11-05T18:00:52+01:00",
      "location": {
        "city": "",
        "department": "Vendée",
        "region": "Pays de la Loire"
      },
      "ageDays": 48,
      "rapidDrop": false,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-11",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 348,
      "recentImpressions": 173,
      "score": 175,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "mogettes de Vendée en famille",
        "cuisson mogettes sèches",
        "recettes mogettes"
      ]
    },
    {
      "url": "/articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/",
      "title": "Médiévales de Provins 2027 en famille: dates, billets et conseils",
      "category": "evenements",
      "publishedAt": "2026-11-28T22:58:03+01:00",
      "location": {
        "city": "Provins",
        "department": "Seine-et-Marne",
        "region": "Île-de-France"
      },
      "ageDays": 25,
      "rapidDrop": false,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 621,
      "recentImpressions": 468,
      "score": 153,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Médiévales de Provins 2027 en famille",
        "fête médiévale Provins 2027",
        "sortie enfants Seine-et-Marne mai 2027"
      ]
    },
    {
      "url": "/articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/",
      "title": "ÉduConnect parents: activer son compte et retrouver ses enfants",
      "category": "parentalite",
      "publishedAt": "2026-09-12T20:02:41+02:00",
      "ageDays": 102,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 170,
      "recentImpressions": 19,
      "score": 151,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "EduConnect parents",
        "Scolarité Services"
      ]
    },
    {
      "url": "/articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/",
      "title": "Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille",
      "category": "evenements",
      "publishedAt": "2026-10-24T19:30:32.602Z",
      "location": {
        "city": "Thoiry",
        "department": "Yvelines",
        "region": "Île-de-France"
      },
      "ageDays": 60,
      "rapidDrop": false,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 331,
      "recentImpressions": 217,
      "score": 149,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Thoiry Lumières Sauvages 2026 2027",
        "Thoiry Pachamama tarifs enfants",
        "billet soirée ou journée Thoiry"
      ]
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "publishedAt": "2026-12-02T18:01:03+01:00",
      "location": {
        "city": "Dunkerque",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 21,
      "rapidDrop": false,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 862,
      "recentImpressions": 741,
      "score": 121,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "gaufres sèches de Dunkerque",
        "recette gaufres dunkerquoises sans alcool",
        "gaufres d'étrennes du Nord"
      ]
    },
    {
      "url": "/articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/",
      "title": "Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates",
      "category": "vie-pratique",
      "publishedAt": "2026-09-28T09:22:04+02:00",
      "location": {
        "city": "Toulouse",
        "department": "Haute-Garonne",
        "region": "Occitanie"
      },
      "ageDays": 86,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 291,
      "recentImpressions": 170,
      "score": 121,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "aide restauration scolaire Haute-Garonne",
        "aide cantine collège Haute-Garonne",
        "ARS Haute-Garonne 2026-2027"
      ]
    },
    {
      "url": "/articles/voyages/futuroscope-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/",
      "title": "Futuroscope en famille: 1, 2 ou 3 jours, hôtel et budget 2026",
      "category": "voyages",
      "publishedAt": "2026-07-30T16:51:04+02:00",
      "location": {
        "city": "Chasseneuil-du-Poitou",
        "department": "Vienne",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 146,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 275,
      "recentImpressions": 157,
      "score": 118,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Futuroscope en famille 2026",
        "séjour Futuroscope 2026",
        "hôtel près du Futuroscope",
        "budget séjour Futuroscope",
        "Futuroscope combien de jours"
      ]
    },
    {
      "url": "/articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/",
      "title": "Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien",
      "category": "bons-plans",
      "publishedAt": "2026-09-12T18:04:35+02:00",
      "location": {
        "city": "Grenoble",
        "department": "Isère",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 102,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-15",
      "recentEnd": "2026-12-21",
      "peakImpressions": 236,
      "recentImpressions": 119,
      "score": 117,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "carte Tattoo Isère 2026 2027",
        "aide activités collégien Isère"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 822,
      "recentClicks": 70,
      "recentPosition": 4.869,
      "retention": 1.695
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 342,
      "recentClicks": 24,
      "recentPosition": 2.795,
      "retention": 0.919
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1172,
      "recentClicks": 10,
      "recentPosition": 6.924,
      "retention": 9.376
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 741,
      "recentClicks": 10,
      "recentPosition": 8.108,
      "retention": 0.86
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 134,
      "recentClicks": 9,
      "recentPosition": 5.545,
      "retention": 1.301
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 486,
      "recentClicks": 7,
      "recentPosition": 7.348,
      "retention": 0.986
    },
    {
      "url": "/articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/",
      "title": "Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël",
      "category": "evenements",
      "recentImpressions": 343,
      "recentClicks": 6,
      "recentPosition": 6.478,
      "retention": 1.089
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 909,
      "recentClicks": 5,
      "recentPosition": 8.05,
      "retention": 0.74
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "recentImpressions": 523,
      "recentClicks": 5,
      "recentPosition": 7.214,
      "retention": 3.51
    },
    {
      "url": "/articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/",
      "title": "Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026",
      "category": "maison",
      "recentImpressions": 302,
      "recentClicks": 5,
      "recentPosition": 9.954,
      "retention": 1.148
    }
  ],
  "excluded": {
    "expired": 245,
    "cooling": 76
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/sorties/parc-family-aventure-en-haute-loire-tarifs-parcours-et-conseils-en-famille/ | Parc Family Aventure La Séauve: tarifs 2026 et parcours dès 3 ans | sorties | La Séauve-sur-Semène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/ | Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses | cuisine | Moissac, Tarn-et-Garonne, Occitanie
- /articles/cuisine/week-end-gourmand-a-felletin-en-famille-marche-specialites-creusoises-et-bonnes-adresses/ | Week-end gourmand à Felletin en famille: marché, spécialités creusoises et bonnes adresses | cuisine | Felletin, Creuse, Nouvelle-Aquitaine
- /articles/cuisine/week-end-gourmand-a-nyons-en-famille-marche-olives-et-bonnes-adresses/ | Week-end gourmand à Nyons en famille: marché, olives et bonnes adresses | cuisine | Nyons, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/ | Mulhouse: trois musées gratuits pour une journée culturelle avec des enfants | bons-plans | Mulhouse, Haut-Rhin, Grand Est
- /articles/parentalite/l-ilot-des-familles-a-tarbes-quels-ateliers-pour-les-parents-d-enfants-de-0-a-6-ans/ | L'îlot des Familles à Tarbes: quels ateliers pour les parents d'enfants de 0 à 6 ans? | parentalite | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/ | Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles | vie-pratique | Albi, Tarn, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/ | Visiter le Gard sans voiture avec des enfants: les trajets qui fonctionnent | vie-pratique | Gard, Occitanie
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/orange-avec-des-enfants-ou-dormir-pour-tout-faire-a-pied/ | Orange avec des enfants: où dormir pour tout faire à pied | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/ | Mariana en famille: du musée aux vestiges de la cité antique | sorties | Lucciana, Haute-Corse, Corse
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/zoo-des-sables-en-famille-la-visite-d-hiver-et-de-printemps-animaux-horaires-et-budget/ | Zoo des Sables en famille: la visite d'hiver et de printemps, animaux, horaires et budget | sorties | Les Sables-d'Olonne, Vendée, Pays de la Loire
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/fete-moisson-provins-2026-famille/ | Fête de la Moisson 2026 à Provins: chars de blé et traditions en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/la-legende-des-chevaliers-a-provins-en-famille-tarifs-horaires-et-conseils-2026/ | La Légende des Chevaliers à Provins en famille: tarifs, horaires et conseils 2026 | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/ | ÉduConnect parents: activer son compte et retrouver ses enfants | parentalite
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/vie-pratique/france-services-en-charente-ou-obtenir-de-l-aide-pour-ses-demarches-administratives/ | France services en Charente: où obtenir de l'aide pour ses démarches administratives ? | vie-pratique | Charente, Nouvelle-Aquitaine
- /articles/parentalite/a-pamandzi-decouvrir-le-laep-avec-son-jeune-enfant/ | À Pamandzi, découvrir le LAEP avec son jeune enfant | parentalite | Pamandzi, Mayotte, Mayotte
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/ | Wow Safari Thoiry en famille: tarifs 2026, billets et durée | activites | Thoiry, Yvelines, Île-de-France
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/ | Cantine au collège dans l'Hérault: jusqu'à 3,60 € d'aide par repas | bons-plans | Montpellier, Hérault, Occitanie
- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/futuroscope-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/ | Futuroscope en famille: 1, 2 ou 3 jours, hôtel et budget 2026 | voyages | Chasseneuil-du-Poitou, Vienne, Nouvelle-Aquitaine
- /articles/voyages/disneyland-paris-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/ | Disneyland Paris en famille en 2026: combien de jours, quel hôtel et quel budget prévoir | voyages | Chessy, Seine-et-Marne, Île-de-France
- /articles/voyages/puy-du-fou-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/ | Puy du Fou en famille en 2027: 1, 2 ou 3 jours, billets, Cinéscénie et budget | voyages | Les Epesses, Vendée, Pays de la Loire
- /articles/voyages/zooparc-de-beauval-en-famille-en-2026-un-ou-deux-jours-quel-hotel-et-quel-budget-prevoir/ | ZooParc de Beauval: billets, 1 ou 2 jours, hôtel et budget 2026 | voyages | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/ | Carte Top Dép'Art: comment utiliser les 45 € et les 4 sorties offertes dans la Drôme | bons-plans | Valence, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël | evenements | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/vie-pratique/garde-d-enfants-sur-horaires-atypiques-a-angers-qui-peut-demander-l-aide-du-ccas/ | Garde d'enfants sur horaires atypiques à Angers: qui peut demander l'aide du CCAS? | vie-pratique | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire en septembre 2026? | activites | Rodez, Aveyron, Occitanie
- /articles/voyages/vendome-en-famille-chateau-en-ruines-bras-du-loir-et-abbaye-en-une-journee/ | Vendôme en famille: château en ruines, bras du Loir et abbaye en une journée | voyages | Vendôme, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/titanic-en-vr-a-nantes-en-famille-plonger-sur-l-epave-puis-monter-a-bord-en-1912/ | Titanic en VR à Nantes en famille: plonger sur l'épave puis monter à bord en 1912 | voyages | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/maison-froide-en-haute-saone-le-conseil-gratuit-a-demander-avant-tout-devis-de-renovation/ | Maison froide en Haute-Saône: le conseil gratuit à demander avant tout devis de rénovation | maison | Haute-Saône, Bourgogne-Franche-Comté
- /articles/sorties/cite-de-l-espace-a-toulouse-en-famille-pokemon-lunexplorer-et-le-bon-rythme-de-visite/ | Cité de l'espace à Toulouse en famille: Pokémon, LuneXplorer et le bon rythme de visite | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/dinosaures-aux-bassins-des-lumieres-a-bordeaux-la-sortie-immersive-a-faire-en-famille-cet-hiver/ | Dinosaures aux Bassins des Lumières à Bordeaux: la sortie immersive à faire en famille cet hiver | activites | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/voyages/saint-emilion-en-famille-eglise-souterraine-ruelles-et-chasse-au-tresor/ | Saint-Émilion en famille: église souterraine, ruelles et chasse au trésor | voyages | Saint-Émilion, Gironde, Nouvelle-Aquitaine
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/petite-terre-en-famille-le-lac-dziani-moya-et-dzaoudzi-en-une-journee/ | Petite-Terre en famille: le lac Dziani, Moya et Dzaoudzi en une journée | voyages | Mayotte, Mayotte
- /articles/voyages/tour-eiffel-en-famille-sommet-ou-2e-etage-quel-billet-choisir-selon-l-age-des-enfants/ | Tour Eiffel en famille: sommet ou 2e étage, quel billet choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/maison/equiper-sa-maison-en-sarthe-aide-caf-jusqu-a-600-envie-maine-et-occasion-solidaire/ | Équiper sa maison en Sarthe: aide Caf jusqu'à 600 €, Envie Maine et occasion solidaire | maison | Sarthe, Pays de la Loire
- /articles/voyages/la-mangrove-de-genipa-en-famille-en-bateau-depuis-les-trois-ilets/ | La mangrove de Génipa en famille, en bateau depuis les Trois-Îlets | voyages | Les Trois-Îlets, Martinique, Martinique
- /articles/activites/manoir-de-l-automobile-a-loheac-en-famille-400-vehicules-vieux-metiers-et-visite-gratuite-avant-10-ans/ | Manoir de l'Automobile à Lohéac en famille: 400 véhicules, vieux métiers et visite gratuite avant 10 ans | activites | Lohéac, Ille-et-Vilaine, Bretagne
- /articles/sorties/canoe-raft-sur-la-riviere-des-marsouins-une-premiere-descente-en-famille-a-saint-benoit/ | Canoë raft sur la rivière des Marsouins: une première descente en famille à Saint-Benoît | sorties | Saint-Benoît, La Réunion, La Réunion
- /articles/activites/chateau-de-la-buzine-en-famille-sempe-le-petit-nicolas-et-le-parc-de-pagnol-a-marseille/ | Château de la Buzine en famille: Sempé, le Petit Nicolas et le parc de Pagnol à Marseille | activites | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/aquarium-de-paris-en-famille-meduses-requins-et-spectacles-compris-dans-le-billet/ | Aquarium de Paris en famille: méduses, requins et spectacles compris dans le billet | activites | Paris, Paris, Île-de-France
- /articles/bons-plans/musees-et-bibliotheques-gratuits-a-nimes-ce-que-les-familles-paient-vraiment/ | Musées et bibliothèques gratuits à Nîmes: ce que les familles paient vraiment | bons-plans | Nîmes, Gard, Occitanie
- /articles/sorties/gouffre-de-proumeyssac-avec-des-enfants-visite-classique-ou-descente-en-nacelle/ | Gouffre de Proumeyssac avec des enfants: visite classique ou descente en nacelle ? | sorties | Audrix, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/saint-laurent-du-maroni-en-famille-deux-jours-entre-le-camp-de-la-transportation-et-le-maroni/ | Saint-Laurent-du-Maroni en famille: deux jours entre le camp de la Transportation et le Maroni | voyages | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/maison/prime-air-bois-dans-l-est-lyonnais-jusqu-a-2-800-euros-pour-remplacer-un-vieux-poele-ou-une-cheminee-ouverte/ | Prime Air Bois dans l'Est lyonnais: jusqu'à 2 800 euros pour remplacer un vieux poêle ou une cheminée ouverte | maison | Rhône, Auvergne-Rhône-Alpes
- /articles/sorties/a-sainte-rose-decouvrir-le-grand-cul-de-sac-marin-en-bateau-en-famille/ | À Sainte-Rose, découvrir le Grand Cul-de-Sac Marin en bateau en famille | sorties | Sainte-Rose, Guadeloupe, Guadeloupe
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/activites/musee-unterlinden-en-famille-partir-a-la-rencontre-des-monstres-a-colmar/ | Musée Unterlinden en famille: partir à la rencontre des monstres à Colmar | activites | Colmar, Haut-Rhin, Grand Est
- /articles/maison/ressourceries-du-val-de-marne-ou-donner-chiner-et-reparer-pour-la-maison-en-famille/ | Ressourceries du Val-de-Marne: où donner, chiner et réparer pour la maison en famille ? | maison | Val-de-Marne, Île-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/voyages/chartres-en-famille-le-temps-d-un-week-end-cathedrale-mosaiques-et-basse-ville/ | Chartres en famille le temps d'un week-end: cathédrale, mosaïques et basse ville | voyages | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/bons-plans/bus-gratuits-le-week-end-a-quimper-comment-en-profiter-en-famille/ | Bus gratuits le week-end à Quimper: comment en profiter en famille | bons-plans | Quimper, Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- opportunity | /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | 2026-10-13T05:01:12.150Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | 2026-10-24T03:31:56.628Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/voyages/puy-du-fou-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/ | 2026-12-15T18:53:00.371Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- opportunity | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-10-30T12:36:12.349Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-11-21T23:34:21.270Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-12-10T18:29:24.261Z
- refresh | /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | 2026-12-10T03:29:43.787Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | 2026-10-11T11:27:54.175Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-11-30T08:37:37.808Z
- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-12-15T12:49:46.041Z
- refresh | /articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/ | 2026-12-22T10:22:12.980Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261223-0614-avoriaz-en-famille-sans-skier-cet-hiver-avec-aquariaz-comme-activite-c
- HEAD: publication: phase 3 20261223-0614-avoriaz-en-famille-sans-skier-cet-hiver-avec-aquariaz-comme-activite-c

---
category: "activites"
title: "Avoriaz en famille sans skier: Aquariaz, luge, patinoire et activités hors-ski"
subtitle: "Une station piétonne où les non-skieurs ont de vraies journées, à condition de connaître les horaires"
summary: "À Avoriaz 1800, Aquariaz, luge gratuite, patinoire et cinéma occupent les non-skieurs. Horaires, tarifs et piège du samedi fermé."
keywords:
  - "Avoriaz sans skier"
  - "Aquariaz en famille"
  - "activités hors-ski Avoriaz"
location:
  city: "Avoriaz"
  department: "Haute-Savoie"
  region: "Auvergne-Rhône-Alpes"
sources:
  - title: "Office de tourisme d'Avoriaz, fiche Aquariaz"
    url: "https://www.avoriaz.com/fiche/aquariaz-espace-aqualudique/"
  - title: "Office de tourisme d'Avoriaz, activités par mauvais temps"
    url: "https://www.avoriaz.com/decouvrir/micro-aventure/restez-au-sec-a-avoriaz/"
  - title: "Office de tourisme d'Avoriaz, station famille"
    url: "https://www.avoriaz.com/decouvrir/la-station/station-famille/"
  - title: "Office de tourisme d'Avoriaz, piste de luge des Dromonts"
    url: "https://www.avoriaz.com/fiche/piste-de-luge---piste-des-dromonts/"
  - title: "Office de tourisme d'Avoriaz, arrivée et départ dans une station piétonne"
    url: "https://www.avoriaz.com/sejourner/acces-et-transport/arrivee-et-depart/"
---

Avoriaz 1800, station de Haute-Savoie au-dessus de Morzine, a un atout rare pour les familles où tout le monde ne skie pas: elle est entièrement piétonne. On y circule à pied dans des rues enneigées, entre les résidences, et les activités hors-ski sont regroupées au cœur de la station. Un parent qui ne skie pas, un enfant fatigué ou une journée de mauvais temps ne condamnent donc pas la journée. Le centre aqualudique Aquariaz en est la pièce maîtresse, mais il impose son rythme: il n'ouvre que l'après-midi, et pas le samedi.

## Aquariaz, l'après-midi au chaud à 1 800 mètres

Aquariaz est un centre aqualudique décoré comme une serre tropicale, au milieu de la station. Une rivière à courant doux traverse les bassins, et un jacuzzi extérieur chauffé donne sur les sommets. Pour les parents, c'est souvent le moment le plus apprécié de la journée.

Les espaces sont pensés par âge. Les tout-petits ont une grande pataugeoire chauffée à 32 °C, avec de petits toboggans et des jeux d'eau. L'espace Tree House, avec geysers, canons à eau et toboggans, vise les 6 à 12 ans; les moins de 6 ans n'y sont tolérés qu'accompagnés d'un parent. Le Slidewinder, un toboggan en demi-lune que l'on descend en bouée depuis 10 mètres de haut, est réservé aux personnes de plus de 1,30 m, accompagnées ou non. Un enfant plus petit ne pourra donc pas y aller, même avec un adulte: mieux vaut le savoir avant de promettre la descente.

Cet hiver, [Aquariaz ouvre du 13 décembre 2026 au 16 avril 2027, du dimanche au vendredi de 14 h 30 à 19 h 30](https://www.avoriaz.com/fiche/aquariaz-espace-aqualudique/). Il est donc fermé le samedi, jour d'arrivée de la plupart des vacanciers, et les matinées restent à occuper autrement. La dernière entrée se fait à 18 h 30, avec évacuation des bassins à 19 h: arriver en fin d'après-midi laisse peu de temps sur place.

Côté tarifs hiver 2026-2027, comptez 12 € pour un adulte, 11 € pour un senior de 65 ans et plus, 8 € pour un enfant de 3 à 11 ans, et c'est gratuit pour les 0 à 2 ans. L'entrée se prend sur place, sans réservation. Les jours de mauvais temps, tout le monde a la même idée: l'office de tourisme recommande de [consulter la fréquentation en temps réel avant de se déplacer](https://www.avoriaz.com/decouvrir/micro-aventure/restez-au-sec-a-avoriaz/), car le centre peut afficher complet à certaines heures. Les shorts de bain sont autorisés, les enfants de moins de 12 ans doivent être accompagnés d'un adulte, et des serviettes sont vendues ou louées sur place si vous avez oublié les vôtres.

Petit point de vigilance: certaines pages de l'office de tourisme mentionnent une entrée gratuite avec le Multi Pass. C'est un produit surtout estival, et la fiche hiver d'Aquariaz ne le confirme pas pour cette saison. Ne construisez pas votre budget dessus sans vérifier sur place.

## Le reste de la journée, sans forfait

La matinée et le samedi se remplissent facilement dans la station. La [piste de luge des Dromonts](https://www.avoriaz.com/fiche/piste-de-luge---piste-des-dromonts/), à côté du téléski du même nom, est un espace partagé en accès libre, ouvert tous les jours de la saison. Plusieurs commerces louent ou vendent des luges. C'est l'activité la plus simple pour les petits, et elle ne coûte rien une fois la luge en main.

La patinoire en plein air, au cœur de la station piétonne, loue des patins à l'entrée. Son ouverture dépend de la qualité de la glace: vérifiez le jour même avant de promettre une séance aux enfants. Pour les plus grands et les ados, le cinéma des Portes du Soleil propose plusieurs séances par jour, et le bowling Strike Roc, avec ses jeux d'arcade, dépanne bien en fin de journée. La salle Squash & Bloc combine squash et escalade de bloc, avec réservation du créneau en ligne. Les horaires exacts de ces activités varient selon la période: le programme des animations de la station, consultable à l'office de tourisme, donne ceux de la semaine.

Les sorties encadrées complètent le tableau: raquettes, chiens de traîneau, parapente. Elles sont proposées par des prestataires locaux, avec des âges minimums qui changent selon l'activité et le prestataire. Réservez directement auprès d'eux et demandez l'âge requis pour votre enfant avant de vous engager.

Si les parents veulent skier pendant que les enfants sont gardés, la [station est organisée pour cela](https://www.avoriaz.com/decouvrir/la-station/station-famille/): le Village des Enfants accueille les 3 à 16 ans au centre de la station, à moins de 300 mètres des résidences, et la garderie Avrizou prend les petits dès 6 mois. Cela permet aux non-skieurs de ne pas être les seuls à gérer les journées des enfants.

## Arriver dans une station sans voitures

Avoriaz ne se traverse pas en voiture: on laisse son véhicule à l'entrée de la station. Deux options: monter par la route depuis Morzine jusqu'aux parkings d'altitude, ou prendre le téléphérique Prodains Express depuis le hameau des Prodains, dans la vallée, qui dépose place Jean Vuarnet en quelques minutes. Le parking couvert à l'entrée est réservable, et l'office de tourisme conseille de s'y prendre tôt; le parking extérieur, lui, ne se réserve pas.

Une fois garés, [les bagages et les passagers sont déposés aux quais de déchargement](https://www.avoriaz.com/sejourner/acces-et-transport/arrivee-et-depart/), puis des traîneaux tirés par des chevaux et des chenillettes assurent le transport jusqu'à la résidence. Le service interne ne se réserve pas: on le commande une fois prêt, à l'extérieur. Prévoyez donc des bagages compacts et bien fermés, et gardez à portée de main ce dont les enfants auront besoin pendant l'attente. Le samedi, jour de chassé-croisé, ce transfert prend plus de temps: mieux vaut ne pas caler une activité juste après l'arrivée, d'autant qu'Aquariaz est fermé ce jour-là.

## Dormir dans la station piétonne

Le vrai confort, à Avoriaz, est de dormir dans la station même: tout se fait ensuite à pied, Aquariaz compris. Pour comparer les [hôtels proches d'Aquariaz](https://www.expedia.fr/Centre-Aquatique-Aquariaz-Hotel.0-l553248621532504919-0.Voyage-Guide-Filtre-Hotels), vérifiez la capacité familiale réelle des chambres et les conditions d'annulation à vos dates. Les familles qui veulent une cuisine peuvent aussi regarder cet [appartement de 6 personnes aux Fontaines Blanches](https://www.vrbo.com/1482911a), au centre de la station, loué en principe du samedi au samedi: contrôlez l'âge des enfants acceptés, le linge et les frais avant de réserver.

En résumé, Avoriaz convient bien aux familles mixtes, skieurs et non-skieurs, à condition d'organiser les journées autour de l'après-midi d'Aquariaz et de garder la luge, la patinoire et le cinéma pour les matinées et le samedi.


### Publication en cours

- Branche: automation/publication-region-20261223-0656-ile-de-groix-en-famille-depuis-lorient-dans-le-morbihan-en-bretagne-ti
- HEAD: publication: phase 2 region-20261223-0656-ile-de-groix-en-famille-depuis-lorient-dans-le-morbihan-en-bretagne-ti

---
category: "voyages"
title: "Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser"
subtitle: "Une île de 8 km sur 3 km dans le Morbihan, à découvrir à pied ou à vélo entre Port-Tudy, le bourg et les pointes"
summary: "Depuis Lorient, Groix se rejoint en 45 minutes de bateau. Voici comment choisir la traversée, se déplacer sur l'île et doser plages et balades avec des enfants."
keywords:
  - "île de Groix en famille"
  - "Lorient Groix bateau"
  - "plages île de Groix"
location:
  city: "Groix"
  department: "Morbihan"
  region: "Bretagne"
sources:
  - title: "BreizhGo Océane, traversée Lorient vers l'île de Groix"
    url: "https://oceane.breizhgo.bzh/line/destination-ile-de-groix-au-depart-de-lorient/"
  - title: "BreizhGo Océane, tarifs et conditions"
    url: "https://oceane.breizhgo.bzh/wp-content/uploads/2025/01/Annexe-9.3.pdf"
  - title: "Lorient Bretagne Sud Tourisme, visiter Lorient Bretagne Sud en 5 jours"
    url: "https://www.lorientbretagnesudtourisme.fr/fr/experiences/visiter-lorient-bretagne-sud-en-5-jours/"
---

Groix est une île habitée du Morbihan, au large de Lorient, en Bretagne. Elle mesure 8 km de long sur 3 km de large. On y arrive par bateau à Port-Tudy, le port principal, puis on la découvre surtout à pied ou à vélo. Pour une famille, l'intérêt est simple: en une journée, on peut enchaîner un port coloré, une grande plage et une pointe rocheuse, à condition de ne pas vouloir tout faire.

## La traversée depuis Lorient

Le départ se fait à la gare maritime de Lorient. [BreizhGo Océane, l'exploitant de la ligne](https://oceane.breizhgo.bzh/line/destination-ile-de-groix-au-depart-de-lorient/), annonce 45 minutes de traversée jusqu'à Port-Tudy et 5 rotations par jour toute l'année, avec des horaires renforcés en saison. Les prix varient selon la période et la fréquentation. En haute saison, l'exploitant conseille de réserver à l'avance pour choisir ses créneaux.

Un point compte avec de jeunes enfants: la traversée est gratuite pour les moins de 4 ans, mais l'enfant doit quand même avoir un billet, pour le comptage des passagers à l'embarquement, comme le précisent les [conditions tarifaires de BreizhGo Océane](https://oceane.breizhgo.bzh/wp-content/uploads/2025/01/Annexe-9.3.pdf). Pensez donc à l'ajouter à la réservation, même s'il ne paie pas.

Choisir son bateau, c'est choisir sa journée. Un départ tôt laisse le temps de traverser l'île et de profiter d'une plage sans courir. Un retour en fin de journée évite de regarder l'heure dès le goûter. Avec un bébé ou un enfant qui se fatigue vite, une journée plus courte, centrée sur Port-Tudy, le bourg et une seule plage, sera souvent plus réussie qu'un tour complet.

## Se déplacer une fois à Port-Tudy

Port-Tudy et le bourg concentrent l'essentiel des services: commerces, restaurants, loueurs de vélos et ravitaillement. Le reste de l'île en compte très peu. Faites vos courses et remplissez les gourdes avant de partir vers les pointes, surtout sur le sentier côtier, où il ne faut compter ni sur l'ombre ni sur un point d'eau.

[L'office de tourisme de Lorient Bretagne Sud](https://www.lorientbretagnesudtourisme.fr/fr/experiences/visiter-lorient-bretagne-sud-en-5-jours/) présente le vélo comme le meilleur moyen de découvrir l'île en une journée. L'île compte plus de 40 km d'itinéraires cyclables. La montée de Port-Tudy vers le bourg donne vite le ton: certains passages demandent un effort, et un vélo électrique peut changer la journée avec des enfants derrière ou sur leur propre vélo. Réservez les vélos, sièges enfant et remorques à l'avance en saison, et vérifiez ce que le loueur propose pour les plus petits.

À pied, le tour de l'île par le sentier côtier est une belle randonnée, mais longue pour de jeunes enfants. Mieux vaut choisir un tronçon, par exemple autour d'une pointe, puis revenir. Avec une poussette, restez sur les rues du bourg et les chemins faciles: le sentier côtier, étroit et parfois escarpé, n'est pas fait pour elle. Un porte-bébé sera plus adapté pour les pointes.

Des bus desservent aussi l'île au départ de Port-Tudy. Ils peuvent dépanner pour rejoindre une plage ou rentrer au port avec des enfants fatigués. Vérifiez les horaires du jour avant de compter dessus pour le retour, car ils conditionnent l'heure du bateau.

## Choisir sa plage selon les enfants

Groix compte une quinzaine de plages et criques. Elles ne se valent pas toutes pour une famille.

Les Grands Sables, au nord-est, sont la plage emblématique: une grande plage convexe, c'est-à-dire bombée vers la mer au lieu de former une baie. C'est l'une des rares plages de ce type en Europe. On y a de la place pour jouer, mais le vent peut y être bien présent. Prévoyez un coupe-vent même en été.

Les Sables Rouges doivent leur couleur aux grenats, les minéraux qui donnent à Groix son surnom d'île aux grenats. Les enfants aiment y chercher les grains rouges dans le sable. C'est une halte courte et marquante, facile à caser dans une journée.

Locmaria, sur la côte sud, est plus abritée et convient bien à une baignade tranquille avec de jeunes enfants. Port Mélite offre une autre option de plage à taille humaine. Dans tous les cas, vérifiez sur place la surveillance de baignade en saison et les conditions du jour avant de laisser les enfants entrer dans l'eau: sur une île, la météo change vite.

## Les deux pointes, sans tout cumuler

À l'ouest, Pen Men est le bout sauvage de l'île: falaises, lande, phare et réserve naturelle. C'est le paysage le plus impressionnant, mais aussi le plus exposé au vent. À l'est, la Pointe des Chats est plus minérale, avec son phare et son plateau rocheux riche en grenats et en minéraux brillants au soleil.

En une journée avec des enfants, choisissez une pointe, pas les deux. Pen Men pour le côté sauvage et les oiseaux, la Pointe des Chats pour les rochers et les grenats. Gardez l'autre pour une prochaine visite, ou pour un week-end.

## Journée ou nuit sur place ?

La journée suffit pour une première découverte: bateau du matin, vélo ou marche, une plage, une pointe, retour en fin de journée. C'est le bon format avec des enfants qui tiennent une journée dehors, à condition de réserver traversée et vélos en saison.

Une nuit sur place change le rythme. On peut voir Pen Men en fin de journée, profiter des plages le matin quand elles sont calmes, et ne pas dépendre du dernier bateau. C'est aussi plus simple avec un bébé, car on peut couper la journée par une vraie pause. En contrepartie, les hébergements sont peu nombreux sur l'île: réservez tôt, surtout pendant les vacances scolaires.

Dans les deux cas, préparez le sac comme pour une sortie en mer: eau en quantité, chapeaux, crème solaire, coupe-vents et une collation de secours. Sur Groix, le plaisir vient de ce qu'on ne presse pas. Une plage, une pointe et le temps de regarder les bateaux à Port-Tudy font déjà une belle journée.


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
