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
  "generatedAt": "2026-12-18T09:05:00.000Z",
  "dataThrough": "2026-12-16",
  "from": "2026-11-19",
  "refresh": [
    {
      "url": "/articles/bons-plans/carte-familles-nombreuses-reductions-demarches/",
      "title": "Carte Familles Nombreuses: réductions, conditions et demande en ligne",
      "category": "bons-plans",
      "publishedAt": "2026-07-18T07:38:55+02:00",
      "ageDays": 153,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 186,
      "recentImpressions": 56,
      "score": 390,
      "signal": "rank_loss",
      "basis": "Visibilité récente : 186 impressions sur trois jours, puis 56 sur les trois derniers jours consolidés; cause non établie. Recul moyen de 18.333 positions sur 1 requête(s) comparable(s).",
      "commonQueries": 1,
      "positionDelta": 18.333,
      "impressionRatio": 0.213,
      "focusQueries": [
        "carte avantage famille"
      ]
    },
    {
      "url": "/articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/",
      "title": "Musée de l’Illusion à Lille: une visite à partager en famille",
      "category": "voyages",
      "publishedAt": "2026-11-25T04:18:30+01:00",
      "location": {
        "city": "Lille",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 23,
      "rapidDrop": true,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 98,
      "recentImpressions": 34,
      "score": 192,
      "signal": "uncertain",
      "basis": "Visibilité récente : 98 impressions sur trois jours, puis 34 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.125,
      "focusQueries": [
        "musee de l'illusion lille horaire",
        "musée de l illusion lille tarifs",
        "musee de l'illusion lille",
        "museum illusies lille",
        "musée de l illusion lille"
      ]
    },
    {
      "url": "/articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/",
      "title": "Alligator Bay en famille: découvrir les reptiles et préparer sa visite",
      "category": "voyages",
      "publishedAt": "2026-11-27T10:51:21+01:00",
      "location": {
        "city": "Beauvoir",
        "department": "Manche",
        "region": "Normandie"
      },
      "ageDays": 21,
      "rapidDrop": true,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-11-30",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 89,
      "recentImpressions": 29,
      "score": 180,
      "signal": "uncertain",
      "basis": "Visibilité récente : 89 impressions sur trois jours, puis 29 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.143,
      "focusQueries": [
        "alligator bay",
        "photos de alligator bay",
        "alligator baie",
        "alligator bay photos",
        "reptile mont saint michel"
      ]
    },
    {
      "url": "/articles/maison/meubles-d-occasion-en-ile-de-france-ou-acheter-et-comment-les-transporter/",
      "title": "Meubles d’occasion en Île-de-France: où acheter et comment les transporter",
      "category": "maison",
      "publishedAt": "2026-11-18T05:48:34+01:00",
      "location": {
        "city": "",
        "department": "",
        "region": "Île-de-France"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 54,
      "recentImpressions": 15,
      "score": 117,
      "signal": "uncertain",
      "basis": "Visibilité récente : 54 impressions sur trois jours, puis 15 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.208,
      "focusQueries": [
        "emmaus meubles ile de france",
        "commode occasion emmaüs",
        "emmaus meuble ile de france",
        "emmaüs meuble ile de france",
        "depot vente meuble ile de france"
      ]
    },
    {
      "url": "/articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/",
      "title": "La Cité de la Mer à Cherbourg en famille: préparer sa journée",
      "category": "sorties",
      "publishedAt": "2026-11-19T23:53:34+01:00",
      "location": {
        "city": "Cherbourg-en-Cotentin",
        "department": "Manche",
        "region": "Normandie"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 45,
      "recentImpressions": 10,
      "score": 105,
      "signal": "uncertain",
      "basis": "Visibilité récente : 45 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.042,
      "focusQueries": [
        "citedelamer",
        "temps de visite cité de la mer",
        "cite de la mer horaire",
        "cité de la mer cherbourg horaires",
        "cité de la mer cherbourg tarif"
      ]
    },
    {
      "url": "/articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/",
      "title": "SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite",
      "category": "sorties",
      "publishedAt": "2026-12-06T10:14:33+01:00",
      "location": {
        "city": "Serris",
        "department": "Seine-et-Marne",
        "region": "Île-de-France"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 37,
      "recentImpressions": 10,
      "score": 81,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 37 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "SEA LIFE Val d’Europe en famille",
        "aquarium Seine-et-Marne",
        "sortie enfants Île-de-France"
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
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-02",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 32,
      "recentImpressions": 10,
      "score": 66,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "gare de Vannes centre-ville",
        "gare de Vannes bus Kicéo",
        "pôle multimodal Vannes",
        "consigne bagages Vannes"
      ]
    },
    {
      "url": "/articles/activites/beauval-en-hiver-en-famille-animaux-serres-et-parcours-adaptes-aux-enfants/",
      "title": "Beauval en hiver en famille: animaux, serres et parcours adaptés aux enfants",
      "category": "activites",
      "publishedAt": "2026-12-10T00:50:02+01:00",
      "location": {
        "city": "Saint-Aignan",
        "department": "Loir-et-Cher",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 8,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 25,
      "recentImpressions": 5,
      "score": 60,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Beauval en hiver en famille",
        "ZooParc de Beauval avec des enfants",
        "sortie familiale Centre-Val de Loire"
      ]
    },
    {
      "url": "/articles/sorties/chateau-de-compiegne-en-famille-que-visiter-et-comment-organiser-la-journee/",
      "title": "Château de Compiègne en famille: que visiter et comment organiser la journée?",
      "category": "sorties",
      "publishedAt": "2026-10-14T10:06:50+02:00",
      "location": {
        "city": "Compiègne",
        "department": "Oise",
        "region": "Hauts-de-France"
      },
      "ageDays": 65,
      "rapidDrop": true,
      "peakStart": "2026-12-10",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-14",
      "recentEnd": "2026-12-16",
      "peakImpressions": 25,
      "recentImpressions": 8,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "château de Compiègne en famille",
        "musée de la Voiture Compiègne horaires",
        "château de Compiègne avec des enfants"
      ]
    },
    {
      "url": "/articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/",
      "title": "ÉduConnect parents: activer son compte et retrouver ses enfants",
      "category": "parentalite",
      "publishedAt": "2026-09-12T20:02:41+02:00",
      "ageDays": 97,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 170,
      "recentImpressions": 32,
      "score": 138,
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
      "url": "/articles/evenements/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/",
      "title": "Carnaval de Guyane 2027 en famille: préparer ses premières sorties",
      "category": "evenements",
      "publishedAt": "2026-11-11T19:58:56+01:00",
      "location": {
        "city": "",
        "department": "",
        "region": "Guyane"
      },
      "ageDays": 37,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 322,
      "recentImpressions": 189,
      "score": 133,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "carnaval de Guyane 2027",
        "carnaval en famille"
      ]
    },
    {
      "url": "/articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/",
      "title": "Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille",
      "category": "evenements",
      "publishedAt": "2026-11-01T21:31:28.086Z",
      "location": {
        "city": "Épinal",
        "department": "Vosges",
        "region": "Grand Est"
      },
      "ageDays": 47,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 125,
      "recentImpressions": 8,
      "score": 117,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Saint-Nicolas Épinal 2026",
        "cortège Saint-Nicolas Épinal 5 décembre",
        "marché de Noël Épinal 2026"
      ]
    },
    {
      "url": "/articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/",
      "title": "MonstroZoo 2026-2027 à Beauval: parcours inclus, visite guidée et tarifs",
      "category": "evenements",
      "publishedAt": "2026-10-22T15:49:20.710Z",
      "location": {
        "city": "Saint-Aignan",
        "department": "Loir-et-Cher",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 57,
      "rapidDrop": false,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 107,
      "recentImpressions": 49,
      "score": 93,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "MonstroZoo Beauval 2026 2027",
        "MonstroZoo visite guidée enfants",
        "MonstroZoo carnet enquête gratuit",
        "MonstroZoo tarifs durée réservation"
      ]
    },
    {
      "url": "/articles/vie-pratique/fort-de-france-trois-ilets-en-famille-quelle-navette-prendre-sans-voiture/",
      "title": "Fort-de-France - Trois-Îlets en famille: quelle navette prendre sans voiture ?",
      "category": "vie-pratique",
      "publishedAt": "2026-11-09T10:14:17+01:00",
      "location": {
        "city": "",
        "department": "Martinique",
        "region": "Martinique"
      },
      "ageDays": 39,
      "rapidDrop": false,
      "peakStart": "2026-11-27",
      "peakEnd": "2026-12-03",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 275,
      "recentImpressions": 187,
      "score": 88,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "navette Fort-de-France Trois-Îlets famille",
        "Blue Lines Pointe du Bout Anse-à-l'Âne",
        "Trois-Îlets sans voiture"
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
      "ageDays": 50,
      "rapidDrop": false,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-10",
      "recentEnd": "2026-12-16",
      "peakImpressions": 93,
      "recentImpressions": 61,
      "score": 67,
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
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 768,
      "recentClicks": 63,
      "recentPosition": 4.831,
      "retention": 3.606
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 349,
      "recentClicks": 23,
      "recentPosition": 2.716,
      "retention": 0.938
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 931,
      "recentClicks": 13,
      "recentPosition": 8.512,
      "retention": 1.76
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1085,
      "recentClicks": 11,
      "recentPosition": 7.993,
      "retention": 0.791
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 2504,
      "recentClicks": 7,
      "recentPosition": 7.646,
      "retention": 1.328
    },
    {
      "url": "/articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/",
      "title": "Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates",
      "category": "vie-pratique",
      "recentImpressions": 261,
      "recentClicks": 6,
      "recentPosition": 5.996,
      "retention": 0.897
    },
    {
      "url": "/articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/",
      "title": "Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille",
      "category": "evenements",
      "recentImpressions": 184,
      "recentClicks": 6,
      "recentPosition": 6.978,
      "retention": 1.859
    },
    {
      "url": "/articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/",
      "title": "Recycleries autour de Chartres: où donner et acheter d'occasion ?",
      "category": "maison",
      "recentImpressions": 171,
      "recentClicks": 6,
      "recentPosition": 7.304,
      "retention": 0.777
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 125,
      "recentClicks": 6,
      "recentPosition": 6.136,
      "retention": 5.435
    },
    {
      "url": "/articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/",
      "title": "Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants?",
      "category": "cuisine",
      "recentImpressions": 122,
      "recentClicks": 6,
      "recentPosition": 6.82,
      "retention": 1.419
    }
  ],
  "excluded": {
    "expired": 234,
    "cooling": 66
  },
  "warnings": [
    "Données Windsor.ai en cache lors du relevé (âge maximal: 174 s).",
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
    const lastRefresh = history
      .filter((item) => item.url === page && item.mode === "refresh")
      .map((item) => item.publishedAt)
      .sort()
      .at(-1);
    const cooling = Boolean(
      lastRefresh && Date.parse(now) - Date.parse(lastRefresh) < 14 * DAY,
    );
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
        : Math.max(rapidScore, weeklyDecline, clickPotentialScore) +
          (reviewDue ? 35 : 0);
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
