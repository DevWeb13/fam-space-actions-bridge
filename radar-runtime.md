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
title: "LAEP dans la Drôme: où aller avec son tout-petit et quand ?"
subtitle: Des espaces de jeu partagé dans le Val de Drôme, autour de Romans et ailleurs dans le département
summary: Trouvez un lieu d'accueil enfants-parents dans la Drôme, avec des exemples de créneaux, des contacts et des conseils pour une première visite.
slug: laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand
status: published
publishedAt: 2026-12-17T01:58:11+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Drôme
  region: Auvergne-Rhône-Alpes
topic:
  key: parentalite|drome|laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand|2026
  keywords:
    - LAEP Drôme
    - lieu accueil enfants parents Drôme
    - Le PASsage Val de Drôme
    - Cabanabulle Romans
image:
  src: /images/articles/2026/12/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand.webp
  alt: Vue générale du village d'Allex dans la Drôme, commune accueillant une antenne du LAEP Le PASsage
sources:
  - title: CAF - Lieu d'accueil enfants-parents
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Val de Drôme - Partager, échanger et vous informer
    url: https://www.valdedrome.com/5698-partager-echanger-et-vous-informer.htm
  - title: Val de Drôme - Annuaire petite enfance
    url: https://www.valdedrome.com/6048-annuaire-petite-enfance.htm
  - title: Ville de Livron-sur-Drôme - Le PASsage
    url: https://www.livron-sur-drome.fr/cadre-de-vie/education/petite-enfance/lieu-d-accueil-enfants-parents
  - title: Val de Drôme - Antenne de Beaufort-sur-Gervanne
    url: https://www.valdedrome.com/annuaire/26050/6048-laep-le-passage-antenne-de-beaufort-sur-gervanne.htm
  - title: Val de Drôme - Inauguration de la Maison intercommunale Les Freydières
    url: https://www.valdedrome.com/actualite/28823/5417-inauguration-de-la-maison-intercommunale-les-freydieres-a-grane.htm
  - title: Ville de Romans-sur-Isère - Structures et actions d'aide à la fonction parentale
    url: https://www.ville-romans.fr/vivre/jeunesse/structures-actions-daides-la-fonction-parentale
  - title: CALAEPDA - Lieux d'accueil en Drôme
    url: https://calaepda.fr/lieux-daccueil/drome/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/index.md
  targetSha: 5b6e7d9d2ea583b8da280ae6a521793ad7c16a34
  targetUrl: /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/
  decision: Trouver, près de chez soi dans la Drôme et notamment à Valence ou Romans, un LAEP adapté à l'âge de son enfant, avec le lieu et le créneau du jour choisi
  affiliationPotential: "Aucune affiliation naturelle: service public gratuit d'accueil enfants-parents, sans déplacement ni réservation marchande"
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: uncertain
    basis: "Visibilité récente : 42 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-20
    peakEnd: 2026-12-22
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 42
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.111
    focusQueries:
      - laep romans
      - laep valence
      - lieu d'accueil parents-enfants autour de moi
      - lieu parents enfants
      - calaepda
---

## Mission retenue
Refresh de l'article LAEP dans la Drôme, en complétant le secteur Valence Romans Agglo, aujourd'hui presque absent: Valence n'est citée qu'en passant dans la liste du reste du département, et Romans n'apparaît qu'à travers Cabanabulle à Clérieux et Saint-Paul-lès-Romans.

## Pourquoi cette mission
Baisse rapide d'impressions (42 puis 7 sur trois jours, signal uncertain: la cause n'est pas établie). Lacune indépendante et vérifiée: les requêtes visibles portent notamment sur les LAEP de Romans et de Valence, les deux plus grandes villes du département, alors que l'article ne donne aucun lieu ni créneau à Valence même et aucun lieu à Romans même. Le guide officiel de la petite enfance de Valence Romans Agglo, édition septembre 2026, publie un tableau hebdomadaire complet des LAEP du territoire, par tranche d'âge (0-24 mois, 0-4 ans, 0-6 ans). Les autres candidats rapidDrop examinés avant celui-ci (médiathèques de l'Oise, complètes et récentes) ou après (Strasbourg et Pass'Alsace, déjà rafraîchis les 11 et 26 décembre) n'offraient pas d'amélioration aussi nette.

## Décision du lecteur
Choisir le LAEP le plus proche et adapté à l'âge de son enfant, connaître le jour, l'horaire et l'adresse avant de se déplacer, et savoir à qui confirmer le créneau pendant les vacances.

## Faits à traiter
- Ajouter les LAEP de Valence même d'après le guide sept. 2026 de l'Agglo: notamment MPT du Plan (1, place des Aravis), MPT du Polygone (2, avenue de l'Yser), MPT de Valensolles (17, rue Jules Guesde), MPT Petit Charran (20, avenue Henri Dunant) et local Trait d'Union (147, rue Faventines), avec leurs jours, horaires et tranches d'âge exacts relus dans les colonnes du tableau du guide, sans deviner l'affectation des jours depuis un texte extrait désordonné.
- Ajouter les LAEP de Romans même: maison de quartier Saint-Nicolas (14, place du Chapitre), crèche Dolto (18, rue Étienne Dolet), Maison des solidarités (8, boulevard Rémy Roure) et espace petite enfance rue Ninon Vallin, avec jours, horaires et âges exacts du même tableau. Mentionner si utile les communes proches du tableau (Bourg-lès-Valence Cité Mômes, Bourg-de-Péage, Chabeuil, Beaumont-lès-Valence, Portes-lès-Valence) sans transformer l'article en annuaire exhaustif.
- Préciser les trois formules par âge du guide (0-24 mois, 0-4 ans, 0-6 ans), l'accueil gratuit, anonyme, sans engagement de fréquence ni de durée, et les temps marqués d'un astérisque comme proposés par un LAEP associatif.
- Donner le contact unique de l'Agglo pour confirmer un créneau: 04 75 81 30 30, points info de Romans (13-15, rue Réaumur) et de Valence (1, place Jacques Brel). Signaler que les horaires peuvent varier pendant les vacances scolaires et ne pas garantir une ouverture pendant les fêtes.
- Vérifier la cohérence des créneaux Cabanabulle déjà publiés (Clérieux, Saint-Paul-lès-Romans) avec le tableau sept. 2026 et corriger si besoin.
- Préserver: le Val de Drôme et les cinq antennes du PASsage avec leurs adresses et contacts, la distinction avec un mode de garde, le renvoi au relais petite enfance, l'annuaire CALAEPDA pour Die, Nyons, Montélimar et le reste du département, et les conseils de première visite.

## Sources de départ
- Valence Romans Agglo, Guide de la petite enfance, édition septembre 2026, pages LAEP: https://www.valenceromansagglo.fr/app/uploads/1/2026/06/Guide-Petite-Enfance-Septembre-2026.pdf
- Valence Romans Agglo, page Petite enfance (formules LAEP éveil et jeu 0-6 ans, éveil psychomoteur 0-2 ans, téléphone): https://www.valenceromansagglo.fr/agglo/competences/cohesion-sociale/petite-enfance/
- Sources déjà dans l'article: CAF, Val de Drôme, ville de Livron-sur-Drôme, ville de Romans-sur-Isère, CALAEPDA.

## Affiliation
Aucune affiliation naturelle: accueil public gratuit, sans billet, hébergement ni réservation. N'ajouter aucun lien partenaire.

## Continuations internes
- Conserver le lien vers le guide général des LAEP déjà présent en fin d'article.
- Ne pas redévelopper les relais petite enfance: une phrase de renvoi suffit, comme aujourd'hui.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/index.md

---
title: "LAEP dans la Drôme: où aller avec son tout-petit et quand ?"
subtitle: Des espaces de jeu partagé dans le Val de Drôme, autour de Romans et ailleurs dans le département
summary: Trouvez un lieu d'accueil enfants-parents dans la Drôme, avec des exemples de créneaux, des contacts et des conseils pour une première visite.
slug: laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand
status: published
publishedAt: 2026-12-17T01:58:11+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Drôme
  region: Auvergne-Rhône-Alpes
topic:
  key: parentalite|drome|laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand|2026
  keywords:
    - LAEP Drôme
    - lieu accueil enfants parents Drôme
    - Le PASsage Val de Drôme
    - Cabanabulle Romans
image:
  src: "/images/articles/2026/12/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand.webp"
  alt: "Vue générale du village d'Allex dans la Drôme, commune accueillant une antenne du LAEP Le PASsage"
sources:
  - title: CAF - Lieu d'accueil enfants-parents
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Val de Drôme - Partager, échanger et vous informer
    url: https://www.valdedrome.com/5698-partager-echanger-et-vous-informer.htm
  - title: Val de Drôme - Annuaire petite enfance
    url: https://www.valdedrome.com/6048-annuaire-petite-enfance.htm
  - title: Ville de Livron-sur-Drôme - Le PASsage
    url: https://www.livron-sur-drome.fr/cadre-de-vie/education/petite-enfance/lieu-d-accueil-enfants-parents
  - title: Val de Drôme - Antenne de Beaufort-sur-Gervanne
    url: https://www.valdedrome.com/annuaire/26050/6048-laep-le-passage-antenne-de-beaufort-sur-gervanne.htm
  - title: Val de Drôme - Inauguration de la Maison intercommunale Les Freydières
    url: https://www.valdedrome.com/actualite/28823/5417-inauguration-de-la-maison-intercommunale-les-freydieres-a-grane.htm
  - title: Ville de Romans-sur-Isère - Structures et actions d'aide à la fonction parentale
    url: https://www.ville-romans.fr/vivre/jeunesse/structures-actions-daides-la-fonction-parentale
  - title: CALAEPDA - Lieux d'accueil en Drôme
    url: https://calaepda.fr/lieux-daccueil/drome/
---
<!-- article-image-credit -->
*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Allex_-_vue_g%C3%A9n%C3%A9rale.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Envie de rencontrer d'autres parents ou de découvrir un espace de jeu avec votre bébé ? Dans la Drôme, les **lieux d'accueil enfants-parents (LAEP)** proposent des moments de rencontre avec d'autres familles et des accueillants formés. Vous restez avec votre enfant: ce n'est pas un mode de garde.

Le dispositif concerne les enfants de moins de six ans, avec des limites parfois plus basses selon la structure. D'après la [CAF](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), l'accueil est volontaire, anonyme et sans inscription préalable. Il est généralement gratuit, même si une petite participation peut être demandée dans certains lieux.

## Dans le Val de Drôme: les cinq antennes du PASsage

La [communauté de communes du Val de Drôme](https://www.valdedrome.com/5698-partager-echanger-et-vous-informer.htm) propose un accueil gratuit pour les moins de six ans accompagnés. Deux accueillants sont présents. Les futurs parents sont également mentionnés parmi les personnes accueillies.

Les cinq antennes sont réparties entre Allex, Loriol-sur-Drôme, Livron-sur-Drôme, Grâne et Beaufort-sur-Gervanne. Voici quelques repères pour choisir votre première visite:

- **Allex:** 5 montée de l'Ancien Hôpital, derrière la poste.
- **Grâne:** 1 chemin des Buis. L'antenne fait partie des services de la nouvelle [Maison intercommunale Les Freydières, inaugurée en octobre 2026](https://www.valdedrome.com/actualite/28823/5417-inauguration-de-la-maison-intercommunale-les-freydieres-a-grane.htm).
- **Livron-sur-Drôme:** 34 bis rue du docteur l'Hermier, près de l'école Éluard. La [mairie annonce un accueil le vendredi de 8h45 à 11h45](https://www.livron-sur-drome.fr/cadre-de-vie/education/petite-enfance/lieu-d-accueil-enfants-parents).
- **Beaufort-sur-Gervanne:** salle d'animation, le lundi de 8h45 à 11h45 selon la [fiche de l'antenne](https://www.valdedrome.com/annuaire/26050/6048-laep-le-passage-antenne-de-beaufort-sur-gervanne.htm). Ce lieu accueille aussi pendant certaines vacances scolaires, mais ferme notamment deux semaines à Noël et quatre semaines en août.

Pour retrouver les cinq fiches, notamment celle de Loriol, consultez l'[annuaire petite enfance de l'intercommunalité](https://www.valdedrome.com/6048-annuaire-petite-enfance.htm). Le contact commun indiqué est le **04 75 25 64 36** ou lepassage@val-de-drome.com. Les dates précises de reprise après Noël sont à confirmer auprès de l'équipe.

## Autour de Romans-sur-Isère: choisir selon l'âge de l'enfant

La [Ville de Romans-sur-Isère](https://www.ville-romans.fr/vivre/jeunesse/structures-actions-daides-la-fonction-parentale) présente des LAEP gratuits pour les 0-6 ans, ainsi que Cabanabulle, un accueil plus particulièrement destiné aux **0-3 ans**.

Pour Cabanabulle, les créneaux habituels annoncés par la ville sont:

- **Clérieux**, espace petite enfance du quartier Les Mas: mardi et vendredi, de 8h45 à 11h30.
- **Saint-Paul-lès-Romans**, espace petite enfance au 25 chemin des Aumônes: lundi de 15h45 à 18h30 et jeudi de 8h45 à 11h30.

Le numéro indiqué par la mairie pour ces accueils est le **04 75 81 30 30**. Confirmez auprès du service le maintien du créneau et les modalités propres à Cabanabulle, notamment pendant les vacances.

## À Die, Nyons, Montélimar et dans le reste du département

L'[annuaire du collectif des accueillants Drôme-Ardèche](https://calaepda.fr/lieux-daccueil/drome/) permet de repérer d'autres structures. Il référence notamment Bleu Hamac à Die, Batôbul' à Nyons et Buis-les-Baronnies, À petits pas à Dieulefit et La Bégude-de-Mazenc, ainsi que des accueils à Valence et Montélimar.

Les fiches de ce répertoire n'étant pas toutes datées récemment, utilisez-les pour identifier un interlocuteur plutôt que pour considérer leurs horaires comme acquis. La CAF renvoie également vers le portail monenfant.fr pour poursuivre la recherche.

## Comment se déroule une première visite ?

Votre enfant peut commencer par observer les autres, découvrir les jouets ou rester près de vous. Il n'y a pas d'activité imposée ni d'obligation de participer à une discussion. Les accueillants sont là pour faciliter les rencontres et écouter les familles. Vous pouvez repartir avant la fin de la séance si votre enfant est fatigué.

Avant de vous déplacer, vérifiez l'âge accepté, le prochain créneau et, si nécessaire, les conditions d'accès avec une poussette ou un besoin particulier. Les horaires ci-dessus ont été consultés le 17 décembre 2026 et correspondent aux créneaux habituels, pas à une garantie d'ouverture pendant les fêtes.

Si votre objectif est de trouver un mode de garde, adressez-vous plutôt au relais petite enfance, qui renseigne notamment sur les assistants maternels et les démarches associées. Pour découvrir plus en détail le principe du jeu libre, la confidentialité et les conditions d'accueil, consultez notre [guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/sorties/la-ferme-aux-crocodiles-en-famille-une-sortie-d-hiver-a-pierrelatte/ | La Ferme aux Crocodiles en famille: une sortie d’hiver à Pierrelatte | sorties | Pierrelatte, Drôme, Auvergne-Rhône-Alpes
- /articles/maison/poterie-a-dieulefit-en-famille-ateliers-et-savoir-faire/ | Poterie à Dieulefit en famille: ateliers et savoir-faire | maison | Dieulefit, Drôme, Auvergne-Rhône-Alpes
- /articles/maison/a-crest-amenager-sa-maison-avec-la-chignole/ | À Crest, aménager sa maison avec La Chignole | maison | Crest, Drôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/drome-sans-voiture-avec-des-enfants-train-cars-et-bus-pour-se-deplacer/ | Drôme sans voiture avec des enfants: train, cars et bus pour se déplacer | vie-pratique | Drôme, Auvergne-Rhône-Alpes
- /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | Palais idéal du facteur Cheval en famille: visite et conseils à Hauterives | activites | Hauterives, Drôme, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-grignan-dates-tarifs-et-visite-en-famille/ | Noël 2026 au château de Grignan: dates, tarifs et visite en famille | evenements | Grignan, Drôme, Auvergne-Rhône-Alpes
- /articles/activites/cite-du-chocolat-valrhona-a-la-toussaint-2026-quel-atelier-choisir-selon-l-age/ | Cité du Chocolat Valrhona à la Toussaint 2026: animations et ateliers avec des enfants | activites | Tain-l'Hermitage, Drôme, Auvergne-Rhône-Alpes
- /articles/voyages/canoe-a-saillans-en-famille-3-6-9-ou-14-km/ | Canoë à Saillans en famille: 3, 6, 9 ou 14 km ? | voyages | Saillans, Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France

### Historique Radar lié

- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | 2026-12-23T22:22:33.854Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T21:36:25.780Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T09:53:45.649Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | 2026-11-26T02:34:51.940Z
- refresh | /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | 2026-11-10T15:36:17.613Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/activites/cite-du-chocolat-valrhona-a-la-toussaint-2026-quel-atelier-choisir-selon-l-age/ | 2026-10-05T14:27:51.219Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
