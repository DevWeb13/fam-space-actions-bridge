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
  "generatedAt": "2026-12-07T09:36:37.317Z",
  "dataThrough": "2026-12-05",
  "from": "2026-11-08",
  "refresh": [
    {
      "url": "/articles/activites/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/",
      "title": "Ferme des Chanteraines en famille: animaux, ateliers et balade gratuite",
      "category": "activites",
      "publishedAt": "2026-11-21T09:59:21+01:00",
      "location": {
        "city": "Villeneuve-la-Garenne",
        "department": "Hauts-de-Seine",
        "region": "Île-de-France"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-11-25",
      "peakEnd": "2026-11-27",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 56,
      "recentImpressions": 8,
      "score": 144,
      "signal": "uncertain",
      "basis": "Visibilité récente : 56 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.111,
      "focusQueries": [
        "aire de jeux parc des chanteraines",
        "ferme des chanteraines",
        "ferme chantereine",
        "ferme de chanteraines villeneuve la garenne",
        "ferme de villeneuve la garenne"
      ]
    },
    {
      "url": "/articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/",
      "title": "Ravioles du Dauphiné: trois repas simples en famille",
      "category": "cuisine",
      "publishedAt": "2026-11-21T22:08:02+01:00",
      "location": {
        "city": "",
        "department": "",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 59,
      "recentImpressions": 14,
      "score": 135,
      "signal": "uncertain",
      "basis": "Visibilité récente : 59 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.143,
      "focusQueries": [
        "ravioles du dauphiné",
        "les ravioles",
        "ravioles du dauphiné fondue de poireaux bouillon",
        "que manger avec des ravioles de romans",
        "les ravioles du dauphiné"
      ]
    },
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
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-01",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 50,
      "recentImpressions": 13,
      "score": 111,
      "signal": "uncertain",
      "basis": "Visibilité récente : 50 impressions sur trois jours, puis 13 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.121,
      "focusQueries": [
        "le sourou guyane",
        "le sourou",
        "sourou guyane",
        "camp sourou guyane",
        "carbet le sourou guyane"
      ]
    },
    {
      "url": "/articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/",
      "title": "Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ?",
      "category": "parentalite",
      "publishedAt": "2026-11-22T18:03:12+01:00",
      "location": {
        "city": "",
        "department": "Vendée",
        "region": "Pays de la Loire"
      },
      "ageDays": 15,
      "rapidDrop": true,
      "peakStart": "2026-11-24",
      "peakEnd": "2026-11-26",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 22,
      "recentImpressions": 2,
      "score": 60,
      "signal": "uncertain",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.333,
      "focusQueries": [
        "day care center near me",
        "lieu d'accueil enfant parent",
        "lieu d'accueil enfants-parents",
        "laep"
      ]
    },
    {
      "url": "/articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/",
      "title": "La Vallée des Saints à Carnoët: visiter les géants de granit en famille",
      "category": "voyages",
      "publishedAt": "2026-11-07T14:01:00+01:00",
      "location": {
        "city": "Carnoët",
        "department": "Côtes-d'Armor",
        "region": "Bretagne"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-11-12",
      "peakEnd": "2026-11-14",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 21,
      "recentImpressions": 1,
      "score": 60,
      "signal": "uncertain",
      "basis": "Visibilité récente : 21 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "combien de temps faut il pour visiter la vallée des saints",
        "la vallée des saints tarifs"
      ]
    },
    {
      "url": "/articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/",
      "title": "Électroménager en panne à Dijon: réparer ou acheter reconditionné",
      "category": "maison",
      "publishedAt": "2026-11-09T13:09:07+01:00",
      "location": {
        "city": "Dijon",
        "department": "Côte-d'Or",
        "region": "Bourgogne-Franche-Comté"
      },
      "ageDays": 28,
      "rapidDrop": true,
      "peakStart": "2026-11-11",
      "peakEnd": "2026-11-13",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 20,
      "recentImpressions": 3,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 20 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "réparation électroménager Dijon",
        "électroménager reconditionné Marsannay",
        "café réparation Marsannay"
      ]
    },
    {
      "url": "/articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/",
      "title": "Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver",
      "category": "voyages",
      "publishedAt": "2026-11-15T01:00:35+01:00",
      "location": {
        "city": "Les Avanchers-Valmorel",
        "department": "Savoie",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 22,
      "rapidDrop": true,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-11-30",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 24,
      "recentImpressions": 7,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 24 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Valmorel sans ski avec enfants",
        "Doucy luge famille",
        "snowtubing Valmorel"
      ]
    },
    {
      "url": "/articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/",
      "title": "Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski",
      "category": "voyages",
      "publishedAt": "2026-11-26T14:00:03+01:00",
      "location": {
        "city": "Samoëns",
        "department": "Haute-Savoie",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 23,
      "recentImpressions": 8,
      "score": 45,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Samoëns en famille",
        "ski débutant Samoëns",
        "vacances neige Haute-Savoie"
      ]
    },
    {
      "url": "/articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/",
      "title": "Séraphine Louis à Metz: découvrir l’exposition avec les enfants",
      "category": "evenements",
      "publishedAt": "2026-11-23T20:35:05+01:00",
      "location": {
        "city": "Metz",
        "department": "Moselle",
        "region": "Grand Est"
      },
      "ageDays": 14,
      "rapidDrop": true,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 29,
      "recentImpressions": 3,
      "score": 78,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 29 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Séraphine Louis à Metz",
        "exposition avec les enfants",
        "Centre Pompidou-Metz en famille"
      ]
    },
    {
      "url": "/articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/",
      "title": "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?",
      "category": "evenements",
      "publishedAt": "2026-11-21T05:58:01+01:00",
      "location": {
        "city": "",
        "department": "Lozère",
        "region": "Occitanie"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-11-24",
      "peakEnd": "2026-11-26",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 23,
      "recentImpressions": 0,
      "score": 69,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "festival Contes et Rencontres 2027",
        "spectacles famille Lozère",
        "conte Lozère février 2027"
      ]
    },
    {
      "url": "/articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/",
      "title": "Natur’Armor 2027 à Paimpol: préparer sa visite en famille",
      "category": "evenements",
      "publishedAt": "2026-11-20T14:35:16+01:00",
      "location": {
        "city": "Paimpol",
        "department": "Côtes-d'Armor",
        "region": "Bretagne"
      },
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 29,
      "recentImpressions": 8,
      "score": 63,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 29 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Natur'Armor 2027 Paimpol",
        "festival nature Bretagne famille",
        "sortie enfants Côtes-d'Armor février 2027"
      ]
    },
    {
      "url": "/articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/",
      "title": "Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ?",
      "category": "evenements",
      "publishedAt": "2026-11-08T17:56:31+01:00",
      "location": {
        "city": "Menton",
        "department": "Alpes-Maritimes",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-11-23",
      "peakEnd": "2026-11-25",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-05",
      "peakImpressions": 29,
      "recentImpressions": 10,
      "score": 57,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 29 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Fête du Citron 2027 Menton famille",
        "Fête du Citron enfants tarifs",
        "corso Menton 2027"
      ]
    },
    {
      "url": "/articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/",
      "title": "Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël",
      "category": "evenements",
      "publishedAt": "2026-10-30T12:36:12.248Z",
      "location": {
        "city": "Angers",
        "department": "Maine-et-Loire",
        "region": "Pays de la Loire"
      },
      "ageDays": 38,
      "rapidDrop": false,
      "peakStart": "2026-11-10",
      "peakEnd": "2026-11-16",
      "recentStart": "2026-11-29",
      "recentEnd": "2026-12-05",
      "peakImpressions": 183,
      "recentImpressions": 144,
      "score": 74,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Soleils d'hiver Angers 2026",
        "marché de Noël Angers en famille",
        "village Santa Claus Angers",
        "maison du Père Noël place Sainte-Croix"
      ]
    },
    {
      "url": "/articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/",
      "title": "Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille",
      "category": "evenements",
      "publishedAt": "2026-11-01T12:31:31.335Z",
      "location": {
        "city": "Eckbolsheim",
        "department": "Bas-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 36,
      "rapidDrop": false,
      "peakStart": "2026-11-22",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-11-29",
      "recentEnd": "2026-12-05",
      "peakImpressions": 195,
      "recentImpressions": 124,
      "score": 71,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Cirque de Noël d’Alsace 2026",
        "cirque de Noël Strasbourg enfants horaires",
        "Cirque de Noël Eckbolsheim billets",
        "cirque parking Zénith Strasbourg tram"
      ]
    },
    {
      "url": "/articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/",
      "title": "Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille",
      "category": "sorties",
      "publishedAt": "2026-09-27T14:41:35+02:00",
      "location": {
        "city": "Bordeaux",
        "department": "Gironde",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 71,
      "rapidDrop": false,
      "peakStart": "2026-11-14",
      "peakEnd": "2026-11-20",
      "recentStart": "2026-11-29",
      "recentEnd": "2026-12-05",
      "peakImpressions": 98,
      "recentImpressions": 38,
      "score": 60,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Planète Préhistorique Bordeaux enfants",
        "Bassins des Lumières dinosaures"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/",
      "title": "Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants",
      "category": "evenements",
      "recentImpressions": 1208,
      "recentClicks": 43,
      "recentPosition": 6.855,
      "retention": 2.576
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 330,
      "recentClicks": 11,
      "recentPosition": 5.145,
      "retention": 0.821
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 1751,
      "recentClicks": 10,
      "recentPosition": 8.431,
      "retention": 1.053
    },
    {
      "url": "/articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/",
      "title": "Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille",
      "category": "evenements",
      "recentImpressions": 1356,
      "recentClicks": 10,
      "recentPosition": 8.959,
      "retention": 1.094
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 461,
      "recentClicks": 10,
      "recentPosition": 7.048,
      "retention": 0.878
    },
    {
      "url": "/articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/",
      "title": "Noël 2026 au château de Goulaine: dates, billets et conseils en famille",
      "category": "evenements",
      "recentImpressions": 402,
      "recentClicks": 8,
      "recentPosition": 7.933,
      "retention": 0.935
    },
    {
      "url": "/articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/",
      "title": "Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille",
      "category": "evenements",
      "recentImpressions": 261,
      "recentClicks": 6,
      "recentPosition": 6.521,
      "retention": 0.823
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 155,
      "recentClicks": 6,
      "recentPosition": 6.148,
      "retention": 1.435
    },
    {
      "url": "/articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/",
      "title": "Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026",
      "category": "maison",
      "recentImpressions": 179,
      "recentClicks": 5,
      "recentPosition": 10.162,
      "retention": 0.962
    },
    {
      "url": "/articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/",
      "title": "Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille",
      "category": "evenements",
      "recentImpressions": 124,
      "recentClicks": 5,
      "recentPosition": 4.814,
      "retention": 0.636
    }
  ],
  "excluded": {
    "expired": 221,
    "cooling": 65
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/activites/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/ | Ferme des Chanteraines en famille: animaux, ateliers et balade gratuite | activites | Villeneuve-la-Garenne, Hauts-de-Seine, Île-de-France
- /articles/activites/parc-de-l-auxois-avec-des-enfants-comment-combiner-animaux-maneges-et-piscine/ | Parc de l'Auxois avec des enfants: comment combiner animaux, manèges et piscine | activites | Arnay-sous-Vitteaux, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/sortie-ferme-pedagogique-en-famille/ | Ferme pédagogique en famille: comment choisir une visite adaptée aux enfants | sorties
- /articles/evenements/la-seine-musicale-en-famille-en-2027-quels-concerts-et-ateliers-selon-l-age/ | La Seine Musicale en famille en 2027: quels concerts et ateliers selon l'âge ? | evenements | Boulogne-Billancourt, Hauts-de-Seine, Île-de-France
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/cuisine/ateliers-chocolat-avec-des-enfants-trois-experiences-a-comparer-en-france/ | Ateliers chocolat avec des enfants: trois expériences à comparer en France | cuisine
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/ | La Vallée des Saints à Carnoët: visiter les géants de granit en famille | voyages | Carnoët, Côtes-d'Armor, Bretagne
- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/cuisine/biscuiterie-menou-a-plougonver-une-visite-gratuite-a-prevoir-avec-les-enfants/ | Biscuiterie Ménou à Plougonver: une visite gratuite à prévoir avec les enfants | cuisine | Plougonver, Côtes-d'Armor, Bretagne
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | Électroménager en panne à Dijon: réparer ou acheter reconditionné | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/canape-matelas-ou-electromenager-a-dijon-donner-faire-enlever-ou-aller-en-dechetterie/ | Canapé, matelas ou électroménager à Dijon: donner, faire enlever ou aller en déchetterie ? | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | Meubles d'occasion en Meurthe-et-Moselle: où acheter, donner et réparer ? | maison | Meurthe-et-Moselle, Grand Est
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/ | Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver | voyages | Les Avanchers-Valmorel, Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/les-rousses-en-hiver-avec-des-enfants-ski-luge-et-sorties-sans-neige/ | Les Rousses en hiver avec des enfants: ski, luge et sorties sans neige | voyages | Jura, Bourgogne-Franche-Comté
- /articles/sorties/les-menuires-sans-ski-en-famille-luges-piscines-et-balades-en-hiver/ | Les Menuires sans ski en famille: luges, piscines et balades en hiver | sorties | Les Belleville, Savoie, Auvergne-Rhône-Alpes
- /articles/parentalite/montchavin-les-coches-avec-un-bebe-garderie-horaires-et-sejour-d-hiver/ | Montchavin-Les Coches avec un bébé: garderie, horaires et séjour d'hiver | parentalite | Montchavin-Les Coches, Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | Natur’Armor 2027 à Paimpol: préparer sa visite en famille | evenements | Paimpol, Côtes-d'Armor, Bretagne
- /articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/ | Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ? | evenements | Menton, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/menton-en-famille-ou-dormir-selon-votre-programme/ | Menton en famille: où dormir selon votre programme | voyages | Menton, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/bons-plans/musee-national-du-sport-a-nice-en-famille-combien-coute-vraiment-la-visite/ | Musée National du Sport à Nice en famille: que voir et préparer la visite | bons-plans | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/musee-de-l-illusion-a-lyon-en-famille-que-voir-et-combien-coute-la-visite/ | Musée de l'Illusion à Lyon en famille: que voir et combien coûte la visite ? | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | Soleils d'hiver 2026 à Angers en famille: horaires, manèges et Père Noël | evenements | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/vie-pratique/garde-d-enfants-sur-horaires-atypiques-a-angers-qui-peut-demander-l-aide-du-ccas/ | Garde d'enfants sur horaires atypiques à Angers: qui peut demander l'aide du CCAS? | vie-pratique | Angers, Maine-et-Loire, Pays de la Loire
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/cite-du-vin-a-bordeaux-en-famille-tarifs-duree-et-conseils-de-visite/ | Cité du Vin à Bordeaux en famille: tarifs, durée et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/visites-famille-art-deco-bordeaux-2026/ | Art déco à Bordeaux: deux visites en famille au MusBA en 2026 | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/bons-plans/bordeaux-citypass-en-famille-quel-pass-choisir-pour-economiser/ | Bordeaux CityPass en famille: quel pass choisir pour économiser ? | bons-plans | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/ | Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/activites/parc-animalier-des-angles-en-famille-quel-circuit-choisir-et-comment-preparer-la-visite/ | Parc animalier des Angles en famille: quel circuit choisir et comment préparer la visite ? | activites | Les Angles, Pyrénées-Orientales, Occitanie
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | Réserve Africaine de Sigean: combien de temps prévoir entre safari et visite à pied ? | sorties | Sigean, Aude, Occitanie
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire en septembre 2026? | activites | Rodez, Aveyron, Occitanie
- /articles/evenements/journees-europeennes-du-patrimoine-2026-en-famille-dates-programme-et-conseils/ | Journées européennes du patrimoine 2026 en famille: dates, programme et conseils | evenements
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire
- /articles/voyages/a-bouillante-rejoindre-les-ilets-pigeon-en-kayak-avec-ses-enfants/ | À Bouillante, rejoindre les îlets Pigeon en kayak avec ses enfants | voyages | Bouillante, Guadeloupe, Guadeloupe
- /articles/sorties/pressoria-en-famille-a-ay-champagne-de-la-vigne-aux-bulles/ | Pressoria en famille à Aÿ-Champagne: de la vigne aux bulles | sorties | Aÿ-Champagne, Marne, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/activites/depuis-sagone-decouvrir-le-maquis-corse-en-4x4-avec-des-enfants/ | Depuis Sagone, découvrir le maquis corse en 4x4 avec des enfants | activites | Corse-du-Sud, Corse
- /articles/maison/garder-sa-maison-fraiche-en-martinique-ombre-ventilation-et-brasseurs-d-air/ | Garder sa maison fraîche en Martinique: ombre, ventilation et brasseurs d'air | maison | Martinique, Martinique
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire
- /articles/voyages/le-hameau-duboeuf-en-famille-collections-cinemas-et-spectacle-de-la-gare/ | Le Hameau Dubœuf en famille: collections, cinémas et spectacle de la Gare | voyages | Romanèche-Thorins, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/la-ferme-aux-crocodiles-en-famille-une-sortie-d-hiver-a-pierrelatte/ | La Ferme aux Crocodiles en famille: une sortie d’hiver à Pierrelatte | sorties | Pierrelatte, Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/mode-de-garde-en-guadeloupe-comment-les-relais-petite-enfance-aident-les-parents/ | Mode de garde en Guadeloupe: comment les relais petite enfance aident les parents | parentalite | Guadeloupe, Guadeloupe
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/chateau-de-montsoreau-en-famille-entre-loire-et-art-contemporain/ | Château de Montsoreau en famille: entre Loire et art contemporain | voyages | Montsoreau, Maine-et-Loire, Pays de la Loire
- /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal | sorties | Aurillac, Cantal, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | 2026-10-19T06:36:34.978Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-12T01:28:37.978Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-27T17:41:58.650Z
- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | 2026-11-03T09:41:24.597Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- opportunity | /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | 2026-10-26T18:32:56.730Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-10-02T18:25:59.965Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-11-21T13:54:20.292Z
- opportunity | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-10-30T12:36:12.349Z
- refresh | /articles/evenements/soleils-d-hiver-2026-a-angers-en-famille-marche-de-noel-ou-village-santa-claus/ | 2026-11-21T23:34:21.270Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261207-1037-titre-de-travail-mediatheques-de-l-oise-livres-films-et-activites-nume
- HEAD: publication: phase 1 titre-de-travail-mediatheques-de-l-oise-livres-films-et-activites-nume

## Sujet retenu

**Titre de travail:** « Médiathèques de l'Oise: livres, films et activités numériques pour les familles, même à la maison ».

**Angle:** montrer comment une famille de l'Oise peut utiliser sa bibliothèque municipale pour accéder à des ressources numériques variées, au-delà du simple prêt de livres, et comment activer concrètement ce service. Sujet de vie pratique valable toute l'année, notamment pendant les vacances et les journées à la maison.

**Contexte:** la Médiathèque départementale de l'Oise (MDO) n'est pas un guichet où chaque famille doit venir chercher sa carte. Elle anime un réseau d'environ 219 bibliothèques et leur fournit notamment une offre mutualisée de ressources numériques, « Ma Médiathèque numérique ». L'accès à cette offre est annoncé comme gratuit pour les abonnés d'une bibliothèque participante, mais les modalités et le coût éventuel de l'adhésion à chaque bibliothèque dépendent du lieu.

## Besoin du lecteur

Comprendre quelles ressources existent vraiment et lesquelles peuvent intéresser enfants, adolescents et parents: albums et livres numériques, contenus jeunesse animés et ludiques, lecture adaptée aux enfants DYS, vidéo à la demande, presse, autoformation et soutien scolaire. Savoir où trouver une bibliothèque du réseau, si sa carte est valable, comment demander l'activation d'un compte, comment se connecter ensuite et que faire en cas de difficulté. Distinguer services numériques accessibles à distance, prêts physiques et ateliers qui dépendent de la médiathèque locale.

## Valeur éditoriale

- **Usage familial concret:** « Ma petite médiathèque » regroupe des vidéos, histoires, jeux et activités créatives pour les jeunes; **BibliOdyssée** propose des livres jeunesse numériques adaptés à des lecteurs DYS; **Arte VOD**, **Cafeyn** et l'autoformation complètent l'offre pour les adolescents et les parents. En 2026, **Toutapprendre devient Mozaik**: utiliser ce nom actuel ou expliquer la transition pour ne pas envoyer le lecteur chercher un service qui a changé de marque. Vérifier les limites d'emprunt ou de visionnage avant de les détailler.
- **Mode d'emploi essentiel:** commencer par la **bibliothèque municipale du réseau**, demander si elle ouvre le droit au service numérique et faire activer l'accès; la procédure n'est pas forcément instantanée ni identique partout. À **Nogent-sur-Oise**, la médiathèque Maurice-Schumann demande une carte en cours de validité, puis une demande auprès du personnel ou via le formulaire de contact; après confirmation par courriel de la MDO, connexion sur mdo.oise.fr puis configuration du mot de passe. À **Compiègne**, accès numérique sur demande par mail et avec carte valide. Ne pas présenter ces démarches locales comme des règles identiques dans toutes les communes.
- **Gratuité à nuancer:** les ressources numériques MDO sont annoncées comme gratuites pour les adhérents du réseau; **ne jamais prétendre que toute carte de bibliothèque de l'Oise est gratuite**, ni que tous les habitants disposent automatiquement d'un compte numérique. Les tarifs d'adhésion et les offres disponibles sur place se vérifient auprès de la bibliothèque choisie.
- **Ne pas confondre les services:** la MDO prête aussi des liseuses, tablettes, jeux vidéo et matériel d'animation **aux bibliothèques**. Le lecteur ne peut pas exiger d'emprunter directement ces appareils dans n'importe quel établissement: leur mise à disposition au public et les animations varient selon les communes. La carte et l'annuaire de la MDO servent à repérer les structures et leurs services.
- **Pourquoi un article Fam Space:** proposer des exemples de choix selon l'âge et les envies, une procédure en trois étapes, les précautions sur les droits d'accès, les limites du catalogue et les différences entre numérique à domicile et équipements prêtés localement. Éviter la simple liste publicitaire de plateformes.
- **Autres pistes comparées:** transports scolaires 2026-2027 (règles régionales officielles utiles, mais démarches liées surtout à la rentrée déjà passée); gratuité des cars de l'Oise pour les moins de 26 ans pendant vacances et week-ends (bon sujet pratique, mais davantage limité au réseau de cars et aux conditions du titre); correspondances et transferts vers l'aéroport de Beauvais (offres privées vérifiées chez Welcome Pickups et Kiwitaxi, mais sujet voisin d'un article existant du 25 août 2026 sur la location de voiture à Beauvais, et déjà abondamment traité par les opérateurs). La médiathèque traite un besoin départemental différent de tous les titres récents.
- **Actualité:** service permanent, disponible aussi en décembre 2026; ne pas transformer l'article en événement de Noël ni donner des horaires d'ouverture municipaux susceptibles de changer.

## Affiliation

**Aucune offre partenaire pertinente pour l'action principale, qui est l'inscription à une bibliothèque et l'accès à des ressources gratuites.** Les catalogues d'activités et visites (GetYourGuide, Tiqets, Klook, WeGoTrip, KKday) n'offrent pas de prestation correspondant à « Ma Médiathèque numérique »; les partenaires d'hébergement, location, mobilité, vols et consigne ne répondent pas à ce besoin de proximité et d'accès à domicile. Ne pas insérer d'hébergement ou de sortie payante sans rapport.

**Piste commerciale alternative examinée puis écartée pour ce sujet:** transfert familial vers l'aéroport de Beauvais auprès de Welcome Pickups (https://www.welcomepickups.com/paris/airport-transfer-for-families/) et transfert Beauvais auprès de Kiwitaxi (https://kiwitaxi.com/fr/france/beauvais-airport). Les offres existent, mais leur insertion dans un guide de bibliothèques serait artificielle. Le choix du sujet est éditorial, pas dicté par une affiliation hors sujet.

## Sources de départ

- **Conseil départemental de l'Oise, rôle de la MDO, nombre de bibliothèques, ressources jeunesse et offre numérique:** https://oise.fr/actions/culture-et-patrimoine/les-structures-departementales/mediatheque-departementale-de-loise
- **MDO, présentation de Ma Médiathèque numérique, gratuité conditionnée à l'adhésion au réseau:** https://mdo.oise.fr/numerique/ma-mediatheque-numerique
- **MDO, trouver une bibliothèque du réseau:** https://mdo.oise.fr/la-mdo/trouver-une-bibliotheque
- **MDO, questions fréquentes des usagers numériques:** https://mdo.oise.fr/numerique/ma-mediatheque-numerique/presentation/ressources-numeriques-questions-posees-frequemment-par-les-usagers-2
- **MDO, BibliOdyssée et lecture jeunesse adaptée:** https://mdo.oise.fr/lire-ecouter-voir/ma-mediatheque-numerique/bibliodyssee-des-livres-adaptes-aux-dys/bibliodyssee-des-livres-numeriques-en-ligne-pour-les-dys
- **MDO, Toutapprendre devient Mozaik en 2026:** https://mdo.oise.fr/numerique/ma-mediatheque-numerique/formation-en-ligne/tout-apprendre
- **Médiathèque Maurice Schumann de Nogent-sur-Oise, catalogue numérique et activation de compte:** https://mediatheque.nogentsuroise.fr/en-ligne
- **Bibliothèques de Compiègne, procédure d'accès sur demande:** https://bibliotheques.compiegne.fr/686-ressources-numeriques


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
