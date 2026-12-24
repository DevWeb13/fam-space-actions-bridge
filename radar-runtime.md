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
  "generatedAt": "2026-12-24T02:24:17.893Z",
  "dataThrough": "2026-12-22",
  "from": "2026-11-25",
  "refresh": [
    {
      "url": "/articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/",
      "title": "Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ?",
      "category": "bons-plans",
      "publishedAt": "2026-11-24T11:02:10+01:00",
      "location": {
        "city": "Paris",
        "department": "Paris",
        "region": "Île-de-France"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-20",
      "recentEnd": "2026-12-22",
      "peakImpressions": 88,
      "recentImpressions": 0,
      "score": 264,
      "signal": "uncertain",
      "basis": "Visibilité récente : 88 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "sainte-chapelle billet gratuit",
        "billet sainte chapelle",
        "sainte chapelle billet gratuit",
        "visite sainte chapelle et conciergerie",
        "billet conciergerie et sainte chapelle"
      ]
    },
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
      "ageDays": 14,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-20",
      "recentEnd": "2026-12-22",
      "peakImpressions": 32,
      "recentImpressions": 3,
      "score": 87,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.038,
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
      "ageDays": 125,
      "rapidDrop": true,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-18",
      "recentStart": "2026-12-20",
      "recentEnd": "2026-12-22",
      "peakImpressions": 23,
      "recentImpressions": 1,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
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
      "url": "/articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/",
      "title": "Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans?",
      "category": "vie-pratique",
      "publishedAt": "2026-12-14T12:03:27+01:00",
      "location": {
        "city": "",
        "department": "Yonne",
        "region": "Bourgogne-Franche-Comté"
      },
      "ageDays": 10,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-20",
      "recentEnd": "2026-12-22",
      "peakImpressions": 23,
      "recentImpressions": 7,
      "score": 48,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 1,
      "focusQueries": [
        "laep auxerre"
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
      "ageDays": 45,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 335,
      "recentImpressions": 87,
      "score": 248,
      "signal": "coverage_loss",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Baisse d'exposition sur les requêtes visibles (ratio 0.173), sans recul de classement comparable établi.",
      "commonQueries": 3,
      "positionDelta": 1.534,
      "impressionRatio": 0.173,
      "focusQueries": [
        "fete de la truffe sarlat 2027",
        "fête de la truffe sarlat 2027",
        "fete de la truffe 2027",
        "fête de la truffe 2027",
        "marché de la truffe sarlat 2027"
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
      "ageDays": 26,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 644,
      "recentImpressions": 471,
      "score": 173,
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
      "url": "/articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/",
      "title": "Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons",
      "category": "cuisine",
      "publishedAt": "2026-11-05T18:00:52+01:00",
      "location": {
        "city": "",
        "department": "Vendée",
        "region": "Pays de la Loire"
      },
      "ageDays": 49,
      "rapidDrop": false,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-11",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 348,
      "recentImpressions": 194,
      "score": 154,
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
      "url": "/articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/",
      "title": "Aquarium de Touraine en famille: que voir avec les enfants ?",
      "category": "activites",
      "publishedAt": "2026-11-04T17:00:39+01:00",
      "location": {
        "city": "Lussault-sur-Loire",
        "department": "Indre-et-Loire",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 50,
      "rapidDrop": false,
      "peakStart": "2026-11-27",
      "peakEnd": "2026-12-03",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 33,
      "recentImpressions": 9,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Aquarium de Touraine en famille",
        "aquarium Lussault-sur-Loire enfants",
        "sortie famille Amboise"
      ]
    },
    {
      "url": "/articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/",
      "title": "Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ?",
      "category": "activites",
      "publishedAt": "2026-11-02T00:03:12+01:00",
      "location": {
        "city": "Villeneuve-d'Ascq",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 52,
      "rapidDrop": false,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 15,
      "recentImpressions": 12,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Forum des Sciences Villeneuve-d'Ascq en famille",
        "planétarium Villeneuve-d'Ascq enfants",
        "activités scientifiques enfants Nord"
      ]
    },
    {
      "url": "/articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/",
      "title": "SnowWorld Amnéville en famille: luge, bouées ou ski ?",
      "category": "activites",
      "publishedAt": "2026-11-01T00:58:13+01:00",
      "location": {
        "city": "Amnéville",
        "department": "Moselle",
        "region": "Grand Est"
      },
      "ageDays": 53,
      "rapidDrop": false,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 90,
      "recentImpressions": 111,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 111 impressions, 1 clics et une position moyenne de 7.324 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "SnowWorld Amnéville en famille",
        "luge Amnéville",
        "tubing Amnéville",
        "ski indoor Moselle"
      ]
    },
    {
      "url": "/articles/bons-plans/packs-sites-touristiques-ariege-2026/",
      "title": "Packs Ariège 2026: jusqu'à cinq sites au prix de trois",
      "category": "bons-plans",
      "publishedAt": "2026-07-27T10:55:26+02:00",
      "location": {
        "city": "Tarascon-sur-Ariège",
        "department": "Ariège",
        "region": "Occitanie"
      },
      "ageDays": 150,
      "rapidDrop": false,
      "peakStart": "2026-11-25",
      "peakEnd": "2026-12-01",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 0,
      "recentImpressions": 0,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "packs sites touristiques Ariège",
        "visites famille Ariège",
        "tarifs réduits Ariège 2026"
      ]
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière",
      "category": "evenements",
      "publishedAt": "2026-10-30T09:27:15.012Z",
      "location": {
        "city": "Laval",
        "department": "Mayenne",
        "region": "Pays de la Loire"
      },
      "ageDays": 55,
      "rapidDrop": false,
      "peakStart": "2026-12-02",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 70,
      "recentImpressions": 304,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Lumières de Laval 2026",
        "Noël Laval 2026 famille",
        "marchés de Noël Laval 2026",
        "grande roue Laval enfants",
        "croisière Lumières Laval tarif"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/",
      "title": "Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations",
      "category": "evenements",
      "publishedAt": "2026-10-28T15:29:23.280Z",
      "location": {
        "city": "Avignon",
        "department": "Vaucluse",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 57,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 139,
      "recentImpressions": 247,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Avignon 2026",
        "Noël Avignon place de l'Horloge",
        "marché de Noël des commerçants Avignon horaires"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/",
      "title": "Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès",
      "category": "evenements",
      "publishedAt": "2026-10-29T11:32:05.183Z",
      "location": {
        "city": "Clermont-Ferrand",
        "department": "Puy-de-Dôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 56,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 61,
      "recentImpressions": 178,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Clermont-Ferrand 2026",
        "marché de Noël place de Jaude horaires",
        "Noël Clermont-Ferrand enfants",
        "animations marché de Noël Clermont-Ferrand 2026"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/",
      "title": "Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël",
      "category": "evenements",
      "publishedAt": "2026-10-29T00:28:19.615Z",
      "location": {
        "city": "Grenoble",
        "department": "Isère",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 56,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-22",
      "peakImpressions": 70,
      "recentImpressions": 183,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 183 impressions, 0 clics et une position moyenne de 6.836 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Grenoble 2026",
        "Père Noël Grenoble 2026",
        "marché de Noël Grenoble horaires famille"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 664,
      "recentClicks": 53,
      "recentPosition": 5.164,
      "retention": 1
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 351,
      "recentClicks": 22,
      "recentPosition": 2.838,
      "retention": 0.944
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 770,
      "recentClicks": 15,
      "recentPosition": 8.121,
      "retention": 0.858
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1183,
      "recentClicks": 11,
      "recentPosition": 6.924,
      "retention": 9.171
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 133,
      "recentClicks": 10,
      "recentPosition": 5.414,
      "retention": 1.177
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 861,
      "recentClicks": 6,
      "recentPosition": 8.15,
      "retention": 0.701
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "recentImpressions": 562,
      "recentClicks": 6,
      "recentPosition": 7.189,
      "retention": 3.287
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 541,
      "recentClicks": 6,
      "recentPosition": 7.47,
      "retention": 1.097
    },
    {
      "url": "/articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/",
      "title": "LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans?",
      "category": "parentalite",
      "recentImpressions": 291,
      "recentClicks": 6,
      "recentPosition": 6.405,
      "retention": 26.455
    },
    {
      "url": "/articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/",
      "title": "Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël",
      "category": "evenements",
      "recentImpressions": 367,
      "recentClicks": 5,
      "recentPosition": 6.608,
      "retention": 1.15
    }
  ],
  "excluded": {
    "expired": 247,
    "cooling": 78
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | Jeux nature gratuits au Parc floral de Paris le 18 novembre 2026 | activites | Paris, Paris, Île-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/sorties/parc-family-aventure-en-haute-loire-tarifs-parcours-et-conseils-en-famille/ | Parc Family Aventure La Séauve: tarifs 2026 et parcours dès 3 ans | sorties | La Séauve-sur-Semène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/ | Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses | cuisine | Moissac, Tarn-et-Garonne, Occitanie
- /articles/cuisine/week-end-gourmand-a-felletin-en-famille-marche-specialites-creusoises-et-bonnes-adresses/ | Week-end gourmand à Felletin en famille: marché, spécialités creusoises et bonnes adresses | cuisine | Felletin, Creuse, Nouvelle-Aquitaine
- /articles/cuisine/week-end-gourmand-a-nyons-en-famille-marche-olives-et-bonnes-adresses/ | Week-end gourmand à Nyons en famille: marché, olives et bonnes adresses | cuisine | Nyons, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/fete-moisson-provins-2026-famille/ | Fête de la Moisson 2026 à Provins: chars de blé et traditions en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/la-legende-des-chevaliers-a-provins-en-famille-tarifs-horaires-et-conseils-2026/ | La Légende des Chevaliers à Provins en famille: tarifs, horaires et conseils 2026 | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/zoo-des-sables-en-famille-la-visite-d-hiver-et-de-printemps-animaux-horaires-et-budget/ | Zoo des Sables en famille: la visite d'hiver et de printemps, animaux, horaires et budget | sorties | Les Sables-d'Olonne, Vendée, Pays de la Loire
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | Aquarium de Touraine en famille: que voir avec les enfants ? | activites | Lussault-sur-Loire, Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/aide-a-domicile-en-indre-et-loire-quel-soutien-pour-les-parents/ | Aide à domicile en Indre-et-Loire: quel soutien pour les parents ? | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/clos-luce-en-famille-decouvrir-les-idees-de-leonard-de-vinci-a-amboise/ | Clos Lucé en famille: découvrir les idées de Léonard de Vinci à Amboise | sorties | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ? | activites | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/parentalite/espace-mendes-france-a-poitiers-en-famille-que-faire-selon-l-age/ | Espace Mendès France à Poitiers en famille: que faire selon l’âge ? | parentalite | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | Noël d’autrefois 2026 à Villeneuve-d’Ascq: dates, ateliers et accès en famille | evenements | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/voyages/zoo-d-amneville-en-famille-en-hiver-preparer-sa-visite/ | Zoo d’Amnéville en famille en hiver: préparer sa visite | voyages | Amnéville, Moselle, Grand Est
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/bons-plans/packs-sites-touristiques-ariege-2026/ | Packs Ariège 2026: jusqu'à cinq sites au prix de trois | bons-plans | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/tarascon-sur-ariege-en-famille-niaux-parc-de-la-prehistoire-ou-les-deux-quel-budget-prevoir/ | Tarascon-sur-Ariège en famille: Niaux, Parc de la Préhistoire ou les deux, quel budget prévoir | voyages | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/foix-comme-camp-de-base-en-ariege-chateau-labouiche-et-ax-les-thermes/ | Foix comme camp de base en Ariège: château, Labouiche et Ax-les-Thermes | voyages | Foix, Ariège, Occitanie
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël | evenements | Angers, Maine-et-Loire, Pays de la Loire
- /articles/vie-pratique/garde-d-enfants-sur-horaires-atypiques-a-angers-qui-peut-demander-l-aide-du-ccas/ | Garde d'enfants sur horaires atypiques à Angers: qui peut demander l'aide du CCAS? | vie-pratique | Angers, Maine-et-Loire, Pays de la Loire
- /articles/voyages/observer-les-baleines-et-les-dauphins-au-depart-de-deshaies-en-guadeloupe/ | Observer les baleines et les dauphins au départ de Deshaies, en Guadeloupe | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/maison/electromenager-en-panne-a-epinal-faire-reparer-par-ami-en-atelier-ou-a-domicile/ | Électroménager en panne à Épinal: faire réparer par AMI, en atelier ou à domicile | maison | Épinal, Vosges, Grand Est
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/voyages/domaine-du-rayol-en-famille-le-jardin-des-mediterranees-vaut-il-le-detour-toute-l-annee/ | Domaine du Rayol en famille: le Jardin des Méditerranées vaut-il le détour toute l'année ? | voyages | Rayol-Canadel-sur-Mer, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/activites/bonifacio-par-la-mer-en-hiver-la-balade-en-bateau-de-75-minutes-en-famille/ | Bonifacio par la mer en hiver: la balade en bateau de 75 minutes en famille | activites | Bonifacio, Corse-du-Sud, Corse
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne
- /articles/activites/avoriaz-en-famille-sans-skier-aquariaz-luge-patinoire-et-activites-hors-ski/ | Avoriaz en famille sans skier: Aquariaz, luge, patinoire et activités hors-ski | activites | Avoriaz, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/noyers-sur-serein-en-famille-visiter-le-village-medieval-en-escape-game/ | Noyers-sur-Serein en famille: visiter le village médiéval en escape game | voyages | Noyers-sur-Serein, Yonne, Bourgogne-Franche-Comté
- /articles/activites/les-franciscaines-a-deauville-en-famille-musee-mediatheque-et-cloitre-a-l-abri/ | Les Franciscaines à Deauville en famille: musée, médiathèque et cloître à l'abri | activites | Deauville, Calvados, Normandie
- /articles/sorties/musee-des-confluences-en-famille-papillons-animaux-et-entree-gratuite-pour-les-enfants/ | Musée des Confluences en famille: papillons, animaux et entrée gratuite pour les enfants | sorties | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/luchon-superbagneres-en-famille-ski-luge-et-thermes/ | Luchon-Superbagnères en famille: ski, luge et thermes | voyages | Bagnères-de-Luchon, Haute-Garonne, Occitanie
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/vendome-en-famille-chateau-en-ruines-bras-du-loir-et-abbaye-en-une-journee/ | Vendôme en famille: château en ruines, bras du Loir et abbaye en une journée | voyages | Vendôme, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/titanic-en-vr-a-nantes-en-famille-plonger-sur-l-epave-puis-monter-a-bord-en-1912/ | Titanic en VR à Nantes en famille: plonger sur l'épave puis monter à bord en 1912 | voyages | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/maison-froide-en-haute-saone-le-conseil-gratuit-a-demander-avant-tout-devis-de-renovation/ | Maison froide en Haute-Saône: le conseil gratuit à demander avant tout devis de rénovation | maison | Haute-Saône, Bourgogne-Franche-Comté
- /articles/sorties/cite-de-l-espace-a-toulouse-en-famille-pokemon-lunexplorer-et-le-bon-rythme-de-visite/ | Cité de l'espace à Toulouse en famille: Pokémon, LuneXplorer et le bon rythme de visite | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/saint-emilion-en-famille-eglise-souterraine-ruelles-et-chasse-au-tresor/ | Saint-Émilion en famille: église souterraine, ruelles et chasse au trésor | voyages | Saint-Émilion, Gironde, Nouvelle-Aquitaine
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/petite-terre-en-famille-le-lac-dziani-moya-et-dzaoudzi-en-une-journee/ | Petite-Terre en famille: le lac Dziani, Moya et Dzaoudzi en une journée | voyages | Mayotte, Mayotte
- /articles/voyages/tour-eiffel-en-famille-sommet-ou-2e-etage-quel-billet-choisir-selon-l-age-des-enfants/ | Tour Eiffel en famille: sommet ou 2e étage, quel billet choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/maison/equiper-sa-maison-en-sarthe-aide-caf-jusqu-a-600-envie-maine-et-occasion-solidaire/ | Équiper sa maison en Sarthe: aide Caf jusqu'à 600 €, Envie Maine et occasion solidaire | maison | Sarthe, Pays de la Loire
- /articles/voyages/la-mangrove-de-genipa-en-famille-en-bateau-depuis-les-trois-ilets/ | La mangrove de Génipa en famille, en bateau depuis les Trois-Îlets | voyages | Les Trois-Îlets, Martinique, Martinique
- /articles/activites/manoir-de-l-automobile-a-loheac-en-famille-400-vehicules-vieux-metiers-et-visite-gratuite-avant-10-ans/ | Manoir de l'Automobile à Lohéac en famille: 400 véhicules, vieux métiers et visite gratuite avant 10 ans | activites | Lohéac, Ille-et-Vilaine, Bretagne
- /articles/sorties/canoe-raft-sur-la-riviere-des-marsouins-une-premiere-descente-en-famille-a-saint-benoit/ | Canoë raft sur la rivière des Marsouins: une première descente en famille à Saint-Benoît | sorties | Saint-Benoît, La Réunion, La Réunion

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-10-31T10:28:17.432Z
- refresh | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-11-16T04:35:04.037Z
- refresh | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-11-30T17:33:30.388Z
- opportunity | /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | 2026-10-24T03:31:56.628Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- opportunity | /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | 2026-10-29T17:29:29.382Z
- refresh | /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | 2026-12-20T12:22:38.316Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- refresh | /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | 2026-12-17T13:28:34.491Z
- refresh | /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | 2026-12-09T11:29:15.715Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z
- opportunity | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-10-30T12:36:12.349Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-11-21T23:34:21.270Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-12-10T18:29:24.261Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-12-23T04:22:31.360Z
- opportunity | /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | 2026-10-11T11:27:54.175Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/ | 2026-12-24T01:22:58.880Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261224-1814-titre-de-travail-renover-sa-maison-dans-l-oise-par-ou-commencer-pour-n
- HEAD: publication: phase 2 20261224-1814-titre-de-travail-renover-sa-maison-dans-l-oise-par-ou-commencer-pour-n

---
category: "maison"
title: "Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides"
subtitle: "Conseil gratuit, rendez-vous obligatoire et ordre des demandes, avant de signer le moindre devis"
summary: "Dans l'Oise, commencez par le conseil gratuit de l'ADIL avant tout devis: parcours, aides cumulables et erreurs qui font perdre MaPrimeRénov'."
keywords:
  - "rénovation maison Oise"
  - "MaPrimeRénov' Oise"
  - "ADIL de l'Oise"
  - "aides rénovation énergétique"
location:
  department: "Oise"
  region: "Hauts-de-France"
reviewAt: "2027-01-10"
sources:
  - title: "Département de l'Oise, aide aux travaux d'économie d'énergie et rôle de l'ADIL"
    url: "https://oise.fr/actions/logement-et-habitat/aide-a-la-realisation-de-travaux-deconomie-denergie-ou-dadaptation-a-la-perte-dautonomie"
  - title: "Département de l'Oise, Plan Oise Rénov'"
    url: "https://oise.fr/actions/logement-et-habitat/plan-oise-renov-amelioration-du-parc-prive-du-departement-de-loise"
  - title: "France Rénov', MaPrimeRénov' pour une rénovation d'ampleur"
    url: "https://france-renov.gouv.fr/aides/maprimerenov-renovation-ampleur"
  - title: "France Rénov', rendez-vous personnalisé désormais obligatoire"
    url: "https://france-renov.gouv.fr/actualites/maprimerenov-pour-une-renovation-d-ampleur-un-rendez-vous-personnalise-desormais"
  - title: "economie.gouv.fr, MaPrimeRénov' parcours par geste"
    url: "https://www.economie.gouv.fr/particuliers/faire-des-economies-denergie/maprimerenov-parcours-par-geste-la-prime-pour-la-renovation-energetique"
  - title: "ANIL, rôles et missions de l'ADIL de l'Oise"
    url: "https://www.anil.org/adil-60/roles-et-missions/"
  - title: "Annuaire service-public, ADIL de l'Oise à Beauvais"
    url: "https://lannuaire.service-public.gouv.fr/hauts-de-france/oise/8867bb4f-4abd-4652-babd-f18a34f8dc32"
---

Votre maison est froide l'hiver, la chaudière fatigue, et les appels de démarchage promettent des travaux « presque gratuits ». Dans l'Oise, le bon premier geste n'est ni un devis ni une signature: c'est un rendez-vous gratuit et neutre pour savoir à quelles aides vous avez droit, et dans quel ordre les demander. Signer trop tôt, ou commencer les travaux avant le dépôt du dossier, peut suffire à perdre une aide.

## Le premier rendez-vous: gratuit, neutre, et dans l'Oise

L'ADIL de l'Oise, l'Agence départementale d'information sur le logement, est soutenue par le Département. Elle informe gratuitement, de façon neutre et objective, sur les questions juridiques, financières et fiscales liées au logement, dont la rénovation énergétique. C'est aussi un Espace Conseil France Rénov', le service public de la rénovation de l'habitat: ses conseillers vous aident à voir clair dans les aides et vous renvoient, si besoin, vers le bon interlocuteur local. Elle ne fait pas de démarche commerciale et n'oriente pas vers un professionnel nommé, ce qui change tout par rapport à un vendeur de travaux. Le Département la présente justement comme le recours face aux démarchages téléphoniques abusifs ([Département de l'Oise](https://oise.fr/actions/logement-et-habitat/aide-a-la-realisation-de-travaux-deconomie-denergie-ou-dadaptation-a-la-perte-dautonomie), [ANIL](https://www.anil.org/adil-60/roles-et-missions/)).

Son siège est à Beauvais, au 17 rue Jean-Racine, ouvert du lundi au jeudi de 9 h à 12 h et de 14 h à 17 h. La permanence téléphonique, au 03 44 48 61 30, répond du lundi au vendredi de 9 h à 12 h 30 et de 13 h 30 à 17 h. L'équipe intervient aussi dans toutes les intercommunalités de l'Oise, en permanences, réunions et ateliers: inutile de traverser le département, demandez la permanence la plus proche de chez vous ([annuaire service-public](https://lannuaire.service-public.gouv.fr/hauts-de-france/oise/8867bb4f-4abd-4652-babd-f18a34f8dc32), [ANIL](https://www.anil.org/adil-60/roles-et-missions/)).

Ce rendez-vous n'est pas seulement un bon conseil. Pour une rénovation d'ampleur, le rendez-vous personnalisé avec un conseiller France Rénov' est obligatoire avant de déposer la demande MaPrimeRénov', et l'attestation remise à l'issue de l'échange doit être jointe au dossier. Autant le prendre dès le début du projet, comme le recommande France Rénov' ([France Rénov'](https://france-renov.gouv.fr/actualites/maprimerenov-pour-une-renovation-d-ampleur-un-rendez-vous-personnalise-desormais)).

## Deux parcours, à ne pas confondre

MaPrimeRénov', l'aide de l'État versée par l'Anah, l'Agence nationale de l'habitat, se demande de deux façons très différentes.

La rénovation d'ampleur vise un gain d'au moins deux classes énergétiques, par exemple passer d'un logement classé F à un logement classé D. Elle concerne les logements classés E, F ou G, construits depuis au moins 15 ans et occupés en résidence principale. Il faut réaliser au moins deux gestes d'isolation (murs, fenêtres, sols ou toiture), confier les travaux à un artisan RGE, reconnu garant de l'environnement, et être accompagné tout au long du projet par Mon Accompagnateur Rénov', lui aussi obligatoire: audit énergétique, plan de financement, aide au dossier et à l'analyse des devis. En maison individuelle, le chauffage et l'eau chaude doivent devenir décarbonés: un projet qui maintient ou renouvelle une chaudière au gaz, ou au fioul, n'ouvre pas droit à l'aide. L'aide peut financer jusqu'à 80 % de 40 000 euros de travaux, selon vos revenus, et vous devez ensuite vivre dans le logement pendant trois ans ([France Rénov'](https://france-renov.gouv.fr/aides/maprimerenov-renovation-ampleur)).

Le parcours par geste, lui, finance un travail ciblé, surtout le changement de chauffage. Il s'est fortement resserré: depuis le 1er septembre 2026, l'isolation, la ventilation, les équipements au bois et le solaire thermique n'y sont plus pris en compte. Restent notamment la pompe à chaleur air/eau ou géothermique, le raccordement à un réseau de chaleur, la dépose d'une cuve à fioul et l'audit énergétique réalisé avec un geste de travaux. Le logement doit être une résidence principale construite depuis au moins 15 ans, les travaux réalisés par un professionnel RGE, et le montant dépend de votre catégorie de revenus, calculée à partir du revenu fiscal de référence de l'année précédente ([economie.gouv.fr](https://www.economie.gouv.fr/particuliers/faire-des-economies-denergie/maprimerenov-parcours-par-geste-la-prime-pour-la-renovation-energetique)).

Concrètement, si votre projet est « isoler les combles et changer les fenêtres », ne partez pas du principe qu'une prime par geste suivra: c'est le conseiller qui vous dira si votre logement relève plutôt de la rénovation d'ampleur, ou d'autres aides comme l'éco-prêt à taux zéro.

## Les aides qui peuvent s'ajouter, dont celle du Département

MaPrimeRénov' peut, sous conditions, se cumuler avec les aides des collectivités locales, l'éco-prêt à taux zéro et la TVA réduite à 5,5 % sur les travaux ([France Rénov'](https://france-renov.gouv.fr/aides/maprimerenov-renovation-ampleur)).

Dans l'Oise, le Département abonde les aides de l'Anah pour réduire le reste à charge: jusqu'à 6 500 euros pour un propriétaire occupant sa résidence principale, sous condition de ressources, au seuil Anah des ménages modestes. Le Plan Oise Rénov', mené avec l'Anah pour les intercommunalités qui n'ont pas leur propre dispositif, affiche une période 2023-2026, avec un accompagnement gratuit des ménages éligibles par SOLIHA, au 0 800 674 236. Sa période affichée se termine en décembre 2026: avant de compter dessus pour un projet en 2027, demandez à l'ADIL ou à SOLIHA si le dispositif est prolongé et si votre commune est concernée ([Département de l'Oise](https://oise.fr/actions/logement-et-habitat/aide-a-la-realisation-de-travaux-deconomie-denergie-ou-dadaptation-a-la-perte-dautonomie), [Plan Oise Rénov'](https://oise.fr/actions/logement-et-habitat/plan-oise-renov-amelioration-du-parc-prive-du-departement-de-loise)).

Les barèmes et plafonds de ressources changent selon les années et la taille du foyer: ne vous fiez pas à un montant lu sur un prospectus ou un site commercial. Le conseiller France Rénov' vérifie votre catégorie de revenus et les aides mobilisables dans votre situation, sans vous vendre quoi que ce soit.

## L'ordre qui protège vos aides

1. Prenez rendez-vous avec un conseiller France Rénov', dans l'Oise via l'ADIL, avant tout devis signé. Vous repartirez avec l'attestation nécessaire si vous visez une rénovation d'ampleur.
2. Définissez le parcours adapté à votre logement, puis, pour une rénovation d'ampleur, choisissez Mon Accompagnateur Rénov' dans la liste des accompagnateurs de votre territoire que le conseiller vous remettra.
3. Demandez plusieurs devis à des artisans RGE et comparez-les, sans signer ni démarrer les travaux: le dossier de demande doit être déposé avant le début du chantier, et il est recommandé d'attendre la décision d'octroi de l'aide avant de lancer les travaux, car elle n'est pas automatique.
4. Une fois les travaux terminés, déposez les factures dans votre espace en ligne pour demander le versement.

Les erreurs qui coûtent cher sont presque toujours les mêmes: signer un devis sous la pression d'un démarcheur, commencer avant le dépôt du dossier, choisir une entreprise non RGE, ou prévoir une nouvelle chaudière au gaz dans un projet de rénovation d'ampleur. La seule exception au dépôt préalable concerne les urgences, comme une panne de chauffage en hiver ou une panne de chauffe-eau, avec un dossier à déposer ensuite dans un délai limité ([economie.gouv.fr](https://www.economie.gouv.fr/particuliers/faire-des-economies-denergie/maprimerenov-parcours-par-geste-la-prime-pour-la-renovation-energetique)).

## Préparer le rendez-vous

Pour que l'échange soit utile dès la première fois, apportez votre dernier avis d'imposition, qui sert à déterminer votre catégorie de revenus, et ce que vous savez de votre logement: année de construction, surface, mode de chauffage et d'eau chaude, et diagnostic de performance énergétique si vous en avez un. Notez aussi vos factures d'énergie récentes et les travaux que vous envisagez, même si l'idée est encore floue. Le conseiller est là pour trier avec vous, pas pour valider un devis déjà signé.

Un dernier réflexe: si un interlocuteur vous promet une aide sans connaître vos revenus ni votre logement, ou vous presse de signer le jour même, raccrochez et appelez l'ADIL de l'Oise au 03 44 48 61 30. Le conseil public est gratuit, neutre, et c'est lui qui conditionne la suite de votre dossier.


### Publication en cours

- Branche: automation/publication-region-20261224-1854-oceanman-martinique-premiere-edition-du-18-au-20-juin-2027-preparer-un
- HEAD: publication: phase 1 oceanman-martinique-premiere-edition-du-18-au-20-juin-2027-preparer-un

## Sujet retenu
OCEANMAN Martinique, première édition du 18 au 20 juin 2027 : préparer un week-end de nage en eau libre en famille, avec la course enfants OceanKids. Titre de travail : « OCEANMAN Martinique 2027 en famille : la course enfants de 500 m et les formats pour les parents ». L'OCEANMAN est un circuit international de nage en eau libre qui fait étape pour la première fois en Martinique, avec cinq formats : 10 km, 5 km, sprint 2 km, relais OceanTeams et course enfants OceanKids sur 500 m. Le lieu annoncé par les calendriers de course est Les Trois-Îlets ; le journaliste revérifiera le lieu exact des départs sur la page officielle de la course avant rédaction, car la page Martinique Tourisme ne le précise pas.

## Besoin du lecteur
Comprendre ce qu'est cette première édition, qui peut participer à chaque format, et comment une famille organise le week-end : l'enfant sur le 500 m du samedi 19 juin 2027 à 9 h 30, un parent sur le sprint 2 km ou le relais, l'autre en spectateur. Le lecteur doit aussi savoir ce qui reste à vérifier avant de s'inscrire : âges exacts d'OceanKids, tarifs, certificat ou autorisation parentale, bouée de sécurité obligatoire, horaires de retrait des dossards et lieu précis des départs. Ne pas affirmer ces points sans la page officielle d'inscription : ils ne figurent pas sur la page Martinique Tourisme consultée.

## Valeur éditoriale
Première édition en Martinique, donc un sujet nouveau pour Fam Space, sans doublon avec les articles récents (Carnaval 2027, dauphins, mangrove de Génipa). La matière dépasse l'annonce : choisir son format selon le niveau de nage, préparer un enfant à 500 m en mer sans pression de temps, la bouée obligatoire, les barrières horaires des longues distances (2,5 km en 1 h 15, 5 km en 2 h 30), la qualification possible pour la finale mondiale du circuit, et prolonger le week-end aux Trois-Îlets. Martinique Tourisme invite explicitement à arriver avant ou rester après en famille, ce qui donne l'angle séjour. Écartés : Carnaval 2027 (déjà publié le 7 décembre), Tour des Yoles Rondes 2027 (parcours non publié, plus lointain), Martinique Surf Pro (édition 2027 non confirmée), championnat de photo sous-marine de mai 2027 (public familial trop étroit).

## Affiliation
Aucune offre de billets partenaire ne vend l'inscription à la course : l'inscription se fait sur le site officiel OCEANMAN, liené depuis Martinique Tourisme. Recherches faites chez GetYourGuide (offres Martinique nombreuses mais aucune liée à la course), Tiqets et Klook (aucune offre d'activité en Martinique trouvée). Pistes secondaires réellement vérifiées pour prolonger le week-end aux Trois-Îlets : GetYourGuide, demi-journée en mer snorkeling et nage avec les tortues au départ des Trois-Îlets, petit groupe, matériel fourni : https://www.getyourguide.com/les-trois-ilets-l141126/martinique-small-group-sea-outing-with-aperitif-swimming-and-snorkeling-t1230810/ . Hébergement : page Expedia.fr des hôtels aux Trois-Îlets, qui liste des établissements familiaux à la Pointe du Bout (Hôtel La Pagerie, Carayou Hôtel et Spa, Hôtel Bambou et Spa) : https://www.Expedia.fr/Trois-Ilets-Hotel.d9340.Voyage-Guide-Hotels . L'établissement précis retenu dans l'article devra être revérifié à la phase de rédaction, identité, couchages et conditions, sans affirmer de tarif ni de disponibilité non consultés.

## Sources de départ
- Martinique Tourisme, page officielle de l'événement, dates, programme des cinq courses, horaires et bouée obligatoire : https://www.martinique.org/fr/oceanman2027
- Page officielle OCEANMAN de la course, lienée depuis Martinique Tourisme, pour l'inscription, les âges, les tarifs et le lieu exact (page en JavaScript, à ouvrir en navigateur) : https://oceanmanswim.com/races/martinique-caribbean-2027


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
