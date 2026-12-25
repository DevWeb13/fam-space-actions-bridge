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
  "generatedAt": "2026-12-25T01:23:21.435Z",
  "dataThrough": "2026-12-23",
  "from": "2026-11-26",
  "refresh": [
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
      "ageDays": 18,
      "rapidDrop": true,
      "peakStart": "2026-12-11",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-23",
      "peakImpressions": 32,
      "recentImpressions": 10,
      "score": 66,
      "signal": "uncertain",
      "basis": "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0.222,
      "focusQueries": [
        "musée du chocolat fécamp",
        "l'extraordinaire voyage du chocolat",
        "musee chocolat fecamp"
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
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-15",
      "peakEnd": "2026-12-17",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-23",
      "peakImpressions": 23,
      "recentImpressions": 6,
      "score": 51,
      "signal": "uncertain",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "laep auxerre"
      ]
    },
    {
      "url": "/articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/",
      "title": "Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants?",
      "category": "bons-plans",
      "publishedAt": "2026-12-14T08:02:38+01:00",
      "location": {
        "city": "Avignon",
        "department": "Vaucluse",
        "region": "Provence-Alpes-Côte d’Azur"
      },
      "ageDays": 11,
      "rapidDrop": true,
      "peakStart": "2026-12-16",
      "peakEnd": "2026-12-18",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-23",
      "peakImpressions": 21,
      "recentImpressions": 6,
      "score": 45,
      "signal": "uncertain",
      "basis": "Visibilité récente : 21 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante.",
      "commonQueries": 0,
      "positionDelta": null,
      "impressionRatio": 0,
      "focusQueries": [
        "et s'il pleut ?",
        "muse gratuit",
        "musee avignon centre"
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
      "ageDays": 23,
      "rapidDrop": true,
      "peakStart": "2026-12-05",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-21",
      "recentEnd": "2026-12-23",
      "peakImpressions": 23,
      "recentImpressions": 5,
      "score": 54,
      "signal": "needs_query_check",
      "basis": "Visibilité récente : 23 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie.",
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
      "ageDays": 46,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-23",
      "peakImpressions": 335,
      "recentImpressions": 68,
      "score": 267,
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
      "url": "/articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/",
      "title": "Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine?",
      "category": "cuisine",
      "publishedAt": "2026-09-11T02:02:10+02:00",
      "location": {
        "city": "Saint-Leu",
        "department": "La Réunion",
        "region": "La Réunion"
      },
      "ageDays": 105,
      "rapidDrop": false,
      "peakStart": "2026-11-26",
      "peakEnd": "2026-12-02",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-23",
      "peakImpressions": 257,
      "recentImpressions": 95,
      "score": 162,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Maison du Coco Saint-Leu",
        "atelier coco La Réunion"
      ]
    },
    {
      "url": "/articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/",
      "title": "Garbure landaise: la recette familiale traditionnelle",
      "category": "cuisine",
      "publishedAt": "2026-08-14T06:00:52+02:00",
      "location": {
        "city": "Mont-de-Marsan",
        "department": "Landes",
        "region": "Nouvelle-Aquitaine"
      },
      "ageDays": 133,
      "rapidDrop": false,
      "peakStart": "2026-12-09",
      "peakEnd": "2026-12-15",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-23",
      "peakImpressions": 221,
      "recentImpressions": 63,
      "score": 158,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "garbure landaise recette",
        "cuisine traditionnelle Landes"
      ]
    },
    {
      "url": "/articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/",
      "title": "Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ?",
      "category": "activites",
      "publishedAt": "2026-11-02T00:03:12+01:00",
      "location": {
        "city": "Villeneuve-d'Ascq",
        "department": "Nord",
        "region": "Hauts-de-France"
      },
      "ageDays": 53,
      "rapidDrop": false,
      "peakStart": "2026-12-01",
      "peakEnd": "2026-12-07",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-23",
      "peakImpressions": 15,
      "recentImpressions": 13,
      "score": 150,
      "signal": "search_potential",
      "basis": "Page visible avec 13 impressions, 0 clics et une position moyenne de 6.923 sur sept jours; intention de recherche à examiner.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "Forum des Sciences Villeneuve-d'Ascq en famille",
        "planétarium Villeneuve-d'Ascq enfants",
        "activités scientifiques enfants Nord"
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
      "ageDays": 104,
      "rapidDrop": false,
      "peakStart": "2026-12-07",
      "peakEnd": "2026-12-13",
      "recentStart": "2026-12-17",
      "recentEnd": "2026-12-23",
      "peakImpressions": 236,
      "recentImpressions": 86,
      "score": 150,
      "signal": "needs_query_check",
      "basis": "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.",
      "commonQueries": null,
      "positionDelta": null,
      "impressionRatio": null,
      "focusQueries": [
        "carte Tattoo Isère 2026 2027",
        "aide activités collégien Isère"
      ]
    }
  ],
  "strongPages": [
    {
      "url": "/articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/",
      "title": "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes",
      "category": "maison",
      "recentImpressions": 582,
      "recentClicks": 39,
      "recentPosition": 5.323,
      "retention": 0.758
    },
    {
      "url": "/articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/",
      "title": "Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales",
      "category": "evenements",
      "recentImpressions": 335,
      "recentClicks": 21,
      "recentPosition": 2.797,
      "retention": 0.901
    },
    {
      "url": "/articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/",
      "title": "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool",
      "category": "cuisine",
      "recentImpressions": 804,
      "recentClicks": 14,
      "recentPosition": 8.285,
      "retention": 0.864
    },
    {
      "url": "/articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/",
      "title": "Bâtiment B à Saint-Denis: découvrir le street art en famille",
      "category": "evenements",
      "recentImpressions": 137,
      "recentClicks": 13,
      "recentPosition": 5.255,
      "retention": 1.096
    },
    {
      "url": "/articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/",
      "title": "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?",
      "category": "evenements",
      "recentImpressions": 1197,
      "recentClicks": 9,
      "recentPosition": 7.002,
      "retention": 7.389
    },
    {
      "url": "/articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/",
      "title": "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement",
      "category": "evenements",
      "recentImpressions": 591,
      "recentClicks": 6,
      "recentPosition": 7.293,
      "retention": 2.911
    },
    {
      "url": "/articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/",
      "title": "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille",
      "category": "evenements",
      "recentImpressions": 556,
      "recentClicks": 6,
      "recentPosition": 7.516,
      "retention": 1.128
    },
    {
      "url": "/articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/",
      "title": "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier",
      "category": "evenements",
      "recentImpressions": 323,
      "recentClicks": 6,
      "recentPosition": 6.901,
      "retention": 3.629
    },
    {
      "url": "/articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/",
      "title": "Quel ticket Twisto choisir à Caen avec des enfants?",
      "category": "vie-pratique",
      "recentImpressions": 304,
      "recentClicks": 6,
      "recentPosition": 5.576,
      "retention": 8
    },
    {
      "url": "/articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/",
      "title": "Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille",
      "category": "evenements",
      "recentImpressions": 271,
      "recentClicks": 6,
      "recentPosition": 7.299,
      "retention": 1.26
    }
  ],
  "excluded": {
    "expired": 249,
    "cooling": 84
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/activites/musee-de-la-gendarmerie-nationale-a-melun-que-decouvrir-en-famille/ | Musée de la Gendarmerie nationale à Melun: que découvrir en famille? | activites | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/activites/visiter-le-museum-du-havre-avec-des-enfants-que-decouvrir/ | Visiter le Muséum du Havre avec des enfants: que découvrir ? | activites | Le Havre, Seine-Maritime, Normandie
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/palais-roure-avignon-famille-2026/ | Palais du Roure à Avignon en famille: retour sur les rendez-vous gratuits d'août 2026 | sorties | Avignon, Vaucluse, Provence-Alpes-Côte d'Azur
- /articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/ | Avignonnais: Palais des Papes et Pont gratuits le week-end | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Avignon avec un bébé: poussette, Palais des Papes et où dormir | parentalite | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/activites/les-franciscaines-a-deauville-en-famille-musee-mediatheque-et-cloitre-a-l-abri/ | Les Franciscaines à Deauville en famille: musée, médiathèque et cloître à l'abri | activites | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine? | cuisine | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/cuisine/atelier-de-cuisine-nicoise-a-nice-faut-il-reserver-avec-des-enfants/ | Atelier de cuisine niçoise à Nice: faut-il réserver avec des enfants? | cuisine | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/evenements/basket-landes-avec-des-enfants-quel-match-choisir-a-mont-de-marsan/ | Basket Landes avec des enfants: quel match choisir à Mont-de-Marsan ? | evenements | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/louer-une-maison-dans-les-landes-en-famille-ocean-lac-ou-foret/ | Louer une maison dans les Landes en famille: océan, lac ou forêt? | maison | Landes, Nouvelle-Aquitaine
- /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ? | activites | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/parentalite/espace-mendes-france-a-poitiers-en-famille-que-faire-selon-l-age/ | Espace Mendès France à Poitiers en famille: que faire selon l’âge ? | parentalite | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | Noël d’autrefois 2026 à Villeneuve-d’Ascq: dates, ateliers et accès en famille | evenements | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/ | Carte Top Dép'Art: comment utiliser les 45 € et les 4 sorties offertes dans la Drôme | bons-plans | Valence, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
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
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/voyages/canyoning-a-langevin-en-famille-le-petit-galet-une-premiere-descente-sans-saut-obligatoire/ | Canyoning à Langevin en famille: le Petit Galet, une première descente sans saut obligatoire | voyages | Saint-Joseph, La Réunion, La Réunion
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/maison-en-pise-dans-l-ain-la-renover-sans-etouffer-ses-murs-en-terre/ | Maison en pisé dans l'Ain: la rénover sans étouffer ses murs en terre | maison | Ain, Auvergne-Rhône-Alpes
- /articles/activites/phoques-en-baie-de-somme-en-famille-les-voir-au-hourdel-sans-les-deranger/ | Phoques en baie de Somme en famille: les voir au Hourdel sans les déranger | activites | Cayeux-sur-Mer, Somme, Hauts-de-France
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane
- /articles/maison/renover-sa-maison-dans-le-territoire-de-belfort-par-ou-commencer-sans-se-tromper-d-aide/ | Rénover sa maison dans le Territoire de Belfort: par où commencer sans se tromper d'aide | maison | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/voyages/observer-les-baleines-et-les-dauphins-au-depart-de-deshaies-en-guadeloupe/ | Observer les baleines et les dauphins au départ de Deshaies, en Guadeloupe | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/maison/electromenager-en-panne-a-epinal-faire-reparer-par-ami-en-atelier-ou-a-domicile/ | Électroménager en panne à Épinal: faire réparer par AMI, en atelier ou à domicile | maison | Épinal, Vosges, Grand Est
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/voyages/domaine-du-rayol-en-famille-le-jardin-des-mediterranees-vaut-il-le-detour-toute-l-annee/ | Domaine du Rayol en famille: le Jardin des Méditerranées vaut-il le détour toute l'année ? | voyages | Rayol-Canadel-sur-Mer, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/activites/bonifacio-par-la-mer-en-hiver-la-balade-en-bateau-de-75-minutes-en-famille/ | Bonifacio par la mer en hiver: la balade en bateau de 75 minutes en famille | activites | Bonifacio, Corse-du-Sud, Corse
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne
- /articles/activites/avoriaz-en-famille-sans-skier-aquariaz-luge-patinoire-et-activites-hors-ski/ | Avoriaz en famille sans skier: Aquariaz, luge, patinoire et activités hors-ski | activites | Avoriaz, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/noyers-sur-serein-en-famille-visiter-le-village-medieval-en-escape-game/ | Noyers-sur-Serein en famille: visiter le village médiéval en escape game | voyages | Noyers-sur-Serein, Yonne, Bourgogne-Franche-Comté
- /articles/sorties/musee-des-confluences-en-famille-papillons-animaux-et-entree-gratuite-pour-les-enfants/ | Musée des Confluences en famille: papillons, animaux et entrée gratuite pour les enfants | sorties | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/luchon-superbagneres-en-famille-ski-luge-et-thermes/ | Luchon-Superbagnères en famille: ski, luge et thermes | voyages | Bagnères-de-Luchon, Haute-Garonne, Occitanie
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/vendome-en-famille-chateau-en-ruines-bras-du-loir-et-abbaye-en-une-journee/ | Vendôme en famille: château en ruines, bras du Loir et abbaye en une journée | voyages | Vendôme, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/titanic-en-vr-a-nantes-en-famille-plonger-sur-l-epave-puis-monter-a-bord-en-1912/ | Titanic en VR à Nantes en famille: plonger sur l'épave puis monter à bord en 1912 | voyages | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/maison-froide-en-haute-saone-le-conseil-gratuit-a-demander-avant-tout-devis-de-renovation/ | Maison froide en Haute-Saône: le conseil gratuit à demander avant tout devis de rénovation | maison | Haute-Saône, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-12-25T16:22:11.008Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-12-25T13:22:03.443Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-12-24T05:26:27.791Z
- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-12-23T04:22:31.360Z
- refresh | /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | 2026-12-20T12:22:38.316Z
- refresh | /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | 2026-12-19T17:34:43.041Z
- refresh | /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | 2026-12-10T23:26:22.968Z
- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-26T12:36:41.860Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-13T07:36:29.975Z
- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-11T17:34:51.991Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-20261225-1814-la-carte-avantages-jeunes-2026-2027-edition-dijon-metropole-pour-les-e
- HEAD: publication: phase 3 20261225-1814-la-carte-avantages-jeunes-2026-2027-edition-dijon-metropole-pour-les-e

---
category: "vie-pratique"
title: "Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027"
subtitle: "Édition Dijon Métropole 2026/2027: pour qui elle vaut le coup, comment l'obtenir moins cher et quels avantages utiliser en famille"
summary: "À Dijon, la carte Avantages Jeunes 2026/2027 coûte 10 €, parfois 9 € ou rien. Voici ce qu'elle donne vraiment aux enfants et ados de Côte-d'Or."
keywords:
  - "carte Avantages Jeunes Dijon"
  - "carte Avantages Jeunes Côte-d'Or"
  - "réductions jeunes Dijon"
location:
  city: "Dijon"
  department: "Côte-d'Or"
  region: "Bourgogne-Franche-Comté"
eventEndsAt: "2027-08-31"
sources:
  - title: "Info Jeunes Bourgogne-Franche-Comté, la carte Avantages Jeunes 2026-2027"
    url: "https://jeunes-bfc.fr/la-carte-avantages-jeunes-2026-2027-est-la/"
  - title: "Site officiel de la carte Avantages Jeunes"
    url: "https://www.avantagesjeunes.com/espace-partenaire"
  - title: "Livret 2026/2027 édition Dijon Métropole"
    url: "https://backoffice.avantagesjeunes.com/uploads/elfinder/image/CAJ/2026_2027/COUV_Livrets/CRIJ-dijon_2026-2027_SPECIMEN.pdf"
---

La carte Avantages Jeunes est une carte régionale de réductions et de gratuités, portée par le réseau Info Jeunes Bourgogne-Franche-Comté. Pour les familles de Dijon et des environs, c'est l'édition Dijon Métropole qu'il faut choisir. L'édition 2026/2027 est valable du 1er septembre 2026 au 31 août 2027 et s'adresse aux moins de 30 ans, sans âge minimum: un enfant peut donc en avoir une, à condition que les avantages utilisés le concernent lui, et non ses parents, comme le rappelle le [site officiel de la carte](https://www.avantagesjeunes.com/espace-partenaire).

## Ce que contient l'édition Dijon Métropole

Le [livret 2026/2027 édition Dijon Métropole](https://backoffice.avantagesjeunes.com/uploads/elfinder/image/CAJ/2026_2027/COUV_Livrets/CRIJ-dijon_2026-2027_SPECIMEN.pdf) annonce 279 avantages permanents et 178 avantages uniques. À l'échelle de la région, Info Jeunes parle de plus de 4 000 réductions et gratuités chez plus de 2 700 partenaires, selon la [présentation 2026/2027 d'Info Jeunes Bourgogne-Franche-Comté](https://jeunes-bfc.fr/la-carte-avantages-jeunes-2026-2027-est-la/).

La différence entre les deux types d'avantages compte au quotidien. Les avantages permanents valent à chaque présentation de la carte, toute l'année. Les avantages uniques ne servent qu'une fois: on remet le coupon détachable du livret, ou on valide le coupon sur smartphone si on a choisi la version sans livret. Dans tous les cas, il faut présenter la carte personnelle. Le piège classique est de laisser dormir les coupons uniques jusqu'à la fin de validité, le 31 août 2027.

Tous les avantages ne figurent pas dans le livret: ceux des autres départements de la région et les nouveautés négociées en cours d'année se trouvent sur le site officiel, après activation de l'espace personnel avec le numéro de carte.

## Des exemples concrets près de Dijon

Côté culture, le livret donne par exemple la place de cinéma à 6,20 € au lieu de 9,20 € dans les cinémas Cinéville Dijon et Le Darcy, et 5 € lors des séances spéciales carte Avantages Jeunes. Pour les spectacles, l'ABC propose la place à 15 € au lieu de 27 €, hors co-réalisation, et l'Atheneum à 5,50 € au lieu de 15 € sur les spectacles programmés par l'Atheneum et signalés sur son site. Deux coupons régionaux intéressent directement les familles: un bon d'achat librairie de 6 € sur le livre de son choix, cumulable avec la réduction de 5 % sur présentation de la carte, et un an d'abonnement gratuit dans une bibliothèque-médiathèque municipale ou intercommunale partenaire.

Côté sport et loisirs, la piscine du Carrousel à Dijon affiche l'entrée à 3,50 € au lieu de 4,70 €, avec une offre duo à 5,25 € les 2 entrées à l'espace aquatique. Les piscines des Grésilles et de Fontaine d'Ouche appliquent leur tarif réduit selon la grille en vigueur. Le livret couvre aussi les activités de loisirs, la pratique sportive, les parcs de loisirs et les sports d'hiver dans la région.

Côté vie pratique, on trouve notamment des réductions en librairie et papeterie, dans le commerce, la restauration, la beauté et le bien-être, ainsi que des offres d'auto-école utiles aux grands ados: à Dijon, l'Auto-école du Centre offre par exemple un livre de code ou 15 € de réduction sur une heure de conduite pour toute nouvelle inscription, si le jeune a déjà son code. Les transports sont aussi concernés, avec des offres Mobigo en train et en car, dont certaines réservées aux moins de 26 ans pour le train. Les conditions exactes de chaque offre sont précisées dans le livret et sur le site officiel: les avantages s'entendent en général hors soldes et promotions, et ne se cumulent pas avec une autre offre sauf mention contraire.

## Est-ce que ça vaut le coup pour votre enfant ?

Le calcul est vite fait, sans promesse d'économies irréalistes. La carte coûte 10 €. Le seul bon d'achat librairie de 6 € couvre déjà plus de la moitié de ce prix si votre enfant achète un livre dans une librairie partenaire. Ajoutez une place de cinéma chez Cinéville, où l'écart affiché est de 3 €, et on arrive à 9 € d'avantages utilisés. Une entrée de piscine au Carrousel, un spectacle ou un abonnement de médiathèque gratuit font ensuite basculer la carte du bon côté.

Elle vaut donc surtout le coup si votre enfant ou votre ado sort, lit, fait du sport ou fréquente les équipements dijonnais au moins quelques fois dans l'année. Si la carte reste dans un tiroir, même 10 € sont de trop. Pour un très jeune enfant, vérifiez avant l'achat que les avantages qui vous intéressent concernent bien son âge et ses activités, puisque les réductions doivent profiter au titulaire de la carte.

## Combien elle coûte vraiment, et où l'obtenir

Le prix de base est de 10 €. Avant de payer plein tarif, vérifiez trois pistes moins chères, détaillées par [Info Jeunes Bourgogne-Franche-Comté](https://jeunes-bfc.fr/la-carte-avantages-jeunes-2026-2027-est-la/):

- **9 € pour les familles nombreuses**: pour l'achat simultané de 3 cartes ou plus pour les enfants d'une même famille, le tarif passe à 9 € par carte, uniquement dans les structures Info Jeunes et sur présentation du livret de famille.
- **9 € en commandant en ligne**: avec le code promo CAJBPBFC, la carte commandée en ligne et retirée dans une agence Banque Populaire Bourgogne-Franche-Comté revient à 9 € au lieu de 10 €.
- **Parfois gratuite ou à tarif réduit**: plus de 900 collectivités et plus de 200 CSE proposent la carte gratuitement ou à prix réduit. Renseignez-vous auprès de votre mairie et de votre employeur avant d'acheter.

Deux autres cas particuliers: les jeunes de 17 à 18 ans peuvent obtenir la carte avec le crédit de leur Pass Culture, après réservation sur l'application puis retrait dans le réseau Info Jeunes. Et les nouveaux bacheliers qui ont travaillé l'été suivant leur bac peuvent se la voir offrir par la Région, dans la limite des stocks, avec un justificatif de réussite au baccalauréat et une fiche de paie ou un contrat de travail.

Pour l'achat classique, il faut une pièce d'identité (carte d'identité, livret de famille, permis de conduire, passeport ou carte de mutuelle, par exemple) et une photo d'identité récente. La carte se prend dans les structures Info Jeunes, dans les agences Banque Populaire Bourgogne-Franche-Comté et dans d'autres points de vente de la région. Elle se commande aussi en ligne sur le site officiel, avec retrait dans un point relais en Bourgogne-Franche-Comté ou envoi par courrier, frais d'envoi en plus.

Dernier réflexe avant de valider: choisissez la bonne édition territoriale. Il en existe 9 en Bourgogne-Franche-Comté, et pour vivre à Dijon et dans sa métropole, c'est l'édition Dijon Métropole qui concentre les avantages proches de chez vous. Si votre famille vit ailleurs en Côte-d'Or ou déménage dans la région, vérifiez sur le site officiel quelle édition correspond à votre lieu de vie, puis activez l'espace personnel dès réception de la carte pour ne pas manquer les avantages ajoutés en cours d'année.

Pour compléter les sorties de votre enfant ou de votre ado, retrouvez aussi nos idées de visites et de sorties à [Dijon en famille](https://www.fam-space.fr/destinations/bourgogne-franche-comte/cote-d-or/dijon/).


### Publication en cours

- Branche: automation/publication-region-20261225-1856-visiter-le-velodrome-en-famille-a-marseille-l-om-stadium-tour-vaut-il-
- HEAD: publication: phase 2 region-20261225-1856-visiter-le-velodrome-en-famille-a-marseille-l-om-stadium-tour-vaut-il-

---
category: "activites"
title: "Visite du Vélodrome en famille: quelle formule choisir avec des enfants ?"
subtitle: "Vestiaires, tunnel des joueurs et bord de pelouse, en visite libre, guidée ou le matin d'un match"
summary: "Vestiaires, tunnel, bord de pelouse et trophées: choisir entre visite libre, guidée et Matchday selon l'âge des enfants et le jour de votre venue à Marseille."
keywords:
  - "visite du Vélodrome en famille"
  - "OM Stadium Tour enfants"
  - "visiter le stade de l'OM"
location:
  city: "Marseille"
  department: "Bouches-du-Rhône"
  region: "Provence-Alpes-Côte d’Azur"
reviewAt: "2027-05-01"
sources:
  - title: "CEPAC Vélodrome, les visites du stade"
    url: "https://www.cepacvelodrome.com/visites.html"
  - title: "CEPAC Vélodrome, quels sont les tarifs"
    url: "https://www.cepacvelodrome.com/quels-sont-les-tarifs-faq35.html#cont"
  - title: "Office de tourisme de Marseille, OM Stadium Tour"
    url: "https://www.marseille-tourisme.com/experience/produit/om-stadium-tour-fr-144348/"
  - title: "Office de tourisme de Marseille, le CEPAC Vélodrome"
    url: "https://www.marseille-tourisme.com/en/discover-marseille/culture-heritage/discover-the-sites-and-monuments-in-marseille/the-cepac-velodrome/"
  - title: "Olympique de Marseille, découvrir le stade"
    url: "https://www.om.fr/fr/decouvrir-le-stade"
---

Le Vélodrome, stade de l'Olympique de Marseille dans le 8e arrondissement, se visite aussi les jours sans match. L'OM Stadium Tour fait passer les familles là où le public ne va jamais: les vestiaires, le tunnel des joueurs, le bord de la pelouse, la salle de conférence de presse et les trophées du club. Pour un enfant supporter, c'est souvent plus marquant qu'un match vu de loin, parce qu'on touche du doigt les lieux que les joueurs traversent avant d'entrer sur le terrain.

Le vrai choix n'est pas de savoir si la visite vaut le coup, mais quelle formule prendre et quel jour venir. Les trois formules ne sont pas proposées aux mêmes dates, et c'est là que les familles se trompent le plus souvent.

## Ce que les enfants voient vraiment

Le parcours passe par les vestiaires officiels, puis par le tunnel qui mène à la pelouse. On arrive au bord du terrain, face aux tribunes vides: c'est le moment où les enfants mesurent la taille du stade, environ 67 000 places selon [le club](https://www.om.fr/fr/decouvrir-le-stade). La visite comprend aussi la salle de conférence de presse, où s'assoient les entraîneurs après les matchs, et les trophées de l'OM, dont la Ligue des champions gagnée en 1993.

L'[office de tourisme de Marseille](https://www.marseille-tourisme.com/en/discover-marseille/culture-heritage/discover-the-sites-and-monuments-in-marseille/the-cepac-velodrome/) rappelle que le stade date de 1937 et qu'il devait son nom à sa piste de cyclisme, disparue depuis. Ce passé explique sa forme et donne de quoi raconter aux enfants pendant le parcours, entre deux photos dans les vestiaires.

Prévoyez environ une heure à une heure et demie sur place selon votre rythme. Avec de jeunes enfants, la visite libre a un avantage simple: on avance, on s'arrête et on repart quand on veut, sans tenir un groupe.

## Libre, guidée ou Matchday: à qui chaque formule convient

**La visite libre** se fait en autonomie, à votre rythme. C'est la formule la plus simple avec des enfants, surtout s'ils sont jeunes ou impatients. Attention au calendrier: elle est proposée pendant les vacances scolaires, du lundi au dimanche, et certains week-ends, la veille ou le lendemain d'un match, selon la programmation du stade. En dehors de ces périodes, elle peut tout simplement ne pas exister le jour de votre venue.

**La visite guidée** a lieu en semaine, selon la programmation, y compris hors vacances scolaires. Elle convient mieux aux enfants déjà passionnés de football, qui poseront des questions et écouteront les anecdotes jusqu'au bout. La réservation se fait uniquement en ligne et il faut arriver 10 minutes avant le créneau choisi.

**La visite Matchday** est une visite guidée le matin d'un match à domicile. C'est la plus chère, mais aussi celle qui plonge dans l'ambiance d'un jour de match, quand le stade se prépare. Elle se réserve uniquement en ligne, avec une arrivée demandée 15 minutes avant le départ, au niveau de l'ascenseur PMR entre la boutique Puma et la billetterie Jean-Bouin. Pour une famille qui vient spécialement pour un match, elle peut remplacer une activité du matin. Pour une simple découverte du stade, la visite libre suffit largement.

## Les tarifs, et ce que paie vraiment une famille

En réservant en ligne, la visite libre coûte 21 € en plein tarif et 16 € en tarif réduit. Sur place, elle passe à 23 € et 18 €: réserver avant de venir fait donc économiser 2 € par billet. La visite guidée coûte 28 € en plein tarif et 23 € en tarif réduit, uniquement en ligne. La visite Matchday coûte 39 € et 29 €, également uniquement en ligne.

Le tarif réduit concerne les jeunes de moins de 16 ans, sur présentation d'un justificatif: pensez à prendre une pièce d'identité ou le livret de famille pour les adolescents qui font plus que leur âge. Pour les enfants de 0 à 3 ans, la billetterie officielle affiche un billet à 0 € pour la visite libre et la visite guidée.

Concrètement, deux adultes et deux enfants de moins de 16 ans paient 74 € en visite libre réservée en ligne, contre 102 € en visite guidée. L'écart est net: la guidée se justifie par les explications, pas par des espaces supplémentaires annoncés.

## Le jour et l'entrée: les deux points à vérifier avant de partir

Ne partez pas sans avoir choisi un créneau: les jours d'ouverture dépendent des vacances scolaires, des matchs et des événements au stade. Les horaires varient selon les dates, le site officiel du stade renvoie à sa billetterie pour les créneaux disponibles. Un concert ou un match peut fermer la visite libre le jour où vous comptiez venir.

L'entrée de la visite libre et de la visite guidée se fait par le parvis côté tribune Jean-Bouin, porte 18, au 3 boulevard Michelet. En métro, la ligne M2 dessert la station Rond-Point du Prado, à quelques minutes à pied de ce côté du stade. La station Sainte-Marguerite Dromel, sur la même ligne, dessert l'autre côté de l'enceinte: pour la visite, c'est bien Rond-Point du Prado qu'il faut viser.

Pour une personne à mobilité réduite, le site officiel du stade ne précise pas si tout le parcours libre ou guidé est accessible en fauteuil. Mieux vaut contacter l'exploitant avant de réserver, à l'adresse billetteriege@mars360.fr, plutôt que de découvrir un obstacle sur place.

## À quel âge la visite parle le plus

Avant 4 ou 5 ans, un enfant retiendra surtout la pelouse immense et les vestiaires, et la gratuité des moins de 3 ans rend l'essai peu risqué en visite libre. C'est à partir de 6 ou 7 ans, quand le football et les joueurs commencent à compter, que le tunnel et les trophées prennent tout leur sens. Les adolescents supporters, eux, préféreront souvent la visite guidée ou le Matchday, plus riches en coulisses et en ambiance.

Dans tous les cas, choisissez d'abord la date, puis la formule disponible ce jour-là, et réservez en ligne: c'est le calendrier du stade, plus que le prix, qui décide de la visite que vous ferez.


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
