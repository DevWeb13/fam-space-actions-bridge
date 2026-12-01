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
  "generatedAt": "2026-12-01T07:36:00.000Z",
  "dataThrough": "2026-11-29",
  "from": "2026-11-02",
  "refresh": [
    {
      "url": "/articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/",
      "title": "LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents",
      "category": "parentalite",
      "publishedAt": "2026-11-19T02:31:25+01:00",
      "location": {
        "city": "",
        "department": "",
        "region": "Martinique"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-11-23",
      "peakEnd": "2026-11-25",
      "recentStart": "2026-11-27",
      "recentEnd": "2026-11-29",
      "peakImpressions": 29,
      "recentImpressions": 4,
      "score": 75,
      "signal": "uncertain",
      "basis": "Visibilité récente : 29 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep martinique"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/",
      "title": "Noël 2026 à Chambéry en famille: marchés, parade et ateliers",
      "category": "evenements",
      "publishedAt": "2026-11-01T09:37:48.682Z",
      "location": {
        "city": "Chambéry",
        "department": "Savoie",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-11-03",
      "peakEnd": "2026-11-05",
      "recentStart": "2026-11-27",
      "recentEnd": "2026-11-29",
      "peakImpressions": 35,
      "recentImpressions": 10,
      "score": 110,
      "signal": "uncertain",
      "basis": "Visibilité récente : 35 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "marché de noël chambéry",
        "noël à chambéry",
        "marché de noël chambéry 2026"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/",
      "title": "Noël 2026 à Quimper en famille: village, concert et animations gratuites",
      "category": "evenements",
      "publishedAt": "2026-11-01T18:35:45.768Z",
      "location": {
        "city": "Quimper",
        "department": "Finistère",
        "region": "Bretagne"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-11-12",
      "peakEnd": "2026-11-14",
      "recentStart": "2026-11-27",
      "recentEnd": "2026-11-29",
      "peakImpressions": 49,
      "recentImpressions": 14,
      "score": 105,
      "signal": "uncertain",
      "basis": "Visibilité récente : 49 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.143,
      "focusQueries": [
        "quimper noel 2026",
        "quimper noël 2026"
      ]
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "publishedAt": "2026-11-03T03:34:06.455Z",
      "location": {
        "city": "Metz",
        "department": "Moselle",
        "region": "Grand Est"
      },
      "ageDays": 28,
      "rapidDrop": true,
      "peakStart": "2026-11-05",
      "peakEnd": "2026-11-07",
      "recentStart": "2026-11-27",
      "recentEnd": "2026-11-29",
      "peakImpressions": 47,
      "recentImpressions": 12,
      "score": 105,
      "signal": "uncertain",
      "basis": "Visibilité récente : 47 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": []
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/",
      "title": "Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations",
      "category": "evenements",
      "publishedAt": "2026-10-20T00:30:38.892Z",
      "location": {
        "city": "Reims",
        "department": "Marne",
        "region": "Grand Est"
      },
      "ageDays": 42,
      "rapidDrop": false,
      "peakStart": "2026-11-13",
      "peakEnd": "2026-11-19",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 153,
      "recentImpressions": 93,
      "score": 60,
      "signal": "uncertain",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.667,
      "focusQueries": [
        "marché de noël reims itinéraire",
        "marché de noel reims 2026",
        "les horaires",
        "a reims",
        "celui de reims"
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
      "ageDays": 22,
      "rapidDrop": false,
      "peakStart": "2026-11-10",
      "peakEnd": "2026-11-16",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 127,
      "recentImpressions": 78,
      "score": 49,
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
      "url": "/articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/",
      "title": "Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite",
      "category": "sorties",
      "publishedAt": "2026-08-23T08:58:55+02:00",
      "location": {
        "city": "La Flèche",
        "department": "Sarthe",
        "region": "Pays de la Loire"
      },
      "ageDays": 100,
      "rapidDrop": false,
      "peakStart": "2026-11-15",
      "peakEnd": "2026-11-21",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 226,
      "recentImpressions": 178,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Zoo de La Flèche famille",
        "Zoo de La Flèche tarifs 2026"
      ]
    },
    {
      "url": "/articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/",
      "title": "Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles",
      "category": "parentalite",
      "publishedAt": "2026-10-16T14:09:03+02:00",
      "location": {
        "city": "Les Pennes-Mirabeau",
        "department": "Bouches-du-Rhône",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 46,
      "rapidDrop": false,
      "peakStart": "2026-11-16",
      "peakEnd": "2026-11-22",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 49,
      "recentImpressions": 37,
      "score": 47,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Maison des Parents Les Pennes-Mirabeau",
        "Maison Câlins accueil enfants parents",
        "ateliers parentalité gratuits Bouches-du-Rhône"
      ]
    },
    {
      "url": "/articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/",
      "title": "Odyssée Lumineuse 2026-2027 à Paris: billets, dates et visite en famille",
      "category": "evenements",
      "publishedAt": "2026-10-26T15:30:14.193Z",
      "location": {
        "city": "Paris",
        "department": "Paris",
        "region": "Île-de-France"
      },
      "ageDays": 36,
      "rapidDrop": false,
      "peakStart": "2026-11-08",
      "peakEnd": "2026-11-14",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 20,
      "recentImpressions": 9,
      "score": 41.286,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Odyssée Lumineuse Paris 2026 2027",
        "Parc Floral illuminations enfants",
        "billets Odyssée Lumineuse daté Open",
        "Odyssée Lumineuse jours fermeture"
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
      "ageDays": 82,
      "rapidDrop": false,
      "peakStart": "2026-11-15",
      "peakEnd": "2026-11-21",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 186,
      "recentImpressions": 145,
      "score": 41,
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
      "url": "/articles/sorties/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/",
      "title": "Château fort de Sedan en famille: parcours, tarifs et conseils de visite",
      "category": "sorties",
      "publishedAt": "2026-10-22T07:00:11+02:00",
      "location": {
        "city": "Sedan",
        "department": "Ardennes",
        "region": "Grand Est"
      },
      "ageDays": 40,
      "rapidDrop": false,
      "peakStart": "2026-11-07",
      "peakEnd": "2026-11-13",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 49,
      "recentImpressions": 10,
      "score": 39,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "château fort de Sedan en famille",
        "visite château fort Sedan",
        "parcours immersif Sedan"
      ]
    },
    {
      "url": "/articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/",
      "title": "Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations",
      "category": "evenements",
      "publishedAt": "2026-10-29T05:28:53.367Z",
      "location": {
        "city": "Annecy",
        "department": "Haute-Savoie",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 33,
      "rapidDrop": false,
      "peakStart": "2026-11-08",
      "peakEnd": "2026-11-14",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 24,
      "recentImpressions": 27,
      "score": 37.7,
      "signal": "search_potential",
      "basis": "Page visible avec 27 impressions, 0 clics et une position moyenne de 9.407 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël des Alpes Annecy 2026",
        "marché de Noël Annecy 2026",
        "patinoire jardins de l'Europe Annecy",
        "Père Noël Annecy ancienne Grenette"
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
      "ageDays": 30,
      "rapidDrop": false,
      "peakStart": "2026-11-14",
      "peakEnd": "2026-11-20",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 72,
      "recentImpressions": 70,
      "score": 37,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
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
      "url": "/articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/",
      "title": "Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille",
      "category": "sorties",
      "publishedAt": "2026-09-27T14:41:35+02:00",
      "location": {
        "city": "Bordeaux",
        "department": "Gironde",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 65,
      "rapidDrop": false,
      "peakStart": "2026-11-14",
      "peakEnd": "2026-11-20",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 98,
      "recentImpressions": 61,
      "score": 37,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Planète Préhistorique Bordeaux enfants",
        "Bassins des Lumières dinosaures"
      ]
    },
    {
      "url": "/articles/voyages/agen-en-famille-pont-canal-terra-aventura-et-idees-pour-un-week-end/",
      "title": "Agen en famille: pont-canal, Tèrra Aventura et idées pour un week-end",
      "category": "voyages",
      "publishedAt": "2026-10-15T13:34:26+02:00",
      "location": {
        "city": "Agen",
        "department": "Lot-et-Garonne",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 47,
      "rapidDrop": false,
      "peakStart": "2026-11-08",
      "peakEnd": "2026-11-14",
      "recentStart": "2026-11-23",
      "recentEnd": "2026-11-29",
      "peakImpressions": 37,
      "recentImpressions": 0,
      "score": 37,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Agen en famille",
        "pont-canal d'Agen",
        "Tèrra Aventura Agen"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/gastronomades-2026-a-angouleme-en-famille-faut-il-prevoir-le-week-end/",
      "title": "Gastronomades 2026 à Angoulême en famille: programme, tarifs et conseils",
      "category": "evenements",
      "recentImpressions": 2017,
      "recentClicks": 42,
      "recentPosition": 5.775,
      "retention": 6.955
    },
    {
      "url": "/articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/",
      "title": "Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille",
      "category": "evenements",
      "recentImpressions": 1387,
      "recentClicks": 31,
      "recentPosition": 6.884,
      "retention": 3.117
    },
    {
      "url": "/articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/",
      "title": "Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants",
      "category": "evenements",
      "recentImpressions": 501,
      "recentClicks": 23,
      "recentPosition": 7.08,
      "retention": 1.361
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 291,
      "recentClicks": 13,
      "recentPosition": 3.911,
      "retention": 0.724
    },
    {
      "url": "/articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/",
      "title": "Noël 2026 au château de Goulaine: dates, billets et conseils en famille",
      "category": "evenements",
      "recentImpressions": 451,
      "recentClicks": 11,
      "recentPosition": 7.328,
      "retention": 1.961
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 415,
      "recentClicks": 8,
      "recentPosition": 7.253,
      "retention": 0.79
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 90,
      "recentClicks": 7,
      "recentPosition": 6.778,
      "retention": 0.833
    },
    {
      "url": "/articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/",
      "title": "Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille",
      "category": "evenements",
      "recentImpressions": 219,
      "recentClicks": 5,
      "recentPosition": 4.699,
      "retention": 2.844
    },
    {
      "url": "/articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/",
      "title": "Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille",
      "category": "evenements",
      "recentImpressions": 164,
      "recentClicks": 5,
      "recentPosition": 6.36,
      "retention": 1.907
    },
    {
      "url": "/articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/",
      "title": "Noël à Brive 2026 en famille: animations, dates et parcours",
      "category": "evenements",
      "recentImpressions": 144,
      "recentClicks": 5,
      "recentPosition": 8.465,
      "retention": 1.22
    }
  ],
  "excluded": {
    "expired": 210,
    "cooling": 71
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | Noël 2026 à Chambéry en famille: marchés, parade et ateliers | evenements | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite | sorties | La Flèche, Sarthe, Pays de la Loire
- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles | parentalite | Les Pennes-Mirabeau, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/parentalite/l-ilot-des-familles-a-tarbes-quels-ateliers-pour-les-parents-d-enfants-de-0-a-6-ans/ | L'îlot des Familles à Tarbes: quels ateliers pour les parents d'enfants de 0 à 6 ans? | parentalite | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/sorties/musee-calisson-aix-visite-enfants-2026/ | Musée du Calisson à Aix-en-Provence: une enquête gourmande pour les enfants en 2026 | sorties | Aix-en-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/parentalite/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/ | Parents d’ados dans l’Yonne: contacter la Maison des adolescents | parentalite | Yonne, Bourgogne-Franche-Comté
- /articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/ | Odyssée Lumineuse 2026-2027 à Paris: billets, dates et visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | Jeux nature gratuits au Parc floral de Paris le 18 novembre 2026 | activites | Paris, Paris, Île-de-France
- /articles/evenements/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille/ | Féeries de Noël 2026 à Paris: billets, patinoire et parcours en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/creations-savoir-faire-2026-a-paris-en-famille-quel-jour-et-quels-ateliers-choisir/ | Créations & savoir-faire 2026 à Paris en famille: billets, ateliers et dates | evenements | Paris, Paris, Île-de-France
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire en septembre 2026? | activites | Rodez, Aveyron, Occitanie
- /articles/evenements/journees-europeennes-du-patrimoine-2026-en-famille-dates-programme-et-conseils/ | Journées européennes du patrimoine 2026 en famille: dates, programme et conseils | evenements
- /articles/sorties/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/ | Château fort de Sedan en famille: parcours, tarifs et conseils de visite | sorties | Sedan, Ardennes, Grand Est
- /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | Visiter le château de La Rochefoucauld en famille: parcours, tarifs et conseils | activites | La Rochefoucauld-en-Angoumois, Charente, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-vincennes-en-famille-tarifs-parcours-et-conseils-de-visite/ | Château de Vincennes en famille: tarifs, parcours et conseils de visite | sorties | Vincennes, Val-de-Marne, Île-de-France
- /articles/parentalite/visiter-le-chateau-de-versailles-avec-un-bebe-poussette-billets-et-parcours/ | Visiter le château de Versailles avec un bébé: poussette, billets et parcours | parentalite | Versailles, Yvelines, Île-de-France
- /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/sorties/musee-cour-or-metz-ateliers-famille-ete-2026/ | Musée de La Cour d’Or à Metz en famille: prochains ateliers en septembre 2026 | sorties | Metz, Moselle, Grand Est
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/cite-du-vin-a-bordeaux-en-famille-tarifs-duree-et-conseils-de-visite/ | Cité du Vin à Bordeaux en famille: tarifs, durée et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/visites-famille-art-deco-bordeaux-2026/ | Art déco à Bordeaux: deux visites en famille au MusBA en 2026 | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/bons-plans/bordeaux-citypass-en-famille-quel-pass-choisir-pour-economiser/ | Bordeaux CityPass en famille: quel pass choisir pour économiser ? | bons-plans | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/voyages/agen-en-famille-pont-canal-terra-aventura-et-idees-pour-un-week-end/ | Agen en famille: pont-canal, Tèrra Aventura et idées pour un week-end | voyages | Agen, Lot-et-Garonne, Nouvelle-Aquitaine
- /articles/evenements/noel-a-limoges-2026-en-famille-marche-animations-et-idees-pour-un-week-end/ | Noël à Limoges 2026 en famille: marché, animations et idées pour un week-end | evenements | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/voyages/week-end-a-vallon-pont-d-arc-en-famille-quel-budget-prevoir/ | Week-end à Vallon-Pont-d'Arc en famille: quel budget prévoir? | voyages | Vallon-Pont-d'Arc, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/week-end-sans-voiture-a-joinville-le-pont-ou-dormir-et-quoi-faire-sur-les-bords-de-marne/ | Week-end sans voiture à Joinville-le-Pont: où dormir et quoi faire sur les bords de Marne | voyages | Joinville-le-Pont, Val-de-Marne, Île-de-France
- /articles/evenements/gastronomades-2026-a-angouleme-en-famille-faut-il-prevoir-le-week-end/ | Gastronomades 2026 à Angoulême en famille: programme, tarifs et conseils | evenements | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/sorties/musee-de-la-bd-a-angouleme-en-famille-tarifs-horaires-et-conseils-de-visite/ | Musée de la BD à Angoulême en famille: tarifs, horaires et conseils de visite | sorties | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/voyages/ou-dormir-a-angouleme-avec-des-enfants-pour-visiter-la-ville-a-pied/ | Où dormir à Angoulême avec des enfants pour visiter la ville à pied | voyages | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/parentalite/decouvrir-la-bd-avec-ses-enfants-a-angouleme/ | Découvrir la BD avec ses enfants à Angoulême | parentalite | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/ | Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/activites/parc-animalier-des-angles-en-famille-quel-circuit-choisir-et-comment-preparer-la-visite/ | Parc animalier des Angles en famille: quel circuit choisir et comment préparer la visite ? | activites | Les Angles, Pyrénées-Orientales, Occitanie
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/ | Noël à Brive 2026 en famille: animations, dates et parcours | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/foire-du-livre-de-brive-2026-en-famille-quel-jour-venir-avec-les-enfants/ | Foire du livre de Brive 2026 en famille: dates, auteurs jeunesse et conseils de visite | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/activites/chateau-de-fontainebleau-en-famille-decouvrir-la-vie-des-souverains/ | Château de Fontainebleau en famille: découvrir la vie des souverains | activites | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/gare-de-perpignan-en-famille-correspondances-bagages-et-trajets-tardifs/ | Gare de Perpignan en famille: correspondances, bagages et trajets tardifs | vie-pratique | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France
- /articles/voyages/domaine-de-dienne-en-famille-quel-hebergement-insolite-choisir/ | Domaine de Dienné en famille: quel hébergement insolite choisir? | voyages | Dienné, Vienne, Nouvelle-Aquitaine
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/chateau-du-haut-koenigsbourg-en-famille-explorer-la-vie-au-moyen-age/ | Château du Haut-Koenigsbourg en famille: explorer la vie au Moyen Âge | activites | Orschwiller, Bas-Rhin, Grand Est
- /articles/bons-plans/chateau-d-aubenas-en-famille-gratuites-forfait-et-pass-annuel/ | Château d'Aubenas en famille: gratuités, forfait et pass annuel | bons-plans | Aubenas, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/activites/palais-fesch-a-ajaccio-decouvrir-la-peinture-en-famille/ | Palais Fesch à Ajaccio: découvrir la peinture en famille | activites | Ajaccio, Corse-du-Sud, Corse
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/activites/musee-de-la-nacre-a-meru-en-famille-des-dominos-aux-ateliers-creatifs/ | Musée de la Nacre à Méru en famille: des dominos aux ateliers créatifs | activites | Méru, Oise, Hauts-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/vie-pratique/location-de-velos-familiaux-a-bourg-en-bresse-tester-le-cargo-au-quotidien/ | Location de vélos familiaux à Bourg-en-Bresse: tester le cargo au quotidien | vie-pratique | Bourg-en-Bresse, Ain, Auvergne-Rhône-Alpes
- /articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/ | À Lyon, découvrir l’impression sur soie en famille chez Brochier | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/ | Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ? | vie-pratique | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/activites/seaquarium-du-grau-du-roi-en-famille-decouvrir-la-vie-marine-hors-saison/ | Seaquarium du Grau-du-Roi en famille: découvrir la vie marine hors saison | activites | Le Grau-du-Roi, Gard, Occitanie

### Historique Radar lié

- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-01T09:37:48.790Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-17T01:29:09.873Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z
- opportunity | /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | 2026-11-03T09:41:24.597Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- opportunity | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-10-29T05:28:53.475Z
- opportunity | /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | 2026-10-26T18:32:56.730Z
- opportunity | /articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/ | 2026-10-26T15:30:14.299Z
- refresh | /articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/ | 2026-11-14T08:33:55.465Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- opportunity | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-10-29T20:30:33.011Z
- refresh | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-11-23T13:28:43.287Z
- refresh | /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | 2026-11-08T22:29:18.327Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261201-0400-activites-poissy-yvelines-ile-de-france-titre-de-travail-petits-archit
- HEAD: publication: phase 3 20261201-0400-activites-poissy-yvelines-ile-de-france-titre-de-travail-petits-archit

---
category: "activites"
title: "Petits architectes à la villa Savoye de Poissy: une visite en famille"
subtitle: "Des énigmes pour comprendre comment Le Corbusier a réinventé la maison"
summary: "À Poissy, explorez la villa Savoye avec un livret-jeu gratuit pour les 8-14 ans et prolongez la découverte de l’architecture par une maquette."
keywords:
  - "villa Savoye en famille"
  - "activité architecture enfants"
  - "livret jeu Poissy"
  - "Le Corbusier"
location:
  city: "Poissy"
  department: "Yvelines"
  region: "Île-de-France"
sources:
  - title: "Villa Savoye: visites et activités"
    url: "https://www.villa-savoye.fr/visiter/visites-et-activites"
  - title: "Villa Savoye: histoire du monument"
    url: "https://www.villa-savoye.fr/decouvrir/histoire-de-la-villa-savoye"
  - title: "Villa Savoye: une promenade architecturale"
    url: "https://www.villa-savoye.fr/decouvrir/une-promenade-architecturale"
  - title: "Villa Savoye: informations pratiques"
    url: "https://www.villa-savoye.fr/visiter/informations-pratiques"
  - title: "Villa Savoye: visiteurs en situation de handicap"
    url: "https://www.villa-savoye.fr/visiter/visiteurs-en-situation-de-handicap"
---

Pourquoi cette maison semble-t-elle flotter au-dessus du jardin ? À Poissy, dans les Yvelines, la villa Savoye offre aux enfants un terrain d'observation inhabituel. Conçue par Le Corbusier avec Pierre Jeanneret pour une famille qui souhaitait une résidence de campagne, elle permet de découvrir comment l'architecture transforme notre manière d'habiter.

## Un livret pour mener l'enquête

À l'accueil, demandez le livret gratuit destiné aux 8-14 ans. Le Centre des monuments nationaux propose douze pièces à explorer à travers des énigmes. La visite est autonome: chacun peut avancer à son rythme, discuter des réponses et revenir sur un détail qui l'intrigue.

Prévoyez environ une heure à une heure et demie, selon l'intérêt des enfants. Avec les plus jeunes, privilégiez quelques observations visuelles plutôt que de chercher à terminer toutes les énigmes.

## Cinq idées à retrouver dans la maison

La villa, inscrite au patrimoine mondial en 2016, rassemble cinq principes que l'architecte a expérimentés au cours de sa carrière. Son histoire officielle permet de comprendre leur origine. Transformez-les en petits défis:

- **Les pilotis:** repérez les colonnes qui soutiennent l'étage. Que pourrait-on faire dans l'espace ainsi dégagé au niveau du jardin ?
- **Les fenêtres en bandeau:** comparez ces longues ouvertures horizontales aux fenêtres de votre logement. Comment changent-elles la vue sur le paysage ?
- **Le plan libre:** imaginez une autre disposition des pièces. La structure porteuse permet de placer certaines cloisons indépendamment des supports.
- **La façade libre:** observez les formes et les ouvertures extérieures. Les murs de façade ne jouent plus nécessairement le rôle de support principal.
- **Le toit-terrasse:** réfléchissez à ce que l'on pourrait installer sur un toit plat pour en faire un espace de vie.

Dans le hall, cherchez aussi les deux chemins qui permettent de monter: l'escalier en spirale et la rampe. Cette dernière constitue un élément central de la promenade architecturale. En suivant le parcours autorisé, les enfants peuvent observer comment les perspectives évoluent progressivement.

## Construire sa propre villa à la maison

Une boîte en carton, du papier, quelques tubes en carton et du ruban adhésif suffisent pour prolonger la visite.

Demandez à votre enfant de dessiner une maison pour une famille imaginaire. Où placer les chambres pour profiter de la lumière du matin ? Comment aménager un espace extérieur ? Puis construisez une petite maquette avec des colonnes sous la boîte et des fenêtres dessinées sur les façades. Un adulte peut découper les ouvertures si nécessaire.

L'objectif n'est pas de reproduire fidèlement la villa Savoye, mais de comprendre les conséquences de ses propres choix. Un enfant peut préférer une maison avec un grand jardin plutôt qu'un toit accessible, ou choisir de petites fenêtres pour préserver son intimité.

## Préparer la visite à Poissy

Les informations pratiques du monument indiquent les horaires suivants:

- De septembre à avril: 10 h à 17 h.
- Du 2 mai à fin août: 10 h à 18 h.
- Fermeture le lundi ainsi que les 1er janvier, 1er mai et 25 décembre. Dernière admission une demi-heure avant la fermeture.

Pour réserver la visite, vous pouvez consulter les [billets d'entrée de la villa Savoye sur Tiqets](https://www.tiqets.com/fr/activites-attractions-poissy-c66736/billets-pour-villa-savoye-billet-d-entree-p1002099/). Sélectionnez votre date et contrôlez les tarifs et les éventuelles gratuités avant de valider.

Au 1er décembre 2026, l'entrée individuelle coûte 9 €. Les mineurs bénéficient de la gratuité, ainsi que certains jeunes adultes de 18 à 25 ans selon leur nationalité ou leur résidence. Deux adultes au plein tarif accompagnant leurs enfants mineurs paient donc 18 € pour la visite autonome. Un changement tarifaire est annoncé pour début 2027: vérifiez le prix avant votre déplacement.

La villa se situe au 82 rue de Villiers, à Poissy. Depuis la gare, desservie par le RER A et le Transilien J, le bus 6503 permet de rejoindre l'arrêt Villa Savoye. Consultez les horaires de transport pour votre jour de visite.

Si vous venez avec un bébé, attention: les poussettes sont interdites à l'intérieur. Évitez également les bagages volumineux, qui ne peuvent pas être déposés en consigne. Malgré la présence d'une rampe, l'intérieur n'est pas accessible en fauteuil roulant. La page consacrée à l'accessibilité détaille les possibilités d'accueil et de stationnement adapté.

## Prolonger la découverte à Poissy

Si la visite s'inscrit dans un séjour dans les Yvelines, l'[Aparthotel Adagio Access Carrières-sous-Poissy sur Booking.com](https://www.booking.com/hotel/fr/adagio-access-carrieres-sous-poissy.fr.html) propose des appartements avec kitchenette, dont une configuration pour quatre personnes. Il se situe dans la commune voisine: vérifiez la capacité adaptée à votre famille, le trajet jusqu'à la villa et le prix total aux dates choisies avant de réserver.

Pour une autre sortie avec les enfants dans la même ville, notre article sur le [musée du Jouet de Poissy](https://www.fam-space.fr/articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/) présente les collections, l'exposition sur les images en mouvement et les informations pratiques.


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
