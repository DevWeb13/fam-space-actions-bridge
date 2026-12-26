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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`. Lien Expedia toujours en `expedia.fr`, jamais `expedia.com` ni `expedia.net`.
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
  "generatedAt": "2026-12-26T02:22:54.388Z",
  "dataThrough": "2026-12-24",
  "from": "2026-11-27",
  "refresh": [
    {
      "url": "/articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/",
      "title": "Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois",
      "category": "activites",
      "publishedAt": "2026-11-26T00:52:26+01:00",
      "location": {
        "city": "Saint-Paul",
        "department": "La Réunion",
        "region": "La Réunion"
      },
      "ageDays": 30,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 47,
      "recentImpressions": 16,
      "score": 93,
      "signal": "uncertain",
      "basis": "Visibilité récente : 47 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.063,
      "focusQueries": [
        "accrobranche saint paul",
        "accrobranche maido",
        "accrobranche maido 974",
        "acrobranche maido",
        "maido accrobranche"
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
      "ageDays": 51,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 27,
      "recentImpressions": 3,
      "score": 72,
      "signal": "uncertain",
      "basis": "Visibilité récente : 27 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "lieu d'accueil enfants-parents",
        "laep",
        "laep autour de moi",
        "mer 41500"
      ]
    },
    {
      "url": "/articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/",
      "title": "Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille",
      "category": "cuisine",
      "publishedAt": "2026-12-07T21:00:29+01:00",
      "location": {
        "city": "Fécamp",
        "department": "Seine-Maritime",
        "region": "Normandie"
      },
      "ageDays": 19,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 32,
      "recentImpressions": 10,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.556,
      "focusQueries": [
        "musée du chocolat fécamp",
        "l'extraordinaire voyage du chocolat",
        "chocolat fecamp",
        "chocolaterie fecamp"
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
      "ageDays": 26,
      "rapidDrop": true,
      "peakStart": "2026-12-02",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 32,
      "recentImpressions": 10,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.111,
      "focusQueries": [
        "gare vannes",
        "avenue favrel et lincy vannes",
        "gare de vannes",
        "gare sncf sud vannes",
        "horaires ouverture guichet gare de vannes"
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
      "ageDays": 12,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 23,
      "recentImpressions": 2,
      "score": 63,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep auxerre"
      ]
    },
    {
      "url": "/articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/",
      "title": "Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation",
      "category": "maison",
      "publishedAt": "2026-11-02T21:01:53+01:00",
      "location": {
        "city": "",
        "department": "Hérault",
        "region": "Occitanie"
      },
      "ageDays": 54,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 21,
      "recentImpressions": 6,
      "score": 45,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 21 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "réparer objets Hérault",
        "Repair Café Montpellier",
        "Repair Café Frontignan",
        "bonus réparation 2026",
        "réparateur QualiRépar"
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
      "ageDays": 24,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-22",
      "recentEnd": "2026-12-24",
      "peakImpressions": 23,
      "recentImpressions": 0,
      "score": 69,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie.",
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
      "ageDays": 47,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-24",
      "peakImpressions": 335,
      "recentImpressions": 62,
      "score": 273,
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
      "ageDays": 24,
      "rapidDrop": false,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-24",
      "peakImpressions": 950,
      "recentImpressions": 755,
      "score": 195,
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
      "url": "/articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/",
      "title": "Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien",
      "category": "bons-plans",
      "publishedAt": "2026-09-12T18:04:35+02:00",
      "location": {
        "city": "Grenoble",
        "department": "Isère",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 105,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-24",
      "peakImpressions": 236,
      "recentImpressions": 71,
      "score": 165,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "carte Tattoo Isère 2026 2027",
        "aide activités collégien Isère"
      ]
    },
    {
      "url": "/articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/",
      "title": "Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès",
      "category": "evenements",
      "publishedAt": "2026-10-29T11:32:05.183Z",
      "location": {
        "city": "Clermont-Ferrand",
        "department": "Puy-de-Dôme",
        "region": "Auvergne-Rhône-Alpes"
      },
      "ageDays": 58,
      "rapidDrop": false,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-24",
      "peakImpressions": 97,
      "recentImpressions": 244,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 244 impressions, 2 clics et une position moyenne de 8.459 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "marché de Noël Clermont-Ferrand 2026",
        "marché de Noël place de Jaude horaires",
        "Noël Clermont-Ferrand enfants",
        "animations marché de Noël Clermont-Ferrand 2026"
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
      "ageDays": 58,
      "rapidDrop": false,
      "peakStart": "2026-11-28",
      "peakEnd": "2026-12-04",
      "recentStart": "2026-12-18",
      "recentEnd": "2026-12-24",
      "peakImpressions": 93,
      "recentImpressions": 75,
      "score": 150,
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
      "recentImpressions": 512,
      "recentClicks": 28,
      "recentPosition": 5.646,
      "retention": 0.613
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 326,
      "recentClicks": 23,
      "recentPosition": 2.693,
      "retention": 0.876
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 125,
      "recentClicks": 14,
      "recentPosition": 5.16,
      "retention": 0.899
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 755,
      "recentClicks": 11,
      "recentPosition": 8.404,
      "retention": 0.795
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 362,
      "recentClicks": 8,
      "recentPosition": 5.76,
      "retention": 9.526
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1184,
      "recentClicks": 7,
      "recentPosition": 7.062,
      "retention": 6.265
    },
    {
      "url": "/articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/",
      "title": "Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille",
      "category": "evenements",
      "recentImpressions": 626,
      "recentClicks": 7,
      "recentPosition": 8.858,
      "retention": 1.14
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "recentImpressions": 566,
      "recentClicks": 6,
      "recentPosition": 7.327,
      "retention": 2.31
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 530,
      "recentClicks": 6,
      "recentPosition": 7.536,
      "retention": 1.075
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier",
      "category": "evenements",
      "recentImpressions": 323,
      "recentClicks": 6,
      "recentPosition": 6.755,
      "retention": 2.669
    }
  ],
  "excluded": {
    "expired": 249,
    "cooling": 82
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois | activites | Saint-Paul, La Réunion, La Réunion
- /articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/ | Kayak transparent à Trou d’Eau: découvrir le lagon en famille | activites | Saint-Paul, La Réunion, La Réunion
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | Visiter la Cité du Volcan en famille à La Réunion | voyages | Le Tampon, La Réunion, La Réunion
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/activites/musee-de-la-gendarmerie-nationale-a-melun-que-decouvrir-en-famille/ | Musée de la Gendarmerie nationale à Melun: que découvrir en famille? | activites | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/parentalite/mode-de-garde-a-vannes-quand-contacter-le-relais-petite-enfance/ | Mode de garde à Vannes: quand contacter le Relais Petite Enfance ? | parentalite | Vannes, Morbihan, Bretagne
- /articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/ | Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir? | cuisine | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/consigne-a-bagages-a-paris-en-famille-gare-ou-depot-en-ville/ | Consigne à bagages à Paris en famille: gare ou dépôt en ville? | vie-pratique | Paris, Paris, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/ | Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation | maison | Hérault, Occitanie
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/ | Montpellier ou Sète sans voiture avec des enfants: où poser ses valises ? | voyages | Montpellier, Hérault, Occitanie
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/activites/les-franciscaines-a-deauville-en-famille-musee-mediatheque-et-cloitre-a-l-abri/ | Les Franciscaines à Deauville en famille: musée, médiathèque et cloître à l'abri | activites | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/ | Carte Top Dép'Art: comment utiliser les 45 € et les 4 sorties offertes dans la Drôme | bons-plans | Valence, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/voyages/week-end-a-lyon-en-famille-avec-la-lyon-city-card-le-programme-de-48-heures-et-le-vrai-budget/ | Week-end à Lyon en famille avec la Lyon City Card: le programme de 48 heures et le vrai budget | voyages | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/visite-du-velodrome-en-famille-quelle-formule-choisir-avec-des-enfants/ | Visite du Vélodrome en famille: quelle formule choisir avec des enfants ? | activites | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/aven-d-orgnac-en-famille-grotte-cite-de-la-prehistoire-et-les-700-marches-a-prevoir/ | Aven d'Orgnac en famille: grotte, Cité de la Préhistoire et les 700 marches à prévoir | voyages | Orgnac-l'Aven, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/oniria-a-canet-en-roussillon-en-famille-la-nouvelle-immersive-aventure-change-t-elle-la-visite/ | Oniria à Canet-en-Roussillon en famille: la nouvelle Immersive Aventure change-t-elle la visite ? | voyages | Canet-en-Roussillon, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/navigo-2027-en-seine-et-marne-ticket-liberte-ou-forfait-que-choisir-en-famille/ | Navigo 2027 en Seine-et-Marne: ticket, Liberté+ ou forfait, que choisir en famille ? | vie-pratique | Seine-et-Marne, Île-de-France
- /articles/sorties/chateau-de-beynac-en-famille-gratuit-avant-10-ans-mais-pas-sans-monter/ | Château de Beynac en famille: gratuit avant 10 ans, mais pas sans monter | sorties | Beynac-et-Cazenac, Dordogne, Nouvelle-Aquitaine
- /articles/maison/debroussailler-sa-maison-en-corse-du-sud-les-50-metres-le-voisin-et-le-bon-moment/ | Débroussailler sa maison en Corse-du-Sud: les 50 mètres, le voisin et le bon moment | maison | Corse-du-Sud, Corse
- /articles/activites/muma-au-havre-en-famille-monet-boudin-et-un-musee-entierement-reaccroche-face-a-la-mer/ | MuMa au Havre en famille: Monet, Boudin et un musée entièrement réaccroché face à la mer | activites | Le Havre, Seine-Maritime, Normandie
- /articles/voyages/obernai-en-famille-vieille-ville-mont-sainte-odile-et-parc-de-la-leonardsau-le-temps-d-un-week-end/ | Obernai en famille: vieille ville, Mont Sainte-Odile et parc de la Léonardsau le temps d'un week-end | voyages | Obernai, Bas-Rhin, Grand Est
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/voyages/canyoning-a-langevin-en-famille-le-petit-galet-une-premiere-descente-sans-saut-obligatoire/ | Canyoning à Langevin en famille: le Petit Galet, une première descente sans saut obligatoire | voyages | Saint-Joseph, La Réunion, La Réunion
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/maison-en-pise-dans-l-ain-la-renover-sans-etouffer-ses-murs-en-terre/ | Maison en pisé dans l'Ain: la rénover sans étouffer ses murs en terre | maison | Ain, Auvergne-Rhône-Alpes
- /articles/activites/phoques-en-baie-de-somme-en-famille-les-voir-au-hourdel-sans-les-deranger/ | Phoques en baie de Somme en famille: les voir au Hourdel sans les déranger | activites | Cayeux-sur-Mer, Somme, Hauts-de-France
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane
- /articles/maison/renover-sa-maison-dans-le-territoire-de-belfort-par-ou-commencer-sans-se-tromper-d-aide/ | Rénover sa maison dans le Territoire de Belfort: par où commencer sans se tromper d'aide | maison | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/voyages/observer-les-baleines-et-les-dauphins-au-depart-de-deshaies-en-guadeloupe/ | Observer les baleines et les dauphins au départ de Deshaies, en Guadeloupe | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/maison/electromenager-en-panne-a-epinal-faire-reparer-par-ami-en-atelier-ou-a-domicile/ | Électroménager en panne à Épinal: faire réparer par AMI, en atelier ou à domicile | maison | Épinal, Vosges, Grand Est
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/voyages/domaine-du-rayol-en-famille-le-jardin-des-mediterranees-vaut-il-le-detour-toute-l-annee/ | Domaine du Rayol en famille: le Jardin des Méditerranées vaut-il le détour toute l'année ? | voyages | Rayol-Canadel-sur-Mer, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/activites/bonifacio-par-la-mer-en-hiver-la-balade-en-bateau-de-75-minutes-en-famille/ | Bonifacio par la mer en hiver: la balade en bateau de 75 minutes en famille | activites | Bonifacio, Corse-du-Sud, Corse
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-12-26T11:22:32.899Z
- refresh | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-12-26T05:22:51.950Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-12-25T13:22:03.443Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-12-24T08:23:34.448Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-12-24T05:26:27.791Z
- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-12-23T04:22:31.360Z
- refresh | /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | 2026-12-19T17:34:43.041Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-12-17T19:54:31.454Z
- refresh | /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | 2026-12-17T13:28:34.491Z
- refresh | /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | 2026-12-09T17:32:05.922Z
- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261226-1015-atelier-chocolat-a-arras-en-famille-chez-les-douceurs-de-louis-27-rue-
- HEAD: publication: phase 3 20261226-1015-atelier-chocolat-a-arras-en-famille-chez-les-douceurs-de-louis-27-rue-

---
category: "cuisine"
title: "Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ?"
subtitle: "Deux formats très différents dans la même boutique arrageoise, à choisir selon l'âge des enfants et le budget"
summary: "À Arras, Les Douceurs de Louis propose une dégustation de 30 minutes et un atelier tablette dès 13 ans: le bon format selon l'âge et le budget."
keywords:
  - "atelier chocolat Arras"
  - "Les Douceurs de Louis Arras"
  - "atelier chocolat en famille Pas-de-Calais"
location:
  city: "Arras"
  department: "Pas-de-Calais"
  region: "Hauts-de-France"
reviewAt: "2027-06-01"
sources:
  - title: "Les Douceurs de Louis, site officiel de la chocolaterie"
    url: "http://www.lesdouceursdelouis.com/"
  - title: "Les Douceurs de Louis, questions fréquentes"
    url: "https://www.lesdouceursdelouis.com/questions-frequentes"
  - title: "Wecandoo, préparer ses mendiants et sa tablette de chocolat avec Louis à Arras"
    url: "https://wecandoo.fr/atelier/arras-louis-gastronomie-chocolat-mendiant"
  - title: "Arras Pays d'Artois Tourisme, les spécialités d'Arras"
    url: "https://www.arraspaysdartois.com/artisans-et-specialites/top-7-des-specialites-darras-des-sensations-gourmandes/"
---

À Arras, la chocolaterie Les Douceurs de Louis, au 27 rue Désiré Delansorne, propose deux façons de découvrir son chocolat en famille. La première est une courte dégustation guidée, assise dans la boutique. La seconde est un vrai atelier où l'on tempère, moule et garnit sa propre tablette. Elles ne s'adressent pas aux mêmes âges ni au même budget, et c'est là que le choix se joue.

Précision utile avant de réserver: les chocolats vendus en boutique sont fabriqués de manière artisanale dans l'atelier de la maison, situé dans la Marne, comme l'explique sa foire aux questions. L'animation arrageoise n'est donc pas la visite d'une fabrique. C'est un moment de dégustation ou de confection encadré par le chocolatier, ce qui reste une belle expérience, à condition de ne pas attendre autre chose.

## La dégustation: 30 minutes pour découvrir, sans fabriquer

Le format le plus simple dure 30 minutes. On s'installe dans la boutique et l'on goûte, de façon guidée, 9 chocolats fourrés de la maison, du praliné amande et noisette au caramel fondant et à la crème de spéculoos, déclinés en chocolat noir, lait et blanc selon la sélection du moment. Une boisson chaude ou froide est offerte, et ce qui n'est pas dégusté sur place peut repartir avec vous. Le billet est affiché à partir de 13 € par personne, avec annulation gratuite jusqu'à 24 heures avant pour un remboursement intégral: vous pouvez [réserver la dégustation de chocolats aux Douceurs de Louis](https://www.getyourguide.com/fr-fr/arras-l32291/pause-gourmande-a-la-chocolaterie-les-douceurs-de-louis-t1183205/) en choisissant votre horaire.

Pour une famille, l'intérêt est évident: c'est court, cela tient dans une journée de visite d'Arras sans la bloquer, et le budget reste contenu même à quatre. En revanche, on ne met pas les mains dans le chocolat. Un enfant qui rêve de fabriquer risque de trouver le moment trop sage, et la fiche de réservation ne précise pas d'âge minimum: avec un très jeune enfant, mieux vaut demander à la boutique avant de réserver, d'autant que plusieurs recettes contiennent des fruits à coque.

## L'atelier de fabrication: 1 h 30, dès 13 ans

L'autre format est [l'atelier de confection animé par Louis](https://wecandoo.fr/atelier/arras-louis-gastronomie-chocolat-mendiant). Pendant 1 h 30, en petit groupe de 1 à 4 participants, on apprend le tempérage au bain-marie, sans machine, puis le moulage et le démoulage. Chacun garnit sa tablette avec les garnitures proposées, fruits secs, éclats de caramel ou spéculoos, et repart avec sa tablette de 85 g et ses mendiants, ces palets de chocolat décorés de fruits secs, pour 100 g. Café et boissons sont offerts pendant l'atelier.

Le point décisif pour les familles: la fiche de réservation indique 13 ans minimum. Certains guides locaux annoncent un atelier dès 8 ans, mais ce n'est pas ce qu'affiche la page qui permet de réserver, et c'est elle qui fait foi au moment de payer. Le prix est de 55 € par personne, soit un vrai budget pour un parent et un adolescent, et le lieu n'est pas accessible aux personnes à mobilité réduite. L'adresse exacte n'apparaît pas sur la fiche, qui situe l'atelier à 5 minutes de la gare d'Arras: elle est communiquée à la réservation, la boutique se trouvant rue Désiré Delansorne.

## Lequel choisir avec des enfants ?

Avec des enfants de moins de 13 ans, la question est vite tranchée: seule la dégustation est envisageable, après avoir vérifié l'accueil des plus jeunes et les allergies auprès de la boutique. Son format de 30 minutes convient aussi aux enfants dont l'attention ne tiendrait pas une heure et demie d'explications techniques.

Avec un adolescent de 13 ans ou plus qui aime cuisiner, l'atelier de fabrication apporte davantage: on comprend pourquoi un chocolat tempéré brille et casse net, on choisit ses garnitures et l'on repart avec deux créations à offrir ou à partager. C'est un beau cadeau d'anniversaire ou une sortie parent et ado, plus qu'une activité pour toute la fratrie, vu le prix par personne et le groupe limité à 4.

Dans les deux cas, signalez les allergies avant de réserver: amande, noisette et autres fruits secs reviennent dans les pralinés, les mendiants et les garnitures, et ni la fiche de l'atelier ni celle de la dégustation ne détaillent les allergènes. La boutique répond au 09 82 73 08 40.

## Prolonger la pause gourmande à Arras

La boutique est à quelques minutes des deux places d'Arras, la Grand-Place et la place des Héros, bordées de maisons à arcades, avec le beffroi de l'hôtel de ville entre les deux. Après le chocolat, les curieux peuvent goûter les autres cœurs d'Arras que recense [l'office de tourisme](https://www.arraspaysdartois.com/artisans-et-specialites/top-7-des-specialites-darras-des-sensations-gourmandes/): le biscuit en pain d'épices au miel blanc, le cœur en chocolat noir ou au lait, et même un fromage cousin du maroilles pour les parents. De quoi transformer une demi-heure de dégustation en vraie journée gourmande, ou conclure l'atelier des ados par une balade sous les arcades. Pour compléter le programme, notre guide [Arras en famille](https://www.fam-space.fr/destinations/hauts-de-france/pas-de-calais/arras/) détaille les places, le beffroi et les visites souterraines.

## Rester une nuit à Arras après l'atelier

Si la dégustation s'inscrit dans un week-end, dormir près de la gare simplifie les déplacements avec des enfants. Le [Holiday Inn Express Arras](https://www.booking.com/hotel/fr/holiday-inn-express-arras.fr.html), au 3 rue du Docteur Brassart, propose des chambres familiales et un petit-déjeuner inclus, à quelques minutes à pied des places. Vérifiez le couchage exact, le stationnement payant et les conditions d'annulation pour vos dates avant de réserver.


### Publication en cours

- Branche: automation/publication-region-20261226-1053-chateau-de-langeais-en-famille-indre-et-loire-centre-val-de-loire-cate
- HEAD: publication: phase 2 region-20261226-1053-chateau-de-langeais-en-famille-indre-et-loire-centre-val-de-loire-cate

---
category: "activites"
title: "Château de Langeais en famille: pont-levis, mariage royal et parc au bord de la Loire"
subtitle: "Une forteresse meublée de la fin du Moyen Âge, à visiter en une demi-journée depuis Tours"
summary: "À Langeais, les enfants traversent un vrai pont-levis, découvrent des salles meublées et le mariage de Charles VIII, puis soufflent dans le parc."
keywords:
  - "château de Langeais en famille"
  - "visiter le château de Langeais avec des enfants"
  - "château de la Loire en famille"
location:
  city: "Langeais"
  department: "Indre-et-Loire"
  region: "Centre-Val de Loire"
reviewAt: "2027-01-02"
sources:
  - title: "Château de Langeais, informations pratiques: tarifs et horaires 2026, accès et services"
    url: "https://chateau-de-langeais.com/informations-pratiques/"
  - title: "Château de Langeais, visiteurs individuels: visite, mariage royal et pont-levis"
    url: "https://chateau-de-langeais.com/visiteurs-individuels/"
  - title: "Château de Langeais, site officiel"
    url: "https://chateau-de-langeais.com/"
  - title: "Institut de France, château de Langeais: présentation et historique"
    url: "https://www.institutdefrance.fr/lepatrimoine/chateau-de-langeais/"
---

Le château de Langeais se dresse au centre de Langeais, en Indre-et-Loire, sur un promontoire au-dessus de la Loire, entre Tours et Saumur. C'est un château fort de la fin du Moyen Âge, reconstruit au XVe siècle, dont les salles sont meublées comme une demeure seigneuriale de l'époque. Pour une famille, son intérêt tient à cette lisibilité: les enfants ne traversent pas des pièces vides, ils voient comment on dormait, mangeait et recevait chez un grand seigneur, avant de ressortir dans un parc arboré.

La visite libre du château et du parc dure environ 1 h 30 selon le [site officiel](https://chateau-de-langeais.com/visiteurs-individuels/). C'est un format de demi-journée tranquille, qui se combine bien avec une balade dans Langeais ou une autre étape de la Loire, sans exiger l'endurance des très grands domaines.

## Ce que les enfants voient vraiment

L'entrée donne le ton: le pont-levis est encore actionné manuellement à l'ouverture et à la fermeture du château. Le site officiel le présente comme l'un des derniers dans ce cas. Arriver tôt ou repartir en fin de journée permet donc, avec un peu de chance sur l'horaire, de voir la manœuvre plutôt que de seulement traverser le pont.

À l'intérieur, une quinzaine de salles sont aménagées avec du mobilier sculpté, des coffres, des lits, des tapisseries des XVe et XVIe siècles et des objets du quotidien reconstitués. Des fiches de visite sont disponibles dans chaque salle, et une application sert d'audioguide. Pour les enfants, ce sont les détails concrets qui accrochent: la taille des lits, les serrures ouvragées des coffres, la vaisselle et les mets sur les tables.

Le moment fort reste la reconstitution du mariage de Charles VIII et d'Anne de Bretagne, célébré à Langeais le 6 décembre 1491, comme le rappelle l'[Institut de France](https://www.institutdefrance.fr/lepatrimoine/chateau-de-langeais/), propriétaire du château. La cérémonie est mise en scène avec des personnages en cire, en son et lumière, pour une durée de 10 minutes. Ce récit donne aux enfants une histoire précise à retenir, bien plus parlante qu'une date apprise dans un couloir.

Le parcours passe aussi par le chemin de ronde sur mâchicoulis, ces ouvertures qui permettaient de défendre le pied des murs. Côté parc, on découvre les jardins d'inspiration médiévale et le chantier du donjon reconstitué au temps des bâtisseurs de l'an Mil, avec échafaudage et engins de levage: une façon très visuelle de comprendre comment on construisait une forteresse il y a mille ans.

## Le parc, pour souffler après les salles

Le parc, planté de cèdres et de séquoias, fait partie de la visite. Il compte une aire de jeux, une cabane perchée et un belvédère sur la Loire. Le pique-nique y est possible, ce qui évite de ressortir chercher un restaurant si les enfants ont faim juste après les salles. En cas de pluie, le site officiel indique aussi la halle du centre-ville, à 2 minutes à pied.

C'est cet enchaînement qui rend Langeais adapté aux plus jeunes: un intérieur dense mais pas interminable, puis de l'espace pour courir. Les chiens en laisse sont acceptés sur tout le site, sauf pendant les nocturnes.

## Avec un bébé ou une poussette

Les poussettes sont interdites dans les salles du château. Prévoyez un porte-bébé pour la visite intérieure: la poussette et les bagages peuvent être déposés à l'entrée. Une table à langer est à disposition dans les toilettes du château.

Le bâtiment reste un édifice médiéval classé: l'accès en fauteuil roulant n'est possible qu'au rez-de-chaussée, sur rendez-vous, avec un accompagnant, et une tablette remise à l'accueil permet de visiter virtuellement le reste. Les [informations pratiques officielles](https://chateau-de-langeais.com/informations-pratiques/) détaillent ces conditions, à lire avant de venir si c'est votre situation.

## Tarifs et horaires en 2026

En 2026, l'entrée coûte 12 € pour un adulte et 7 € pour un enfant de 6 à 17 ans. L'entrée est gratuite pour les moins de 6 ans. Le tarif famille, pour 2 parents et 2 enfants, est de 32 €: il vaut le coup dès que vos deux enfants ont plus de 6 ans, puisque les entrées séparées reviendraient à 38 €. Le supplément pour une visite guidée est de 2 € par personne, dans la limite des places.

Les horaires varient selon la saison. En décembre 2026, le château ouvre tous les jours de 10 h à 17 h, avec des horaires élargis pendant les vacances de Noël: le site officiel annonce, du 19 décembre au 3 janvier, une ouverture de 9 h 30 à 18 h 30, sauf le 25 décembre et le 1er janvier, de 14 h à 17 h. Le dernier accès se fait une heure avant la fermeture. En juillet et août, l'ouverture va jusqu'à 19 h. Vérifiez l'horaire du jour de votre visite sur le [site officiel](https://chateau-de-langeais.com/), car janvier, par exemple, n'ouvre que les week-ends.

Cette ouverture hivernale fait de Langeais une sortie crédible en plein hiver, quand beaucoup de sites de plein air sont fermés ou peu agréables avec des enfants.

## Venir depuis Tours, en voiture ou en train

Langeais est à 25 minutes de Tours par l'A85, direction Saumur, sortie n° 7. Un parking visiteurs gratuit se trouve rue Foulque Nerra, à proximité du château, avec aussi un parking à vélos le long du château pour ceux qui suivent l'itinéraire de la Loire à vélo.

En train, la gare de Langeais est à 5 minutes à pied du château, avec des correspondances régulières vers Tours et Saumur. C'est une option simple pour une sortie sans voiture depuis Tours, et le site officiel signale une réduction sur présentation du titre de transport TER Centre-Val de Loire: renseignez-vous à l'accueil avant de payer vos entrées.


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
