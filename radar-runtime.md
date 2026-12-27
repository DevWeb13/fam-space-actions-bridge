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
  "generatedAt": "2026-12-27T00:23:21.579Z",
  "dataThrough": "2026-12-25",
  "from": "2026-11-28",
  "refresh": [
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
    "cooling": 86
  },
  "warnings": [
    "Diagnostics par requêtes : 5/5.",
    "Les baisses d'impressions ne prouvent ni désindexation ni perte de classement."
  ]
}

## Catalogue ciblé (doublons et publications récentes)

### Articles comparables et publications récentes

- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/activites/arachnima-strasbourg-famille-2026/ | Arachnima 2026 à Strasbourg: dernier week-end gratuit au square Hasek | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-pres-de-strasbourg-ou-s-inscrire-selon-l-age/ | Ateliers de cuisine parent-enfant près de Strasbourg: où s'inscrire selon l'âge ? | cuisine | Bas-Rhin, Grand Est
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/ | Mulhouse: trois musées gratuits pour une journée culturelle avec des enfants | bons-plans | Mulhouse, Haut-Rhin, Grand Est
- /articles/bons-plans/pass-strasbourg-et-nord-alsace-en-famille-quand-est-il-vraiment-rentable/ | Pass Strasbourg et Nord Alsace en famille: quand est-il vraiment rentable? | bons-plans | Strasbourg, Bas-Rhin, Grand Est
- /articles/cuisine/atelier-chocolat-a-colmar-avec-des-enfants-fabriquer-sa-tablette-chez-choco-story/ | Atelier chocolat à Colmar avec des enfants: fabriquer sa tablette chez Choco-Story | cuisine | Colmar, Haut-Rhin, Grand Est
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-indre-et-loire-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP en Indre-et-Loire: où aller avec un enfant de moins de 6 ans | parentalite | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/maison/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/ | Composteur en Charente: comment s'équiper gratuitement et composter à la maison | maison | Charente, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/compostage-dans-la-meuse-quelles-solutions-en-maison-ou-en-appartement/ | Compostage dans la Meuse: quelles solutions en maison ou en appartement? | maison | Meuse, Grand Est
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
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
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026: derniers jours les 26 et 27 décembre en famille | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | Fêtes de l’Ours 2027: dates et fêtes junior dans les Pyrénées-Orientales | evenements | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/bons-plans/musee-de-tautavel-moins-cher-avec-lio-le-bon-plan-a-connaitre/ | Musée de Tautavel moins cher avec liO: le bon plan à connaître | bons-plans | Tautavel, Pyrénées-Orientales, Occitanie
- /articles/parentalite/quel-laep-choisir-a-perpignan-selon-l-age-et-le-jour/ | Quel LAEP choisir à Perpignan selon l'âge et le jour ? | parentalite | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/voyages/dormir-a-saint-denis-pour-visiter-paris-avec-des-enfants-pleyel-ou-basilique/ | Dormir à Saint-Denis pour visiter Paris avec des enfants: Pleyel ou Basilique? | voyages | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier | evenements | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/cuisine/confiserie-du-tech-a-cabestany-en-famille-voir-naitre-rousquilles-tourons-et-chocolats/ | Confiserie du Tech à Cabestany en famille: voir naître rousquilles, tourons et chocolats | cuisine | Cabestany, Pyrénées-Orientales, Occitanie
- /articles/activites/chateau-de-langeais-en-famille-pont-levis-mariage-royal-et-parc-au-bord-de-la-loire/ | Château de Langeais en famille: pont-levis, mariage royal et parc au bord de la Loire | activites | Langeais, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/atelier-chocolat-a-arras-en-famille-deguster-ou-fabriquer-sa-tablette-aux-douceurs-de-louis/ | Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ? | cuisine | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/longueur-d-ondes-2027-a-brest-en-famille-atelier-micro-des-5-ans-ecoutes-3-6-ans-et-mineurs-gratuits/ | Longueur d'ondes 2027 à Brest en famille: atelier micro dès 5 ans, écoutes 3-6 ans et mineurs gratuits | evenements | Brest, Finistère, Bretagne
- /articles/activites/terre-de-dragons-a-civaux-en-famille-crocodiles-sous-dome-tropical-duree-et-budget/ | Terre de Dragons à Civaux en famille: crocodiles sous dôme tropical, durée et budget | activites | Civaux, Vienne, Nouvelle-Aquitaine
- /articles/evenements/festival-victor-hugo-2027-a-besancon-quels-rendez-vous-choisir-en-famille/ | Festival Victor Hugo 2027 à Besançon: quels rendez-vous choisir en famille ? | evenements | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/week-end-a-lyon-en-famille-avec-la-lyon-city-card-le-programme-de-48-heures-et-le-vrai-budget/ | Week-end à Lyon en famille avec la Lyon City Card: le programme de 48 heures et le vrai budget | voyages | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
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

### Historique Radar lié

- refresh | /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | 2026-12-27T03:22:12.862Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-12-26T11:22:32.899Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-12-25T13:22:03.443Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-12-24T05:26:27.791Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-12-23T04:22:31.360Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T17:24:32.028Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T14:23:18.771Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-12-17T03:28:44.906Z
- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z
- refresh | /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | 2026-12-11T14:06:49.468Z
- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z
- refresh | /articles/evenements/fetes-de-l-ours-2027-quelle-fete-choisir-en-famille-dans-les-pyrenees-orientales/ | 2026-11-28T20:12:14.746Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-13T07:36:29.975Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z

## Travaux éditoriaux en cours

### Publication en cours

- Branche: automation/publication-region-20261227-1053-croisiere-sur-la-seine-a-paris-en-famille-en-ile-de-france-titre-de-tr
- HEAD: publication: phase 3 region-20261227-1053-croisiere-sur-la-seine-a-paris-en-famille-en-ile-de-france-titre-de-tr

---
category: "voyages"
title: "Croisière sur la Seine à Paris en famille: quelle compagnie choisir selon l'âge des enfants ?"
subtitle: "Tour Eiffel, pont de l'Alma ou île de la Cité: commentaire, formules enfants et tarifs comparés"
summary: "Une heure sur la Seine pour voir les monuments de Paris sans longue marche: comparez les compagnies selon l'âge des enfants, le départ et le budget."
keywords:
  - "croisière Seine Paris famille"
  - "bateau mouche Paris enfant"
  - "croisière Paris tour Eiffel famille"
location:
  city: "Paris"
  department: "Paris"
  region: "Île-de-France"
reviewAt: "2027-06-27"
sources:
  - title: "Bateaux Parisiens, croisières commentées au départ de la tour Eiffel"
    url: "https://www.bateauxparisiens.com/fr/croisieres-promenades/croisieres-commentees.html#b3"
  - title: "Vedettes de Paris, croisière en famille au départ du port de Suffren"
    url: "https://www.vedettesdeparis.fr/vdp-cruise/croisiere-en-famille/"
  - title: "Bateaux-Mouches, croisière promenade au départ du pont de l'Alma"
    url: "https://www.bateaux-mouches.fr/en/cruise/boat_tour"
  - title: "Bateaux-Mouches, questions fréquentes"
    url: "https://www.bateaux-mouches.fr/fr/questions_frequentes"
  - title: "Vedettes du Pont Neuf, croisière promenade d'une heure"
    url: "https://www.vedettesdupontneuf.com/croisieres/"
  - title: "Vedettes du Pont Neuf, croisière goûter en famille"
    url: "https://www.vedettesdupontneuf.com/croisiere-gouter-sur-la-seine/"
---

Une croisière promenade sur la Seine dure environ une heure et fait défiler, sans marcher, la tour Eiffel, le musée d'Orsay, le Louvre, la Conciergerie et Notre-Dame. Pour une famille, le choix ne se joue pas sur le parcours, presque identique d'une compagnie à l'autre, mais sur trois points: le quai d'embarquement le plus proche de votre journée, la façon dont les enfants sont occupés à bord, et l'âge jusqu'auquel le tarif enfant s'applique. Ce dernier point change vraiment la note quand un enfant a 12 ans.

## Le point qui change tout: l'âge du tarif enfant

Chez Bateaux Parisiens et aux Vedettes de Paris, le tarif enfant concerne les 4 à 11 ans. À 12 ans, votre enfant paie donc le plein tarif. Aux Bateaux-Mouches, au départ du pont de l'Alma, le tarif enfant va jusqu'à 12 ans inclus, et les moins de 4 ans voyagent gratuitement. Les Vedettes du Pont Neuf, au départ de l'île de la Cité, appliquent aussi un tarif enfant de 4 à 12 ans sur leur croisière goûter, avec gratuité pour les plus petits sur la croisière promenade classique.

Concrètement, pour deux adultes, un enfant de 8 ans et un enfant de 12 ans, en réservant en ligne aux tarifs relevés fin décembre 2026, comptez environ 50 € aux Bateaux-Mouches (17 € par adulte, 8 € par enfant), 63 € chez Bateaux Parisiens en croisière commentée simple (18 € par adulte, 9 € pour l'enfant de 4 à 11 ans, plein tarif pour celui de 12 ans) et 73 € à la croisière en famille des Vedettes de Paris (21 € à partir de 12 ans, 10 € de 4 à 11 ans). Les prix en ligne sont inférieurs à ceux du guichet chez la plupart des compagnies: vérifiez toujours le total avant de payer, car ces tarifs évoluent.

## Au départ de la tour Eiffel: audioguide ou guide pour enfants

Deux compagnies partent au pied de la tour Eiffel, mais elles ne proposent pas la même expérience aux enfants.

Bateaux Parisiens mise sur l'audioguide individuel, inclus dans le billet. La croisière commentée simple coûte 18 € par adulte et 9 € par enfant de 4 à 11 ans en ligne. Pour occuper les enfants, la formule Les Incollables ajoute un éventail « La Seine et ses secrets » sur le billet enfant, à 12 €. Il existe aussi une formule avec crêpe à récupérer au kiosque, à 21 € par adulte et 12 € par enfant, ou crêpe et Incollables à 15 € pour l'enfant. C'est un bon choix si vos enfants aiment suivre un commentaire à leur rythme, chacun avec son casque, et si vous enchaînez avec la visite de la tour Eiffel ou du Trocadéro. Vous pouvez [réserver la croisière d'une heure au départ de la tour Eiffel](https://www.getyourguide.com/fr-fr/paris-l16/paris-croisiere-d-une-heure-sur-la-seine-au-depart-de-la-tour-eiffel-t193940/) à l'avance pour garantir votre départ, surtout le week-end et pendant les vacances scolaires.

Les Vedettes de Paris, au port de Suffren, proposent une croisière en famille animée par un guide spécialiste du jeune public, avec devinettes et anecdotes, et un diplôme de capitaine remis aux enfants à la boutique à la fin. Elle vise surtout les 6 à 13 ans, sur un bateau 100 % électrique, avec un à deux départs par jour selon la saison: il faut donc caler votre journée sur l'horaire proposé, contrairement aux croisières promenade classiques qui partent toute la journée. Le tarif est de 21 € à partir de 12 ans et 10 € de 4 à 11 ans, gratuit jusqu'à 3 ans. C'est la formule la plus pensée pour un enfant d'école primaire qui a besoin d'être acteur plutôt que spectateur.

## Au départ du pont de l'Alma: la souplesse des Bateaux-Mouches

Les Bateaux-Mouches embarquent au port de la Conférence, au pied du pont de l'Alma, rive droite. Leur atout pour les familles est la souplesse: le billet promenade est valable un an à compter de l'achat et utilisable au départ de votre choix, sans horaire imposé. Les départs sont fréquents, toutes les 30 à 45 minutes selon la saison et l'heure, en journée comme en soirée. En ligne, le billet coûte 17 € par adulte et 8 € par enfant jusqu'à 12 ans, gratuit avant 4 ans, contre 20 € et 10 € au tarif plein. La compagnie dispose aussi d'un parking sur place pour ses clients, ce qui peut dépanner si vous venez en voiture, même si les transports en commun restent plus simples dans ce quartier. Choisissez cette option si vous voulez décider de l'heure au dernier moment, par exemple après une sieste ou selon la météo.

## Au départ de l'île de la Cité: commentaire en direct et goûter

Les Vedettes du Pont Neuf partent du square du Vert-Galant, à la pointe de l'île de la Cité, près de Notre-Dame et du Louvre. C'est le départ le plus central si votre journée se passe dans le cœur historique. La croisière promenade d'une heure, commentée en direct en français et en anglais par un guide, coûte 15 € par adulte en ligne contre 17 € sur place, avec des tarifs réduits pour les enfants et la gratuité pour les plus petits. Les poussettes sont acceptées et les bateaux disposent d'espaces couverts en cas de pluie.

La même compagnie propose une croisière goûter, tous les après-midi selon la saison: 20 € par adulte et 15 € par enfant de 4 à 12 ans en ligne, panier goûter inclus pour chacun, avec mini-beignets, mini-muffin au chocolat et boisson chaude ou jus de fruit, à récupérer au bar avant l'embarquement. Attention en cas d'allergie: ces produits contiennent gluten, œuf et fruits à coque, et le muffin contient aussi soja, lait et sésame. Pour l'accès, les poussettes et fauteuils roulants pliables sont acceptés, mais les escaliers et les quais pavés rendent l'embarquement difficile avec un équipement lourd ou non pliable, comme une poussette double.

## Quelle heure choisir avec des enfants

En journée, la lumière est la meilleure pour repérer les monuments et prendre des photos, et les plus jeunes sont en forme. Le départ en fin d'après-midi ou au coucher du soleil est le plus demandé: réservez en ligne pour garantir l'horaire, surtout le week-end et pendant les vacances scolaires. Le soir, les monuments illuminés et la tour Eiffel qui scintille plaisent beaucoup aux enfants plus grands, à condition que l'heure du coucher le permette. En cas de pluie, la sortie reste possible grâce aux espaces couverts, mais la vue depuis la terrasse découverte perd de son intérêt; en cas de crue ou de tempête, un départ peut être modifié ou annulé.

## En résumé, selon votre famille

Avec un enfant de 12 ans, regardez d'abord les compagnies qui gardent le tarif enfant jusqu'à 12 ans inclus, Bateaux-Mouches et Vedettes du Pont Neuf. Avec un enfant de 6 à 11 ans qui aime les jeux et les défis, la croisière en famille des Vedettes de Paris et son diplôme de capitaine valent le supplément, si l'horaire vous convient. Si vous visitez la tour Eiffel le même jour et préférez un audioguide, Bateaux Parisiens est le plus simple. Et si votre journée se passe autour de Notre-Dame et du Louvre, partez de l'île de la Cité, en version classique ou goûter selon l'heure et l'appétit des enfants.

## Dormir près des quais si vous restez le week-end

Si la croisière s'intègre à un week-end à Paris, dormir dans le 15e arrondissement garde la tour Eiffel et les quais à portée de métro sans traverser la ville avec les enfants le soir. L'[Art Hotel Eiffel](https://www.expedia.fr/Paris-Hotel-Art-Hotel-Eiffel.h5924800.Description-Hotel), boulevard de Grenelle face au métro La Motte-Picquet-Grenelle, propose une chambre familiale composée de deux chambres adjacentes pour quatre personnes, pratique avec des enfants d'âges différents, ainsi que des chambres triples. Vérifiez les disponibilités et les conditions d'annulation selon vos dates avant de réserver.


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
