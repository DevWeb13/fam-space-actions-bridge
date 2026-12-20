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
  "generatedAt": "2026-12-20T00:53:51.095Z",
  "dataThrough": "2026-12-18",
  "from": "2026-11-21",
  "refresh": [
    {
      "url": "/articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/",
      "title": "Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire",
      "category": "voyages",
      "publishedAt": "2026-12-04T08:31:07+01:00",
      "location": {
        "city": "Saint-Malo",
        "department": "Ille-et-Vilaine",
        "region": "Bretagne"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 27,
      "recentImpressions": 1,
      "score": 78,
      "signal": "uncertain",
      "basis": "Visibilité récente : 27 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.04,
      "focusQueries": [
        "chasse au trésor saint malo",
        "chasse au trésor st malo",
        "escape game saint-malo"
      ]
    },
    {
      "url": "/articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/",
      "title": "Parc animalier de La Barben en famille: préparer sa visite en hiver",
      "category": "activites",
      "publishedAt": "2026-12-08T23:44:53+01:00",
      "location": {
        "city": "La Barben",
        "department": "Bouches-du-Rhône",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-10",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 34,
      "recentImpressions": 9,
      "score": 75,
      "signal": "uncertain",
      "basis": "Visibilité récente : 34 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "barben",
        "la barben zoo",
        "poussette",
        "zoo de la barben temps de visite",
        "zoo la barben horaires"
      ]
    },
    {
      "url": "/articles/voyages/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/",
      "title": "Crozant en famille: un week-end dans la Vallée des Peintres",
      "category": "voyages",
      "publishedAt": "2026-11-21T01:57:27+01:00",
      "location": {
        "city": "Crozant",
        "department": "Creuse",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-11-22",
      "peakEnd": "2026-11-24",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 28,
      "recentImpressions": 7,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 28 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.059,
      "focusQueries": [
        "vallée des peintres",
        "crozant la vallée des peintres",
        "vallée des peintres crozant",
        "la vallée des peintres",
        "vallée des peintres creuse"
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
      "ageDays": 68,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 26,
      "recentImpressions": 7,
      "score": 57,
      "signal": "uncertain",
      "basis": "Visibilité récente : 26 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.15,
      "focusQueries": [
        "musée automobile reims tarifs",
        "billets pour musée automobile reims-champagne",
        "musee de l'automobile reims",
        "musee automobile reims",
        "musee automobile reims champagne"
      ]
    },
    {
      "url": "/articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/",
      "title": "Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants?",
      "category": "activites",
      "publishedAt": "2026-12-06T16:56:42+01:00",
      "location": {
        "city": "Saint-Étienne",
        "department": "Loire",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 14,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 25,
      "recentImpressions": 7,
      "score": 54,
      "signal": "uncertain",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.333,
      "focusQueries": [
        "planétarium saint etienne",
        "planetarium age minimum",
        "planetarium saint etienne",
        "tarif planetarium",
        "planétarium saint etienne programme"
      ]
    },
    {
      "url": "/articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/",
      "title": "Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal",
      "category": "evenements",
      "publishedAt": "2026-12-04T17:28:04+01:00",
      "location": {
        "city": "Loches",
        "department": "Indre-et-Loire",
        "region": "Centre-Val de Loire"
      },
      "ageDays": 16,
      "rapidDrop": true,
      "peakStart": "2026-12-12",
      "peakEnd": "2026-12-14",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 152,
      "recentImpressions": 52,
      "score": 300,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 152 impressions sur trois jours, puis 52 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Noël 2026 à Loches",
        "La Belle et la Bête",
        "Cité royale de Loches en famille"
      ]
    },
    {
      "url": "/articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/",
      "title": "Dinosaures de Provence à Marseille: les fossiles à découvrir en famille",
      "category": "evenements",
      "publishedAt": "2026-12-08T22:03:41+01:00",
      "location": {
        "city": "Marseille",
        "department": "Bouches-du-Rhône",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-10",
      "peakEnd": "2026-12-12",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 60,
      "recentImpressions": 14,
      "score": 138,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 60 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Dinosaures de Provence Marseille",
        "exposition dinosaures Palais Longchamp",
        "Muséum histoire naturelle Marseille famille",
        "sortie dinosaures Bouches-du-Rhône"
      ]
    },
    {
      "url": "/articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/",
      "title": "Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc",
      "category": "evenements",
      "publishedAt": "2026-12-09T21:09:38+01:00",
      "location": {
        "city": "",
        "department": "Côtes-d'Armor",
        "region": "Bretagne"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-13",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 38,
      "recentImpressions": 11,
      "score": 81,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 38 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Moufl’et Compagnie 2027",
        "spectacle jeune public Saint-Brieuc",
        "sortie famille Côtes-d’Armor"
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
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-16",
      "recentEnd": "2026-12-18",
      "peakImpressions": 23,
      "recentImpressions": 8,
      "score": 45,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/",
      "title": "ÉduConnect parents: activer son compte et retrouver ses enfants",
      "category": "parentalite",
      "publishedAt": "2026-09-12T20:02:41+02:00",
      "ageDays": 99,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 170,
      "recentImpressions": 23,
      "score": 147,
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
      "ageDays": 39,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 322,
      "recentImpressions": 179,
      "score": 143,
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
      "url": "/articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/",
      "title": "Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons",
      "category": "cuisine",
      "publishedAt": "2026-11-05T18:00:52+01:00",
      "location": {
        "city": "",
        "department": "Vendée",
        "region": "Pays de la Loire"
      },
      "ageDays": 45,
      "rapidDrop": false,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-11",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 348,
      "recentImpressions": 211,
      "score": 137,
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
      "url": "/articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/",
      "title": "Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille",
      "category": "evenements",
      "publishedAt": "2026-11-01T21:31:28.086Z",
      "location": {
        "city": "Épinal",
        "department": "Vosges",
        "region": "Grand Est"
      },
      "ageDays": 49,
      "rapidDrop": false,
      "peakStart": "2026-11-29",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 125,
      "recentImpressions": 11,
      "score": 114,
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
      "ageDays": 59,
      "rapidDrop": false,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 107,
      "recentImpressions": 36,
      "score": 106,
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
      "url": "/articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/",
      "title": "Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite",
      "category": "sorties",
      "publishedAt": "2026-08-23T08:58:55+02:00",
      "location": {
        "city": "La Flèche",
        "department": "Sarthe",
        "region": "Pays de la Loire"
      },
      "ageDays": 119,
      "rapidDrop": false,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-12",
      "recentEnd": "2026-12-18",
      "peakImpressions": 266,
      "recentImpressions": 188,
      "score": 78,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Zoo de La Flèche famille",
        "Zoo de La Flèche tarifs 2026"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 886,
      "recentClicks": 80,
      "recentPosition": 4.761,
      "retention": 3.754
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 359,
      "recentClicks": 16,
      "recentPosition": 2.858,
      "retention": 0.965
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 928,
      "recentClicks": 14,
      "recentPosition": 8.184,
      "retention": 1.305
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1079,
      "recentClicks": 11,
      "recentPosition": 7.755,
      "retention": 0.891
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 2362,
      "recentClicks": 6,
      "recentPosition": 7.689,
      "retention": 1.123
    },
    {
      "url": "/articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/",
      "title": "Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027",
      "category": "vie-pratique",
      "recentImpressions": 348,
      "recentClicks": 6,
      "recentPosition": 7.925,
      "retention": 0.843
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 230,
      "recentClicks": 6,
      "recentPosition": 6.487,
      "retention": 1.655
    },
    {
      "url": "/articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/",
      "title": "Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille",
      "category": "evenements",
      "recentImpressions": 170,
      "recentClicks": 6,
      "recentPosition": 6.971,
      "retention": 1.172
    },
    {
      "url": "/articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/",
      "title": "Recycleries autour de Chartres: où donner et acheter d'occasion ?",
      "category": "maison",
      "recentImpressions": 158,
      "recentClicks": 6,
      "recentPosition": 7.665,
      "retention": 0.718
    },
    {
      "url": "/articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/",
      "title": "Médiévales de Provins 2027 en famille: dates, billets et conseils",
      "category": "evenements",
      "recentImpressions": 629,
      "recentClicks": 5,
      "recentPosition": 9.339,
      "retention": 2.069
    }
  ],
  "excluded": {
    "expired": 238,
    "cooling": 68
  },
  "warnings": [
    "Données Windsor.ai en cache lors du relevé (âge maximal: 167 s).",
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/quai-des-bulles-2026-a-saint-malo-en-famille-tarifs-programme-et-conseils/ | Quai des Bulles 2026 à Saint-Malo en famille: tarifs, programme et conseils | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/terra-aletia-saint-malo-famille-2026/ | Terra Aletia 2026 à Saint-Malo: un voyage immersif dans l’univers des corsaires | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-en-famille-ou-dormir-pour-profiter-de-la-plage-et-d-intra-muros-a-pied/ | Saint-Malo en famille: où dormir pour profiter de la plage et d'Intra-Muros à pied | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/ | Parc animalier de La Barben en famille: préparer sa visite en hiver | activites | La Barben, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/parc-du-marquenterre-en-famille-en-automne-et-hiver-2026-bien-preparer-la-visite/ | Parc du Marquenterre en famille en automne et hiver 2026: bien préparer la visite | sorties | Saint-Quentin-en-Tourmont, Somme, Hauts-de-France
- /articles/bons-plans/loups-de-chabrieres-en-famille-quel-pass-choisir-en-2026/ | Loups de Chabrières en famille: préparer la visite en 2026 | bons-plans | Sainte-Feyre, Creuse, Nouvelle-Aquitaine
- /articles/sorties/carrieres-des-lumieres-avec-des-enfants-choisir-son-spectacle-et-preparer-la-visite/ | Carrières des Lumières avec des enfants: choisir son spectacle et préparer la visite | sorties | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/ | Crozant en famille: un week-end dans la Vallée des Peintres | voyages | Crozant, Creuse, Nouvelle-Aquitaine
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/voyages/ou-dormir-a-angouleme-avec-des-enfants-pour-visiter-la-ville-a-pied/ | Où dormir à Angoulême avec des enfants pour visiter la ville à pied | voyages | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/ | Musée Automobile Reims-Champagne en famille: que voir et comment préparer sa visite? | activites | Reims, Marne, Grand Est
- /articles/bons-plans/musee-national-du-sport-a-nice-en-famille-combien-coute-vraiment-la-visite/ | Musée National du Sport à Nice en famille: que voir et préparer la visite | bons-plans | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/activites/musee-de-l-illusion-a-lyon-en-famille-que-voir-et-combien-coute-la-visite/ | Musée de l'Illusion à Lyon en famille: que voir et combien coûte la visite ? | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/bons-plans/pass-4-musees-a-saint-etienne-est-il-interessant-pour-une-famille/ | Pass 4 musées à Saint-Étienne: est-il intéressant pour une famille? | bons-plans | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ? | activites | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | Noël au château d'Amboise 2026: animations, nocturnes et tarifs en famille | evenements | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/forteresse-royale-de-chinon-en-famille-tours-histoire-et-jeux/ | Forteresse royale de Chinon en famille: tours, histoire et jeux | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/camp-batisseurs-chinon-famille-2026/ | Camp des bâtisseurs à Chinon: une immersion médiévale en famille jusqu’au 28 août | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/visiter-le-museum-du-havre-avec-des-enfants-que-decouvrir/ | Visiter le Muséum du Havre avec des enfants: que découvrir ? | activites | Le Havre, Seine-Maritime, Normandie
- /articles/evenements/ete-marseillais-2026-en-famille/ | Que faire avec les enfants pendant l’Été Marseillais 2026 ? | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne
- /articles/cuisine/biscuiterie-menou-a-plougonver-une-visite-gratuite-a-prevoir-avec-les-enfants/ | Biscuiterie Ménou à Plougonver: une visite gratuite à prévoir avec les enfants | cuisine | Plougonver, Côtes-d'Armor, Bretagne
- /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | Natur’Armor 2027 à Paimpol: préparer sa visite en famille | evenements | Paimpol, Côtes-d'Armor, Bretagne
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/sorties/conde-cote-plage-2026-famille/ | Condé Côté Plage 2026 en Normandie: activités gratuites en famille jusqu’au 23 août | sorties | Condé-en-Normandie, Calvados, Normandie
- /articles/parentalite/educonnect-pour-les-parents-activer-son-compte-et-retrouver-les-demarches-scolaires/ | ÉduConnect parents: activer son compte et retrouver ses enfants | parentalite
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/vie-pratique/france-services-en-charente-ou-obtenir-de-l-aide-pour-ses-demarches-administratives/ | France services en Charente: où obtenir de l'aide pour ses démarches administratives ? | vie-pratique | Charente, Nouvelle-Aquitaine
- /articles/parentalite/a-pamandzi-decouvrir-le-laep-avec-son-jeune-enfant/ | À Pamandzi, découvrir le LAEP avec son jeune enfant | parentalite | Pamandzi, Mayotte, Mayotte
- /articles/evenements/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/ | Carnaval de Guyane 2027 en famille: préparer ses premières sorties | evenements | Guyane
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/carnaval-de-guadeloupe-2027-preparer-une-premiere-sortie-avec-ses-enfants/ | Carnaval de Guadeloupe 2027: préparer une première sortie avec ses enfants | evenements | Guadeloupe
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | Saint-Nicolas 2026 à Carcassonne: campements médiévaux et marche aux flambeaux en famille | evenements | Carcassonne, Aude, Occitanie
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/mer-en-vue-a-epinal-en-famille-preparer-la-visite/ | Mer en vue ! à Épinal en famille: préparer la visite | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | MonstroZoo 2026-2027 à Beauval: parcours inclus, visite guidée et tarifs | evenements | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/beauval-en-hiver-en-famille-animaux-serres-et-parcours-adaptes-aux-enfants/ | Beauval en hiver en famille: animaux, serres et parcours adaptés aux enfants | activites | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/beauval-a-la-toussaint-2026-billets-duree-de-visite-et-hebergement/ | Beauval à la Toussaint 2026: billets, durée de visite et hébergement | voyages | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/zooparc-de-beauval-en-famille-en-2026-un-ou-deux-jours-quel-hotel-et-quel-budget-prevoir/ | ZooParc de Beauval: billets, 1 ou 2 jours, hôtel et budget 2026 | voyages | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite | sorties | La Flèche, Sarthe, Pays de la Loire
- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/bons-plans/musverre-en-famille-gratuites-et-contes-a-sars-poteries/ | MusVerre en famille: gratuités et contes à Sars-Poteries | bons-plans | Sars-Poteries, Nord, Hauts-de-France
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-matisse-nice-famille-aout-2026/ | Ateliers Matisse à Nice: sept matinées créatives pour les 4 à 7 ans en août | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/maison/renovation-energetique-dans-les-alpes-maritimes-jusqu-a-25-400-d-aide/ | Rénovation énergétique dans les Alpes-Maritimes: jusqu'à 25 400 € d'aide | maison | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille | evenements | Chantilly, Oise, Hauts-de-France
- /articles/sorties/halloween-2026-au-chateau-de-chantilly-quelle-activite-choisir-avec-des-enfants/ | Halloween 2026 au Château de Chantilly avec des enfants: ateliers, nocturnes et spectacle | sorties | Chantilly, Oise, Hauts-de-France
- /articles/cuisine/atelier-de-creme-chantilly-avec-des-enfants-a-partir-de-quel-age-et-comment-reserver/ | Atelier de crème Chantilly avec des enfants: à partir de quel âge et comment réserver | cuisine | Chantilly, Oise, Hauts-de-France
- /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | Noël de Casse-Noisette 2026 à Pierrefonds: visites, dates et tarifs en famille | evenements | Pierrefonds, Oise, Hauts-de-France
- /articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/ | Recycleries autour de Chartres: où donner et acheter d'occasion ? | maison | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/apres-une-cueillette-en-eure-et-loir-5-recettes-faciles-a-faire-avec-les-enfants/ | Après une cueillette en Eure-et-Loir: 5 recettes faciles à faire avec les enfants | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | Meubles d'occasion en Meurthe-et-Moselle: où acheter, donner et réparer ? | maison | Meurthe-et-Moselle, Grand Est
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/fete-moisson-provins-2026-famille/ | Fête de la Moisson 2026 à Provins: chars de blé et traditions en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/la-legende-des-chevaliers-a-provins-en-famille-tarifs-horaires-et-conseils-2026/ | La Légende des Chevaliers à Provins en famille: tarifs, horaires et conseils 2026 | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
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
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/sorties/observer-les-dauphins-en-famille-en-martinique/ | Observer les dauphins en famille en Martinique | sorties | Martinique
- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/catamaran-en-famille-a-la-reunion-preparer-sa-premiere-sortie/ | Catamaran en famille à La Réunion: préparer sa première sortie | activites | La Réunion
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/maison/composter-dans-le-lot-les-solutions-avec-ou-sans-jardin/ | Composter dans le Lot: les solutions avec ou sans jardin | maison | Lot, Occitanie
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/activites/la-cite-de-l-accordeon-a-tulle-en-famille-une-visite-a-ecouter-et-a-explorer/ | La Cité de l'accordéon à Tulle en famille: une visite à écouter et à explorer | activites | Tulle, Corrèze, Nouvelle-Aquitaine
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/voyages/un-week-end-a-montargis-en-famille-canaux-musee-et-balades-sans-voiture/ | Un week-end à Montargis en famille: canaux, musée et balades sans voiture | voyages | Montargis, Loiret, Centre-Val de Loire
- /articles/sorties/montclar-en-famille-en-hiver-ski-luge-et-activites-pour-decouvrir-la-neige/ | Montclar en famille en hiver: ski, luge et activités pour découvrir la neige | sorties | Montclar, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur
- /articles/activites/au-gosier-decouvrir-la-vie-marine-en-famille-a-l-aquarium-de-la-guadeloupe/ | Au Gosier, découvrir la vie marine en famille à l’Aquarium de la Guadeloupe | activites | Le Gosier, Guadeloupe, Guadeloupe
- /articles/bons-plans/coutances-en-famille-a-petit-prix-jardin-des-plantes-cathedrale-et-balade-gratuite/ | Coutances en famille à petit prix: jardin des plantes, cathédrale et balade gratuite | bons-plans | Coutances, Manche, Normandie

### Historique Radar lié

- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | 2026-10-22T15:49:20.816Z
- refresh | /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | 2026-11-15T21:32:34.113Z
- refresh | /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | 2026-12-09T08:06:37.012Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- refresh | /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | 2026-12-19T20:49:00.847Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-10-26T21:31:06.119Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-12T18:32:15.897Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-28T11:29:58.641Z
- opportunity | /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | 2026-10-24T06:28:53.730Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | 2026-11-14T15:26:52.936Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- opportunity | /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | 2026-10-24T03:31:56.628Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- opportunity | /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | 2026-10-27T07:35:50.437Z
- refresh | /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | 2026-11-16T12:48:08.556Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-10-27T00:35:14.931Z
- refresh | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-11-17T06:29:57.590Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | 2026-11-01T21:31:28.158Z
- opportunity | /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | 2026-10-11T11:27:54.175Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-12-16T13:46:25.456Z
- refresh | /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | 2026-12-02T20:37:30.816Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261220-0214-les-myceliades-a-montauban-du-30-janvier-au-14-fevrier-2027-titre-de-t
- HEAD: publication: phase 3 20261220-0214-les-myceliades-a-montauban-du-30-janvier-au-14-fevrier-2027-titre-de-t

---
category: "evenements"
title: "Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027"
subtitle: "À la Mémo et au CGR Le Paris, un programme « Mutations » à choisir selon l'âge des enfants"
summary: "Du 30 janvier au 14 février 2027, Les Mycéliades mêlent cinéma, jeux vidéo et rencontres à Montauban, avec des rendez-vous dès 6 ans."
keywords:
  - "Les Mycéliades Montauban 2027"
  - "festival science-fiction famille Montauban"
  - "Mémo Montauban Mycéliades"
location:
  city: "Montauban"
  department: "Tarn-et-Garonne"
  region: "Occitanie"
eventEndsAt: "2027-02-14"
sources:
  - title: "Montauban Tourisme - Les Mycéliades à la Mémo"
    url: "https://www.montauban-tourisme.com/sejourner/agenda/festival-de-science-fiction-les-myceliades-a-la-memo-montauban-fr-6929456/"
  - title: "Montauban Tourisme - Les Mycéliades au CGR"
    url: "https://www.montauban-tourisme.com/sejourner/agenda/festival-de-science-fiction-les-myceliades-au-cgr-montauban-fr-6959939/"
  - title: "Tarn-et-Garonne Tourisme - Les Mycéliades à la Mémo"
    url: "https://www.tourisme-tarnetgaronne.fr/fete-manifestation/festival-de-science-fiction-les-myceliades-a-la-memo/"
---

Un festival de science-fiction n'est pas forcément réservé aux lecteurs de romans d'anticipation ni aux adolescents. À Montauban, Les Mycéliades reviennent du 30 janvier au 14 février 2027 avec un thème, « Mutations », décliné en littérature, cinéma, jeux vidéo et bande dessinée. Le programme montalbanais se partage entre deux lieux du centre-ville: la Mémo, la médiathèque, au 2 rue Jean Carmet, et le cinéma CGR Le Paris, au 21 boulevard Gustave Garrisson. C'est cette répartition qui rend l'événement intéressant en famille: on peut commencer par jouer ou écouter une autrice à la médiathèque, puis enchaîner, le même jour ou un autre week-end, avec une projection pensée pour les enfants, les ados ou les parents.

Tout ne s'adresse pas à tous les âges, et c'est précisément le tri à faire avant de réserver. Les animations de la Mémo sont annoncées gratuites sur réservation, tandis que les projections du CGR relèvent de la billetterie du cinéma: les tarifs des séances du festival ne sont pas précisés dans le programme publié, il faudra les vérifier au moment de l'achat. Le [programme de la Mémo](https://www.montauban-tourisme.com/sejourner/agenda/festival-de-science-fiction-les-myceliades-a-la-memo-montauban-fr-6929456/) et celui du [CGR Le Paris](https://www.montauban-tourisme.com/sejourner/agenda/festival-de-science-fiction-les-myceliades-au-cgr-montauban-fr-6959939/) donnent, pour chaque rendez-vous, l'âge conseillé: mieux vaut s'y tenir, certains films cultes n'étant pas aussi anodins que leur réputation familiale le laisse croire.

## Le samedi 30 janvier: jouer à la Mémo, puis un film dès 6 ans

La journée d'ouverture est la plus simple à composer avec de jeunes enfants. À 14 h, au Labo de la Mémo (2e étage), l'après-midi gaming propose deux jeux de science-fiction: *Les Tortues Ninja* sur Switch, jouable à quatre et conseillé dès 7 ans, et *Dune: Awakening* sur PS5, réservé aux 14 ans et plus. Pour une fratrie d'âges différents, ce partage est plutôt bien vu: les plus jeunes restent sur un jeu coopératif, les ados partent à la conquête d'Arrakis. L'animation est gratuite, mais sur réservation: ce n'est pas un atelier où l'on se présente au dernier moment en espérant une manette libre.

À 15 h 15, le CGR Le Paris projette *Le Chant de la mer* de Tomm Moore (2014, 89 minutes), conseillé dès 6 ans, dans une séance animée par Nathalie Vernerey. Ben et sa petite sœur Maïna, fée de la mer au chant magique, y affrontent une sorcière pour rendre leur pouvoir aux êtres magiques. C'est le rendez-vous le plus accessible du festival pour un premier cinéma en famille, et il s'enchaîne naturellement avec le gaming de la Mémo pour les enfants de 7 ans et plus. Pour les 6 ans qui ne jouent pas encore, on peut ne garder que le film.

## Le samedi 6 février: la journée des ados et des parents curieux

Le 6 février concentre les rendez-vous les plus « festival »: rencontres, dédicaces et film culte. Il s'adresse surtout aux collégiens, aux lycéens et aux adultes, ce qui peut aussi en faire une sortie parent-ado pendant que les plus jeunes restent à la maison.

À 10 h 30, la Mémo ouvre la journée avec un café science consacré aux mutations, pour ados et adultes: modifications du vivant, hybridations, créatures étranges, la question est abordée avec un regard scientifique avant d'être traitée en fiction l'après-midi. À 14 h 30, toujours à la Mémo et dès 12 ans, l'autrice Émilie Querbalec (*Quitter les Monts d'Automne*, *Les Jardins du Temps*) dialogue avec Renaud Jesionek, alias le Capitaine du Nexus 6, youtubeur spécialiste de science-fiction, autour du thème « Mutations ». La rencontre se prolonge par des dédicaces et une vente de livres animée par la librairie La Femme Renard: pour un ado lecteur, c'est l'occasion de repartir avec un roman signé plutôt qu'avec un simple souvenir. Ces deux rendez-vous sont gratuits sur réservation.

À 17 h 30, la journée se termine au CGR Le Paris avec *Gremlins* de Joe Dante (1984, 102 minutes), suivi d'un échange avec Émilie Querbalec et le Capitaine du Nexus 6. Le programme l'annonce dès 7 ans, mais les parents d'enfants sensibles feront bien de se fier à leur connaissance de leur enfant plutôt qu'à cette seule mention: les Gremlins du film sont drôles, mais aussi hargneux et dévastateurs, et plusieurs scènes peuvent impressionner un jeune spectateur. Pour un enfant de 9 ou 10 ans qui aime déjà les films d'aventure un peu effrayants, en revanche, c'est une belle séance de cinéma partagée, avec en prime la discussion qui suit.

## Le dimanche 7 février et le samedi 13 février: pour les plus grands

Le dimanche 7 février à 15 h 15, le CGR Le Paris projette *Dracula* de Francis Ford Coppola (1993, 128 minutes), en séance animée par Nathalie Vernerey. Le programme le réserve aux ados et adultes: fresque baroque et romantique, durée de plus de deux heures, ce n'est pas une sortie pour les enfants, mais un vrai rendez-vous de cinéma pour les parents et les grands ados.

Le samedi 13 février à 15 h, retour à la Mémo pour un atelier d'écriture mené par l'autrice de science-fiction Mélody Gornet (*Intuition Nexus*, *Apitoxine*), autour des monstres et des créatures. Réservé aux ados et adultes, gratuit sur réservation, il se tient à L'atelier, au 2e étage. Pour un adolescent qui écrit déjà des histoires, ou un parent qui veut s'y essayer, c'est le rendez-vous le plus participatif du programme: on n'y vient pas seulement écouter, on y produit un texte.

## Composer sa venue sans tout faire

Le programme montalbanais tient en quelques rendez-vous bien identifiés plutôt qu'en une grille dense: inutile de chercher à tout caser. Avec des enfants de 6 à 10 ans, le samedi 30 janvier suffit largement, entre le gaming dès 7 ans et *Le Chant de la mer* dès 6 ans. Avec un collégien ou un lycéen, le samedi 6 février est la journée à privilégier, du café science du matin à *Gremlins* en fin d'après-midi, en passant par la rencontre et les dédicaces. Les parents sans enfants, ou avec de grands ados, garderont *Dracula* le 7 février et l'atelier d'écriture du 13 février.

Deux vérifications s'imposent avant de partir. D'abord, réserver les animations de la Mémo: toutes sont annoncées « gratuit sur réservation », du gaming au café science, et les places d'un atelier ou d'une rencontre en auditorium ne sont pas illimitées. Le [programme détaillé publié par Tarn-et-Garonne Tourisme](https://www.tourisme-tarnetgaronne.fr/fete-manifestation/festival-de-science-fiction-les-myceliades-a-la-memo/) reprend les horaires, les âges et les salles de chaque rendez-vous. Ensuite, pour les trois projections du CGR Le Paris, vérifier la billetterie et les tarifs en vigueur au moment de la réservation, le programme du festival ne les indiquant pas.

Reste ce qui fait l'intérêt de l'édition: un même thème, les mutations, raconté aux enfants par un jeu et un film d'animation, aux ados par des auteurs qu'ils peuvent rencontrer, et aux adultes par la science et l'écriture. Une famille n'a pas besoin d'aimer la science-fiction en bloc pour y trouver son compte; il lui suffit de choisir la porte d'entrée qui correspond à l'âge de ses enfants.

## Transformer la journée du 6 février en week-end à Montauban

Les familles qui viennent de plus loin peuvent en profiter pour rester une nuit en centre-ville plutôt que de repartir après la séance du samedi soir. Le [Mercure Montauban, rue Notre-Dame face à la cathédrale](https://euro.expedia.net/Montauban-Hotels-Mercure-Montauban.h186856.Hotel-Information), annonce des chambres familiales et communicantes ainsi que des lits bébé: vérifiez la configuration exacte, le prix aux dates du festival et le coût du stationnement à proximité au moment de réserver, le parking n'étant pas inclus. Le dimanche peut alors se poursuivre à pied entre la place Nationale, le musée Ingres Bourdelle et les bords du Tarn, en piochant dans notre guide [Montauban en famille](https://www.fam-space.fr/destinations/occitanie/tarn-et-garonne/montauban/).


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
