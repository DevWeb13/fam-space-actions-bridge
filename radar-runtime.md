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
  "generatedAt": "2026-12-22T01:23:07.596Z",
  "dataThrough": "2026-12-20",
  "from": "2026-11-23",
  "refresh": [
    {
      "url": "/articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/",
      "title": "Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt",
      "category": "sorties",
      "publishedAt": "2026-11-24T20:10:02+01:00",
      "location": {
        "city": "Roura",
        "department": "Guyane",
        "region": "Guyane"
      },
      "ageDays": 28,
      "rapidDrop": true,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-01",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 50,
      "recentImpressions": 3,
      "score": 176,
      "signal": "uncertain",
      "basis": "Visibilité récente : 50 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "le sourou guyane",
        "le sourou",
        "sourou guyane",
        "camp sourou guyane",
        "carbet le sourou guyane"
      ]
    },
    {
      "url": "/articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/",
      "title": "Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel",
      "category": "voyages",
      "publishedAt": "2026-11-23T22:02:40+01:00",
      "location": {
        "city": "Cherrueix",
        "department": "Ille-et-Vilaine",
        "region": "Bretagne"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-11-25",
      "peakEnd": "2026-11-27",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 44,
      "recentImpressions": 12,
      "score": 96,
      "signal": "uncertain",
      "basis": "Visibilité récente : 44 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.054,
      "focusQueries": [
        "centre de char à voile char en baie",
        "char en baie",
        "char a voile cherrueix",
        "char à voile cherrueix",
        "char à voile mont saint michel"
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
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 32,
      "recentImpressions": 5,
      "score": 81,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.077,
      "focusQueries": [
        "accrobranche moriani",
        "accrobranche haute-corse",
        "parc aventure moriani",
        "accrobranche haute corse",
        "parcours filets suspendus en corse"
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
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-10",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 32,
      "recentImpressions": 10,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.417,
      "focusQueries": [
        "laep dreux",
        "laep chartres",
        "maison des enfants",
        "lieu d'accueil parent enfant",
        "lieu parent enfant"
      ]
    },
    {
      "url": "/articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/",
      "title": "Près de Saint-Florent, découvrir la Corse en ULM avec un ado",
      "category": "voyages",
      "publishedAt": "2026-11-23T05:03:01+01:00",
      "location": {
        "city": "",
        "department": "Haute-Corse",
        "region": "Corse"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 31,
      "recentImpressions": 9,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 31 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.273,
      "focusQueries": [
        "vol touristique ulm corse-du-sud",
        "corsica ulm saint florent",
        "vol touristique / ulm corse-du-sud",
        "vol touristique ulm haute-corse",
        "vol touristique / ulm haute-corse"
      ]
    },
    {
      "url": "/articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/",
      "title": "LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ?",
      "category": "parentalite",
      "publishedAt": "2026-11-05T22:04:17+01:00",
      "location": {
        "city": "",
        "department": "Loir-et-Cher",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 47,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 27,
      "recentImpressions": 7,
      "score": 60,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 27 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "LAEP Loir-et-Cher",
        "lieu accueil enfants parents Blois Vendôme Romorantin",
        "rencontrer parents bébé Loir-et-Cher"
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
      "ageDays": 8,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 23,
      "recentImpressions": 8,
      "score": 45,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/",
      "title": "Luminiscence à Lille en famille: préparer sa soirée à la Treille",
      "category": "evenements",
      "publishedAt": "2026-11-30T02:40:56+01:00",
      "location": {
        "city": "Lille",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 22,
      "rapidDrop": true,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-03",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 58,
      "recentImpressions": 20,
      "score": 114,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 58 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Luminiscence Lille en famille",
        "L’Odyssée Céleste",
        "Notre-Dame-de-la-Treille"
      ]
    },
    {
      "url": "/articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/",
      "title": "Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants?",
      "category": "evenements",
      "publishedAt": "2026-12-11T20:03:59+01:00",
      "location": {
        "city": "Rennes",
        "department": "Ille-et-Vilaine",
        "region": "Bretagne"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 49,
      "recentImpressions": 15,
      "score": 102,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 49 impressions sur trois jours, puis 15 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "festival Travelling 2027 Rennes en famille",
        "Travelling Junior 2027",
        "cinéma enfants Rennes février 2027",
        "Habiter les nuits Antipode"
      ]
    },
    {
      "url": "/articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/",
      "title": "Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir?",
      "category": "evenements",
      "publishedAt": "2026-11-12T18:02:09+01:00",
      "location": {
        "city": "Clermont-Ferrand",
        "department": "Puy-de-Dôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 40,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-20",
      "peakImpressions": 24,
      "recentImpressions": 8,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 24 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "festival court métrage Clermont-Ferrand 2027 famille",
        "séances jeune public Clermont-Ferrand",
        "festival Clermont-Ferrand enfants"
      ]
    },
    {
      "url": "/articles/bons-plans/carte-avantage-adulte-sncf-quand-est-elle-interessante-avec-des-enfants/",
      "title": "Carte Avantage Adulte SNCF: quand est-elle intéressante avec des enfants?",
      "category": "bons-plans",
      "publishedAt": "2026-08-29T16:41:39+02:00",
      "ageDays": 115,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-20",
      "peakImpressions": 920,
      "recentImpressions": 640,
      "score": 280,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Carte Avantage Adulte SNCF",
        "réduction train famille"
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
      "ageDays": 47,
      "rapidDrop": false,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-11",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-20",
      "peakImpressions": 348,
      "recentImpressions": 178,
      "score": 170,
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
      "url": "/articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/",
      "title": "ÉduConnect parents: activer son compte et retrouver ses enfants",
      "category": "parentalite",
      "publishedAt": "2026-09-12T20:02:41+02:00",
      "ageDays": 101,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-20",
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
      "url": "/articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/",
      "title": "Wow Safari Thoiry en famille: tarifs 2026, billets et durée",
      "category": "activites",
      "publishedAt": "2026-08-17T15:04:07+02:00",
      "location": {
        "city": "Thoiry",
        "department": "Yvelines",
        "region": "Île-de-France"
      },
      "ageDays": 127,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-20",
      "peakImpressions": 227,
      "recentImpressions": 82,
      "score": 145,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Wow Safari Thoiry famille",
        "activité famille Yvelines"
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
      "ageDays": 43,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-20",
      "peakImpressions": 287,
      "recentImpressions": 148,
      "score": 139,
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
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 893,
      "recentClicks": 82,
      "recentPosition": 4.785,
      "retention": 2.523
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 342,
      "recentClicks": 24,
      "recentPosition": 2.904,
      "retention": 0.919
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 793,
      "recentClicks": 12,
      "recentPosition": 8.079,
      "retention": 0.999
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1123,
      "recentClicks": 10,
      "recentPosition": 6.956,
      "retention": 8.079
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1009,
      "recentClicks": 8,
      "recentPosition": 7.8,
      "retention": 0.822
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 125,
      "recentClicks": 8,
      "recentPosition": 5.736,
      "retention": 1.25
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 457,
      "recentClicks": 7,
      "recentPosition": 7.379,
      "retention": 0.927
    },
    {
      "url": "/articles/voyages/marches-de-noel-de-colmar-avec-des-enfants-en-2026-1-ou-2-jours-et-ou-dormir/",
      "title": "Marchés de Noël de Colmar avec des enfants en 2026: 1 ou 2 jours et où dormir",
      "category": "voyages",
      "recentImpressions": 168,
      "recentClicks": 7,
      "recentPosition": 5.988,
      "retention": 3.17
    },
    {
      "url": "/articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/",
      "title": "Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël",
      "category": "evenements",
      "recentImpressions": 324,
      "recentClicks": 6,
      "recentPosition": 6.515,
      "retention": 1.087
    },
    {
      "url": "/articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/",
      "title": "Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026",
      "category": "maison",
      "recentImpressions": 323,
      "recentClicks": 6,
      "recentPosition": 9.715,
      "retention": 1.41
    }
  ],
  "excluded": {
    "expired": 245,
    "cooling": 74
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel | voyages | Cherrueix, Ille-et-Vilaine, Bretagne
- /articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/ | Le Mont-Saint-Michel en famille à petit prix en automne et en hiver | bons-plans | Le Mont-Saint-Michel, Manche, Normandie
- /articles/evenements/terra-aletia-saint-malo-famille-2026/ | Terra Aletia 2026 à Saint-Malo: un voyage immersif dans l’univers des corsaires | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/mont-saint-michel-en-famille-en-2026-une-journee-ou-un-week-end-ou-dormir-et-quel-budget-prevoir/ | Mont-Saint-Michel en famille en 2026: une journée ou un week-end, où dormir et quel budget prévoir | voyages | Le Mont-Saint-Michel, Manche, Normandie
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/sorties/parc-family-aventure-en-haute-loire-tarifs-parcours-et-conseils-en-famille/ | Parc Family Aventure La Séauve: tarifs 2026 et parcours dès 3 ans | sorties | La Séauve-sur-Semène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | Près de Saint-Florent, découvrir la Corse en ULM avec un ado | voyages | Haute-Corse, Corse
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/evenements/citatella-in-festa-bastia-2026-famille/ | Citatella in Festa 2026 à Bastia: préparer la fête du 15 août en famille | evenements | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/aeroport-de-lille-avec-des-enfants-preparer-le-depart-jusqu-a-l-embarquement/ | Aéroport de Lille avec des enfants: préparer le départ jusqu’à l’embarquement | vie-pratique | Lesquin, Nord, Hauts-de-France
- /articles/sorties/chapelle-de-ronchamp-en-famille-tarifs-2026-et-conseils-de-visite/ | Chapelle de Ronchamp en famille: tarifs 2026 et conseils de visite | sorties | Ronchamp, Haute-Saône, Bourgogne-Franche-Comté
- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-avantage-adulte-sncf-quand-est-elle-interessante-avec-des-enfants/ | Carte Avantage Adulte SNCF: quand est-elle intéressante avec des enfants? | bons-plans
- /articles/bons-plans/carte-familles-nombreuses-reductions-demarches/ | Carte Familles Nombreuses: réductions, conditions et demande en ligne | bons-plans
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/train-de-la-rhune-avec-des-enfants-billets-duree-et-conseils-en-2026/ | Train de la Rhune avec des enfants: billets, durée et conseils en 2026 | voyages | Sare, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/zoo-des-sables-en-famille-la-visite-d-hiver-et-de-printemps-animaux-horaires-et-budget/ | Zoo des Sables en famille: la visite d'hiver et de printemps, animaux, horaires et budget | sorties | Les Sables-d'Olonne, Vendée, Pays de la Loire
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/ | ÉduConnect parents: activer son compte et retrouver ses enfants | parentalite
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/vie-pratique/france-services-en-charente-ou-obtenir-de-l-aide-pour-ses-demarches-administratives/ | France services en Charente: où obtenir de l'aide pour ses démarches administratives ? | vie-pratique | Charente, Nouvelle-Aquitaine
- /articles/parentalite/a-pamandzi-decouvrir-le-laep-avec-son-jeune-enfant/ | À Pamandzi, découvrir le LAEP avec son jeune enfant | parentalite | Pamandzi, Mayotte, Mayotte
- /articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/ | Wow Safari Thoiry en famille: tarifs 2026, billets et durée | activites | Thoiry, Yvelines, Île-de-France
- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/sorties/chateau-de-breteuil-en-famille-contes-de-perrault-jardins-et-visite-du-chateau/ | Château de Breteuil en famille: contes de Perrault, jardins et visite du château | sorties | Choisel, Yvelines, Île-de-France
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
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
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/voyages/marches-de-noel-de-colmar-avec-des-enfants-en-2026-1-ou-2-jours-et-ou-dormir/ | Marchés de Noël de Colmar avec des enfants en 2026: 1 ou 2 jours et où dormir | voyages | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/fanabriques-colmar-2026-famille/ | Fana'Briques 2026 à Colmar: un week-end LEGO en famille | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | Colmar avec des enfants quand il pleut: quel musée choisir ? | vie-pratique | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël | evenements | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/vie-pratique/garde-d-enfants-sur-horaires-atypiques-a-angers-qui-peut-demander-l-aide-du-ccas/ | Garde d'enfants sur horaires atypiques à Angers: qui peut demander l'aide du CCAS? | vie-pratique | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire en septembre 2026? | activites | Rodez, Aveyron, Occitanie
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
- /articles/sorties/grand-aquarium-de-saint-malo-en-famille-requins-bassins-tactiles-et-expedition-nautibus/ | Grand Aquarium de Saint-Malo en famille: requins, bassins tactiles et Expédition Nautibus | sorties | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/sorties/a-dijon-decouvrir-la-gastronomie-en-famille-a-la-cite/ | À Dijon, découvrir la gastronomie en famille à la Cité | sorties | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/l-aiguille-du-midi-en-famille-a-partir-de-quel-age-monter-a-3-842-metres/ | L'Aiguille du Midi en famille: à partir de quel âge monter à 3 842 mètres ? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-puy-de-dome-le-conseil-gratuit-a-appeler-avant-de-signer-un-devis/ | Rénover sa maison dans le Puy-de-Dôme: le conseil gratuit à appeler avant de signer un devis | maison | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/les-baux-de-provence-en-famille-un-week-end-entre-chateau-medieval-et-carrieres-des-lumieres/ | Les Baux-de-Provence en famille: un week-end entre château médiéval et Carrières des Lumières | voyages | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/activite-sport-ou-culture-dans-l-orne-jusqu-a-80-d-aide-caf-par-enfant/ | Activité sport ou culture dans l'Orne: jusqu'à 80 € d'aide Caf par enfant | bons-plans | Orne, Normandie
- /articles/sorties/bioparc-de-doue-la-fontaine-en-famille-visiter-le-zoo-troglodytique-en-hiver/ | Bioparc de Doué-la-Fontaine en famille: visiter le zoo troglodytique en hiver | sorties | Doué-en-Anjou, Maine-et-Loire, Pays de la Loire
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/activites/grotte-de-niaux-en-famille-decouvrir-les-animaux-du-salon-noir/ | Grotte de Niaux en famille: découvrir les animaux du Salon Noir | activites | Niaux, Ariège, Occitanie
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/parc-des-loups-du-gevaudan-en-famille-observer-les-meutes-sans-confondre-legende-et-vrai-loup/ | Parc des Loups du Gévaudan en famille: observer les meutes sans confondre légende et vrai loup | activites | Saint-Léger-de-Peyre, Lozère, Occitanie

### Historique Radar lié

- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- opportunity | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-10-20T22:29:05.422Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | 2026-12-07T20:52:00.912Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | 2026-12-03T13:33:13.984Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- opportunity | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-10-30T12:36:12.349Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-11-21T23:34:21.270Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-12-10T18:29:24.261Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | 2026-10-11T11:27:54.175Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261222-1014-composter-en-famille-dans-l-eurometropole-de-metz-avec-ou-sans-jardin-
- HEAD: publication: phase 2 20261222-1014-composter-en-famille-dans-l-eurometropole-de-metz-avec-ou-sans-jardin-

---
category: "maison"
title: "Composteur gratuit à Metz: le bon modèle selon votre logement"
subtitle: "Jardin, appartement ou immeuble: quatre solutions dans l'Eurométropole"
summary: "À Metz, composteur gratuit, lombricomposteur ou compostage partagé: choisissez selon votre logement et démarrez sans odeurs ni moucherons."
keywords:
  - "composteur gratuit Metz"
  - "composter en appartement Metz"
  - "compostage partagé Eurométropole de Metz"
location:
  city: "Metz"
  department: "Moselle"
  region: "Grand Est"
sources:
  - title: "Eurométropole de Metz, composteurs gratuits pour les habitants"
    url: "https://www.eurometropolemetz.eu/fileadmin/user_upload/mediatheque_metropole/PRESSE/Annee_2026/CP_Composteurs.pdf"
  - title: "Eurométropole de Metz, règlement de mise à disposition des composteurs"
    url: "https://www.eurometropolemetz.eu/fileadmin/user_upload/mediatheque_metropole/telechargement/dechets/20221205_REGLEMENT_COMPOSTEURS_INDIVIDUELS.pdf"
  - title: "Ville de Metz, propreté et demande de composteur"
    url: "https://metz.fr/demarches/proprete.php"
  - title: "Ville de Metz, sites de compostage de quartier"
    url: "https://metz.fr/engager-entraider/etre_eco-citoyen/compostage_de_quartier.php"
  - title: "ADEME, 5 règles pour réussir son compost"
    url: "https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost"
  - title: "ADEME, composter ses déchets en appartement"
    url: "https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement"
---

Dans l'Eurométropole de Metz, composter ne suppose pas forcément un grand jardin. La collectivité met gratuitement des composteurs à disposition des foyers qui en font la demande, et elle accompagne aussi les solutions en immeuble et dans les quartiers. Le bon choix dépend surtout de votre logement: jardin privatif, appartement sans extérieur, ou copropriété avec un coin d'espace vert.

## Avec un jardin: le composteur individuel gratuit

Si vous avez un jardin ou un espace extérieur privatif, c'est la voie la plus simple. L'Eurométropole propose quatre modèles, en bois ou en plastique recyclé, de 300 ou 600 litres, jusqu'à deux composteurs par foyer, comme l'indique son [communiqué du 10 février 2026](https://www.eurometropolemetz.eu/fileadmin/user_upload/mediatheque_metropole/PRESSE/Annee_2026/CP_Composteurs.pdf). Le 300 litres suffit à une famille qui composte surtout les déchets de cuisine et un peu de tonte. Le 600 litres convient mieux si le jardin produit beaucoup de feuilles, de tailles et de tontes, ou si vous cuisinez pour une grande tablée.

Le composteur se pose directement sur un sol naturel, sans fond: les organismes du sol font le travail, sans accélérateur à acheter. Il est fourni en kit et tient dans une petite voiture, ce qui facilite le retrait.

La demande se fait en ligne, via le formulaire accessible depuis la [page propreté de la Ville de Metz](https://metz.fr/demarches/proprete.php). Préparez une pièce d'identité et un justificatif de domicile: le [règlement de mise à disposition](https://www.eurometropolemetz.eu/fileadmin/user_upload/mediatheque_metropole/telechargement/dechets/20221205_REGLEMENT_COMPOSTEURS_INDIVIDUELS.pdf) les demande pour valider la commande. Le matériel reste la propriété de la collectivité: il est attribué à votre adresse, vous en assurez l'entretien, et vous le restituez propre et vide si vous déménagez. Aucun échange n'est prévu pendant sept ans, sauf usage anormal, donc choisissez la contenance avec un peu de marge.

Le retrait se fait lors de permanences organisées régulièrement sur le territoire métropolitain. Les dates changent d'une année sur l'autre: vérifiez la prochaine permanence au moment de votre demande plutôt que de vous fier à une ancienne liste.

## Sans jardin: le lombricomposteur en intérieur

En appartement, l'Eurométropole propose un lombricomposteur, un bac où des vers décomposent les déchets de cuisine. Il trouve sa place dans une cuisine, un placard ventilé ou sur un balcon abrité du soleil et de la pluie. L'[ADEME](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement) précise les conditions qui lui conviennent: une température entre 15 et 25 degrés et une humidité forte, mais pas excessive.

Au démarrage, on installe une litière humide, on dépose les vers, puis on attend deux à trois semaines avant les premiers apports réguliers. Ensuite, les déchets de cuisine coupés en petits morceaux conviennent bien: épluchures, marc de café, feuilles de thé. En revanche, évitez la viande, les produits laitiers, les agrumes, l'ail, l'oignon et le poireau, qui gênent les vers. Une litière ajoutée régulièrement limite les moucherons, le désagrément le plus fréquent quand on débute.

Comptez environ quatre mois pour obtenir un compost mûr, grumeleux et à l'odeur de terre. Le bac du bas récupère aussi un liquide, le lombrithé, qui s'utilise dilué au dixième dans l'eau d'arrosage des plantes d'intérieur et des jardinières.

## En immeuble: le compostage partagé en pied d'immeuble

Si votre immeuble dispose d'un espace extérieur commun, le compostage partagé évite à chacun de gérer un bac en intérieur. Trois conditions sont demandées: au moins deux habitants référents, un espace privé accessible d'environ 10 m², et l'accord du syndic ou du propriétaire. Une fois ces critères remplis, le matériel est fourni selon le nombre de participants, et une animation peut aider les voisins à prendre les bons réflexes dès le départ.

C'est souvent la solution la plus confortable pour les familles en appartement: les apports se font en bas de chez soi, l'entretien est partagé, et les enfants voient concrètement où vont les épluchures. Le point à anticiper, c'est l'organisation entre voisins: qui brasse, qui apporte la matière sèche, qui suit le remplissage. Mieux vaut en parler avant l'installation qu'après.

## Sans espace privatif: les sites de compostage de quartier

Quand il n'y a ni jardin ni cour d'immeuble utilisable, des sites de compostage de quartier sont installés sur l'espace public, à Metz et à Lorry-lès-Metz. Ils sont gérés par des associations, avec du matériel fourni par l'Eurométropole et des référents formés. L'accès se fait lors de permanences associatives, ce qui permet de vérifier les consignes et d'éviter les erreurs de tri. La [Ville de Metz](https://metz.fr/engager-entraider/etre_eco-citoyen/compostage_de_quartier.php) présente ces sites et renvoie vers la carte pour trouver le plus proche de chez vous. Plusieurs sont associés à des bacs de plantation ou des potagers en accès libre: le compost produit sert sur place, et les enfants peuvent suivre le cycle jusqu'aux légumes.

## Bien démarrer, quelle que soit la solution

Trois règles font presque tout, rappelle l'Eurométropole: équilibrer déchets secs et humides, maintenir une humidité adaptée, et aérer régulièrement. Concrètement, chaque apport d'épluchures ou de tonte gagne à être couvert d'une poignée de matière sèche: feuilles mortes, paille, carton déchiré, sciure. C'est ce geste simple qui limite odeurs et moucherons.

L'[ADEME](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) conseille aussi de mélanger des déchets grossiers et fins, de couper les végétaux durs, et de brasser de temps en temps, surtout au début. Un compost trop humide sent mauvais et se tasse: ajoutez de la matière sèche. Un compost trop sec ne se décompose plus: arrosez légèrement. L'emplacement idéal reçoit à la fois un peu d'ombre et un peu de soleil.

Côté apports, allez-y sans hésiter pour les épluchures, le marc de café, les fanes, les fruits et légumes abîmés, les feuilles et les fleurs fanées. Soyez prudents avec les mauvaises herbes, dont les graines peuvent germer, et avec les végétaux malades. Ne mettez jamais de verre, de métal, de plastique, de bois vernis ou peint, ni de produits chimiques.

Pour les enfants, le tri peut devenir un réflexe simple: un petit bac sur le plan de travail, vidé chaque jour ou tous les deux jours, et une règle claire sur ce qui y va. Inutile d'en faire une leçon: observer les vers d'un lombricomposteur ou la chaleur d'un composteur de jardin suffit souvent à créer l'habitude.

## Combien de temps avant d'utiliser le compost ?

Dans un composteur de jardin, comptez 9 à 12 mois pour transformer les biodéchets en compost mûr, sombre, homogène et à l'odeur de sous-bois. Il enrichit alors le potager, sert de paillage au pied des arbres, ou se mélange à la terre, un tiers de compost pour deux tiers de terre, pour les plantations et les semis en jardinière.

Le bénéfice se voit aussi avant: une poubelle allégée d'une bonne partie des déchets de cuisine et de jardin, et moins d'allers-retours en déchèterie pour les déchets verts. Commencez par la solution adaptée à votre logement, même modeste: un compostage régulier vaut mieux qu'un grand projet remis à plus tard.


### Publication en cours

- Branche: automation/publication-region-20261222-1054-cite-de-l-espace-a-toulouse-en-famille-avec-l-exposition-temporaire-po
- HEAD: publication: phase 1 cite-de-l-espace-a-toulouse-en-famille-avec-l-exposition-temporaire-po

## Sujet retenu
Cité de l'espace à Toulouse en famille, avec l'exposition temporaire Pokémon x ESA. Titre de travail : « Cité de l'espace à Toulouse en famille : Pokémon, LuneXplorer et le bon rythme de visite ». Angle principal : aider les familles à profiter de l'exposition Pokémon x ESA, visible jusqu'au 30 avril 2027 et incluse dans le billet, sans rater le reste du parc. La Cité de l'espace est le parc toulousain dédié à l'espace : plus de 4 000 m² d'expositions, 4 hectares de jardins, planétariums, cinéma IMAX, fusée Ariane, station Mir et expérience LuneXplorer.

## Besoin du lecteur
Le lecteur doit savoir si la visite vaut le déplacement avec ses enfants, ce que l'exposition Pokémon x ESA apporte vraiment, combien de temps prévoir, quel billet choisir entre un jour et deux jours, et comment organiser la journée autour des spectacles et de LuneXplorer. Il doit aussi connaître les limites pratiques : fermeture annuelle à vérifier sur le calendrier officiel, file possible pour l'exposition, taille minimale de 1,30 m pour LuneXplorer, absence de carte promo Pokémon, accès et stationnement.

## Valeur éditoriale
L'article ne doit pas se réduire à Pokémon. Il doit distinguer l'exposition temporaire de 75 m², incluse sans réservation selon la FAQ officielle, des incontournables permanents du parc. Il doit aider à choisir un parcours selon l'âge des enfants, expliquer pourquoi le parc recommande de prévoir large, et signaler les points qui changent la décision : tarifs par âge, gratuité des moins de 5 ans à revérifier sur la billetterie officielle, billet deux jours, horaires variables et fermeture annuelle hivernale. Fam Space apporte un tri clair entre l'attrait Pokémon, la vraie matière spatiale et le budget famille.

## Affiliation
- GetYourGuide, partenaire billets principal : offre « Toulouse: Cité de l'espace E-Ticket » vérifiée le 22 décembre 2026 dans la liste des billets d'entrée à Toulouse, avec une date du jour même. URL vérifiée : https://www.getyourguide.com/en-gb/toulouse-l288/entry-tickets-tc123/ . L'identifiant produit relevé est GYG672631. Récupérer l'URL produit exacte avant rédaction finale, sans l'inventer.
- KKday, partenaire de secours billets : « Cité de l'Espace 1-Day Admission Ticket », offre adulte et enfant 5 à 18 ans vérifiée dans les résultats du 22 décembre 2026. URL exacte : https://www.kkday.com/en/product/607293 . Conditions relevées : billet à usage unique, non échangeable, non modifiable et non remboursable, à revérifier avant publication.
- Tiqets : offre « Cité de l'Espace: Entry Ticket » repérée, produit p975967, mais seule une URL de paiement a été retrouvée. Ne pas utiliser cette URL de paiement comme lien article ; récupérer la fiche produit propre si Tiqets est retenu.
- Hébergement secondaire pour un week-end : Hotel Arena Toulouse, 1 avenue Jean Gonord, 31500 Toulouse, face au secteur de la Cité de l'espace. Identité, chambres familiales, parking gratuit et petit-déjeuner vérifiés par repli web ; la fiche Booking.com du même établissement est signalée dans les résultats, mais son URL exacte n'a pas été récupérée. La retrouver et revérifier capacité et couchages avant tout lien, sans inventer d'URL ni de tarif daté.

## Sources de départ
- Cité de l'espace, FAQ officielle, exposition Pokémon x ESA incluse, sans réservation, dates, niveau 1, boutique et LuneXplorer à partir de 1,30 m : https://www.cite-espace.com/visiter/vous-avez-une-question/
- Cité de l'espace, communiqué officiel du 2 octobre 2026 sur Pokémon x ESA, jusqu'au 30 avril 2027 : https://www.cite-espace.com/assets/uploads/cp-expo-pokemon-x-esa-cite-de-l-espace-02102026.pdf
- Cité de l'espace, programme 2027 et dernier jour de l'exposition le 30 avril 2027 : https://www.cite-espace.com/presse/en-2027-la-cite-de-lespace-fete-ses-30-ans-a-travers-une-programmation-exceptionnelle-et-riche-en-nouveautes/
- Toulouse Tourisme, fiche Cité de l'espace, contenus, Cité des petits et tarifs indicatifs à recouper avec la billetterie officielle : https://www.toulouse-tourisme.com/en/activite/cite-de-lespace/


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
