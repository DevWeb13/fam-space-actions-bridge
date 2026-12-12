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
  "generatedAt": "2026-12-12T07:29:17.554Z",
  "dataThrough": "2026-12-09",
  "from": "2026-11-12",
  "refresh": [
    {
      "url": "/articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/",
      "title": "Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens",
      "category": "cuisine",
      "publishedAt": "2026-11-23T02:02:17+01:00",
      "location": {
        "city": "Amiens",
        "department": "Somme",
        "region": "Hauts-de-France"
      },
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-11-27",
      "peakEnd": "2026-11-29",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 91,
      "recentImpressions": 11,
      "score": 240,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 91 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.123), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": 0.702,
      "impressionRatio": 0.123,
      "focusQueries": [
        "ficelle picarde amiens",
        "ficelle picarde",
        "crepe ficelle picarde",
        "ficelle picarde en plat principal",
        "meilleure ficelle picarde amiens"
      ]
    },
    {
      "url": "/articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/",
      "title": "Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille",
      "category": "cuisine",
      "publishedAt": "2026-11-23T13:58:41+01:00",
      "location": {
        "city": "Aigues-Mortes",
        "department": "Gard",
        "region": "Occitanie"
      },
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 84,
      "recentImpressions": 19,
      "score": 195,
      "signal": "uncertain",
      "basis": "Visibilité récente : 84 impressions sur trois jours, puis 19 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.1,
      "focusQueries": [
        "recette fougasse d'aigues mortes",
        "fougasse d'aigues mortes recette",
        "recette fougasse d'aigues-mortes",
        "fougasse aigues mortes",
        "recettes fougasse d'aigues mortes"
      ]
    },
    {
      "url": "/articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/",
      "title": "Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ?",
      "category": "parentalite",
      "publishedAt": "2026-12-01T17:04:16+01:00",
      "location": {
        "city": "",
        "department": "Vaucluse",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 25,
      "recentImpressions": 1,
      "score": 72,
      "signal": "uncertain",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep cavaillon",
        "laep vaucluse",
        "laep autour de moi",
        "lieu accueil parent enfant"
      ]
    },
    {
      "url": "/articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/",
      "title": "Parc Phoenix à Nice en famille: serre tropicale, animaux et jeux",
      "category": "activites",
      "publishedAt": "2026-11-15T00:25:33+01:00",
      "location": {
        "city": "Nice",
        "department": "Alpes-Maritimes",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 27,
      "rapidDrop": true,
      "peakStart": "2026-11-16",
      "peakEnd": "2026-11-18",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 22,
      "recentImpressions": 0,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "avis sur parc phœnix",
        "nice phoenix",
        "oui",
        "parc phenix nice",
        "parc pheonix"
      ]
    },
    {
      "url": "/articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/",
      "title": "Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger",
      "category": "parentalite",
      "publishedAt": "2026-11-23T10:04:54+01:00",
      "location": {
        "city": "Bergerac",
        "department": "Dordogne",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-11-30",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 25,
      "recentImpressions": 3,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.333,
      "focusQueries": [
        "en famille à bergerac",
        "centre social jean moulin bergerac",
        "creche bergerac",
        "bergerac accueille",
        "petit castor bergerac"
      ]
    },
    {
      "url": "/articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/",
      "title": "À Lyon, découvrir l’impression sur soie en famille chez Brochier",
      "category": "activites",
      "publishedAt": "2026-11-27T21:33:58+01:00",
      "location": {
        "city": "Lyon",
        "department": "Rhône",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 15,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 22,
      "recentImpressions": 1,
      "score": 63,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "atelier Brochier Lyon en famille",
        "impression sur soie",
        "visite artisanat Lyon"
      ]
    },
    {
      "url": "/articles/bons-plans/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/",
      "title": "Langres en famille: deux musées gratuits le premier dimanche du mois",
      "category": "bons-plans",
      "publishedAt": "2026-11-18T01:02:48+01:00",
      "location": {
        "city": "Langres",
        "department": "Haute-Marne",
        "region": "Grand Est"
      },
      "ageDays": 24,
      "rapidDrop": true,
      "peakStart": "2026-12-04",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 22,
      "recentImpressions": 3,
      "score": 57,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "musées gratuits Langres",
        "sortie famille Haute-Marne",
        "premier dimanche du mois Langres"
      ]
    },
    {
      "url": "/articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/",
      "title": "Château de Sully-sur-Loire en famille: visites et activités pour les enfants",
      "category": "sorties",
      "publishedAt": "2026-11-19T11:58:16+01:00",
      "location": {
        "city": "Sully-sur-Loire",
        "department": "Loiret",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 23,
      "rapidDrop": true,
      "peakStart": "2026-12-04",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 25,
      "recentImpressions": 6,
      "score": 57,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "château de Sully-sur-Loire en famille",
        "visite château Sully enfants",
        "sortie famille Loiret"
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
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-11-30",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 23,
      "recentImpressions": 4,
      "score": 57,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/",
      "title": "Cité immersive des Fables à Paris: découvrir La Fontaine en famille",
      "category": "evenements",
      "publishedAt": "2026-11-25T14:31:56+01:00",
      "location": {
        "city": "Paris",
        "department": "Paris",
        "region": "Île-de-France"
      },
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-11-27",
      "peakEnd": "2026-11-29",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
      "peakImpressions": 84,
      "recentImpressions": 8,
      "score": 228,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 84 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Cité immersive des Fables",
        "La Fontaine en famille",
        "exposition enfants Paris"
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
      "ageDays": 21,
      "rapidDrop": true,
      "peakStart": "2026-11-24",
      "peakEnd": "2026-11-26",
      "recentStart": "2026-12-07",
      "recentEnd": "2026-12-09",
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
      "url": "/articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/",
      "title": "Noël 2026 au château de Goulaine: dates, billets et conseils en famille",
      "category": "evenements",
      "publishedAt": "2026-11-03T15:35:55.581Z",
      "location": {
        "city": "Haute-Goulaine",
        "department": "Loire-Atlantique",
        "region": "Pays de la Loire"
      },
      "ageDays": 39,
      "rapidDrop": false,
      "peakStart": "2026-11-23",
      "peakEnd": "2026-11-29",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-09",
      "peakImpressions": 451,
      "recentImpressions": 280,
      "score": 171,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Merveilleuse Histoire du Père Noël Goulaine 2026",
        "spectacle Noël château de Goulaine enfants",
        "billets horaires Noël Haute-Goulaine"
      ]
    },
    {
      "url": "/articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/",
      "title": "Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille",
      "category": "evenements",
      "publishedAt": "2026-11-03T06:32:33.518Z",
      "location": {
        "city": "Metz",
        "department": "Moselle",
        "region": "Grand Est"
      },
      "ageDays": 39,
      "rapidDrop": false,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-09",
      "peakImpressions": 538,
      "recentImpressions": 413,
      "score": 125,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "fontaines dansantes hiver Metz 2026",
        "Lac aux Cygnes Metz Noël spectacle enfants"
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
      "ageDays": 41,
      "rapidDrop": false,
      "peakStart": "2026-11-23",
      "peakEnd": "2026-11-29",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-09",
      "peakImpressions": 219,
      "recentImpressions": 110,
      "score": 109,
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
      "url": "/articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/",
      "title": "Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille",
      "category": "evenements",
      "publishedAt": "2026-11-20T17:26:32+01:00",
      "location": {
        "city": "Sigean",
        "department": "Aude",
        "region": "Occitanie"
      },
      "ageDays": 22,
      "rapidDrop": false,
      "peakStart": "2026-11-22",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-03",
      "recentEnd": "2026-12-09",
      "peakImpressions": 317,
      "recentImpressions": 225,
      "score": 92,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Lumières d’Afrique 2026-2027",
        "Sigean en famille",
        "festival de lanternes Aude"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/",
      "title": "Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants",
      "category": "evenements",
      "recentImpressions": 1145,
      "recentClicks": 40,
      "recentPosition": 6.816,
      "retention": 1.568
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 372,
      "recentClicks": 16,
      "recentPosition": 4.938,
      "retention": 1.005
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 213,
      "recentClicks": 12,
      "recentPosition": 5.667,
      "retention": 1.954
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1173,
      "recentClicks": 10,
      "recentPosition": 8.356,
      "retention": 0.856
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 1886,
      "recentClicks": 9,
      "recentPosition": 7.96,
      "retention": 1.134
    },
    {
      "url": "/articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/",
      "title": "Nevers en fête 2026: illuminations, marché de Noël et animations en famille",
      "category": "evenements",
      "recentImpressions": 871,
      "recentClicks": 8,
      "recentPosition": 9.162,
      "retention": 0.529
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 468,
      "recentClicks": 8,
      "recentPosition": 7.382,
      "retention": 0.914
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 267,
      "recentClicks": 7,
      "recentPosition": 8.637,
      "retention": 1.064
    },
    {
      "url": "/articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/",
      "title": "Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants?",
      "category": "cuisine",
      "recentImpressions": 86,
      "recentClicks": 6,
      "recentPosition": 6.384,
      "retention": 2.529
    },
    {
      "url": "/articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/",
      "title": "Noël à Brive 2026 en famille: animations, dates et parcours",
      "category": "evenements",
      "recentImpressions": 279,
      "recentClicks": 5,
      "recentPosition": 8.283,
      "retention": 0.949
    }
  ],
  "excluded": {
    "expired": 223,
    "cooling": 65
  },
  "warnings": [
    "Certaines fenêtres de requêtes ne retournent aucune ligne GSC: 2.",
    "Données Windsor.ai en cache lors du relevé (âge maximal: 238 min).",
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/sorties/ete-amiens-parc-saint-pierre-2026-famille/ | Un été à Amiens 2026 au parc Saint-Pierre: activités gratuites en famille | sorties | Amiens, Somme, Hauts-de-France
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/voyages/ou-dormir-a-aigues-mortes-pour-visiter-a-pied-avec-des-enfants/ | Où dormir à Aigues-Mortes pour visiter à pied avec des enfants? | voyages | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | Parc Phoenix à Nice en famille: serre tropicale, animaux et jeux | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/le-pal-ou-touroparc-en-famille-quel-parc-choisir-en-2026/ | Le PAL ou Touroparc en famille: quel parc choisir en 2026? | activites
- /articles/activites/parc-de-l-auxois-avec-des-enfants-comment-combiner-animaux-maneges-et-piscine/ | Parc de l'Auxois avec des enfants: comment combiner animaux, manèges et piscine | activites | Arnay-sous-Vitteaux, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/ | À Lyon, découvrir l’impression sur soie en famille chez Brochier | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/exposition-papillons-a-lyon-visiter-le-musee-des-confluences-en-famille/ | Exposition Papillons à Lyon: visiter le musée des Confluences en famille | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/ | À Chiconi, découvrir la cuisine mahoraise en famille | cuisine | Chiconi, Mayotte, Mayotte
- /articles/cuisine/a-claveisolles-decouvrir-comment-le-lait-de-chevre-devient-fromage-avec-les-enfants/ | À Claveisolles, découvrir comment le lait de chèvre devient fromage avec les enfants | cuisine | Claveisolles, Rhône, Auvergne-Rhône-Alpes
- /articles/bons-plans/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/ | Langres en famille: deux musées gratuits le premier dimanche du mois | bons-plans | Langres, Haute-Marne, Grand Est
- /articles/cuisine/visiter-la-divine-fromagerie-a-illoud-en-famille-prix-horaires-et-conseils/ | Visiter la Divine Fromagerie à Illoud en famille: prix, horaires et conseils | cuisine | Illoud, Haute-Marne, Grand Est
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/cote-parents-52-une-ecoute-gratuite-pour-les-parents-en-haute-marne/ | Côté Parents 52: une écoute gratuite pour les parents en Haute-Marne | parentalite | Saint-Dizier, Haute-Marne, Grand Est
- /articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/ | Château de Sully-sur-Loire en famille: visites et activités pour les enfants | sorties | Sully-sur-Loire, Loiret, Centre-Val de Loire
- /articles/bons-plans/parc-floral-d-orleans-gratuit-en-hiver-horaires-et-sortie-avec-les-enfants/ | Parc floral d’Orléans gratuit en hiver: horaires et sortie avec les enfants | bons-plans | Orléans, Loiret, Centre-Val de Loire
- /articles/maison/maison-de-vacances-dans-le-loiret-en-famille-les-criteres-a-verifier-avant-de-reserver/ | Maison de vacances dans le Loiret en famille: les critères à vérifier avant de réserver | maison | Orléans, Loiret, Centre-Val de Loire
- /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | Aquarium de Touraine en famille: que voir avec les enfants ? | activites | Lussault-sur-Loire, Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/activites/stages-de-science-a-la-cite-des-sciences-pendant-la-toussaint-2026-lequel-choisir-selon-l-age/ | Stages de science à la Cité des sciences à la Toussaint 2026: durées, âges et tarifs | activites | Paris, Paris, Île-de-France
- /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | Rencontres du ciel et de l’espace 2026 à Paris: ateliers, âges et billets en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | Réserve Africaine de Sigean: combien de temps prévoir entre safari et visite à pied ? | sorties | Sigean, Aude, Occitanie
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/ | Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/activites/parc-animalier-des-angles-en-famille-quel-circuit-choisir-et-comment-preparer-la-visite/ | Parc animalier des Angles en famille: quel circuit choisir et comment préparer la visite ? | activites | Les Angles, Pyrénées-Orientales, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: illuminations, marché de Noël et animations en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/bons-plans/musverre-en-famille-gratuites-et-contes-a-sars-poteries/ | MusVerre en famille: gratuités et contes à Sars-Poteries | bons-plans | Sars-Poteries, Nord, Hauts-de-France
- /articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/ | Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants? | cuisine | Essonne, Île-de-France
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-pour-enfants-a-montpellier-ou-aller-selon-leur-age/ | Ateliers de cuisine pour enfants à Montpellier: où aller selon leur âge? | cuisine | Montpellier, Hérault, Occitanie
- /articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/ | Noël à Brive 2026 en famille: animations, dates et parcours | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/foire-du-livre-de-brive-2026-en-famille-quel-jour-venir-avec-les-enfants/ | Foire du livre de Brive 2026 en famille: dates, auteurs jeunesse et conseils de visite | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/activites/chiens-de-traineau-en-savoie-en-famille-trois-balades-pour-l-hiver-2026-2027/ | Chiens de traîneau en Savoie en famille: trois balades pour l’hiver 2026-2027 | activites | Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/maison/meubles-d-occasion-dans-l-eure-ou-s-equiper-a-petit-prix/ | Meubles d’occasion dans l’Eure: où s’équiper à petit prix | maison | Eure, Normandie
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/activites/pripris-de-yiyi-en-famille-decouvrir-les-marais-de-sinnamary/ | Pripris de Yiyi en famille: découvrir les marais de Sinnamary | activites | Sinnamary, Guyane, Guyane
- /articles/evenements/ti-bwa-au-coeur-a-basse-terre-un-conte-musical-a-decouvrir-en-famille/ | Ti Bwa au cœur à Basse-Terre: un conte musical à découvrir en famille | evenements | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/evenements/les-petits-as-2027-a-tarbes-en-famille-onze-jours-de-tennis-en-acces-gratuit/ | Les Petits As 2027 à Tarbes en famille: onze jours de tennis en accès gratuit | evenements | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/zoo-d-amneville-en-famille-en-hiver-preparer-sa-visite/ | Zoo d’Amnéville en famille en hiver: préparer sa visite | voyages | Amnéville, Moselle, Grand Est
- /articles/activites/musee-de-la-gendarmerie-nationale-a-melun-que-decouvrir-en-famille/ | Musée de la Gendarmerie nationale à Melun: que découvrir en famille? | activites | Melun, Seine-et-Marne, Île-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/maison/renover-sa-maison-dans-l-indre-ou-trouver-des-conseils-gratuits-avant-les-travaux/ | Rénover sa maison dans l'Indre: où trouver des conseils gratuits avant les travaux? | maison | Indre, Centre-Val de Loire
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/beauval-en-hiver-en-famille-animaux-serres-et-parcours-adaptes-aux-enfants/ | Beauval en hiver en famille: animaux, serres et parcours adaptés aux enfants | activites | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/evenements/a-montbeliard-une-exposition-sur-le-corps-pour-les-3-6-ans/ | À Montbéliard, une exposition sur le corps pour les 3-6 ans | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/grotte-chauvet-2-en-famille-preparer-sa-visite-en-ardeche/ | Grotte Chauvet 2 en famille: préparer sa visite en Ardèche | voyages | Vallon-Pont-d’Arc, Ardèche, Auvergne-Rhône-Alpes
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/ | Parc animalier de La Barben en famille: préparer sa visite en hiver | activites | La Barben, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | 2026-10-10T17:38:43.806Z
- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-10T15:31:02.072Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | 2026-11-03T09:41:24.597Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- opportunity | /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | 2026-10-26T18:32:56.730Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z
- refresh | /articles/bons-plans/parc-floral-d-orleans-gratuit-en-hiver-horaires-et-sortie-avec-les-enfants/ | 2026-11-08T07:28:43.032Z
- refresh | /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | 2026-11-27T09:00:22.858Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- opportunity | /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | 2026-11-04T05:34:42.508Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-10-02T18:25:59.965Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-11-21T13:54:20.292Z
- opportunity | /articles/activites/stages-de-science-a-la-cite-des-sciences-pendant-la-toussaint-2026-lequel-choisir-selon-l-age/ | 2026-10-04T05:39:23.036Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261212-1802-musee-national-de-la-marine-a-toulon-en-famille-des-maquettes-de-navir
- HEAD: publication: phase 3 20261212-1802-musee-national-de-la-marine-a-toulon-en-famille-des-maquettes-de-navir

---
category: "sorties"
title: "Musée de la Marine à Toulon en famille: navires, plongée et jeux"
subtitle: "Que découvrir avec les enfants, de l'histoire de l'arsenal à l'exposition sur les fonds marins"
summary: "Maquettes, scaphandres, exposition sur l'exploration sous-marine et activités pour enfants: préparez une visite familiale du musée de la Marine à Toulon."
keywords:
  - "musée marine Toulon en famille"
  - "musée national de la Marine Toulon enfants"
  - "Plongée(s) dans l'inconnu Toulon"
  - "sortie famille Var"
location:
  city: "Toulon"
  department: "Var"
  region: "Provence-Alpes-Côte d’Azur"
sources:
  - title: "Musée national de la Marine - Présentation du site de Toulon"
    url: "https://www.musee-marine.fr/nos-musees/toulon"
  - title: "Musée national de la Marine - Exposition Plongée(s) dans l'inconnu"
    url: "https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html"
  - title: "Musée national de la Marine - Offre culturelle et visites familiales"
    url: "https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html"
  - title: "Musée national de la Marine - Vacances de Noël 2026 et animations"
    url: "https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html"
  - title: "Musée national de la Marine - Accès, horaires, tarifs et accessibilité"
    url: "https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html"
  - title: "Musée national de la Marine - Services"
    url: "https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html"
---

À Toulon, le musée national de la Marine occupe l'entrée historique de l'arsenal, tout près du port. Il raconte quatre siècles de vie maritime à travers des maquettes de navires, des tableaux et des objets liés aux marins et à la construction navale. En famille, on peut passer des grands vaisseaux de l'époque de Louis XIV aux sous-marins modernes, puis découvrir comment les humains ont appris à explorer les profondeurs de la Méditerranée.

La visite peut se faire librement, à son rythme, ou avec une activité adaptée à l'âge des enfants. Une distinction importante: **l'entrée des moins de 26 ans est gratuite, mais certaines visites accompagnées et certains ateliers sont payants**.

## Des maquettes aux sous-marins: que regarder avec les enfants ?

Le fil conducteur des collections permanentes est l'histoire de Toulon comme grand port militaire. Les modèles réduits permettent de comparer la silhouette d'un navire à voiles à celle d'un bâtiment moderne, tandis que les objets et les peintures racontent la vie à bord et les métiers de l'arsenal.

Pour éviter de transformer la visite en inventaire, on peut suivre deux questions simples: comment faisait-on avancer et manœuvrer ces navires, et qu'est-ce qui a changé dans la vie des équipages ? Les plus jeunes s'attarderont volontiers sur les maquettes et les détails visuels; les plus grands pourront faire le lien entre inventions techniques et exploration maritime. Les [collections et œuvres présentées par le musée](https://www.musee-marine.fr/nos-musees/toulon) offrent matière à ces deux approches.

## Jusqu'au 27 juin 2027: une aventure dans les profondeurs de la Méditerranée

L'exposition temporaire **« Plongée(s) dans l'inconnu. L'aventure sous-marine en Méditerranée »**, présentée du **18 novembre 2026 au 27 juin 2027**, prolonge naturellement la découverte des navires. Elle explique comment les scaphandres, la plongée autonome puis les bathyscaphes et les robots ont progressivement permis de descendre plus loin sous la surface.

Le parcours mêle photographies, équipements, archives, objets et films. Les enfants peuvent notamment comparer un scaphandrier lourd, dépendant de son équipement, aux engins télécommandés utilisés pour observer les fonds marins. L'histoire est liée à la région, de Saint-Raphaël aux travaux de Cousteau, et ouvre sur des questions actuelles de recherche et de protection du patrimoine sous-marin.

Le **FNRS III**, bathyscaphe qui a atteint **4 050 mètres de profondeur en 1954**, est un repère particulièrement parlant. L'exposition évoque son histoire à travers des documents et une maquette. L'engin historique, installé dans les jardins de la Tour Royale à Toulon, fait l'objet d'un projet de restauration: **ne pas compter sur la visite de l'engin lui-même**.

L'exposition est **comprise dans le billet d'entrée ordinaire**. Un dépliant de visite gratuit aide à la parcourir sans médiateur. Le [dossier officiel de l'exposition](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html) présente les thèmes et les objets à découvrir.

## Quel parcours choisir selon l'âge des enfants ?

**Avec un tout-petit**, mieux vaut privilégier une découverte courte et visuelle. Le musée propose aussi, à certaines dates, une visite contée intitulée « Le voyage du petit mousse », conçue pour les **6 mois à 3 ans** et leurs accompagnateurs, d'une durée de **45 minutes**. Ce n'est pas une animation quotidienne.

**À partir de 4 ans**, les familles peuvent demander à l'accueil l'**audioguide enfant**: un jeune mousse, Félix, sert de fil conducteur pour explorer une sélection d'œuvres. Le tarif annoncé est de **2 €**, sous réserve de disponibilité. Pour les enfants qui préfèrent fabriquer quelque chose, des visites-ateliers sont proposées à des dates précises.

**Dès 7 ans**, une visite guidée de l'exposition permet d'entrer davantage dans les inventions et les aventures sous-marines. Les séances annoncées pendant les vacances de Noël 2026 durent **une heure**. Ce format convient mieux aux enfants disposés à écouter un médiateur et à poser des questions.

Pour donner un exemple concret sans confondre programme saisonnier et offre permanente, le musée annonce **« Plongée dans les couleurs » le mercredi 30 décembre 2026 à 10 h 30**, un atelier d'**1 h 30 dès 4 ans**, avec dessin et découpage autour du monde sous-marin. Il coûte **15 € par adulte et 6 € par enfant**, sur **réservation en ligne uniquement**. Les visites guidées de l'exposition des vacances sont annoncées de **6 à 15 €** selon le tarif applicable. Ces créneaux peuvent être complets et ne préjugent pas de la programmation de 2027.

Consulter l'[offre culturelle familiale](https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html) et l'[agenda officiel des vacances de Noël 2026](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html) avant de choisir une séance.

## Combien coûte la sortie ?

Pour une **visite libre des collections et de l'exposition**, les tarifs actuellement annoncés sont:

- **9 €** pour un adulte au tarif plein;
- **7 €** au tarif réduit, si les conditions sont remplies;
- **gratuit pour les moins de 26 ans**.

Une famille de deux adultes au plein tarif et de deux enfants de moins de 18 ans paie donc **18 € pour la visite libre**, hors éventuels audioguides. Ce prix n'est pas celui d'une visite guidée ou d'un atelier, qui disposent de leur propre billetterie. Le musée précise par ailleurs qu'il n'est pas gratuit le premier dimanche du mois.

La [billetterie et les tarifs officiels](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) permettent de contrôler les conditions des réductions et des activités avant tout achat.

## Attention à la fermeture de janvier et février 2027

Le musée annonce une **fermeture annuelle du 4 janvier au 5 février 2027 inclus**. L'exposition reste programmée jusqu'au 27 juin, mais **il ne sera pas possible de la visiter pendant cette interruption**. Le musée est également fermé les **25 décembre, 1er janvier et 1er mai**, ainsi que le mardi en dehors de la période estivale.

En dehors de ces fermetures, les horaires de **septembre à juin** sont de **10 h à 18 h**, tous les jours **sauf le mardi**. Le dernier accès se fait **45 minutes avant la fermeture**. Vérifier tout changement exceptionnel avant de partir, notamment si l'on prépare un séjour pendant les vacances d'hiver.

## Accès et services avec des enfants

Le musée se trouve **place Monsenergue, quai de Norfolk, 83000 Toulon**, près du port. Depuis la gare SNCF, compter environ **10 minutes à pied**. Plusieurs lignes de bus desservent l'arrêt **Préfecture maritime**; en voiture, le parking souterrain payant de la **place d'Armes** se situe à environ **150 mètres**.

Le bâtiment dispose d'un **ascenseur utilisable avec l'aide du personnel**, de toilettes avec **table à langer sur demande**, d'une **consigne gratuite pour les sacs à dos** et d'un prêt de poussettes ou porte-bébés selon disponibilité. Il est donc possible d'organiser la visite avec de jeunes enfants, tout en vérifiant les besoins d'accessibilité particuliers.

Ces informations figurent dans les pages officielles consacrées aux [horaires et à l'accès](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) et aux [services du musée](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html). Pour une activité encadrée ou une venue pendant une période de fermeture, contacter l'accueil au **04 22 42 02 01**.

## Prolonger la découverte du port sur un week-end

Pour enchaîner le musée, une promenade sur le port et une autre sortie sans reprendre la voiture, le centre-ville constitue une base pratique. Le [Grand Hôtel Dauphiné à Toulon](https://www.booking.com/hotel/fr/grandhoteldauphine.fr.html), rue Berthelot, propose notamment une suite pour quatre personnes avec un grand lit et un canapé-lit. Un lit bébé gratuit est annoncé sur demande pour les moins de 3 ans, selon disponibilité. Vérifiez le tarif et la capacité correspondant à votre famille aux dates choisies.

Notre guide [Toulon en famille](https://www.fam-space.fr/destinations/provence-alpes-cote-d-azur/var/toulon/) aide à répartir les visites entre le centre, le Mont Faron et le Mourillon.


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
