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
  "generatedAt": "2026-12-27T00:23:21.579Z",
  "dataThrough": "2026-12-25",
  "from": "2026-11-28",
  "refresh": [
    {
      "url": "/articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/",
      "title": "Médiathèques de l'Oise: livres, films et activités numériques à la maison",
      "category": "vie-pratique",
      "publishedAt": "2026-12-07T13:02:32+01:00",
      "location": {
        "city": "",
        "department": "Oise",
        "region": "Hauts-de-France"
      },
      "ageDays": 20,
      "rapidDrop": true,
      "peakStart": "2026-12-12",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 71,
      "recentImpressions": 19,
      "score": 156,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 71 impressions sur trois jours, puis 19 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.244), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": 0.596,
      "impressionRatio": 0.244,
      "focusQueries": [
        "mdo oise",
        "mediatheque de l'oise",
        "mediatheque",
        "mediatheque oise",
        "mdo oise.fr"
      ]
    },
    {
      "url": "/articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/",
      "title": "LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement",
      "category": "parentalite",
      "publishedAt": "2026-12-16T10:55:33+01:00",
      "location": {
        "city": "",
        "department": "Val-d'Oise",
        "region": "Île-de-France"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-20",
      "peakEnd": "2026-12-22",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 63,
      "recentImpressions": 20,
      "score": 129,
      "signal": "uncertain",
      "basis": "Visibilité récente : 63 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.28,
      "focusQueries": [
        "laep saint leu la foret",
        "laep herblay",
        "laep pontoise",
        "laep autour de moi",
        "laep enghien"
      ]
    },
    {
      "url": "/articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/",
      "title": "LAEP dans la Drôme: où aller avec son tout-petit et quand ?",
      "category": "parentalite",
      "publishedAt": "2026-12-17T01:58:11+01:00",
      "location": {
        "city": "",
        "department": "Drôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 10,
      "rapidDrop": true,
      "peakStart": "2026-12-20",
      "peakEnd": "2026-12-22",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 42,
      "recentImpressions": 7,
      "score": 105,
      "signal": "uncertain",
      "basis": "Visibilité récente : 42 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.111,
      "focusQueries": [
        "laep romans",
        "laep valence",
        "lieu d'accueil parents-enfants autour de moi",
        "lieu parents enfants",
        "calaepda"
      ]
    },
    {
      "url": "/articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/",
      "title": "Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille",
      "category": "bons-plans",
      "publishedAt": "2026-11-28T15:00:26+01:00",
      "location": {
        "city": "",
        "department": "Bas-Rhin",
        "region": "Grand Est"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-03",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 51,
      "recentImpressions": 17,
      "score": 102,
      "signal": "uncertain",
      "basis": "Visibilité récente : 51 impressions sur trois jours, puis 17 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.1,
      "focusQueries": [
        "abonnement médiathèque strasbourg",
        "carte médiathèque strasbourg",
        "carte passerelle strasbourg",
        "mediatheque lingolsheim ouverture",
        "mediatheque strasbourg"
      ]
    },
    {
      "url": "/articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/",
      "title": "Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances",
      "category": "vie-pratique",
      "publishedAt": "2026-11-30T11:01:44+01:00",
      "location": {
        "city": "Vannes",
        "department": "Morbihan",
        "region": "Bretagne"
      },
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-12-02",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 32,
      "recentImpressions": 7,
      "score": 75,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.222,
      "focusQueries": [
        "gare vannes",
        "avenue favrel et lincy vannes",
        "gare de vannes",
        "gare sncf sud vannes",
        "horaires ouverture guichet gare de vannes"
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
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 28,
      "recentImpressions": 4,
      "score": 72,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 28 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Pass Alsace Hiver",
        "sorties famille Haut-Rhin",
        "musées Colmar",
        "zoo Mulhouse"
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
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 23,
      "recentImpressions": 2,
      "score": 63,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/",
      "title": "Visiter le Théâtre antique d’Orange en famille",
      "category": "voyages",
      "publishedAt": "2026-11-27T20:15:01+01:00",
      "location": {
        "city": "Orange",
        "department": "Vaucluse",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 20,
      "recentImpressions": 2,
      "score": 54,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 20 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/maison/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/",
      "title": "Composteur en Charente: comment s'équiper gratuitement et composter à la maison",
      "category": "maison",
      "publishedAt": "2026-12-15T23:04:12+01:00",
      "location": {
        "city": "",
        "department": "Charente",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-17",
      "peakEnd": "2026-12-19",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 22,
      "recentImpressions": 6,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "composteur gratuit Charente",
        "compostage Calitom",
        "composteur GrandAngoulême",
        "composteur Grand Cognac",
        "lombricompostage appartement"
      ]
    },
    {
      "url": "/articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/",
      "title": "Où rencontrer d’autres parents avec un tout-petit à Limoges ?",
      "category": "parentalite",
      "publishedAt": "2026-12-13T13:59:54+01:00",
      "location": {
        "city": "Limoges",
        "department": "Haute-Vienne",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 14,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 20,
      "recentImpressions": 4,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 20 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "lieu accueil enfants parents Limoges",
        "LAEP Limoges",
        "rencontrer autres parents Limoges",
        "Espace PMI Limoges"
      ]
    },
    {
      "url": "/articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/",
      "title": "Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles?",
      "category": "parentalite",
      "publishedAt": "2026-12-09T15:57:41+01:00",
      "location": {
        "city": "",
        "department": "Landes",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 23,
      "recentImpressions": 7,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "LAEP Landes",
        "ludothèque Dax",
        "activités parents enfants Landes",
        "petite enfance Mont-de-Marsan"
      ]
    },
    {
      "url": "/articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/",
      "title": "Festival de l'illusion à Deauville 2027: le spectacle de magie en famille",
      "category": "evenements",
      "publishedAt": "2026-12-02T01:35:15+01:00",
      "location": {
        "city": "Deauville",
        "department": "Calvados",
        "region": "Normandie"
      },
      "ageDays": 25,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-23",
      "recentEnd": "2026-12-25",
      "peakImpressions": 23,
      "recentImpressions": 2,
      "score": 63,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "festival international de l'illusion Deauville 2027",
        "Mandrake Tour",
        "spectacle magie famille Calvados"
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
      "ageDays": 48,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-25",
      "peakImpressions": 335,
      "recentImpressions": 60,
      "score": 275,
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
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "publishedAt": "2026-12-02T18:01:03+01:00",
      "location": {
        "city": "Dunkerque",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 25,
      "rapidDrop": false,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-25",
      "peakImpressions": 950,
      "recentImpressions": 738,
      "score": 212,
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
      "url": "/articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/",
      "title": "Marché de Noël de Clermont-Ferrand 2026: derniers jours les 26 et 27 décembre en famille",
      "category": "evenements",
      "publishedAt": "2026-10-29T11:32:05.183Z",
      "location": {
        "city": "Clermont-Ferrand",
        "department": "Puy-de-Dôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 59,
      "rapidDrop": false,
      "peakStart": "2026-12-12",
      "peakEnd": "2026-12-18",
      "recentStart": "2026-12-19",
      "recentEnd": "2026-12-25",
      "peakImpressions": 124,
      "recentImpressions": 246,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 246 impressions, 2 clics et une position moyenne de 8.358 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Clermont-Ferrand 2026",
        "marché de Noël place de Jaude horaires",
        "Noël Clermont-Ferrand enfants",
        "animations marché de Noël Clermont-Ferrand 2026"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 330,
      "recentClicks": 23,
      "recentPosition": 2.652,
      "retention": 0.887
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 458,
      "recentClicks": 21,
      "recentPosition": 5.834,
      "retention": 0.517
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 124,
      "recentClicks": 13,
      "recentPosition": 5.516,
      "retention": 0.892
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 738,
      "recentClicks": 10,
      "recentPosition": 8.4,
      "retention": 0.777
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 385,
      "recentClicks": 8,
      "recentPosition": 5.753,
      "retention": 9.872
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier",
      "category": "evenements",
      "recentImpressions": 345,
      "recentClicks": 7,
      "recentPosition": 6.87,
      "retention": 2.482
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1149,
      "recentClicks": 6,
      "recentPosition": 7.048,
      "retention": 4.996
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 521,
      "recentClicks": 6,
      "recentPosition": 7.595,
      "retention": 1.057
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 735,
      "recentClicks": 5,
      "recentPosition": 8.218,
      "retention": 0.599
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "recentImpressions": 544,
      "recentClicks": 5,
      "recentPosition": 7.239,
      "retention": 2.015
    }
  ],
  "excluded": {
    "expired": 249,
    "cooling": 81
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
