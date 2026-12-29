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
title: "Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien"
subtitle: Des rendez-vous accessibles dès la naissance, à Nîmes et dans le département
summary: Découvrez les LAEP du Gard, leur fonctionnement, les horaires de plusieurs accueils à Nîmes et les ressources pour trouver un lieu près de chez vous.
slug: lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien
status: published
publishedAt: 2026-12-06T11:03:32+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Gard
  region: Occitanie
topic:
  key: parentalite|gard|lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien|2026
  keywords:
    - LAEP Gard
    - lieu accueil enfants parents Nîmes
    - parentalité Gard
    - Maison des Mistons
    - Grandir Ensemble
image:
  src: /images/articles/2026/12/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien.webp
  alt: Vue panoramique de Nîmes depuis la Tour Magne, dans le Gard, en 2017
sources:
  - title: "Caf: fonctionnement des lieux d'accueil enfants-parents"
    url: https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "EPE30: accueils enfants-parents à Nîmes"
    url: https://www.epe30.fr/lieu-accueil-enfants-parents-laep-gard-parentalite
  - title: "ARAP-Rubis: pôle familles"
    url: https://arap-rubis.org/pole-familles/
  - title: "ARAP-Rubis: adresse et contact de Mes'Anges"
    url: https://arap-rubis.org/lieu-daccueil-enfants-parents-mesanges/
  - title: "Ville de Nîmes: petite enfance et parentalité"
    url: https://www.nimes.fr/mon-quotidien/petite-enfance-0-3-ans/petite-enfance-et-parentalite/petite-enfance-et-parentalite-les-informations-pratiques
  - title: "Caf du Gard: annuaire départemental des LAEP"
    url: https://caf.fr/allocataires/caf-du-gard/offre-de-service/vie-personnelle/garder-mon-enfant
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/index.md
  targetSha: 57b843c1e3a28353e16c9f144708c0edf4821d35
  targetUrl: /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/
  decision: Trouver un lieu d'accueil enfants-parents près de chez soi dans tout le Gard, pas seulement à Nîmes, avec le bon jour, la bonne adresse et le bon contact avant de se déplacer
  affiliationPotential: "Aucune affiliation naturelle : accueils gratuits de soutien à la parentalité, sans billet, sans réservation et sans logique de déplacement ou d'hébergement"
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: uncertain
    basis: "Visibilité récente : 36 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-22
    peakEnd: 2026-12-24
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 36
    recentImpressions: 12
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.25
    focusQueries:
      - réunions familiales gard
      - laep (lieux d'accueil enfants parents)
      - accueil parent enfant
      - lieu accueil parent enfant
      - lieu d accueil parents enfants
---

## Mission retenue
Refresh de l'article sur les lieux d'accueil enfants-parents (LAEP) dans le Gard. Le titre promet tout le département, mais le corps ne détaille que trois dispositifs nîmois, puis renvoie les familles des autres communes vers une liste externe.

## Pourquoi cette mission
Candidat en chute rapide du snapshot du jour : 36 impressions du 22 au 24 décembre, puis 12 du 25 au 27 décembre, signal « uncertain » sans cause établie. La chute seule ne justifie rien. La lacune, elle, est indépendante et vérifiée : des LAEP actifs ailleurs dans le Gard ne sont pas du tout nommés dans l'article, alors que des guides officiels 2026 les décrivent déjà.

## Décision du lecteur
Savoir quel accueil existe près de sa commune, quel jour il ouvre, pour quel âge, et qui appeler pour confirmer avant de partir avec un enfant de moins de 6 ans.

## Faits à traiter
- Ajouter les accueils hors Nîmes vérifiés un par un auprès de leur gestionnaire ou de leur collectivité, en commençant par Alès et Beaucaire : le guide petite enfance 2026 d'Alès Agglomération décrit le LAEP Graines de Sésames à Alès, ouvert le vendredi après-midi et le samedi matin ; le guide 2026 de Beaucaire Terre d'Argence décrit le LAEP Babill'âge à Beaucaire, gratuit et sans inscription, le lundi matin et le jeudi après-midi hors vacances scolaires, avec des séances à Jonquières-Saint-Vincent certains vendredis.
- Explorer ensuite, seulement si leur source actuelle le confirme, les accueils listés par le réseau départemental à Anduze, Bagnols-sur-Cèze, Remoulins, Saint-Jean-du-Gard et dans le Pays d'Uzès ; écarter tout lieu dont les jours et horaires actuels restent invérifiables.
- Préserver tout le contenu nîmois existant, encore utile : Maison des Mistons, Grandir Ensemble, Mes'Anges, leurs adresses, créneaux et contacts, ainsi que la distinction entre LAEP, crèche et relais petite enfance.
- Garder en fin d'article le renvoi vers la liste départementale de la Caf du Gard et monenfant.fr pour les communes non détaillées.

## Sources de départ
- Alès Agglomération, Guide accueil petite enfance 2026 : https://www.espace-citoyens.net/alesagglo/espace-citoyens/App_Ressources/fichiers_mairie/documents/2026/guide-accueil-petite-enfance-2026.pdf
- Communauté de communes Beaucaire Terre d'Argence, Guide des structures d'accueil 2026 : http://www.laterredargence.fr/wp-content/uploads/2026/03/Guide-structures-daccueil-2026-1.pdf
- Conseil départemental du Gard, annuaire des structures, fiche Babill'âge, mise à jour le 23 décembre 2026 : https://www.gard.fr/information/annuaire-des-structures/babillage
- REAAP 30, Liste des LAEP du Gard (convention Caf et Conseil départemental) : https://www.reaap30.fr/wp-content/uploads/2022/11/Liste-des-LAEP-du-Gard.pdf
- EPE30, page des LAEP, déjà citée par l'article pour les accueils nîmois.

## Affiliation
Aucune. Sujet de service public gratuit et de proximité : n'ajouter ni hébergement, ni billet, ni offre partenaire.

## Continuations internes
- Aucun autre article Fam Space du catalogue fourni ne couvre la petite enfance à Alès ou à Beaucaire : pas de doublon à fusionner, l'enrichissement reste dans cet article.
- Conserver le maillage existant vers les articles LAEP des départements voisins seulement s'il aide une famille limitrophe, sans redévelopper leur contenu ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/index.md

---
title: "Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien"
subtitle: Des rendez-vous accessibles dès la naissance, à Nîmes et dans le département
summary: Découvrez les LAEP du Gard, leur fonctionnement, les horaires de plusieurs accueils à Nîmes et les ressources pour trouver un lieu près de chez vous.
slug: lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien
status: published
publishedAt: 2026-12-06T11:03:32+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Gard
  region: Occitanie
topic:
  key: parentalite|gard|lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien|2026
  keywords:
    - LAEP Gard
    - lieu accueil enfants parents Nîmes
    - parentalité Gard
    - Maison des Mistons
    - Grandir Ensemble
image:
  src: "/images/articles/2026/12/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien.webp"
  alt: "Vue panoramique de Nîmes depuis la Tour Magne, dans le Gard, en 2017"
sources:
  - title: "Caf: fonctionnement des lieux d'accueil enfants-parents"
    url: https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "EPE30: accueils enfants-parents à Nîmes"
    url: https://www.epe30.fr/lieu-accueil-enfants-parents-laep-gard-parentalite
  - title: "ARAP-Rubis: pôle familles"
    url: https://arap-rubis.org/pole-familles/
  - title: "ARAP-Rubis: adresse et contact de Mes'Anges"
    url: https://arap-rubis.org/lieu-daccueil-enfants-parents-mesanges/
  - title: "Ville de Nîmes: petite enfance et parentalité"
    url: https://www.nimes.fr/mon-quotidien/petite-enfance-0-3-ans/petite-enfance-et-parentalite/petite-enfance-et-parentalite-les-informations-pratiques
  - title: "Caf du Gard: annuaire départemental des LAEP"
    url: https://caf.fr/allocataires/caf-du-gard/offre-de-service/vie-personnelle/garder-mon-enfant
---
<!-- article-image-credit -->
*Photo: [Pierre Weyl](https://commons.wikimedia.org/wiki/File:Vue_de_N%C3%AEmes_depuis_La_Tour_Magne.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Lorsque les journées avec un bébé ou un jeune enfant se ressemblent, les lieux d'accueil enfants-parents (LAEP) offrent une occasion de sortir de chez soi, de jouer ensemble et de rencontrer d'autres familles. Dans le Gard, ces espaces accueillent les petits accompagnés d'un adulte qu'ils connaissent. Nîmes dispose notamment de plusieurs rendez-vous répartis entre le centre-ville et les quartiers.

## Comment se déroule une première visite?

Un LAEP n'est ni une garderie ni un cours d'éveil. Votre enfant choisit ses jeux, observe les autres ou reste près de vous le temps de prendre confiance. Vous pouvez jouer avec lui, discuter avec les autres adultes ou simplement profiter du moment. Des professionnels ou bénévoles formés sont disponibles pour écouter les familles et faciliter les échanges.

Selon la [Caf](https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), ces espaces sont destinés aux enfants de moins de six ans, accompagnés notamment d'un parent ou d'un grand-parent. La fréquentation est volontaire et anonyme, sans inscription préalable. L'accès est généralement gratuit, même si certains lieux peuvent demander une petite participation.

Vous n'avez pas besoin de préparer une activité ni de venir avec une question particulière. L'accompagnant reste avec l'enfant pendant toute la visite, et la famille choisit combien de temps elle souhaite rester dans la plage d'ouverture. Les échanges se déroulent dans un cadre confidentiel.

## Trois dispositifs d'accueil à Nîmes

### La Maison des Mistons: plusieurs quartiers et créneaux

L'École des parents et des éducateurs du Gard (EPE30) propose trois adresses. L'accueil est gratuit, sans inscription, et accessible également aux futurs parents.

- Chez la Laitière, 61 rue Pierre Sémard: lundi de 13 h 30 à 16 h 30 et jeudi de 9 h à 12 h.
- Au cœur d'Amelite, 54 rue Porte de France: mardi de 9 h à 12 h et de 13 h 30 à 16 h 30.
- Résidence Les Amelliers, 2 rue Clément Marot, au Mas de Mingue: lundi de 9 h à 12 h et jeudi de 13 h 30 à 16 h 30.

Ces accueils restent habituellement accessibles pendant les vacances scolaires, sauf entre Noël et le Nouvel An, les jours fériés et les trois premières semaines d'août.

### Grandir Ensemble: explorer par le mouvement

Ce rendez-vous privilégie la motricité libre. Un bébé peut explorer les mouvements qu'il maîtrise déjà, tandis que son parent observe ses découvertes sans lui imposer un exercice.

Deux accueils ont lieu le jeudi: au centre social Simone Veil, 4 place Pythagore à Valdegour, de 9 h 15 à 11 h 15; puis à l'Agora de Vinci, place Léonard de Vinci à Pissevin, de 14 h 15 à 16 h 15. Un mercredi par mois, un accueil est également proposé au Carré d'Art, selon le calendrier de l'association.

Grandir Ensemble ferme pendant les vacances scolaires. Retrouvez les calendriers et contacts des deux dispositifs sur la [page des LAEP de l'EPE30](https://www.epe30.fr/lieu-accueil-enfants-parents-laep-gard-parentalite). Les horaires retenus ici sont ceux du gestionnaire, qui diffèrent sur certains créneaux de l'annuaire municipal. En cas de doute, contactez la Maison des Mistons au 07 67 21 64 87 ou Grandir Ensemble au 07 49 57 22 27.

### Mes'Anges: une possibilité du mercredi au vendredi

Le [pôle familles d'ARAP-Rubis](https://arap-rubis.org/pole-familles/) accueille les jeunes enfants avec leur accompagnant dans un espace gratuit, sans adhésion et anonyme. Il accueille les enfants de moins de six ans du mercredi au vendredi, de 10 h à 13 h et de 15 h à 18 h.

Le lieu se trouve au 23 rue de Beaucaire. Les fermetures pendant les vacances scolaires ne sont pas précisées dans les informations consultées: avant une visite pendant les fêtes, renseignez-vous au 04 11 83 59 18, indiqué dans la [présentation du lieu par l'association](https://arap-rubis.org/lieu-daccueil-enfants-parents-mesanges/).

## LAEP, crèche ou relais petite enfance: vers qui se tourner?

Si vous cherchez une solution pour faire garder votre enfant pendant votre travail, le LAEP ne répond pas à ce besoin. Une crèche ou une assistante maternelle permet de confier l'enfant à un professionnel. Le relais petite enfance (RPE), lui, aide notamment à rechercher un mode de garde et à comprendre les démarches liées à l'emploi d'une assistante maternelle.

Le LAEP répond à une autre envie: partager un moment avec son enfant hors du domicile, rencontrer d'autres adultes ou parler des difficultés ordinaires de la parentalité. Les accueillants peuvent aussi orienter les familles vers des services adaptés à leurs besoins.

La [Ville de Nîmes présente les différents services de petite enfance et de parentalité](https://www.nimes.fr/mon-quotidien/petite-enfance-0-3-ans/petite-enfance-et-parentalite/petite-enfance-et-parentalite-les-informations-pratiques), avec les coordonnées d'autres structures locales.

## Trouver un accueil ailleurs dans le Gard

Si vous habitez en dehors de Nîmes, commencez par la [liste départementale des LAEP publiée par la Caf du Gard](https://caf.fr/allocataires/caf-du-gard/offre-de-service/vie-personnelle/garder-mon-enfant), accessible dans la rubrique consacrée aux lieux d'accueil enfants-parents. Vous pouvez également utiliser le moteur de recherche Monenfant.fr accessible depuis cette page pour repérer les structures proches de votre commune.

Avant de vous déplacer, consultez le calendrier du gestionnaire, particulièrement pendant les vacances scolaires. Si votre enfant a des besoins particuliers ou si vous souhaitez vérifier l'accessibilité des locaux, contactez l'équipe pour préparer votre venue.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/parents-en-deux-sevres-ou-trouver-une-ecoute-et-un-accompagnement/ | Parents en Deux-Sèvres: où trouver une écoute et un accompagnement ? | parentalite | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/ | LAEP: découvrir un lieu d’accueil enfants-parents près de chez soi | parentalite
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/bons-plans/musees-et-bibliotheques-gratuits-a-nimes-ce-que-les-familles-paient-vraiment/ | Musées et bibliothèques gratuits à Nîmes: ce que les familles paient vraiment | bons-plans | Nîmes, Gard, Occitanie
- /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/ | Musée de la Romanité à Nîmes en famille: œuvres, billets et accès | voyages | Nîmes, Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/activites/seaquarium-du-grau-du-roi-en-famille-decouvrir-la-vie-marine-hors-saison/ | Seaquarium du Grau-du-Roi en famille: découvrir la vie marine hors saison | activites | Le Grau-du-Roi, Gard, Occitanie
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/maison/maison-trop-chaude-dans-le-gard-garder-les-chambres-des-enfants-plus-fraiches/ | Maison trop chaude dans le Gard: garder les chambres des enfants plus fraîches | maison | Gard, Occitanie
- /articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/ | Visiter le Gard sans voiture avec des enfants: les trajets qui fonctionnent | vie-pratique | Gard, Occitanie
- /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | Toussaint 2026 au Seaquarium: dates des jeux, âges et billets en famille | evenements | Le Grau-du-Roi, Gard, Occitanie
- /articles/activites/grotte-de-trabuc-en-famille-les-100-000-soldats-tarifs-et-visites/ | Grotte de Trabuc en famille: les 100 000 soldats, tarifs et visites | activites | Mialet, Gard, Occitanie
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France

### Historique Radar lié

- refresh | /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | 2026-12-28T19:22:20.290Z
- refresh | /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | 2026-12-27T03:22:12.862Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T17:24:32.028Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T14:23:18.771Z
- refresh | /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/ | 2026-12-17T16:36:49.611Z
- refresh | /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | 2026-12-13T19:36:13.273Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- opportunity | /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | 2026-10-15T12:38:21.556Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | 2026-10-10T17:38:43.806Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
