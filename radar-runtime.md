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
  "generatedAt": "2026-12-21T08:55:29.845Z",
  "dataThrough": "2026-12-19",
  "from": "2026-11-22",
  "refresh": [
    {
      "url": "/articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/",
      "title": "Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle?",
      "category": "vie-pratique",
      "publishedAt": "2026-08-28T14:01:50+02:00",
      "location": {
        "city": "Bourges",
        "department": "Cher",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 115,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 108,
      "recentImpressions": 23,
      "score": 255,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 108 impressions sur trois jours, puis 23 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.211), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": -0.822,
      "impressionRatio": 0.211,
      "focusQueries": [
        "espace famille bourges",
        "portail famille bourges",
        "espace famille mairie",
        "mairie espace famille",
        "mairie de bourges espace famille"
      ]
    },
    {
      "url": "/articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/",
      "title": "Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles?",
      "category": "parentalite",
      "publishedAt": "2026-12-09T03:00:50+01:00",
      "location": {
        "city": "",
        "department": "Essonne",
        "region": "Île-de-France"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 65,
      "recentImpressions": 22,
      "score": 129,
      "signal": "uncertain",
      "basis": "Visibilité récente : 65 impressions sur trois jours, puis 22 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 1 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 1,
      "positionDelta": 0.989,
      "impressionRatio": 0.708,
      "focusQueries": [
        "laep autour de moi",
        "laep essonne",
        "laep massy",
        "laep evry",
        "accueil enfants"
      ]
    },
    {
      "url": "/articles/cuisine/pique-nique-famille-conserver-aliments-chaleur/",
      "title": "Pique-nique en famille par forte chaleur: bien conserver les aliments",
      "category": "cuisine",
      "publishedAt": "2026-07-15T22:34:08+02:00",
      "ageDays": 159,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 38,
      "recentImpressions": 10,
      "score": 84,
      "signal": "uncertain",
      "basis": "Visibilité récente : 38 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "pique nique",
        "pique nique chaud",
        "comment garder un plat chaud sans thermos"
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
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-08",
      "peakEnd": "2026-12-10",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 32,
      "recentImpressions": 9,
      "score": 69,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.25,
      "focusQueries": [
        "laep dreux",
        "laep chartres",
        "maison des enfants",
        "lieu d'accueil parent enfant"
      ]
    },
    {
      "url": "/articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/",
      "title": "Musée Automobile Reims-Champagne en famille: que voir et comment préparer sa visite?",
      "category": "activites",
      "publishedAt": "2026-10-13T20:30:59+02:00",
      "location": {
        "city": "Reims",
        "department": "Marne",
        "region": "Grand Est"
      },
      "ageDays": 69,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 26,
      "recentImpressions": 9,
      "score": 51,
      "signal": "uncertain",
      "basis": "Visibilité récente : 26 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.35,
      "focusQueries": [
        "musée automobile reims tarifs",
        "billets pour musée automobile reims-champagne",
        "musee automobile reims",
        "musee automobile reims champagne",
        "musee de l automobile reims"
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
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 23,
      "recentImpressions": 6,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/",
      "title": "La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants",
      "category": "evenements",
      "publishedAt": "2026-12-08T17:34:51+01:00",
      "location": {
        "city": "Nantes",
        "department": "Loire-Atlantique",
        "region": "Pays de la Loire"
      },
      "ageDays": 13,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 93,
      "recentImpressions": 25,
      "score": 204,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 93 impressions sur trois jours, puis 25 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Folle Journée Nantes 2027 en famille",
        "Beethoven avec les enfants",
        "concerts pour bébés Nantes"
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
      "ageDays": 39,
      "rapidDrop": true,
      "peakStart": "2026-12-14",
      "peakEnd": "2026-12-16",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 24,
      "recentImpressions": 7,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 24 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/",
      "title": "Festival de l'illusion à Deauville 2027: le spectacle de magie en famille",
      "category": "evenements",
      "publishedAt": "2026-12-02T01:35:15+01:00",
      "location": {
        "city": "Deauville",
        "department": "Calvados",
        "region": "Normandie"
      },
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-19",
      "peakImpressions": 23,
      "recentImpressions": 7,
      "score": 48,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/",
      "title": "Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons",
      "category": "cuisine",
      "publishedAt": "2026-11-05T18:00:52+01:00",
      "location": {
        "city": "",
        "department": "Vendée",
        "region": "Pays de la Loire"
      },
      "ageDays": 46,
      "rapidDrop": false,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-11",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 348,
      "recentImpressions": 181,
      "score": 167,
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
      "url": "/articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/",
      "title": "Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille",
      "category": "evenements",
      "publishedAt": "2026-11-03T06:32:33.518Z",
      "location": {
        "city": "Metz",
        "department": "Moselle",
        "region": "Grand Est"
      },
      "ageDays": 48,
      "rapidDrop": false,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 545,
      "recentImpressions": 387,
      "score": 158,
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
      "url": "/articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/",
      "title": "ÉduConnect parents: activer son compte et retrouver ses enfants",
      "category": "parentalite",
      "publishedAt": "2026-09-12T20:02:41+02:00",
      "ageDays": 100,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 170,
      "recentImpressions": 24,
      "score": 146,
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
      "url": "/articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/",
      "title": "Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille",
      "category": "evenements",
      "publishedAt": "2026-11-01T21:31:28.086Z",
      "location": {
        "city": "Épinal",
        "department": "Vosges",
        "region": "Grand Est"
      },
      "ageDays": 50,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 125,
      "recentImpressions": 9,
      "score": 116,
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
      "url": "/articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/",
      "title": "Musée Maurice Denis en famille: jeux gratuits, ateliers et tarifs",
      "category": "evenements",
      "publishedAt": "2026-11-17T20:57:01+01:00",
      "location": {
        "city": "Saint-Germain-en-Laye",
        "department": "Yvelines",
        "region": "Île-de-France"
      },
      "ageDays": 34,
      "rapidDrop": false,
      "peakStart": "2026-11-22",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 170,
      "recentImpressions": 77,
      "score": 93,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "musée Maurice Denis en famille",
        "exposition Maurice Denis collectionneur",
        "Saint-Germain-en-Laye enfants"
      ]
    },
    {
      "url": "/articles/sorties/mucem-en-famille-billets-gratuites-et-conseils-pour-la-visite/",
      "title": "Mucem Marseille en famille: tarifs 2026, billets et gratuités",
      "category": "sorties",
      "publishedAt": "2026-08-08T20:36:43+02:00",
      "location": {
        "city": "Marseille",
        "department": "Bouches-du-Rhône",
        "region": "Provence-Alpes-Côte d'Azur"
      },
      "ageDays": 135,
      "rapidDrop": false,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-09",
      "recentStart": "2026-12-13",
      "recentEnd": "2026-12-19",
      "peakImpressions": 166,
      "recentImpressions": 80,
      "score": 86,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Mucem Marseille",
        "Mucem Marseille tarif 2026",
        "billet Mucem Marseille",
        "Mucem en famille"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 933,
      "recentClicks": 84,
      "recentPosition": 4.764,
      "retention": 3.63
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 330,
      "recentClicks": 20,
      "recentPosition": 2.948,
      "retention": 0.887
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 848,
      "recentClicks": 14,
      "recentPosition": 8.114,
      "retention": 1.12
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1058,
      "recentClicks": 10,
      "recentPosition": 7.676,
      "retention": 0.862
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 347,
      "recentClicks": 6,
      "recentPosition": 8.187,
      "retention": 0.84
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 253,
      "recentClicks": 6,
      "recentPosition": 6.518,
      "retention": 1.82
    },
    {
      "url": "/articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/",
      "title": "Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille",
      "category": "evenements",
      "recentImpressions": 213,
      "recentClicks": 6,
      "recentPosition": 7.479,
      "retention": 1.115
    },
    {
      "url": "/articles/voyages/marches-de-noel-de-colmar-avec-des-enfants-en-2026-1-ou-2-jours-et-ou-dormir/",
      "title": "Marchés de Noël de Colmar avec des enfants en 2026: 1 ou 2 jours et où dormir",
      "category": "voyages",
      "recentImpressions": 129,
      "recentClicks": 6,
      "recentPosition": 6.016,
      "retention": 2.434
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 456,
      "recentClicks": 5,
      "recentPosition": 7.289,
      "retention": 0.925
    },
    {
      "url": "/articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/",
      "title": "Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026",
      "category": "maison",
      "recentImpressions": 325,
      "recentClicks": 5,
      "recentPosition": 9.566,
      "retention": 1.505
    }
  ],
  "excluded": {
    "expired": 244,
    "cooling": 73
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/ | Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle? | vie-pratique | Bourges, Cher, Centre-Val de Loire
- /articles/voyages/bourges-en-famille-ou-dormir-pour-visiter-sans-voiture/ | Bourges en famille: où dormir pour visiter sans voiture | voyages | Bourges, Cher, Centre-Val de Loire
- /articles/maison/encombrants-a-bourges-quand-sortir-meubles-et-gros-objets/ | Encombrants à Bourges: quand sortir meubles et gros objets | maison | Bourges, Cher, Centre-Val de Loire
- /articles/bons-plans/bourges-en-famille-a-petit-budget-musees-cathedrale-et-jardins/ | Bourges en famille à petit budget: musées, cathédrale et jardins | bons-plans | Bourges, Cher, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/cuisine/pique-nique-famille-conserver-aliments-chaleur/ | Pique-nique en famille par forte chaleur: bien conserver les aliments | cuisine
- /articles/cuisine/congeler-les-plats-maison-quand-le-faire-et-comment-bien-les-decongeler/ | Congeler les plats maison: quand le faire et comment bien les décongeler | cuisine
- /articles/cuisine/marche-d-amboise-composer-un-pique-nique-tourangeau-avec-des-enfants/ | Marché d'Amboise: composer un pique-nique tourangeau avec des enfants | cuisine | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/ | Musée Automobile Reims-Champagne en famille: que voir et comment préparer sa visite? | activites | Reims, Marne, Grand Est
- /articles/bons-plans/musee-national-du-sport-a-nice-en-famille-combien-coute-vraiment-la-visite/ | Musée National du Sport à Nice en famille: que voir et préparer la visite | bons-plans | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/activites/musee-de-l-illusion-a-lyon-en-famille-que-voir-et-combien-coute-la-visite/ | Musée de l'Illusion à Lyon en famille: que voir et combien coûte la visite ? | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/folie-plantes-nantes-2026-famille/ | Folie des plantes 2026 à Nantes: un week-end gratuit à découvrir en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/sorties/conde-cote-plage-2026-famille/ | Condé Côté Plage 2026 en Normandie: activités gratuites en famille jusqu’au 23 août | sorties | Condé-en-Normandie, Calvados, Normandie
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/zoo-des-sables-en-famille-la-visite-d-hiver-et-de-printemps-animaux-horaires-et-budget/ | Zoo des Sables en famille: la visite d'hiver et de printemps, animaux, horaires et budget | sorties | Les Sables-d'Olonne, Vendée, Pays de la Loire
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/ | ÉduConnect parents: activer son compte et retrouver ses enfants | parentalite
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/vie-pratique/france-services-en-charente-ou-obtenir-de-l-aide-pour-ses-demarches-administratives/ | France services en Charente: où obtenir de l'aide pour ses démarches administratives ? | vie-pratique | Charente, Nouvelle-Aquitaine
- /articles/parentalite/a-pamandzi-decouvrir-le-laep-avec-son-jeune-enfant/ | À Pamandzi, découvrir le LAEP avec son jeune enfant | parentalite | Pamandzi, Mayotte, Mayotte
- /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | Saint-Nicolas et marché de Noël 2026 à Épinal: horaires jusqu'au 3 janvier en famille | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | Musée Maurice Denis en famille: jeux gratuits, ateliers et tarifs | evenements | Saint-Germain-en-Laye, Yvelines, Île-de-France
- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/ | Musée du Jouet de Poissy en famille: visite, tarifs et exposition sur le précinéma | voyages | Poissy, Yvelines, Île-de-France
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/sorties/mucem-en-famille-billets-gratuites-et-conseils-pour-la-visite/ | Mucem Marseille en famille: tarifs 2026, billets et gratuités | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/herofestival-marseille-2026-en-famille-billets-gratuite-enfants-et-conseils/ | HeroFestival Marseille 2026 en famille: billets, gratuité enfants et conseils | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/chateau-d-if-a-marseille-en-famille-bateau-visite-et-tarifs/ | Château d'If à Marseille en famille: bateau, visite et tarifs | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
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
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-matisse-nice-famille-aout-2026/ | Ateliers Matisse à Nice: sept matinées créatives pour les 4 à 7 ans en août | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/maison/renovation-energetique-dans-les-alpes-maritimes-jusqu-a-25-400-d-aide/ | Rénovation énergétique dans les Alpes-Maritimes: jusqu'à 25 400 € d'aide | maison | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/marches-de-noel-de-colmar-avec-des-enfants-en-2026-1-ou-2-jours-et-ou-dormir/ | Marchés de Noël de Colmar avec des enfants en 2026: 1 ou 2 jours et où dormir | voyages | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/fanabriques-colmar-2026-famille/ | Fana'Briques 2026 à Colmar: un week-end LEGO en famille | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | Colmar avec des enfants quand il pleut: quel musée choisir ? | vie-pratique | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/maison/decheteries-mobiles-a-lyon-que-peut-on-deposer-et-quand-preferer-une-decheterie-fixe/ | Déchèteries mobiles à Lyon: que peut-on déposer et quand préférer une déchèterie fixe? | maison | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire en septembre 2026? | activites | Rodez, Aveyron, Occitanie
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
- /articles/voyages/musee-d-alencon-en-famille-dentelle-peinture-et-collections-du-cambodge/ | Musée d’Alençon en famille: dentelle, peinture et collections du Cambodge | voyages | Alençon, Orne, Normandie
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- opportunity | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T18:37:09.008Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-11-14T19:29:50.155Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-12-01T04:34:37.966Z
- refresh | /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | 2026-12-06T08:29:37.280Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-12-17T19:54:31.454Z
- opportunity | /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | 2026-10-25T07:29:47.050Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | 2026-11-01T21:31:28.158Z
- refresh | /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | 2026-12-21T01:21:52.968Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | 2026-10-11T11:27:54.175Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261221-1016-chateau-de-la-buzine-a-marseille-11e-arrondissement-avec-l-exposition-
- HEAD: publication: phase 3 20261221-1016-chateau-de-la-buzine-a-marseille-11e-arrondissement-avec-l-exposition-

---
category: "activites"
title: "Château de la Buzine en famille: Sempé, le Petit Nicolas et le parc de Pagnol à Marseille"
subtitle: "Une exposition à petit prix, des espaces gratuits et un grand parc dans le 11e arrondissement"
summary: "Au château de la Buzine à Marseille, l'exposition Sempé, la salle de classe d'autrefois et le parc en accès libre font une sortie familiale à petit budget."
keywords:
  - "château de la Buzine Marseille famille"
  - "exposition Sempé Marseille"
  - "sortie famille Marseille 11e"
location:
  city: "Marseille"
  department: "Bouches-du-Rhône"
  region: "Provence-Alpes-Côte d’Azur"
eventEndsAt: "2027-03-30"
sources:
  - title: "Château de la Buzine, visite en famille"
    url: "https://labuzine.marseille.fr/visites"
  - title: "Château de la Buzine, exposition Sempé, rêver le monde"
    url: "https://labuzine.marseille.fr/expositions-temporaires/sempe-rever-le-monde"
  - title: "Château de la Buzine, expositions temporaires"
    url: "https://labuzine.marseille.fr/expositions-temporaires"
  - title: "Château de la Buzine, le parc"
    url: "https://labuzine.marseille.fr/visites/le-parc-du-chateau-de-la-buzine"
  - title: "Château de la Buzine, visite autonome"
    url: "https://labuzine.marseille.fr/visites/visite-autonome-du-chateau-de-la-buzine"
  - title: "Provence-Alpes-Côte d'Azur Tourisme, La Buzine à Marseille"
    url: "https://provence-alpes-cotedazur.com/que-faire/culture-et-patrimoine/lieux/la-buzine-maison-des-cinematographies-de-la-mediterranee-marseille-11eme-fr-2852760/"
---

Dans le 11e arrondissement de Marseille, le château de la Buzine est le château du *Château de ma mère* de Marcel Pagnol. Aujourd'hui Maison des cinématographies de la Méditerranée, il se visite en famille sans programme chargé: une exposition temporaire, une bibliothèque avec espace jeune public, une salle de classe d'autrefois et un parc de presque quatre hectares. Jusqu'au 30 mars 2027, l'exposition du moment est consacrée à Jean-Jacques Sempé, le dessinateur du *Petit Nicolas*.

C'est une sortie qui parle à trois générations. Les enfants retrouvent le Petit Nicolas. Les parents connaissent les dessins de Sempé. Les grands-parents, eux, viennent aussi pour Pagnol. Et le budget reste doux, à condition de bien distinguer ce qui est gratuit de ce qui est payant.

## L'exposition Sempé, pensée aussi pour les enfants

« Sempé, rêver le monde » est présentée [du 26 juin 2026 au 30 mars 2027](https://labuzine.marseille.fr/expositions-temporaires). Le château la présente comme la première grande exposition marseillaise consacrée au dessinateur.

Le parcours compte six chapitres. Il commence par les enfances, de Bordeaux à la création du *Petit Nicolas* et de *Marcellin Caillou*. Il passe ensuite par l'humour de Sempé dans la presse, ses thèmes favoris comme les livres, la musique et le vélo, puis son lien avec la Provence. C'est là que l'on retrouve les couvertures des œuvres de Pagnol, réalisées à partir de 2004. Le parcours se termine par ses dizaines de couvertures pour le magazine américain *The New Yorker* et par des illustrateurs marseillais qui dialoguent avec son œuvre.

On y voit une cinquantaine de dessins originaux et autant de reproductions. S'y ajoutent des objets de son atelier, pinceaux, encres et outils, des éditions rares, des extraits vidéo et un espace bibliothèque pour feuilleter ses albums pendant la visite.

Le point qui compte pour les familles: un [parcours jeune public spécifique](https://labuzine.marseille.fr/expositions-temporaires/sempe-rever-le-monde), avec des textes adaptés et des modules ludiques. Les enfants ne sont donc pas seulement traînés derrière les adultes. Ils ont leur propre lecture de l'exposition.

## Ce qui est gratuit, ce qui est payant

La visite se fait en autonomie, à votre rythme, sans limite de temps annoncée pour le parcours intérieur. D'après la [page officielle de la visite en famille](https://labuzine.marseille.fr/visites), l'entrée est gratuite pour la médiathèque et la salle de classe d'autrefois. Elle est payante pour l'exposition temporaire, les visites commentées et les projections de cinéma.

Concrètement, au premier étage, la bibliothèque des arts et son espace jeune public sont en accès gratuit. Au deuxième étage, la salle de classe reconstituée l'est aussi. C'est souvent le moment préféré des enfants: pupitres, tableau et ambiance d'école d'autrefois, à comparer avec leur propre classe.

Pour l'exposition Sempé, le tarif plein est de 5 €. Le tarif réduit est de 4 €, sur justificatif, pour les seniors de plus de 65 ans, les étudiants de moins de 26 ans hors Union européenne, les bénéficiaires du RSA et les personnes en situation de handicap avec leur accompagnateur. Aucun tarif enfant n'est publié sur la page officielle de l'exposition. Ne partez donc pas du principe que les enfants entrent gratuitement: demandez à l'accueil avant de faire la queue, ou prévoyez le plein tarif pour chacun.

Le cinéma, lui, se paie selon la programmation du moment. Il peut prolonger la journée si un film jeune public est à l'affiche, mais ce n'est pas nécessaire pour profiter du lieu.

## Le parc, l'autre moitié de la sortie

Le [parc du château](https://labuzine.marseille.fr/visites/le-parc-du-chateau-de-la-buzine) fait presque quatre hectares, bordés de collines. Il est en accès libre 7 jours sur 7, de 8 h à 17 h de novembre à mars et de 8 h à 20 h d'avril à octobre. Le pique-nique y est possible.

C'est ce qui rend la sortie facile à construire. Par beau temps, vous pouvez commencer par le parc le matin, pique-niquer sous les grands arbres, puis visiter le château l'après-midi. Par temps maussade, faites l'inverse: exposition et espaces intérieurs d'abord, et le parc seulement si le ciel se dégage. Le parc ouvre plus tôt que le château et reste accessible le lundi, jour de fermeture du château. Ce jour-là, en revanche, ni exposition ni salle de classe: c'est une simple promenade.

## Horaires et accès

Le château est ouvert du mardi au dimanche, de 10 h à 13 h et de 14 h à 18 h. Il ferme le lundi, ainsi que les 1er mai et 25 décembre selon la [page de la visite autonome](https://labuzine.marseille.fr/visites/visite-autonome-du-chateau-de-la-buzine). Attention à la pause de mi-journée: arriver à 12 h 30 ne laisse pas le temps de visiter avant la fermeture de 13 h. Mieux vaut viser le début de matinée ou le début d'après-midi. La billetterie de la visite ferme à 17 h 30.

Tous les étages sont accessibles par ascenseur ou par l'escalier, à partir de l'accueil. C'est un vrai confort avec une poussette ou pour un grand-parent qui marche mal.

L'adresse est 56, traverse de la Buzine, 13011 Marseille. En bus, la [fiche de Provence-Alpes-Côte d'Azur Tourisme](https://provence-alpes-cotedazur.com/que-faire/culture-et-patrimoine/lieux/la-buzine-maison-des-cinematographies-de-la-mediterranee-marseille-11eme-fr-2852760/) indique, depuis le centre-ville, le bus 50 à Castellane jusqu'au centre commercial La Valentine, puis le bus 51, arrêt Château de La Buzine. Elle précise que le 51 ne circule pas le dimanche ni les jours fériés. Si vous venez un dimanche en transports en commun, vérifiez donc votre itinéraire la veille plutôt que de compter sur ce bus.

En résumé, la Buzine convient bien à une demi-journée tranquille, ou à une journée douce si vous ajoutez le parc et un pique-nique. Pour une famille qui veut une sortie culturelle sans gros budget et sans foule de centre-ville, c'est une des adresses les plus simples de l'est marseillais, tant que l'exposition Sempé est en place, jusqu'au 30 mars 2027.

## Dormir dans le 11e si vous prolongez la journée

La Buzine se visite facilement à la demi-journée depuis Marseille. Si vous arrivez de plus loin et que vous voulez enchaîner le lendemain avec le Vieux-Port ou les calanques, rester dans l'est de la ville évite de traverser Marseille le soir même. À La Valentine, dans le même arrondissement que le château, le [B&B HOTEL Marseille La Valentine](https://www.expedia.com/Marseille-Hotels-BB-Hotel-Marseille-La-Valentine.h55182981.Hotel-Information) propose des chambres quadruples avec un lit double et deux lits simples, adaptées à une famille de quatre, avec petit-déjeuner buffet en supplément et tarif réduit pour les enfants. Vérifiez le prix et les conditions d'annulation pour vos dates avant de réserver.

Et si la Buzine n'est qu'une étape de votre séjour, notre [itinéraire de trois jours à Marseille en famille](https://www.fam-space.fr/articles/voyages/marseille-en-famille-pendant-3-jours-itineraire-simple-autour-du-vieux-port/) regroupe le Vieux-Port, le Mucem et les plages du Prado sans multiplier les trajets.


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
