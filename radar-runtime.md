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
title: "Spectacles pour enfants à Nantes: vacances de février et mars 2027"
subtitle: Marionnettes dès 2 ans, théâtre et contes musicaux pendant les vacances d’hiver
summary: "Six spectacles jeune public à Nantes autour des vacances d’hiver 2027: âges, séances et tarifs pour choisir en famille jusqu’au 7 mars."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: 2026-12-10T03:29:43.716Z
eventEndsAt: 2027-03-07
category: evenements
readingTime: 4
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: /images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp
  alt: La Compagnie du Café-Théâtre à Nantes
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
  - title: Théâtre de Jeanne - Tambouille et Cocotte
    url: https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/
  - title: Théâtre de Jeanne - Gabilolo à la ferme
    url: https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/
  - title: Théâtre de Jeanne - Un animal, des amis mots
    url: https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/
  - title: Théâtre de Jeanne - Agenda jeune public
    url: https://www.theatre-jeanne.com/spectacles/categorie/enfants/page/4/
  - title: Nantes Spectacles - L’Enfant Psy
    url: https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md
  targetSha: 8841c9ed5c08989f024a6f26b1c013a5b732acc4
  targetUrl: /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/
  decision: Choisir un spectacle à Nantes pendant les vacances d'hiver 2027 selon l'âge réel de chaque enfant, y compris un préadolescent, avec les séances encore réservables après la fin des vacances
  affiliationPotential: Hébergement Booking.com existant à Nantes à conserver et revérifier selon la procédure hébergement ; aucun billet partenaire vérifié pour ces spectacles, vérifier le lien Eventim présent dans le corps qui ne figure pas dans la liste des partenaires
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: needs_query_check
    basis: "Visibilité récente : 63 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 63
    recentImpressions: 14
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - spectacles enfants Nantes février 2027
      - vacances hiver Nantes
      - théâtre jeune public Nantes
---

## Mission retenue
Refresh de l'article des spectacles pour enfants à Nantes pendant les vacances d'hiver 2027 (zone B, cours terminés le 20 février, reprise le 8 mars 2027). L'article couvre bien les 2-10 ans au Théâtre de Jeanne et à La Compagnie du Café-Théâtre, mais il s'arrête au 7 mars et ne propose rien pour les préadolescents.

## Pourquoi cette mission
Signal Search Console : chute rapide, 63 impressions sur trois jours fin novembre puis 14 sur les trois derniers jours consolidés, cause non établie. La lacune est indépendante et vérifiée sur le site officiel du Théâtre de Jeanne : « Gabilolo à la ferme » est annoncé « VAC HIVER 2027 + prolongations », avec des séances récurrentes les mercredis et dimanches au-delà du 7 mars (récurrence affichée jusqu'en avril 2027), alors que l'article présente le 7 mars comme dernière séance et porte un eventEndsAt au 2027-03-07. Le même théâtre programme pendant les vacances d'hiver « Un ado peut en cacher un autre » (adultes/famille), absent de l'article : les familles avec un enfant de 10 ans et plus n'ont aucune option dans la sélection actuelle.

## Décision du lecteur
Savoir quel spectacle réserver selon l'âge de ses enfants, du tout-petit au préadolescent, et jusqu'à quand chaque spectacle reste réservable si les vacances sont déjà pleines.

## Faits à traiter
- Ajouter « Un ado peut en cacher un autre » au Théâtre de Jeanne : vérifier sur la fiche officielle les dates et horaires exacts pendant les vacances d'hiver 2027, l'âge conseillé, la durée et les tarifs avant d'écrire quoi que ce soit ; ne pas reprendre les dates des agendas tiers sans la fiche du théâtre.
- Corriger la fin de « Gabilolo à la ferme » : prolongations après le 7 mars 2027 (mercredis et dimanches selon la récurrence officielle), dernière date à confirmer sur la fiche officielle ; ajuster en conséquence le résumé, la mention « jusqu'au 7 mars » et l'eventEndsAt si la mécanique le permet.
- Pour les deux spectacles Roberdam à La Compagnie du Café-Théâtre, l'article dit encore « âge conseillé et durée restent à confirmer » : vérifier si la salle publie désormais ces informations (créneau 11 h-12 h vu dans l'agenda OpenAgenda de la salle) et ne les affirmer que si la source de la salle ou de la compagnie les établit ; sinon conserver la formulation prudente actuelle.
- Préserver ce qui fonctionne : dates et tarifs Théâtre de Jeanne déjà vérifiés (10 € de 18 mois à 11 ans, 12 € dès 12 ans), budgets famille calculés, distinction âge payant et âge conseillé, calendrier zone B sourcé Éducation nationale.
- Ne pas étendre la sélection à « Poucette » (27 janvier-7 février 2027), qui se termine avant les vacances et hors du périmètre de l'article.

## Sources de départ
- Théâtre de Jeanne, programmation et fiches officielles : https://www.theatre-jeanne.com (page d'accueil « Un ado peut en cacher un autre », VAC HIVER 2027 ; fiche Gabilolo et ses récurrences)
- Nantes Spectacles / La Compagnie du Café-Théâtre, fiches Roberdam déjà en sources de l'article
- Ministère de l'Éducation nationale, calendrier scolaire (déjà en source)

## Affiliation
Conserver l'hébergement Booking.com existant (Aparthotel Adagio Nantes Centre) et le revérifier selon la procédure hébergement du runtime, repli recherche web compris si l'accès direct est bloqué. Aucun partenaire billets vérifié pour ces spectacles : ne pas inventer d'offre. Le lien Eventim présent dans le corps pour « Un animal, des amis mots » ne figure pas dans la liste des partenaires : vérifier son statut et le traiter selon les règles partenaires, sans lien concurrent dans le corps.

## Continuations internes
- Le guide du musée Dobrée déjà lié en fin d'article reste le relais visite ; ne pas le redévelopper.
- Si les prolongations Gabilolo dépassent nettement les vacances, signaler dans le brief de phase suivante si un article spectacles de printemps distinct serait plus juste que d'étirer celui-ci, sans le créer dans ce refresh.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md

---
title: "Spectacles pour enfants à Nantes: vacances de février et mars 2027"
subtitle: Marionnettes dès 2 ans, théâtre et contes musicaux pendant les vacances d’hiver
summary: "Six spectacles jeune public à Nantes autour des vacances d’hiver 2027: âges, séances et tarifs pour choisir en famille jusqu’au 7 mars."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: 2026-12-10T03:29:43.716Z
eventEndsAt: 2027-03-07
category: evenements
readingTime: 4
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: /images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp
  alt: La Compagnie du Café-Théâtre à Nantes
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
  - title: Théâtre de Jeanne - Tambouille et Cocotte
    url: https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/
  - title: Théâtre de Jeanne - Gabilolo à la ferme
    url: https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/
  - title: Théâtre de Jeanne - Un animal, des amis mots
    url: https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/
  - title: Théâtre de Jeanne - Agenda jeune public
    url: https://www.theatre-jeanne.com/spectacles/categorie/enfants/page/4/
  - title: Nantes Spectacles - L’Enfant Psy
    url: https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
---

<!-- article-image-credit -->
*Photo: [Lacompagnie44](https://commons.wikimedia.org/wiki/File:La_Compagnie_du_Caf%C3%A9-Th%C3%A9%C3%A2tre.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nantes, les vacances d'hiver 2027 permettent de choisir entre marionnettes dès 2 ans, théâtre et spectacles musicaux. Voici une sélection pour les deux semaines de congés, avec un concert supplémentaire avant les vacances.

L'académie de Nantes appartient à la zone B: selon le [calendrier scolaire officiel](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les cours se terminent le samedi 20 février et reprennent le lundi 8 mars 2027. Les enfants qui n'ont pas classe le samedi sont en vacances dès le vendredi soir.

## Dès 2 ans: deux spectacles pendant les vacances

Au Théâtre de Jeanne, [Tambouille & Cocotte](https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/) associe magie, mime et marionnettes sans paroles pendant environ 45 minutes. Les séances ont lieu du lundi 22 au vendredi 26 février à 11 h.

Pour la deuxième semaine, [Gabilolo à la ferme](https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/) propose une comédie musicale interactive de 50 minutes environ, conseillée de 2 à 8 ans:

- Dimanches 28 février et 7 mars à 15 h.
- Lundi 1er et vendredi 5 mars à 14 h 30.
- Du mardi 2 au jeudi 4 mars à 14 h 30 et 16 h.
- Samedi 6 mars à 16 h.

Pour ces deux spectacles et Le Petit Prince, comptez 10 € de 18 mois à 11 ans et 12 € dès 12 ans, hors frais de réservation, soit 44 € pour deux adultes et deux enfants de moins de 12 ans.

## Dès 5 ans: Le Petit Prince au Théâtre de Jeanne

Cette adaptation du récit de Saint-Exupéry associe comédiens et grandes marionnettes. Le format d'environ 50 minutes permet de découvrir les personnages et les rencontres du héros sans devoir connaître le livre.

Le théâtre annonce les séances suivantes:

- Vendredi 19 février à 14h (avant les vacances).
- Samedis 20 et 27 février à 16h.
- Dimanche 21 février à 15h.
- Lundi 22 et vendredi 26 février à 14h30.
- Du mardi 23 au jeudi 25 février à 14h30 et 16h.

Les mêmes tarifs s'appliquent. Attention: l'âge auquel une place devient payante ne correspond pas à l'âge conseillé pour apprécier le spectacle.

La salle se trouve au 5 rue des Salorges. Les horaires, les tarifs et la réservation sont accessibles sur la [fiche du Petit Prince au Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/). Pour venir avec un enfant de moins de 18 mois, contactez préalablement le théâtre au 06 99 10 76 05.

## Une sortie musicale en matinée: Les émotions de la planète

Roberdam propose un spectacle chanté à deux voix autour des relations entre les humains et leur environnement. C'est une autre façon d'aborder l'écologie avec les enfants, en passant par les émotions plutôt que par une leçon.

Les représentations ont lieu les vendredi 26 et samedi 27 février à 11h, à La Compagnie du Café-Théâtre, au 6 rue des Carmélites. Cette salle de 95 places se situe dans le centre de Nantes, près des arrêts de tramway Bouffay et Duchesse Anne.

Les billets sont annoncés à 10 € pour les enfants et 15 € pour les adultes, soit 50 € hors frais pour deux adultes et deux enfants. Avec les 2 € de frais de billet électronique par place, le total en ligne est de 58 €. L'âge conseillé et la durée restent à confirmer auprès de la salle, notamment pour un enfant de maternelle. La [fiche du spectacle de Roberdam](https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/) donne accès à la billetterie.

Autre proposition de Roberdam dans la même salle: [L’Enfant Psy](https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/), du 23 au 25 février à 11 h, aborde les émotions et les conflits du quotidien à travers une histoire située dans une école. La salle affiche 10 € enfant et 12 € adulte, plus 2 € de frais électroniques par place, soit 52 € en ligne pour deux adultes et deux enfants. Demandez à la salle l’âge conseillé et la durée avant de réserver.

## Dès 3 ans: un concert avant les vacances nantaises

Si votre enfant préfère les chansons aux histoires parlées, Un animal, des amis mots, de Laurent Deschamps, mêle différents styles musicaux à une aventure dans une ferme. Les personnages sont fabriqués avec des matériaux récupérés.

Ce rendez-vous destiné aux 3-10 ans dure 50 minutes. Il est annoncé au Théâtre de Jeanne les mercredis 10 et 17 février à 14h30 ainsi que le dimanche 14 février à 15h. Ces trois dates précèdent les vacances de la zone B, mais peuvent convenir aux familles disponibles le mercredi ou le dimanche.

L'[agenda de Nantes Métropole](https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots) indique les séances et renvoie vers la réservation du théâtre. Le [Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/) affiche 10 € de 18 mois à 11 ans et 12 € dès 12 ans, hors frais. Les billets sont également proposés à partir de 14 € sur [Eventim](https://www.eventim.fr/artist/un-animal-des-amis-mots/). Comparez les montants finaux avant de payer.

## Prolonger la sortie par un week-end à Nantes

Si vous venez de loin, l'[Aparthotel Adagio Nantes Centre](https://www.booking.com/hotel/fr/adagio-city-aparthotel-nantes-centre.fr.html), près de la gare, propose des studios équipés pouvant accueillir quatre personnes. Vérifiez le prix et les disponibilités pour vos dates après avoir choisi votre spectacle.

Pour compléter le programme avec une visite adaptée à l'âge des enfants, découvrez aussi notre [guide du musée Dobrée en famille](https://www.fam-space.fr/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | Festi'Mômes 2026 à Nantes: séances, spectacles et tarifs en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/titanic-en-vr-a-nantes-en-famille-plonger-sur-l-epave-puis-monter-a-bord-en-1912/ | Titanic en VR à Nantes en famille: plonger sur l'épave puis monter à bord en 1912 | voyages | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/marais-salants-de-guerande-en-famille-quelle-visite-choisir/ | Marais salants de Guérande en famille: quelle visite choisir? | activites | Guérande, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/evenements/bapteme-de-parapente-a-saint-leu-en-famille-age-formules-et-atterrissage-sur-la-plage/ | Baptême de parapente à Saint-Leu en famille: âge, formules et atterrissage sur la plage | evenements | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/la-familia-dans-le-loir-et-cher-quels-spectacles-voir-en-famille-de-fevrier-a-mai-2027/ | La Familia dans le Loir-et-Cher: quels spectacles voir en famille de février à mai 2027 ? | evenements | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe
- /articles/evenements/longueur-d-ondes-2027-a-brest-en-famille-atelier-micro-des-5-ans-ecoutes-3-6-ans-et-mineurs-gratuits/ | Longueur d'ondes 2027 à Brest en famille: atelier micro dès 5 ans, écoutes 3-6 ans et mineurs gratuits | evenements | Brest, Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | 2026-12-21T20:22:43.750Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-12-17T19:54:31.454Z
- refresh | /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | 2026-12-14T01:34:07.421Z
- refresh | /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | 2026-12-10T03:29:43.787Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- refresh | /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | 2026-11-11T11:27:51.931Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
