# Radar Fam Space - actualisation GSC

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

## Snapshot GSC quotidien

Le cache compact est `radar-gsc-snapshot.json` sur `main` de `DevWeb13/fam-space-actions-bridge`. Il ne contient jamais les lignes GSC brutes.

Cette tâche est séparée de la sélection éditoriale. **S'il n'existe aucune branche Radar active et que le snapshot doit être renouvelé, actualise uniquement le snapshot puis termine le passage. Ne choisis pas de mission dans la même exécution.** Le passage horaire suivant effectuera la phase 1 avec le snapshot prêt.

Le snapshot est réutilisable lorsqu'il a `schemaVersion: 1`, a été généré le jour courant en Europe/Paris et que `dataThrough` n'a pas plus de sept jours de retard.

Lorsqu'un nouveau snapshot est nécessaire, utilise Windsor.ai avec le compte `sc-domain:fam-space.fr`, connector `searchconsole`, `include_fresh_data: false`. **Chaque appel `get_data` Search Analytics doit filtrer explicitement `search_type = web` avec `filters: [["search_type","eq","web"]]`.** Récupère 28 jours jusqu'à la dernière journée consolidée:

- une lecture `date, clicks, impressions` pour déterminer la fin réelle;
- quatre lectures consécutives de sept jours `date, page, clicks, impressions, position`;
- appelle `buildRadarShortlist(pageRows, catalog.articles, { now, siteRows, from, history: catalog.history })` pour identifier les cinq premiers candidats. Pour chacun, récupère les requêtes de sa page exacte sur les deux fenêtres `peakStart..peakEnd` et `recentStart..recentEnd`, avec `search_type = web` (dix appels de requêtes au maximum).
- regroupe les réponses par article : `queryPairs = [{ url, peakQueries, recentQueries }]`. Appelle ensuite **`buildRadarSnapshot(pageRows, catalog.articles, { now, siteRows, from, history: catalog.history, warnings }, queryPairs)`**, du module embarqué. Écris son résultat directement dans `radar-gsc-snapshot.json`, sans recopier les métriques manuellement.
- pour les autres articles, le diagnostic reste `needs_query_check` avec des mesures `null`. Si une lecture échoue, signale-le sans inventer de chiffres. Ne confonds jamais « pas de donnée » et zéro.

Utilise uniquement le module Radar embarqué pour présélectionner les candidats et construire le snapshot. La fonction `buildRadarSnapshot` centralise la mise en forme et le diagnostic par article. Une réponse Windsor est considérée complète lorsque `status: done`, que `data` est un tableau et que `total_rows` correspond à `data.length`, sans indicateur explicite de troncature. **Un nombre rond de lignes, notamment 1 500, n'est jamais à lui seul une preuve de plafonnement et ne doit pas arrêter Radar.** Découpe seulement la période si Windsor signale réellement une réponse incomplète/tronquée, si `total_rows` ne correspond pas au nombre de lignes reçues, ou si `unwrapRows` refuse la réponse, notamment à son seuil conservateur de 5 000 lignes par réponse. Un 429, un refus d'accès ou un plafond réellement non résolu termine le passage. Maximum 50 appels `get_data`. Les réponses brutes restent temporaires.

Le snapshot conserve seulement `generatedAt`, `dataThrough`, `from`, la shortlist `refresh` avec ses diagnostics compacts, `strongPages`, `excluded` et les avertissements utiles.

## Snapshot actuellement disponible

{
  "schemaVersion": 1,
  "generatedAt": "2026-12-31T20:22:02.209Z",
  "dataThrough": "2026-12-29",
  "from": "2026-12-02",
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
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 312,
      "recentImpressions": 65,
      "score": 741,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 312 impressions sur trois jours, puis 65 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.072), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": 0.318,
      "impressionRatio": 0.072,
      "focusQueries": [
        "ravioles du dauphiné",
        "ravioles du dauphine",
        "les ravioles",
        "ravioles de romans",
        "ravioles de dauphiné"
      ]
    },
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
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-19",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 98,
      "recentImpressions": 22,
      "score": 228,
      "signal": "uncertain",
      "basis": "Visibilité récente : 98 impressions sur trois jours, puis 22 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.182,
      "focusQueries": [
        "recette poires tapées de rivarennes",
        "poires tapées recette",
        "recette poires tapées",
        "recette sans alcool",
        "poires tapées en dessert"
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
      "ageDays": 120,
      "rapidDrop": true,
      "peakStart": "2026-12-19",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 44,
      "recentImpressions": 7,
      "score": 111,
      "signal": "uncertain",
      "basis": "Visibilité récente : 44 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "gouter vannes"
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
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-12-22",
      "peakEnd": "2026-12-24",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 34,
      "recentImpressions": 5,
      "score": 87,
      "signal": "uncertain",
      "basis": "Visibilité récente : 34 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.143,
      "focusQueries": [
        "tsingoni",
        "tsingoni mayotte"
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
      "ageDays": 20,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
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
      "url": "/articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/",
      "title": "Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ?",
      "category": "cuisine",
      "publishedAt": "2026-12-20T01:14:39+01:00",
      "location": {
        "city": "La Rochelle",
        "department": "Charente-Maritime",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-22",
      "peakEnd": "2026-12-24",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 33,
      "recentImpressions": 10,
      "score": 69,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 33 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "cours de cuisine parent-enfant La Rochelle",
        "atelier cuisine enfant Charente-Maritime",
        "La Classe des Gourmets",
        "L'atelier Gourmand Aytré"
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
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-18",
      "peakEnd": "2026-12-20",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
      "peakImpressions": 30,
      "recentImpressions": 10,
      "score": 60,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 30 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie.",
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
      "ageDays": 28,
      "rapidDrop": true,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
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
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-27",
      "recentEnd": "2026-12-29",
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
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "publishedAt": "2026-10-20T22:29:05.320Z",
      "location": {
        "city": "Maincy",
        "department": "Seine-et-Marne",
        "region": "Île-de-France"
      },
      "ageDays": 72,
      "rapidDrop": false,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-22",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 1183,
      "recentImpressions": 159,
      "score": 1024,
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
      "ageDays": 98,
      "rapidDrop": false,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 1228,
      "recentImpressions": 684,
      "score": 544,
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
      "ageDays": 124,
      "rapidDrop": false,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-22",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 3223,
      "recentImpressions": 5122,
      "score": 432.2,
      "signal": "search_potential",
      "basis": "Page visible avec 5122 impressions, 8 clics et une position moyenne de 8.058 sur sept jours; intention de recherche à examiner.",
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
      "ageDays": 65,
      "rapidDrop": false,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-21",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 532,
      "recentImpressions": 154,
      "score": 378,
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
      "url": "/articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/",
      "title": "Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille?",
      "category": "vie-pratique",
      "publishedAt": "2026-11-29T23:05:18+01:00",
      "location": {
        "city": "",
        "department": "Pas-de-Calais",
        "region": "Hauts-de-France"
      },
      "ageDays": 32,
      "rapidDrop": false,
      "peakStart": "2026-12-02",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 470,
      "recentImpressions": 182,
      "score": 288,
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
      "url": "/articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/",
      "title": "Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait",
      "category": "vie-pratique",
      "publishedAt": "2026-10-01T04:01:15+02:00",
      "location": {
        "city": "Strasbourg",
        "department": "Bas-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 91,
      "rapidDrop": false,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-22",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-29",
      "peakImpressions": 502,
      "recentImpressions": 226,
      "score": 276,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "parking relais Strasbourg famille",
        "P+R Strasbourg tarif"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 514,
      "recentClicks": 28,
      "recentPosition": 2.749,
      "retention": 1.382
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 1252,
      "recentClicks": 18,
      "recentPosition": 8.684,
      "retention": 1.318
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 5122,
      "recentClicks": 8,
      "recentPosition": 8.058,
      "retention": 1.589
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 444,
      "recentClicks": 8,
      "recentPosition": 5.964,
      "retention": 2.046
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 154,
      "recentClicks": 8,
      "recentPosition": 6.221,
      "retention": 1.108
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 459,
      "recentClicks": 7,
      "recentPosition": 8.303,
      "retention": 1.111
    },
    {
      "url": "/articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/",
      "title": "Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir?",
      "category": "cuisine",
      "recentImpressions": 1001,
      "recentClicks": 5,
      "recentPosition": 7.894,
      "retention": 2.4
    },
    {
      "url": "/articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/",
      "title": "Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille",
      "category": "evenements",
      "recentImpressions": 909,
      "recentClicks": 5,
      "recentPosition": 9.089,
      "retention": 1.656
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 684,
      "recentClicks": 5,
      "recentPosition": 8.434,
      "retention": 0.557
    },
    {
      "url": "/articles/evenements/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille/",
      "title": "Féeries de Noël 2026 à Paris: billets, patinoire et parcours en famille",
      "category": "evenements",
      "recentImpressions": 339,
      "recentClicks": 5,
      "recentPosition": 7.029,
      "retention": 0.762
    }
  ],
  "excluded": {
    "expired": 264,
    "cooling": 75
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Module Radar embarqué

Le code ci-dessous est fourni directement pour les calculs Radar nécessaires à ce passage. Ne va pas le relire dans un autre fichier.

```javascript
// Pure JavaScript: usable in Node or a connector orchestration runtime.
const DAY = 86400000;
const dayNumber = (date) => {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date ?? ""))
    throw new Error("Date GSC invalide.");
  const value = Date.parse(`${date}T00:00:00Z`);
  if (
    !Number.isFinite(value) ||
    new Date(value).toISOString().slice(0, 10) !== date
  )
    throw new Error("Date GSC invalide.");
  return value / DAY;
};
const isoDay = (value) => new Date(value * DAY).toISOString().slice(0, 10);
const round = (value) => Math.round(value * 1000) / 1000;
export function unwrapRows(response) {
  const value = response?.structuredContent ?? response;
  if (response?.isError || (value.status && value.status !== "done"))
    throw new Error("GSC indisponible ou traitement incomplet.");
  const rows = Array.isArray(value) ? value : value.data;
  if (
    !Array.isArray(rows) ||
    value.truncated === true ||
    value.has_more === true ||
    (value.total_rows !== undefined && value.total_rows !== rows.length)
  )
    throw new Error("Réponse GSC absente ou tronquée.");
  // Conservative per-response threshold, not a claimed Windsor plan limit.
  // Concatenated arrays are allowed after each response has been checked.
  if (!Array.isArray(value) && rows.length >= 5000)
    throw new Error(
      "Réponse GSC potentiellement plafonnée; découper la période.",
    );
  if (rows.some((row) => row.search_type && row.search_type !== "web"))
    throw new Error(
      "Le périmètre Radar doit contenir seulement la recherche web.",
    );
  return rows;
}
export function canonicalPage(value) {
  // Some connector runtimes do not expose the URL global.
  if (typeof value !== "string") return undefined;
  const path = value.replace(/^https?:\/\/(?:www\.)?fam-space\.fr(?=\/)/i, "");
  if (!/^\/articles\/[^/?#]+\/[^/?#]+\/$/.test(path)) return undefined;
  if (path.split("/").some((part) => part === "." || part === ".."))
    return undefined;
  return path;
}
// Un article rafraîchi par Radar reste en refroidissement 14 jours,
// sauf relecture échue. Le snapshot GSC étant quotidien, ce contrôle
// doit aussi s'appliquer au moment du choix, avec l'historique du jour.
export function radarRefreshCooling(
  history,
  url,
  { now = new Date().toISOString(), reviewAt } = {},
) {
  if (reviewAt && reviewAt <= now.slice(0, 10)) return false;
  const lastRefresh = (Array.isArray(history) ? history : [])
    .filter((item) => item.url === url && item.mode === "refresh")
    .map((item) => item.publishedAt)
    .sort()
    .at(-1);
  return Boolean(
    lastRefresh && Date.parse(now) - Date.parse(lastRefresh) < 14 * DAY,
  );
}
const metric = (row, name) => {
  const value = Number(row[name]);
  if (
    row[name] === null ||
    row[name] === undefined ||
    !Number.isFinite(value) ||
    value < 0
  )
    throw new Error(`Métrique GSC invalide: ${name}.`);
  return value;
};
function addMetric(target, row) {
  const impressions = metric(row, "impressions");
  target.impressions += impressions;
  target.clicks += metric(row, "clicks");
  target.positionSum += impressions ? metric(row, "position") * impressions : 0;
}
const empty = () => ({ impressions: 0, clicks: 0, positionSum: 0 });
const view = (sum, days = 7) => ({
  impressions: round(sum.impressions),
  clicks: round(sum.clicks),
  impressionsPerDay: round(sum.impressions / days),
  position: sum.impressions ? round(sum.positionSum / sum.impressions) : null,
});
function windowSum(days, start, end) {
  const result = empty();
  for (let date = start; date <= end; date++) {
    const row = days.get(date);
    if (row) for (const key of Object.keys(result)) result[key] += row[key];
  }
  return result;
}
export function buildRadarShortlist(
  response,
  catalog,
  {
    now = new Date().toISOString(),
    siteRows,
    from,
    limit = 15,
    history = [],
  } = {},
) {
  const rows = unwrapRows(response);
  const site = siteRows ? unwrapRows(siteRows) : rows;
  if (!site.length)
    throw new Error("GSC ne retourne aucune journée consolidée.");
  const siteDays = site.map((row) => dayNumber(row.date));
  const end = siteDays.reduce((max, date) => Math.max(max, date), -Infinity);
  const observedStart = siteDays.reduce(
    (min, date) => Math.min(min, date),
    Infinity,
  );
  const today = dayNumber(now.slice(0, 10));
  if (end > today || today - end > 7)
    throw new Error(
      "Données GSC trop anciennes ou datées dans le futur; aucun export historique de secours.",
    );
  // Never create comparison weeks before the first observed site day.
  const start = from ? Math.max(dayNumber(from), observedStart) : observedStart;
  if (!Number.isFinite(start) || end - start < 13)
    throw new Error("Au moins 14 jours GSC sont nécessaires.");
  const byPage = new Map();
  for (const row of rows) {
    const page = canonicalPage(row.page),
      date = dayNumber(row.date);
    if (!page || date < start || date > end) continue;
    if (!byPage.has(page)) byPage.set(page, new Map());
    const days = byPage.get(page);
    if (!days.has(date)) days.set(date, empty());
    addMetric(days.get(date), row);
  }
  const entries = [];
  for (const article of catalog) {
    const page = canonicalPage(article.url);
    if (
      !page ||
      article.status === "draft" ||
      Date.parse(article.publishedAt) > Date.parse(now)
    )
      continue;
    const days = byPage.get(page) ?? new Map();
    const publishedDay = dayNumber(article.publishedAt.slice(0, 10));
    const firstDay = Math.max(start, publishedDay);
    // Three days of growth followed by three consolidated days of decline
    // can be detected before a new page has two full GSC weeks.
    if (end - firstDay < 5) continue;
    const recent = windowSum(days, end - 6, end);
    const recent3 = windowSum(days, end - 2, end);
    let peak3 = empty(), peak3Start = firstDay;
    for (let first = firstDay; first + 2 < end - 2; first++) {
      const sum = windowSum(days, first, first + 2);
      if (sum.impressions > peak3.impressions) {
        peak3 = sum;
        peak3Start = first;
      }
    }
    let peak7 = empty(), peak7Start = firstDay;
    if (end - firstDay >= 13) {
      for (let first = firstDay; first + 6 < end - 6; first++) {
        const sum = windowSum(days, first, first + 6);
        if (sum.impressions > peak7.impressions) {
          peak7 = sum;
          peak7Start = first;
        }
      }
    }
    const total = windowSum(days, firstDay, end);
    const expired = Boolean(
      article.eventEndsAt && article.eventEndsAt < now.slice(0, 10),
    );
    const reviewDue = Boolean(
      article.reviewAt && article.reviewAt <= now.slice(0, 10),
    );
    const cooling = radarRefreshCooling(history, page, {
      now,
      reviewAt: article.reviewAt,
    });
    const ageDays = today - publishedDay;
    const firstVisible = [...days]
      .filter(([date, values]) => date >= firstDay && values.impressions > 0)
      .map(([date]) => date)
      .sort((a, b) => a - b)[0];
    const newlyVisible =
      ageDays <= 30 ||
      (firstVisible !== undefined && firstVisible > start && end - firstVisible <= 21);
    const rapidDrop =
      newlyVisible &&
      peak3.impressions >= 20 &&
      peak3.impressions - recent3.impressions >= 15 &&
      recent3.impressions <= peak3.impressions * 0.35;
    const weeklyDecline = end - firstDay >= 13
      ? Math.max(0, peak7.impressions - recent.impressions) *
        Math.min(1, peak7.impressions / 35) *
        Math.min(1, total.impressions / 50)
      : 0;
    const rapidScore = rapidDrop ? (peak3.impressions - recent3.impressions) * 3 : 0;
    const recentPosition = recent.impressions
      ? recent.positionSum / recent.impressions
      : null;
    const clickPotentialScore =
      end - firstDay >= 13 && recentPosition !== null && recentPosition <= 10
        ? Math.max(0, recent.impressions * 0.01 - recent.clicks) * 10
        : 0;
    const searchPotential =
      !rapidDrop && clickPotentialScore > weeklyDecline && clickPotentialScore > 0;
    const score =
      expired || cooling
        ? 0
        : Math.max(
            rapidScore,
            weeklyDecline,
            clickPotentialScore,
            // Relecture échue : priorité réelle, pas un simple bonus.
            reviewDue ? 150 : 0,
          );
    // Recent pages must use available, non-overlapping three-day windows.
    const shortWindow = rapidDrop || end - firstDay < 13;
    const peak = shortWindow ? peak3 : peak7;
    const peakStart = shortWindow ? peak3Start : peak7Start;
    const peakDays = shortWindow ? 3 : 7;
    const comparedRecent = shortWindow ? recent3 : recent;
    const comparedRecentStart = shortWindow ? end - 2 : end - 6;
    const retention = peak.impressions
      ? comparedRecent.impressions / peak.impressions
      : 1;
    entries.push({
      url: page,
      title: article.title,
      category: article.category,
      location: article.location,
      keywords: article.keywords ?? article.topic?.keywords ?? [],
      publishedAt: article.publishedAt,
      eventEndsAt: article.eventEndsAt,
      reviewAt: article.reviewAt,
      expired,
      cooling,
      reviewDue,
      ageDays,
      rapidDrop,
      peakStart: isoDay(peakStart),
      peakEnd: isoDay(peakStart + peakDays - 1),
      recentStart: isoDay(comparedRecentStart),
      recentEnd: isoDay(end),
      peak: view(peak, peakDays),
      recent: view(comparedRecent, peakDays),
      retention: round(retention),
      score: round(score),
      signal: searchPotential ? "search_potential" : "needs_query_check",
      basis: rapidDrop
        ? `Visibilité récente : ${round(peak3.impressions)} impressions sur trois jours, puis ${round(recent3.impressions)} sur les trois derniers jours consolidés; cause non établie.`
        : "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      ...(searchPotential
        ? {
            basis: `Page visible avec ${round(recent.impressions)} impressions, ${round(recent.clicks)} clics et une position moyenne de ${round(recentPosition)} sur sept jours; intention de recherche à examiner.`,
            commonQueries: null,
            positionDelta: null,
            impressionRatio: null,
            focusQueries: (Array.isArray(article.keywords)
              ? article.keywords
              : Array.isArray(article.topic?.keywords)
                ? article.topic.keywords
                : []
            ).slice(0, 5),
          }
        : {}),
    });
  }
  return {
    schemaVersion: 1,
    retrievedAt: now,
    dataThrough: isoDay(end),
    from: isoDay(start),
    caveat:
      "Les lignes absentes valent zéro dans les données retournées. GSC peut masquer des requêtes; les signaux ne prouvent ni désindexation ni causalité.",
    refresh: entries
      .filter((item) => item.score > 0)
      .sort((a, b) =>
        Number(b.rapidDrop && b.category !== "evenements") -
          Number(a.rapidDrop && a.category !== "evenements") ||
        Number(b.rapidDrop) - Number(a.rapidDrop) ||
        b.score - a.score ||
        a.url.localeCompare(b.url))
      .slice(0, limit),
    strongPages: entries
      .filter(
        (item) =>
          !item.expired &&
          item.recent.impressions >= 35 &&
          item.retention >= 0.5,
      )
      .sort(
        (a, b) =>
          b.recent.clicks - a.recent.clicks ||
          b.recent.impressions - a.recent.impressions ||
          a.url.localeCompare(b.url),
      )
      .slice(0, 10),
    excluded: {
      expired: entries.filter((item) => item.expired).length,
      cooling: entries.filter((item) => item.cooling).length,
    },
  };
}
export function diagnoseQueries(peakResponse, recentResponse) {
  const aggregate = (response) => {
    const result = new Map();
    for (const row of unwrapRows(response)) {
      if (typeof row.query !== "string")
        throw new Error("Requête GSC manquante.");
      if (!result.has(row.query)) result.set(row.query, empty());
      addMetric(result.get(row.query), row);
    }
    return result;
  };
  const peak = aggregate(peakResponse),
    recent = aggregate(recentResponse);
  const common = [...peak.keys()].filter(
    (query) =>
      peak.get(query).impressions >= 10 &&
      (recent.get(query)?.impressions ?? 0) >= 3,
  );
  let weight = 0,
    change = 0;
  for (const query of common) {
    const first = peak.get(query),
      last = recent.get(query);
    const w = Math.min(first.impressions, last.impressions);
    weight += w;
    change +=
      w *
      (last.positionSum / last.impressions -
        first.positionSum / first.impressions);
  }
  const delta = weight ? change / weight : null;
  const total = (values) =>
    [...values.values()].reduce((sum, item) => sum + item.impressions, 0);
  const ratio = total(peak) ? total(recent) / total(peak) : null;
  return {
    signal:
      delta !== null && delta >= 3
        ? "rank_loss"
        : delta !== null &&
            Math.abs(delta) <= 2 &&
            ratio !== null &&
            ratio <= 0.25
          ? "coverage_loss"
          : "uncertain",
    commonQueries: common.length,
    positionDelta: delta === null ? null : round(delta),
    impressionRatio: ratio === null ? null : round(ratio),
    queries: [...new Set([...peak.keys(), ...recent.keys()])]
      .map((query) => ({
        query,
        peak: view(peak.get(query) ?? empty()),
        recent: view(recent.get(query) ?? empty()),
      }))
      .sort((a, b) => b.peak.impressions - a.peak.impressions),
    caveat:
      "coverage_loss désigne une baisse d'exposition observée, pas une preuve de désindexation. Les requêtes masquées et la saisonnalité limitent le diagnostic.",
  };
}
// The shortlist ranks pages; only per-page query rows can establish a diagnosis.
export function attachRadarQueryDiagnosis(item, peakResponse, recentResponse) {
  const diagnosis = diagnoseQueries(peakResponse, recentResponse);
  const signal =
    item.signal === "search_potential" && diagnosis.signal === "uncertain"
      ? "search_potential"
      : diagnosis.signal;
  const priority = (query) => {
    const lostImpressions = Math.max(0, query.peak.impressions - query.recent.impressions);
    const lostPositions =
      query.peak.position !== null && query.recent.position !== null
        ? Math.max(0, query.recent.position - query.peak.position)
        : 0;
    if (signal === "rank_loss")
      return query.peak.impressions >= 10 && query.recent.impressions >= 3
        ? lostPositions * Math.min(query.peak.impressions, query.recent.impressions)
        : 0;
    if (signal === "search_potential") return query.recent.impressions;
    return lostImpressions;
  };
  const relevantQueries = diagnosis.queries
    .filter((query) => signal !== "rank_loss" || priority(query) > 0)
    .sort((a, b) => priority(b) - priority(a) || b.peak.impressions - a.peak.impressions)
    .slice(0, 5)
    .map(({ query }) => query);
  const basis =
    item.basis + " " +
    (signal === "rank_loss"
      ? `Recul moyen de ${diagnosis.positionDelta} positions sur ${diagnosis.commonQueries} requête(s) comparable(s).`
      : signal === "coverage_loss"
        ? `Baisse d'exposition sur les requêtes visibles (ratio ${diagnosis.impressionRatio}), sans recul de classement comparable établi.`
        : signal === "search_potential"
          ? "Les requêtes visibles ne démontrent pas une perte de classement."
          : `Diagnostic sur ${diagnosis.commonQueries} requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.`);
  return {
    ...item,
    signal,
    basis,
    commonQueries: diagnosis.commonQueries,
    positionDelta: diagnosis.positionDelta,
    impressionRatio: diagnosis.impressionRatio,
    focusQueries: relevantQueries.length ? relevantQueries : item.focusQueries ?? [],
  };
}


/** Prepare one compact snapshot from one shortlist and per-page query responses. */
export function buildRadarSnapshot(pageRows, catalog, options = {}, queryPairs = []) {
  const shortlist = buildRadarShortlist(pageRows, catalog, options);
  const pairs = new Map(queryPairs.map((pair) => [canonicalPage(pair.url), pair]));
  const refresh = shortlist.refresh.map((candidate, index) => {
    const pair = index < 5 ? pairs.get(candidate.url) : undefined;
    const item = pair
      ? attachRadarQueryDiagnosis(candidate, pair.peakQueries, pair.recentQueries)
      : candidate;
    return {
      url: item.url,
      title: item.title,
      category: item.category,
      publishedAt: item.publishedAt,
      location: item.location,
      ageDays: item.ageDays,
      rapidDrop: item.rapidDrop,
      peakStart: item.peakStart,
      peakEnd: item.peakEnd,
      recentStart: item.recentStart,
      recentEnd: item.recentEnd,
      peakImpressions: item.peak.impressions,
      recentImpressions: item.recent.impressions,
      score: item.score,
      signal: item.signal,
      basis: item.basis,
      commonQueries: item.commonQueries ?? null,
      positionDelta: item.positionDelta ?? null,
      impressionRatio: item.impressionRatio ?? null,
      focusQueries: item.focusQueries ?? item.keywords.slice(0, 5),
    };
  });
  return {
    schemaVersion: 1,
    generatedAt: options.now ?? new Date().toISOString(),
    dataThrough: shortlist.dataThrough,
    from: shortlist.from,
    refresh,
    strongPages: shortlist.strongPages.map((item) => ({
      url: item.url,
      title: item.title,
      category: item.category,
      recentImpressions: item.recent.impressions,
      recentClicks: item.recent.clicks,
      recentPosition: item.recent.position,
      retention: item.retention,
    })),
    excluded: shortlist.excluded,
    warnings: [
      ...(options.warnings ?? []),
      `Diagnostics par requêtes : ${refresh.slice(0, 5).filter((item) => item.signal !== "needs_query_check" && item.commonQueries !== null).length}/${Math.min(5, refresh.length)}.`,
      "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement.",
    ],
  };
}

const STOP = new Set(
  "avec pour dans sans famille familles enfant enfants tarif tarifs duree conseil conseils visite visiter billet billets activite activites sortie sorties evenement evenements preparation pratique pratiques autour leur leurs aussi quoi comment quel quelle quelles quels quand faire partir 2026 2027".split(
    " ",
  ),
);
const words = (value) =>
  new Set(
    String(value)
      .replace(/œ/g, "oe")
      .normalize("NFD")
      .replace(/\p{Diacritic}/gu, "")
      .toLowerCase()
      .split(/[^a-z0-9]+/)
      .filter((word) => word.length >= 3 && !STOP.has(word)),
  );
export function probableDuplicates(subject, catalog, limit = 5) {
  const terms = words(
    [
      subject.title,
      ...(subject.keywords ?? subject.topic?.keywords ?? []),
    ].join(" "),
  );
  return catalog
    .filter(
      (article) => canonicalPage(article.url) !== canonicalPage(subject.url),
    )
    .map((article) => {
      const candidate = words(
        [
          article.title,
          ...(article.keywords ?? article.topic?.keywords ?? []),
        ].join(" "),
      );
      const shared = [...terms].filter((word) => candidate.has(word));
      const sameCity = Boolean(
        subject.location?.city &&
          subject.location.city === article.location?.city,
      );
      const sameDepartment = Boolean(
        subject.location?.department &&
          subject.location.department === article.location?.department,
      );
      return {
        url: article.url,
        title: article.title,
        location: article.location,
        sharedTerms: shared,
        score:
          shared.length / Math.max(1, new Set([...terms, ...candidate]).size) +
          (sameCity ? 0.2 : sameDepartment ? 0.1 : 0),
      };
    })
    .filter(
      (item) =>
        item.sharedTerms.length >= 2 ||
        (item.sharedTerms.length === 1 && item.sharedTerms[0].length >= 6),
    )
    .sort((a, b) => b.score - a.score || a.url.localeCompare(b.url))
    .slice(0, limit);
}
```

## Résultat attendu

Actualise uniquement radar-gsc-snapshot.json sur la branche main de DevWeb13/fam-space-actions-bridge avec le snapshot compact décrit ci-dessus, puis termine ce passage. Ne choisis aucune mission Radar dans la même exécution et ne modifie aucun autre fichier interne.
