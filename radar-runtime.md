# Radar Fam Space - Phase 2/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 2/3

Tu es journaliste web et responsable du parcours lecteur. Le candidat validé de phase 1 est fourni intégralement plus bas. Pour un refresh, l'article source exact est fourni intégralement plus bas.

Un refresh utilise l'ancien article comme référence interne, mais le résultat doit se lire comme un article actuel et autonome. Toute information encore vraie et utile doit rester, notamment prix décisionnels, durées, réservation, âge/taille, accessibilité, accès, contraintes, services bébé/enfants, repas et autres détails pratiques; une information fausse, périmée ou réellement redondante peut être retirée.

Suis le diagnostic éditorial du brief:
- `rank_loss`: réponds mieux aux intentions réellement en recul;
- `coverage_loss`: améliore la couverture utile sans présenter cela comme une perte de ranking;
- `uncertain`: applique uniquement la raison éditoriale indépendante vérifiée;
- `needs_query_check`: les recherches Google n'ont pas été diagnostiquées; applique uniquement la lacune éditoriale indépendante vérifiée, sans présenter la baisse d'impressions comme une perte de classement;
- opportunity: construis l'article autour de la décision choisie en phase 1. Le titre, le sous-titre et le résumé de phase 1 sont des formulations de travail: réévalue-les à partir de l'article final au lieu de reprendre mécaniquement la formulation de la décision.

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Dans le frontmatter de l'article, `sources` est **une liste d'objets** avec `title` et `url` (et éventuellement `accessedAt` au format YYYY-MM-DD), jamais une liste d'URL seules. Ne pas confondre avec `radarReview.sources` de la phase 3, qui contient uniquement des URL. Aucun H1, tableau Markdown ou section Sources.

Sélectionne l'information au lieu de l'épuiser. Une information importante doit normalement apparaître une seule fois: l'introduction, les sections et la fin ne doivent pas redire la même chose. Une conclusion n'est pas obligatoire si elle ne fait que résumer. La structure doit découler du sujet et il n'existe aucun objectif de longueur; arrête-toi lorsque le sujet est traité complètement, sans remplissage.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière"
subtitle: Parcours lumineux, horaires, dates et budget pour choisir sa sortie
summary: Du 21 novembre 2026 au 3 janvier 2027, découvrez gratuitement les lanternes, le Vieux-Laval illuminé et le Bal du Château-Neuf. Marchés, grande roue et croisières complètent la sortie selon votre budget.
category: evenements
location:
  city: Laval
  department: Mayenne
  region: Pays de la Loire
image:
  src: /images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere.webp
  alt: Illuminations des Lumières de Laval 2025 sur le pont Aristide-Briand à la nuit tombée
sources:
  - title: Laval Agglomération - Installations lumineuses 2026
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262
  - title: Laval Agglomération - Le Grand Bal de Noël
    url: https://www.agglo-laval.fr/autres/actualites/le-grand-bal-de-noel-invite-la-ville-a-entrer-dans-la-danse-14261
  - title: Laval Agglomération - Marchés de Noël
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/les-marches-de-noel-14263
  - title: Laval Tourisme - Lumières de Laval 2026
    url: https://www.laval-tourisme.com/sortez-vibrez/le-plein-d-evenements/les-lumieres-de-laval/
  - title: Laval Tourisme - Croisière des Lumières 2026
    url: https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/
  - title: Laval Agglomération - Réseau TUL
    url: https://www.agglo-laval.fr/utile-au-quotidien/transports-et-mobilites/tul
  - title: Ville de Laval - Programme des Lumières 2026
    url: https://www.laval.fr/fileadmin/Galeries_photos_et_videos/Actualit%C3%A9_Agenda/2026/EVENEMENTS/LUMIERES_DE_LAVAL_2026/Lumieres_de_Laval_2026_-_tout_un_programme.pdf
  - title: Ville de Laval - Lumières de Laval 2026
    url: https://www.laval.fr/lumieres-de-laval
  - title: Ville de Laval - Croisières et dîners sur la Mayenne
    url: https://www.laval.fr/autre/actualites/croisieres-et-diners-sur-la-mayenne-14267
  - title: Bouger en Mayenne - Les Lumières de Laval 2026
    url: https://www.bouger-en-mayenne.com/fiche/les-lumi-res-de-laval-2026-96276.html
  - title: Laval Tourisme - Conditions de réservation de la croisière
    url: https://boutique.laval-tourisme.com/event-type/croisiere-des-lumieres-2026-104
  - title: TUL - Navette centre-ville
    url: https://www.tul-laval.com/services/navette-centre-ville
  - title: Hôtel Marin - Appartements
    url: https://www.marin-hotel.fr/fr/les-appartements-laval-proche-de-la-gare
  - title: Laval Tourisme - Les Lumières de Laval, le bal de Noël
    url: https://www.laval-tourisme.com/offres/les-lumieres-de-laval-le-bal-de-noel-laval-fr-6059570/
eventEndsAt: 2027-01-10
reviewAt: 2026-12-18
topic:
  key: evenements|laval|lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere|2026
  keywords:
    - Lumières de Laval 2026
    - Noël Laval 2026 famille
    - marchés de Noël Laval 2026
    - grande roue Laval enfants
    - croisière Lumières Laval tarif
slug: lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere
status: published
publishedAt: 2026-10-30T09:27:15.012Z
updatedAt: 2026-11-27T11:45:03.596Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Laval
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/index.md
  targetSha: 049e92cfd85c314117f8b97baf7c8ef2f3ed4b1a
  targetUrl: /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/
  decision: Choisir quoi faire encore aux Lumières de Laval entre le 26 décembre et le 10 janvier, après la fin des marchés, sans se déplacer pour un rendez-vous déjà terminé
  affiliationPotential: "Hébergement Booking.com existant à conserver et revérifier: Hôtel et Apparts Marin à Laval, près de la gare"
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-02
    peakEnd: 2026-12-08
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 70
    recentImpressions: 304
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Lumières de Laval 2026
      - Noël Laval 2026 famille
      - marchés de Noël Laval 2026
      - grande roue Laval enfants
      - croisière Lumières Laval tarif
---

## Mission retenue
Refresh des Lumières de Laval recentré sur la fin de saison: illuminations jusqu'au 3 janvier 2027, grande roue jusqu'au 10 janvier, dernières croisières promenade. Signal Search Console en forte hausse récente, cause non établie; la lacune ci-dessous est indépendante et vérifiée sur les sources officielles le 24 décembre 2026.

## Pourquoi cette mission
L'article, mis à jour le 27 novembre, présente encore comme à venir les trois marchés de Noël, terminés le 13 décembre, les dîners-croisières, terminés les 17 et 19 décembre, et un budget construit sur le samedi 12 décembre. Une famille qui le lit pendant les vacances peut se déplacer pour un marché qui n'existe plus. La date de révision du 18 décembre est passée. Le refresh sert la période qui reste, sans changer l'angle famille.

## Décision du lecteur
Savoir, pour chaque jour restant, ce qui est encore ouvert: promenade gratuite, Bal du Château-Neuf, grande roue, croisière, et à quelle heure venir avec des enfants selon leur âge et le budget.

## Faits à traiter
- Retirer des conseils à venir les trois marchés (25-29 novembre, 4-6 et 9-13 décembre) et les dîners-croisières (jusqu'aux 17 et 19 décembre): les signaler brièvement comme terminés si c'est utile, sans garder leurs horaires détaillés ni le budget du 12 décembre.
- Illuminations jusqu'au 3 janvier 2027: 17 h 30 à 22 h du dimanche au mercredi, jusqu'à minuit du jeudi au samedi, selon la Ville. Distinguer le Bal du Château-Neuf, place de la Trémoille, dont la fiche officielle de Laval Tourisme donne des horaires différents: 18 h à 22 h du dimanche au mercredi, 18 h à minuit du jeudi au samedi, et 17 h à 2 h les nuits des 24 et 31 décembre. L'article confond aujourd'hui ces horaires et présente la prolongation comme non confirmée.
- Croisière promenade: la fiche officielle Laval Tourisme annonce du mercredi au dimanche jusqu'au 30 décembre, sauf 24 et 25 décembre, de 16 h 45 à 18 h, 12 €, gratuit avant 2 ans. Il reste donc les 26, 27 et 30 décembre. Embarquement 25 quai André-Pinçon, arrivée 15 minutes avant. Vérifier sur la boutique officielle les places et la réservation réellement proposées pour ces trois dates, le programme municipal annonçant une réservation dix jours à l'avance: ne promettre aucune place non confirmée. Billets non repris ni échangés, météo et minimum de participants à préserver.
- Vérifier sur une fiche officielle le « Duel d'illuminés », visite guidée absente de l'article, annoncée le 26 décembre dans l'agenda de Laval Tourisme et le 2 janvier par des sources secondaires, de 18 h 30 à 20 h: ne l'ajouter qu'avec tarif, âge conseillé et réservation confirmés par l'organisateur, sinon l'omettre.
- Grande roue square de Boston jusqu'au 10 janvier: horaires de vacances scolaires 11 h-23 h, jusqu'à minuit vendredi et samedi, 6 € adulte, 4 € avant 10 ans, gratuit avant 2 ans, moins de 10 ans accompagnés, cabine PMR. Vérifier spécifiquement l'ouverture les 25 décembre et 1er janvier avant d'affirmer une ouverture quotidienne ces jours-là.
- Recalculer le budget famille sur une combinaison encore possible, par exemple croisière, roue et illuminations le 26, 27 ou 30 décembre. Préserver le parcours gratuit, les arrêts adaptés aux jeunes enfants, l'accès TUL et les conseils poussette, en revérifiant la gratuité des transports les mercredis, week-ends et jours fériés.

## Sources de départ
- Ville de Laval, Lumières de Laval, jusqu'au 3 janvier, grande roue jusqu'au 10 janvier: https://www.laval.fr/lumieres-de-laval
- Laval Tourisme, Le Bal du Château-Neuf, horaires distincts et nuits des 24 et 31 décembre: https://www.laval-tourisme.com/offres/le-bal-du-chateau-neuf-laval-fr-6890771/
- Laval Tourisme, Croisière des Lumières 2026, jours, horaire et tarif: https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/
- Ville de Laval, programme officiel des Lumières 2026, déjà en sources de l'article: https://www.laval.fr/fileadmin/Galeries_photos_et_videos/Actualit%C3%A9_Agenda/2026/EVENEMENTS/LUMIERES_DE_LAVAL_2026/Lumieres_de_Laval_2026_-_tout_un_programme.pdf

## Affiliation
Conserver l'hébergement Booking.com existant, Hôtel et Apparts Marin, 102 avenue Robert Buron à Laval, face à la gare: identité confirmée par la recherche web le 24 décembre 2026, appartements prévus pour 2 personnes avec kitchenette, lit bébé selon le type de chambre et aucun lit d'appoint ajouté. Revérifier la fiche Booking exacte, la capacité réelle pour une famille et les conditions du lit bébé avant de décrire l'offre; tarifs, disponibilités et annulation à vérifier à la réservation, sans prix daté affirmé. Ne pas ajouter de lien de réservation officiel concurrent pour la croisière dans le corps.

## Continuations internes
- L'itinéraire Mayenne en trois jours déjà lié prend le relais pour prolonger le séjour; ne pas le redévelopper ici.
- Ne pas créer de nouvel article marchés de Noël de Laval: ce refresh corrige la page existante pour la fin de saison.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/index.md

---
title: "Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière"
subtitle: Parcours lumineux, horaires, dates et budget pour choisir sa sortie
summary: Du 21 novembre 2026 au 3 janvier 2027, découvrez gratuitement les lanternes, le Vieux-Laval illuminé et le Bal du Château-Neuf. Marchés, grande roue et croisières complètent la sortie selon votre budget.
category: evenements
location:
  city: Laval
  department: Mayenne
  region: Pays de la Loire
image:
  src: /images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere.webp
  alt: Illuminations des Lumières de Laval 2025 sur le pont Aristide-Briand à la nuit tombée
sources:
  - title: Laval Agglomération - Installations lumineuses 2026
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262
  - title: Laval Agglomération - Le Grand Bal de Noël
    url: https://www.agglo-laval.fr/autres/actualites/le-grand-bal-de-noel-invite-la-ville-a-entrer-dans-la-danse-14261
  - title: Laval Agglomération - Marchés de Noël
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/les-marches-de-noel-14263
  - title: Laval Tourisme - Lumières de Laval 2026
    url: https://www.laval-tourisme.com/sortez-vibrez/le-plein-d-evenements/les-lumieres-de-laval/
  - title: Laval Tourisme - Croisière des Lumières 2026
    url: https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/
  - title: Laval Agglomération - Réseau TUL
    url: https://www.agglo-laval.fr/utile-au-quotidien/transports-et-mobilites/tul
  - title: Ville de Laval - Programme des Lumières 2026
    url: https://www.laval.fr/fileadmin/Galeries_photos_et_videos/Actualit%C3%A9_Agenda/2026/EVENEMENTS/LUMIERES_DE_LAVAL_2026/Lumieres_de_Laval_2026_-_tout_un_programme.pdf
  - title: Ville de Laval - Lumières de Laval 2026
    url: https://www.laval.fr/lumieres-de-laval
  - title: Ville de Laval - Croisières et dîners sur la Mayenne
    url: https://www.laval.fr/autre/actualites/croisieres-et-diners-sur-la-mayenne-14267
  - title: Bouger en Mayenne - Les Lumières de Laval 2026
    url: https://www.bouger-en-mayenne.com/fiche/les-lumi-res-de-laval-2026-96276.html
  - title: Laval Tourisme - Conditions de réservation de la croisière
    url: https://boutique.laval-tourisme.com/event-type/croisiere-des-lumieres-2026-104
  - title: TUL - Navette centre-ville
    url: https://www.tul-laval.com/services/navette-centre-ville
  - title: Hôtel Marin - Appartements
    url: https://www.marin-hotel.fr/fr/les-appartements-laval-proche-de-la-gare
  - title: Laval Tourisme - Les Lumières de Laval, le bal de Noël
    url: https://www.laval-tourisme.com/offres/les-lumieres-de-laval-le-bal-de-noel-laval-fr-6059570/
eventEndsAt: 2027-01-10
reviewAt: 2026-12-18
topic:
  key: evenements|laval|lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere|2026
  keywords:
    - Lumières de Laval 2026
    - Noël Laval 2026 famille
    - marchés de Noël Laval 2026
    - grande roue Laval enfants
    - croisière Lumières Laval tarif
slug: lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere
status: published
publishedAt: 2026-10-30T09:27:15.012Z
updatedAt: 2026-11-27T11:45:03.596Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Laval
---

Les **Lumières de Laval 2026** se déroulent du **21 novembre 2026 au 3 janvier 2027** sur le thème du « Grand Bal de Noël ». Pour profiter de la fête avec les enfants, **la promenade entre les décors lumineux ne nécessite aucun billet**. La grande roue reste installée jusqu'au **10 janvier 2027**; marchés et croisières ont leurs propres dates.

## Où voir gratuitement les illuminations avec les enfants ?

La [Ville de Laval présente les installations du parcours](https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262). Pour une balade familiale, voici les principaux arrêts à choisir selon le temps et l'envie des enfants:

- **Place du 11-Novembre:** les *lanternes fantastiques* forment un jardin de contes avec animaux géants, papillons, fleurs et champignons lumineux.
- **Grande Rue, dans le Vieux-Laval:** lustres, robes et miroirs composent un grand bal d'hiver.
- **Rue des Orfèvres:** ballons et éclairages multicolores rappellent un bal populaire.
- **Rue du Pin-Doré:** des sphères irisées suspendues créent le *Bal des bulles*.
- **Pont Aristide-Briand:** une voûte de guirlandes et de lustres lumineux habille le passage au-dessus de la Mayenne.
- **Esplanade du Château-Neuf, place de la Trémoille:** boule à facettes géante, bonshommes de neige lumineux et jukebox interactif pour choisir la musique.

Il n'est pas nécessaire de parcourir tous ces lieux: pour de jeunes enfants, les lanternes et le Château-Neuf constituent déjà deux haltes marquantes.

**Horaires:** la Ville annonce un allumage à **17 h 30**, notamment sur le pont Aristide-Briand et au Château-Neuf, jusqu'à **22 h du dimanche au mercredi** et **minuit du jeudi au samedi**. L'office de tourisme mentionne un début des illuminations dès 17 h sans distinguer les lieux. Pour les lanternes, prévoyez la tombée de la nuit. L'agenda Bouger en Mayenne annonce une prolongation de 17 h à 2 h les nuits des 24 et 31 décembre, non précisée dans le programme municipal: confirmez ces horaires particuliers auprès de la Ville.

Avec de jeunes enfants, privilégiez le début de soirée pour éviter une sortie trop tardive.

## Les trois marchés de Noël: dates et horaires

<!-- article-image-body:01 -->

![Place du 11-Novembre à Laval après son réaménagement, lieu des marchés de Noël](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-01.webp)

*Photo: [Onca53](https://commons.wikimedia.org/wiki/File:Place_du_11-Novembre_(2026)_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

- **25 au 29 novembre, place du 11-Novembre:** premier marché de Noël, avec 19 exposants.
- **4 au 6 décembre, place du 11-Novembre:** marché des Lumières, avec une trentaine d'artisans-créateurs.
- **9 au 13 décembre, square de Boston:** second marché de Noël, avec environ 50 exposants, près de la grande roue.

Les deux marchés de Noël (25-29 novembre et 9-13 décembre) annoncent les mêmes horaires: **11 h-20 h le mercredi et le jeudi**, **11 h-23 h le vendredi et le samedi**, puis **10 h-20 h le dimanche**.

Le marché des créateurs ouvre **vendredi 4 décembre de 12 h à 22 h**, **samedi 5 de 9 h 30 à 22 h** et **dimanche 6 de 11 h à 20 h**.

Pour associer marché, roue et illuminations, les **5-6 décembre** ou les **12-13 décembre** sont de bons choix. Les 12 et 13 décembre, le marché se trouve directement à côté de la roue. **Les 7 et 8 décembre, aucun de ces trois marchés n'est annoncé**: les illuminations et la grande roue restent toutefois accessibles selon leurs horaires.

## Grande roue: tarifs et conditions pour les enfants

<!-- article-image-body:02 -->

![Kiosque du square de Boston à Laval, où est installée la grande roue de Noël](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-02.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_square_de_Boston_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La grande roue du **square de Boston** fonctionne du **21 novembre au 10 janvier**. Elle ouvre tous les jours:

- **Hors vacances scolaires:** de 14 h à 22 h du lundi au jeudi, de 14 h à minuit le vendredi, de 11 h à minuit le samedi et de 11 h à 22 h le dimanche.
- **Pendant les vacances scolaires:** 11 h-23 h, jusqu'à minuit les vendredis et samedis.

En cabine classique ou PMR, les tarifs annoncés sont de **6 € par adulte**, **4 € par enfant de moins de 10 ans** et **gratuit pour les moins de 2 ans**. Les moins de 10 ans doivent être accompagnés d'un adulte. Pour voir la ville illuminée depuis la roue, choisissez un créneau après 17 h 30.

La présence d'une cabine PMR est confirmée, mais les modalités concrètes d'embarquement sont à vérifier selon les besoins de la personne.

## Croisière des Lumières: horaires, prix et réservation

La croisière promenade sur le **Vallis Guidonis** part du **25 quai André-Pinçon**. Elle dure **1 h 15, de 16 h 45 à 18 h**, avec les commentaires du capitaine. Présentez-vous à **16 h 30**, devant le Cinéville: le programme municipal demande une arrivée quinze minutes avant le départ.

La période annoncée va du **25 novembre au 30 décembre**, mais les départs ne sont **pas quotidiens**. La [fiche de réservation de Laval Tourisme](https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/) détaille notamment les **27-28 novembre**, **2-3, 5-6, 9, 12-13, 16-17, 20, 23 et 26-27 décembre**. Tous les jours jusqu'au 30 décembre n'y sont pas encore détaillés. Les **24 et 25 décembre sont exclus**: contrôlez le départ effectivement proposé avant d'organiser la journée. Le programme municipal prévoit une réservation obligatoire dix jours à l'avance auprès de Laval Tourisme. Pour un départ plus proche, demandez à l'office si une réservation reste possible; le calendrier affiché ne garantit pas de places libres. La navigation dépend également d'une météo favorable et d'un minimum de 25 participants.

Le tarif est de **12 € par personne**, gratuit pour les **moins de 2 ans**. Les billets sont annoncés **non repris et non échangés**. Il faut donc choisir la date avec soin.

Ne confondez pas cette promenade avec les **dîners-croisières**, proposés à partir de **58 € par adulte et 30 € par enfant de moins de 12 ans**, ou les soirées musicales à **73 € et 37 €**: ce sont des prestations et des horaires différents.

## Quel budget pour une famille de quatre personnes ?

Pour **2 adultes et 2 enfants de 6 et 9 ans**, hors repas, achats au marché et transport:

- **Promenade dans les rues illuminées:** sans billet d'entrée pour la promenade.
- **Grande roue:** **20 €** pour les quatre.
- **Croisière promenade:** **48 €** pour les quatre.
- **Grande roue et croisière:** **68 €** au total.

Le **samedi 12 décembre** permet en principe de combiner le marché du square de Boston, la roue et un départ de croisière annoncé, **à condition qu'il reste des places**. Pour une sortie plus souple avec de jeunes enfants, la promenade et éventuellement la roue évitent l'horaire fixe du bateau.

## Accès, poussette et besoins des bébés

Le réseau **TUL** annonce la **gratuité des transports les mercredis, week-ends et jours fériés**. Sa navette gratuite de centre-ville circule du lundi au samedi, mais n'est pas annoncée le dimanche. Vérifiez les horaires du retour si vous restez après les illuminations. Pour les déplacements au-delà de Laval, consultez notre [guide pour se déplacer en Mayenne avec des enfants sans voiture](/articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/).

La foule peut compliquer la circulation avec une poussette aux heures les plus fréquentées. Pour le **bateau**, les conditions d'embarquement et de rangement d'une poussette, ainsi que l'accessibilité, doivent être confirmées auprès de l'organisateur. Aucun micro-ondes public ni espace à langer propre à l'événement n'a été confirmé: prévoyez une solution pour le repas et le change du bébé.

## Où dormir pour profiter des Lumières ?

<!-- article-image-body:03 -->

![Façade de la gare ferroviaire de Laval, près des hébergements du centre-ville](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-03.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_gare_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Pour une famille arrivant en train ou restant le week-end, l'[Hôtel et Apparts Marin à Laval](https://www.booking.com/hotel/fr/marin-laval.fr.html), près de la gare, propose des chambres et des appartements, dont certains avec cuisine. La fiche de réservation mentionne un lit bébé sur demande pour les 0 à 2 ans, mais comporte aussi une indication contradictoire sur sa disponibilité: faites confirmer cet équipement avant de réserver. Vérifiez la capacité du logement, le tarif et les conditions d'annulation pour vos dates.

Si vous prolongez votre séjour, notre [itinéraire de trois jours en Mayenne avec des enfants](/articles/voyages/mayenne-en-famille-pendant-3-jours-laval-sainte-suzanne-et-chateau-gontier/) propose aussi Sainte-Suzanne et Château-Gontier-sur-Mayenne.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/exposition-trafic-especes-laval-famille-2026/ | Trafic d’espèces à Laval: une enquête gratuite à vivre en famille | sorties | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/activites/cremieu-en-famille-balade-gratuite-dans-la-cite-medievale/ | Crémieu en famille: balade gratuite dans la cité médiévale | activites | Crémieu, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière | evenements | Laval, Mayenne, Pays de la Loire
- /articles/evenements/le-lait-a-la-loupe-a-laval-faut-il-reserver-avec-des-enfants/ | Le lait à la loupe à Laval: faut-il réserver avec des enfants? | evenements | Laval, Mayenne, Pays de la Loire
- /articles/voyages/mayenne-en-famille-pendant-3-jours-laval-sainte-suzanne-et-chateau-gontier/ | Mayenne en famille pendant 3 jours: Laval, Sainte-Suzanne et Château-Gontier | voyages | Laval, Mayenne, Pays de la Loire
- /articles/voyages/refuge-de-l-arche-en-famille-decouvrir-les-animaux-recueillis-et-preparer-sa-visite/ | Refuge de l’Arche en famille: découvrir les animaux recueillis et préparer sa visite | voyages | Château-Gontier-sur-Mayenne, Mayenne, Pays de la Loire
- /articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/ | Se déplacer en Mayenne avec des enfants sans voiture: bus, TAD et TER | vie-pratique | Mayenne, Pays de la Loire
- /articles/activites/grottes-de-saulges-en-famille-margot-ou-rochefort-selon-l-age/ | Grottes de Saulges en famille: découvrir Margot, Rochefort et le musée | activites | Thorigné-en-Charnie, Mayenne, Pays de la Loire
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- opportunity | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-10-30T09:27:15.122Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-13T07:36:29.975Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- opportunity | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-10-20T00:30:38.975Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
