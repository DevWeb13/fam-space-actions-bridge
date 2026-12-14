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
  "generatedAt": "2026-12-14T06:52:36.096Z",
  "dataThrough": "2026-12-11",
  "from": "2026-11-14",
  "refresh": [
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
      "ageDays": 21,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 84,
      "recentImpressions": 0,
      "score": 252,
      "signal": "uncertain",
      "basis": "Visibilité récente : 84 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "recette fougasse d'aigues mortes",
        "fougasse d'aigues mortes recette",
        "recette fougasse d'aigues-mortes",
        "fougasse aigues mortes",
        "recettes fougasse d'aigues mortes"
      ]
    },
    {
      "url": "/articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/",
      "title": "Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature",
      "category": "activites",
      "publishedAt": "2026-12-02T05:03:48+01:00",
      "location": {
        "city": "Dijon",
        "department": "Côte-d'Or",
        "region": "Bourgogne-Franche-Comté"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-04",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 40,
      "recentImpressions": 10,
      "score": 90,
      "signal": "uncertain",
      "basis": "Visibilité récente : 40 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.2,
      "focusQueries": [
        "chouette jeu dijon",
        "chasse au trésor dijon"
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
      "ageDays": 21,
      "rapidDrop": true,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-11-30",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 25,
      "recentImpressions": 0,
      "score": 75,
      "signal": "uncertain",
      "basis": "Visibilité récente : 25 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "en famille à bergerac",
        "centre social jean moulin bergerac",
        "creche bergerac"
      ]
    },
    {
      "url": "/articles/sorties/choisir-ile-loisirs-ile-de-france-famille/",
      "title": "Îles de loisirs d’Île-de-France: comment choisir une sortie adaptée aux enfants",
      "category": "sorties",
      "publishedAt": "2026-07-19T13:18:00+02:00",
      "ageDays": 148,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 29,
      "recentImpressions": 6,
      "score": 69,
      "signal": "uncertain",
      "basis": "Visibilité récente : 29 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.182,
      "focusQueries": [
        "ile de loisir ile de france",
        "base de loisir 77",
        "base de loisir idf",
        "base de loisir torcy tarif",
        "base de loisirs idf"
      ]
    },
    {
      "url": "/articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/",
      "title": "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal",
      "category": "sorties",
      "publishedAt": "2026-12-02T14:00:57+01:00",
      "location": {
        "city": "Aurillac",
        "department": "Cantal",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-06",
      "peakEnd": "2026-12-08",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 31,
      "recentImpressions": 8,
      "score": 69,
      "signal": "coverage_loss",
      "basis": "Visibilité récente : 31 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.25), sans recul de classement comparable établi.",
      "commonQueries": 1,
      "positionDelta": 0.4,
      "impressionRatio": 0.25,
      "focusQueries": [
        "musée aurillac",
        "exposition aurillac",
        "musée d'art et d'archéologie d'aurillac"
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
      "ageDays": 29,
      "rapidDrop": true,
      "peakStart": "2026-11-16",
      "peakEnd": "2026-11-18",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 22,
      "recentImpressions": 1,
      "score": 63,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Parc Phoenix en famille",
        "activité avec enfants à Nice",
        "serre tropicale Nice"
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
      "ageDays": 17,
      "rapidDrop": true,
      "peakStart": "2026-12-03",
      "peakEnd": "2026-12-05",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 22,
      "recentImpressions": 3,
      "score": 57,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie.",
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
      "ageDays": 26,
      "rapidDrop": true,
      "peakStart": "2026-12-04",
      "peakEnd": "2026-12-06",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
      "peakImpressions": 22,
      "recentImpressions": 5,
      "score": 51,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 22 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie.",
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
      "url": "/articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/",
      "title": "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?",
      "category": "evenements",
      "publishedAt": "2026-11-21T05:58:01+01:00",
      "location": {
        "city": "",
        "department": "Lozère",
        "region": "Occitanie"
      },
      "ageDays": 23,
      "rapidDrop": true,
      "peakStart": "2026-11-24",
      "peakEnd": "2026-11-26",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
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
      "url": "/articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/",
      "title": "Festival de l'illusion à Deauville 2027: le spectacle de magie en famille",
      "category": "evenements",
      "publishedAt": "2026-12-02T01:35:15+01:00",
      "location": {
        "city": "Deauville",
        "department": "Calvados",
        "region": "Normandie"
      },
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-09",
      "recentEnd": "2026-12-11",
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
      "url": "/articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/",
      "title": "Noël 2026 au château de Goulaine: dates, billets et conseils en famille",
      "category": "evenements",
      "publishedAt": "2026-11-03T15:35:55.581Z",
      "location": {
        "city": "Haute-Goulaine",
        "department": "Loire-Atlantique",
        "region": "Pays de la Loire"
      },
      "ageDays": 41,
      "rapidDrop": false,
      "peakStart": "2026-11-23",
      "peakEnd": "2026-11-29",
      "recentStart": "2026-12-05",
      "recentEnd": "2026-12-11",
      "peakImpressions": 451,
      "recentImpressions": 245,
      "score": 206,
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
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "publishedAt": "2026-09-24T05:57:30+02:00",
      "location": {
        "city": "Saint-Goazec",
        "department": "Finistère",
        "region": "Bretagne"
      },
      "ageDays": 81,
      "rapidDrop": false,
      "peakStart": "2026-11-19",
      "peakEnd": "2026-11-25",
      "recentStart": "2026-12-05",
      "recentEnd": "2026-12-11",
      "peakImpressions": 1371,
      "recentImpressions": 1211,
      "score": 160,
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
      "ageDays": 107,
      "rapidDrop": false,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-05",
      "recentEnd": "2026-12-11",
      "peakImpressions": 1715,
      "recentImpressions": 2103,
      "score": 140.3,
      "signal": "search_potential",
      "basis": "Page visible avec 2103 impressions, 7 clics et une position moyenne de 7.884 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "transport Paris avec enfants",
        "Paris Visite ou Navigo famille"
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
      "ageDays": 24,
      "rapidDrop": false,
      "peakStart": "2026-11-22",
      "peakEnd": "2026-11-28",
      "recentStart": "2026-12-05",
      "recentEnd": "2026-12-11",
      "peakImpressions": 317,
      "recentImpressions": 205,
      "score": 112,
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
      "ageDays": 35,
      "rapidDrop": false,
      "peakStart": "2026-11-27",
      "peakEnd": "2026-12-03",
      "recentStart": "2026-12-05",
      "recentEnd": "2026-12-11",
      "peakImpressions": 275,
      "recentImpressions": 186,
      "score": 89,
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
    }
  ],
  "strongPages": [
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 365,
      "recentClicks": 22,
      "recentPosition": 4.112,
      "retention": 1.12
    },
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 236,
      "recentClicks": 13,
      "recentPosition": 5.411,
      "retention": 1.639
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 310,
      "recentClicks": 10,
      "recentPosition": 9.174,
      "retention": 0.987
    },
    {
      "url": "/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/",
      "title": "Noël à Trévarez 2026 en famille: dates, horaires et réservation",
      "category": "evenements",
      "recentImpressions": 1211,
      "recentClicks": 9,
      "recentPosition": 8.571,
      "retention": 0.883
    },
    {
      "url": "/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/",
      "title": "Métro à Paris avec des enfants: prix des tickets et forfaits en famille",
      "category": "voyages",
      "recentImpressions": 2103,
      "recentClicks": 7,
      "recentPosition": 7.884,
      "retention": 1.226
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 439,
      "recentClicks": 7,
      "recentPosition": 7.624,
      "retention": 0.896
    },
    {
      "url": "/articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/",
      "title": "Noël à Brive 2026 en famille: animations, dates et parcours",
      "category": "evenements",
      "recentImpressions": 292,
      "recentClicks": 6,
      "recentPosition": 7.945,
      "retention": 0.993
    },
    {
      "url": "/articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/",
      "title": "Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates",
      "category": "vie-pratique",
      "recentImpressions": 269,
      "recentClicks": 6,
      "recentPosition": 5.978,
      "retention": 0.947
    },
    {
      "url": "/articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/",
      "title": "Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants?",
      "category": "cuisine",
      "recentImpressions": 103,
      "recentClicks": 6,
      "recentPosition": 6.757,
      "retention": 3.029
    },
    {
      "url": "/articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/",
      "title": "Recycleries autour de Chartres: où donner et acheter d'occasion ?",
      "category": "maison",
      "recentImpressions": 199,
      "recentClicks": 5,
      "recentPosition": 8.025,
      "retention": 1.076
    }
  ],
  "excluded": {
    "expired": 233,
    "cooling": 61
  },
  "warnings": [
    "Certaines fenêtres de requêtes ne retournent aucune ligne GSC: 2.",
    "Données Windsor.ai en cache lors du relevé (âge maximal: 199 min).",
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/voyages/ou-dormir-a-aigues-mortes-pour-visiter-a-pied-avec-des-enfants/ | Où dormir à Aigues-Mortes pour visiter à pied avec des enfants? | voyages | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | Fête foraine de Dijon 2026: dates, horaires et budget avec les enfants | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/activites/randonnee-famille-ete-parcours-enfants/ | Randonnée en famille cet été: choisir un parcours adapté aux enfants | activites
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/choisir-ile-loisirs-ile-de-france-famille/ | Îles de loisirs d’Île-de-France: comment choisir une sortie adaptée aux enfants | sorties
- /articles/evenements/journees-europeennes-patrimoine-2026-en-famille/ | Journées du patrimoine 2026: choisir une visite adaptée aux enfants | evenements
- /articles/activites/voies-vertes-a-velo-en-famille-comment-choisir-une-balade-adaptee-aux-enfants/ | Voies vertes à vélo en famille: comment choisir une balade adaptée aux enfants | activites
- /articles/sorties/sortie-ferme-pedagogique-en-famille/ | Ferme pédagogique en famille: comment choisir une visite adaptée aux enfants | sorties
- /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal | sorties | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-dans-le-cantal-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP dans le Cantal: où aller avec un enfant de moins de 6 ans | parentalite | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/maison/diviser-son-terrain-ou-transformer-une-annexe-a-aurillac-le-coaching-gratuit-bimby-bunti/ | Diviser son terrain ou transformer une annexe à Aurillac: le coaching gratuit BIMBY-BUNTI | maison | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | Parc Phoenix à Nice en famille: serre tropicale, animaux et jeux | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/le-pal-ou-touroparc-en-famille-quel-parc-choisir-en-2026/ | Le PAL ou Touroparc en famille: quel parc choisir en 2026? | activites
- /articles/activites/parc-de-l-auxois-avec-des-enfants-comment-combiner-animaux-maneges-et-piscine/ | Parc de l'Auxois avec des enfants: comment combiner animaux, manèges et piscine | activites | Arnay-sous-Vitteaux, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/ | À Lyon, découvrir l’impression sur soie en famille chez Brochier | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/exposition-papillons-a-lyon-visiter-le-musee-des-confluences-en-famille/ | Exposition Papillons à Lyon: visiter le musée des Confluences en famille | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/ | À Chiconi, découvrir la cuisine mahoraise en famille | cuisine | Chiconi, Mayotte, Mayotte
- /articles/cuisine/a-claveisolles-decouvrir-comment-le-lait-de-chevre-devient-fromage-avec-les-enfants/ | À Claveisolles, découvrir comment le lait de chèvre devient fromage avec les enfants | cuisine | Claveisolles, Rhône, Auvergne-Rhône-Alpes
- /articles/bons-plans/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/ | Langres en famille: deux musées gratuits le premier dimanche du mois | bons-plans | Langres, Haute-Marne, Grand Est
- /articles/cuisine/visiter-la-divine-fromagerie-a-illoud-en-famille-prix-horaires-et-conseils/ | Visiter la Divine Fromagerie à Illoud en famille: prix, horaires et conseils | cuisine | Illoud, Haute-Marne, Grand Est
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/cote-parents-52-une-ecoute-gratuite-pour-les-parents-en-haute-marne/ | Côté Parents 52: une écoute gratuite pour les parents en Haute-Marne | parentalite | Saint-Dizier, Haute-Marne, Grand Est
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-plein-sens-a-charleville-mezieres-quels-spectacles-voir-en-famille-en-fevrier-2027/ | Festival Plein sens à Charleville-Mézières: quels spectacles voir en famille en février 2027 ? | evenements | Charleville-Mézières, Ardennes, Grand Est
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/sorties/conde-cote-plage-2026-famille/ | Condé Côté Plage 2026 en Normandie: activités gratuites en famille jusqu’au 23 août | sorties | Condé-en-Normandie, Calvados, Normandie
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | Réserve Africaine de Sigean: combien de temps prévoir entre safari et visite à pied ? | sorties | Sigean, Aude, Occitanie
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/fort-de-france-trois-ilets-en-famille-quelle-navette-prendre-sans-voiture/ | Fort-de-France - Trois-Îlets en famille: quelle navette prendre sans voiture ? | vie-pratique | Martinique, Martinique
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/voyages/ou-loger-en-martinique-avec-des-enfants-sainte-luce-trois-ilets-ou-le-diamant/ | Où loger en Martinique avec des enfants: Sainte-Luce, Trois-Ilets ou Le Diamant? | voyages | Sainte-Luce, Martinique, Martinique
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/bons-plans/musverre-en-famille-gratuites-et-contes-a-sars-poteries/ | MusVerre en famille: gratuités et contes à Sars-Poteries | bons-plans | Sars-Poteries, Nord, Hauts-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/ | Noël à Brive 2026 en famille: animations, dates et parcours | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/foire-du-livre-de-brive-2026-en-famille-quel-jour-venir-avec-les-enfants/ | Foire du livre de Brive 2026 en famille: dates, auteurs jeunesse et conseils de visite | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: illuminations, marché de Noël et animations en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/ | Cantine au collège dans l'Hérault: jusqu'à 3,60 € d'aide par repas | bons-plans | Montpellier, Hérault, Occitanie
- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/ | Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants? | cuisine | Essonne, Île-de-France
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-pour-enfants-a-montpellier-ou-aller-selon-leur-age/ | Ateliers de cuisine pour enfants à Montpellier: où aller selon leur âge? | cuisine | Montpellier, Hérault, Occitanie
- /articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/ | Recycleries autour de Chartres: où donner et acheter d'occasion ? | maison | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/apres-une-cueillette-en-eure-et-loir-5-recettes-faciles-a-faire-avec-les-enfants/ | Après une cueillette en Eure-et-Loir: 5 recettes faciles à faire avec les enfants | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | Meubles d'occasion en Meurthe-et-Moselle: où acheter, donner et réparer ? | maison | Meurthe-et-Moselle, Grand Est
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie
- /articles/voyages/bar-sur-aube-en-famille-un-week-end-entre-patrimoine-riviere-et-piscine/ | Bar-sur-Aube en famille: un week-end entre patrimoine, rivière et piscine | voyages | Bar-sur-Aube, Aube, Grand Est
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/voyages/tours-de-la-rochelle-en-famille-de-la-chaine-a-la-lanterne/ | Tours de La Rochelle en famille: de la Chaîne à la Lanterne | voyages | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/evenements/carnaval-venitien-d-annecy-2027-en-famille-quel-jour-choisir/ | Carnaval vénitien d’Annecy 2027 en famille: quel jour choisir ? | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/maison/composter-en-famille-en-seine-saint-denis-les-solutions-gratuites-d-est-ensemble/ | Composter en famille en Seine-Saint-Denis: les solutions gratuites d'Est Ensemble | maison | Seine-Saint-Denis, Île-de-France
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/musee-des-ursulines-a-macon-en-famille-enquetes-jeux-et-ateliers/ | Musée des Ursulines à Mâcon en famille: enquêtes, jeux et ateliers | activites | Mâcon, Saône-et-Loire, Bourgogne-Franche-Comté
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

### Historique Radar lié

- refresh | /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | 2026-12-14T09:35:55.439Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-12T01:28:37.978Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-27T17:41:58.650Z
- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | 2026-10-10T17:38:43.806Z
- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-10T15:31:02.072Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- opportunity | /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | 2026-10-26T18:32:56.730Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z
- refresh | /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | 2026-11-27T09:00:22.858Z
- refresh | /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | 2026-10-22T18:35:19.372Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-10-02T18:25:59.965Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-11-21T13:54:20.292Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261214-1644-gamers-assembly-2027-a-poitiers-en-famille-que-voir-et-comment-prepare
- HEAD: publication: phase 3 20261214-1644-gamers-assembly-2027-a-poitiers-en-famille-que-voir-et-comment-prepare

---
category: "evenements"
title: "Gamers Assembly 2027 à Poitiers: visiter le festival en famille"
subtitle: "Du 27 au 29 mars, tournois, animations, billets et formalités pour les mineurs"
summary: "Envie de découvrir la Gamers Assembly 2027 avec vos enfants? Voici ce qu'on pourra voir à Poitiers, comment choisir sa visite et les informations à vérifier."
keywords:
  - "Gamers Assembly 2027"
  - "Gamers Assembly Poitiers en famille"
  - "festival jeux vidéo Poitiers"
  - "Gamers Assembly billets mineurs"
location:
  city: "Poitiers"
  department: "Vienne"
  region: "Nouvelle-Aquitaine"
eventEndsAt: "2027-03-29"
sources:
  - title: "Gamers Assembly - Informations officielles pour l'édition 2027 et FAQ"
    url: "https://ga2027.gamers-assembly.net/"
  - title: "Grand Poitiers - Gamers Assembly Festival Édition 2027"
    url: "https://www.grandpoitiers.fr/information-transversale/agenda/gamers-assembly-festival-edition-65261"
  - title: "Office de tourisme de Grand Poitiers - Découvrir la Gamers Assembly"
    url: "https://www.visitpoitiers.fr/temps-fort/gamers-assembly/"
  - title: "Office de tourisme de Grand Poitiers - Parc des Expositions"
    url: "https://www.visitpoitiers.fr/loisirs/parc-des-expositions/"
  - title: "Vitalis - Lignes et horaires de bus à Poitiers"
    url: "https://www.vitalis-poitiers.fr/lignes-et-horaires/"
  - title: "Green hôtels Poitiers - Chambres familiales et services"
    url: "https://greenhotels.fr/poitiers/"
  - title: "Adagio Access Poitiers - Capacités, cuisine et stationnement"
    url: "https://www.adagio-city.com/fr/hotel-8401-aparthotel-adagio-access-poitiers/index.shtml"
---

Du **27 au 29 mars 2027**, la Gamers Assembly revient au **Parc des Expositions de Poitiers**, dans la Vienne. Ce grand rendez-vous du jeu vidéo réunit des compétiteurs d'e-sport, mais aussi des visiteurs venus regarder des matchs, découvrir des jeux et profiter d'animations. Une famille peut donc y passer un moment sans avoir de console, de matériel informatique ou de place réservée dans un tournoi.

Le point à comprendre avant de préparer la sortie: **venir en visiteur et participer à une compétition sont deux démarches différentes**. Le festival peut intéresser aussi bien un adolescent passionné de jeux vidéo qu'un parent curieux de découvrir cet univers avec ses enfants.

## Que peut-on voir sans participer aux tournois ?

La Gamers Assembly est connue pour sa **LAN-party**: des joueurs s'affrontent à des jeux multijoueurs dans un cadre organisé, avec des compétitions et parfois des finales suivies par le public. Mais les tournois ne représentent qu'une partie de l'expérience.

[L'office de tourisme de Grand Poitiers présente également](https://www.visitpoitiers.fr/temps-fort/gamers-assembly/) les autres facettes habituelles du festival: espace de jeux rétro, créations de studios indépendants, simulateurs, exposants, ateliers, cosplay et animations sur la grande scène. Pour une famille, la variété des espaces compte autant que la compétition: on peut alterner découverte, observation des joueurs et activités plus participatives.

**Attention: cette présentation décrit l'esprit et les animations des éditions précédentes, pas le programme définitif de 2027.** Les jeux présents, les ateliers, les concours et leurs horaires restent à confirmer par l'organisateur. Mieux vaut repérer deux ou trois rendez-vous qui intéressent vraiment les enfants lorsque le programme sera publié, plutôt que d'espérer tout voir.

## Enfants ou adolescents: quelle visite choisir ?

**Avec des enfants qui découvrent le jeu vidéo**, une visite centrée sur les démonstrations, les espaces accessibles au public et quelques temps forts peut suffire. Les possibilités d'essayer un jeu ou d'entrer dans un atelier dépendront du programme 2027, de l'affluence et des éventuelles limites d'âge. Un espace annoncé comme « gaming » n'est pas automatiquement adapté à tous les âges: vérifiez la classification des jeux proposés.

**Avec des adolescents passionnés d'e-sport**, les compétitions et les finales pourraient constituer le principal attrait. À la publication du calendrier, regardez quels jeux sont au programme et à quel moment se déroulent les matchs importants. Suivre une rencontre sur scène et participer soi-même à un tournoi ne donnent pas accès aux mêmes activités ni aux mêmes conditions d'inscription.

**Pour une première découverte en famille**, le mieux est de choisir une journée en fonction des animations annoncées et de prévoir des pauses. Entre les grandes scènes, la foule et les sons des jeux, certains enfants peuvent trouver l'ambiance fatigante. Le festival occupe plusieurs espaces: inutile de parcourir chaque hall pour profiter de la sortie.

## Billets, horaires et autorisation parentale

L'[organisateur confirme les dates des 27, 28 et 29 mars 2027](https://ga2027.gamers-assembly.net/), mais indique pour le moment que **l'ouverture de la billetterie sera annoncée prochainement**. Il n'est donc pas possible de présenter comme définitifs un tarif enfant, une gratuité, un forfait trois jours ou les conditions propres aux compétiteurs.

L'[agenda de Grand Poitiers](https://www.grandpoitiers.fr/information-transversale/agenda/gamers-assembly-festival-edition-65261) affiche actuellement une plage de **10 h à 20 h** et un tarif de **15 €**, sans détail suffisant sur les jours, les catégories de billets ou leurs conditions. Ces indications sont utiles pour se repérer, **mais ne remplacent pas la billetterie officielle 2027**. Consultez celle-ci avant de fixer le jour et le budget.

La FAQ officielle donne déjà une information importante aux familles: **un mineur peut venir avec une autorisation parentale à imprimer, remplir et apporter avec son billet**. Le formulaire à utiliser et les modalités précises selon qu'il s'agit d'un simple visiteur ou d'un joueur inscrit doivent être contrôlés sur le site 2027 au moment de l'inscription. Ne supposez pas qu'un billet de visiteur suffit pour participer à une compétition.

## Où se trouve le festival et comment y accéder ?

Le rendez-vous se tient au **Parc des Expositions de Grand Poitiers, 11 rue Salvador Allende, 86000 Poitiers**, et non au parc du Futuroscope. Le site dispose de plusieurs halls couverts. D'après la [fiche du Parc des Expositions publiée par l'office de tourisme](https://www.visitpoitiers.fr/loisirs/parc-des-expositions/), le complexe compte **1 500 places de stationnement gratuites**. En période de forte affluence, la disponibilité réelle et les éventuelles consignes particulières de l'événement restent à vérifier.

Pour venir en transport en commun, consultez les [lignes et horaires du réseau Vitalis](https://www.vitalis-poitiers.fr/lignes-et-horaires/) à partir de votre point de départ et pour le jour choisi. Ne partez pas du principe que les liaisons seront identiques le samedi, le dimanche et le lundi. Si vous voyagez avec un enfant de moins de 12 ans, notre [guide des bus gratuits à Poitiers](https://www.fam-space.fr/articles/vie-pratique/bus-gratuit-a-poitiers-pour-les-moins-de-12-ans-quelle-carte-faut-il-prevoir/) précise la carte à prévoir. L'agenda de Grand Poitiers mentionne un accès en transports en commun à proximité, un stationnement vélo et l'accessibilité du site aux personnes en situation de handicap; pour un besoin d'assistance précis, demandez les modalités d'accueil à l'organisateur.

## Dormir à Poitiers pour profiter du festival sur deux jours

Pour éviter un long trajet après une journée au Parc Expo, deux adresses répondent à des besoins différents.

**Près du festival, avec une voiture:** [Green Hôtels Poitiers, quartier de Beaulieu](https://www.booking.com/hotel/fr/beaulieu.fr.html), se trouve au **3 rue des Frères Lumières**, à environ **1,5 km du Parc des Expositions**. L'hôtel propose une **chambre familiale pour quatre personnes** et annonce un **parking gratuit**: une option pratique si vous revenez au festival le lendemain.

**Près de la gare, avec une cuisine:** [Aparthotel Adagio Access Poitiers](https://www.booking.com/hotel/fr/adagio-access-poitiers.fr.html), au **23 boulevard du Grand Cerf**, propose des **studios ou appartements pour quatre personnes**, avec coin repas et cuisine. La gare est à environ **600 m**, mais il faut encore organiser le trajet jusqu'au Parc Expo. L'établissement annonce un **parking privé payant sur réservation préalable**.

Pour ces deux adresses, la présence de chambres adaptées aux familles ne garantit pas leur disponibilité les **27-29 mars 2027**. Vérifiez la configuration exacte des lits, le tarif total, la caution éventuelle et les conditions d'annulation avant de réserver. Si vous prolongez l'escapade au-delà du festival, notre [itinéraire de trois jours autour de Poitiers et du Futuroscope](https://www.fam-space.fr/articles/voyages/futuroscope-et-poitiers-en-famille-pendant-3-jours-itineraire-pratique/) propose d'autres visites à envisager.

## Ce qu'il reste à vérifier avant de partir

Les dates et le lieu sont établis; le programme détaillé et la billetterie ne le sont pas encore. Le bon ordre est donc de **choisir d'abord ce que la famille aimerait découvrir**, puis de vérifier les horaires des animations, les conditions d'accès pour les mineurs et les tarifs officiels avant d'acheter les billets ou de réserver un séjour.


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
