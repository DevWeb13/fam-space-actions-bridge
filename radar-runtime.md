# Radar Fam Space - Phase 3/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 3/3

Tu es secrétaire de rédaction et fact-checker final. Ta mission principale est l'anti-régression, pas de réécrire l'article une deuxième fois.

Pour un refresh, compare l'article source exact et le candidat de phase 2 fournis intégralement plus bas. Le candidat final doit rester autonome et actuel. Pour chaque information présente avant et absente après, décide explicitement: toujours vraie et utile -> restaure-la; périmée ou fausse -> laisse-la supprimée; réellement redondante ou sans valeur -> suppression acceptable.

Accorde une attention particulière aux prix décisionnels, durées, réservation, âge/taille, accessibilité, accès, contraintes, services bébé/enfants, repas et autres détails pratiques familiaux.

Ensuite:
- lis l'article du début à la fin comme un lecteur sur téléphone et vérifie que l'introduction, les sections et la fin ne répètent pas la même information; supprime les conseils évidents, paraphrases de sources, sections sans information nouvelle et toute conclusion qui ne ferait que résumer;
- vérifie que l'angle sert l'article sans devenir l'article entier: une micro-question utile ne doit pas être répétée pendant toute la page, et le titre final doit décrire le sujet plutôt que recopier mécaniquement la décision de phase 1;
- vérifie que les modifications répondent au diagnostic et à la décision de phase 1;
- revérifie les faits déterminants auprès des sources officielles. Une affirmation attribuée à une source doit respecter exactement son niveau de certitude: ne transforme jamais « peut constituer un frein » en « déconseille », ni une possibilité en obligation ou interdiction;
- contrôle que la logique d'affiliation de ces règles partenaires fournies dans ce runtime a bien été appliquée, que les offres retenues sont encore pertinentes et que leur intégration se lit naturellement; vérifie qu'aucun lien officiel du corps ne mène, même indirectement depuis une page informative, à l'achat ou à la réservation de la même prestation sur le site officiel; pour une sortie, une activité, une visite, un événement ou un voyage sans affiliation, vérifie qu'aucune piste normale n'a été oubliée;
- contrôle les liens internes et les routes. Garde ceux qui prolongent réellement la lecture et, lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, raccourcis le passage au contexte nécessaire puis oriente naturellement le lecteur vers elle;
- vérifie `reviewAt` / `eventEndsAt` lorsqu'un contenu temporaire existe;
- ne force ni longueur ni affiliation.

Pour une opportunity, revérifie doublons, chevauchement avec les pages proches, catégorie, territoire, sources, cycle de vie et utilité. Un angle distinct ne justifie pas de recopier les parties générales déjà couvertes ailleurs. Le slug technique reste géré mécaniquement.

Soumets le résultat final avec `action: advance`, uniquement les métadonnées éditoriales réellement corrigées, le corps complet et un bloc `radarReview`. Ne recopie pas les métadonnées inchangées: la plomberie les conserve et normalise la syntaxe avant traitement. Le bloc `radarReview` contient:
- `summary`: contrôles et corrections réellement effectués;
- `sources`: URLs factuelles revérifiées;
- pour un refresh, `regressionCheck`: résultat concret de la comparaison ancien/nouveau. Une seule correction factuelle vérifiée peut suffire.

**Ne recopie aucun autre champ Radar, aucune branche et aucun SHA.** Le workflow construit et contrôle d'abord l'article final avec le validateur réel. Il ne crée le commit de phase 3 que si ce précontrôle réussit, puis lance le processeur final.

## Règles partenaires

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

## Candidat validé de la phase précédente

---
title: "Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ?"
subtitle: Deux lieux concrets pour jouer, rencontrer d'autres familles et prendre une pause avec son enfant.
summary: Les lieux d'accueil enfants-parents offrent des temps de jeu et de rencontre aux familles. Découvrez La Marelle et Le Carroussel en Vendée.
slug: lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit
status: published
publishedAt: 2026-11-22T18:03:12+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Vendée
  region: Pays de la Loire
topic:
  key: parentalite|vendee|lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit|2026
  keywords:
    - lieux accueil enfants parents Vendée
    - LAEP Vendée
    - La Marelle Vendée Grand Littoral
    - Le Carroussel Les Sables-d'Olonne
image:
  src: /images/articles/2026/11/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit.webp
  alt: Vue historique des Sables-d’Olonne en Vendée, illustration géographique
sources:
  - title: Caf - Lieu d'accueil enfants-parents (LAEP)
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Vendée Grand Littoral - La Marelle, LAEP itinérant et planning
    url: https://www.vendeegrandlittoral.fr/laep-lieux-daccueil-enfant-parent/
  - title: Les Sables-d'Olonne Agglomération - Le Carrousel, lieux, horaires et contact
    url: https://www.lsoagglo.fr/vivreauxolonnes/enfance-famille-seniors-culture-sport/petite-enfance/lieu-d-accueil-enfants-parents/
  - title: Être parents en Vendée - Fiche annuaire Le Carroussel
    url: https://etreparent85.fr/fr/annuaire/lieu-d-039-accueil-enfants-parents-le-carrousel
  - title: Vendée Grand Littoral - Relais Petite Enfance
    url: https://www.vendeegrandlittoral.fr/rpe-relais-petite-enfance/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(11)/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/index.md
  targetSha: 24df61b3f627a7f3e3a768ad35196a05a5b37e8a
  targetUrl: /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/
  decision: Savoir dans quelle commune et à quel créneau rejoindre La Marelle ou Le Carroussel avec son enfant, sans se déplacer pendant une fermeture.
  affiliationPotential: "Aucune affiliation naturelle: service d'accueil parental gratuit et sans réservation commerciale."
  gsc:
    retrievedAt: 2026-12-08T06:37:40.255Z
    dataThrough: 2026-12-06
    signal: uncertain
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-24
    peakEnd: 2026-11-26
    recentStart: 2026-12-04
    recentEnd: 2026-12-06
    peakImpressions: 22
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - day care center near me
      - lieu d'accueil enfant parent
      - lieu d'accueil enfants-parents
---

Envie de sortir avec votre tout-petit sans prévoir une activité ni réserver une place ? Les lieux d'accueil enfants-parents (LAEP) permettent aux jeunes enfants de jouer et aux adultes de rencontrer d'autres familles. En Vendée, **La Marelle** se déplace entre plusieurs communes du secteur de Talmont-Saint-Hilaire, tandis que **Le Carroussel** accueille des familles autour des Sables-d'Olonne. Voici où et quand les retrouver.

**Ce ne sont pas des modes de garde:** un parent, un grand-parent ou un autre adulte familier reste sur place avec l'enfant et en garde la responsabilité.

## Comment fonctionne un LAEP ?

Les enfants explorent les jeux à leur rythme. Ils peuvent observer les autres, rester près de leur accompagnant ou jouer avec d'autres enfants. Les adultes échangent avec les accueillants ou d'autres parents, sans obligation de parler ni de participer à une activité.

Selon la [Caf](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), ces lieux accueillent les enfants de moins de six ans accompagnés d'un adulte référent. L'accès est libre, généralement gratuit et sans inscription. Une faible participation peut parfois être demandée dans certains lieux. L'accueil se déroule dans le respect de l'anonymat et de la confidentialité.

## La Marelle: quatre communes et des semaines alternées

**La Marelle** est un LAEP itinérant animé par deux professionnelles de la petite enfance. Il accueille gratuitement, anonymement et sans inscription les enfants de moins de six ans avec leur accompagnant, ainsi que les futurs parents. On peut arriver et repartir pendant la permanence.

Le [planning habituel de Vendée Grand Littoral](https://www.vendeegrandlittoral.fr/laep-lieux-daccueil-enfant-parent/) indique les créneaux suivants **hors vacances scolaires**:

- **Lundi, 9 h à 12 h, Moutiers-les-Mauxfaits:** Maison des associations, salle de danse, rue des Écoles.
- **Mercredi des semaines paires, 9 h à 12 h, Talmont-Saint-Hilaire:** école Émilien-Charrier, 338 rue du Querry.
- **Jeudi, 9 h à 12 h, Grosbreuil:** pôle culturel, rue des Lauriers.
- **Vendredi, 9 h 30 à 12 h, Longeville-sur-Mer:** médiathèque, place Tony-Barbot.
- **Samedi des semaines impaires, 9 h à 12 h, Talmont-Saint-Hilaire:** école Émilien-Charrier, 338 rue du Querry.

**Pendant les vacances scolaires**, les jours, horaires et lieux peuvent changer. Vendée Grand Littoral renvoie alors vers la page Facebook de La Marelle pour le programme particulier. Consultez le planning le plus récent avant de partir; les horaires habituels ne garantissent pas qu'une permanence ait lieu ce jour-là.

## Le Carroussel: trois communes autour des Sables-d'Olonne

Le Carroussel, appelé « Carrousel » sur la [page de l'agglomération](https://www.lsoagglo.fr/vivreauxolonnes/enfance-famille-seniors-culture-sport/petite-enfance/lieu-d-accueil-enfants-parents/), est également un espace de jeux et de rencontres pour les enfants de moins de six ans, leurs proches et les futurs parents. L'accueil est gratuit, anonyme et sans inscription.

Les permanences habituelles annoncées par l'agglomération ont lieu de **9 h à 12 h 30**:

- **Lundi, Saint-Mathurin:** salle Auzance.
- **Mardi, Les Sables-d'Olonne:** Les Capucines, Espace Ressources Familles, 27 rue des Capucines, secteur d'Olonne-sur-Mer.
- **Jeudi, L'Île-d'Olonne:** salle de l'Îlot-Mandret.

Une permanence du **samedi des semaines paires** est aussi annoncée, mais la page officielle présente **deux adresses différentes aux Sables-d'Olonne** pour ce même créneau. Ne choisissez pas l'une des deux au hasard: faites confirmer le lieu exact par l'équipe.

**Le Carroussel est fermé pendant les vacances scolaires.** Cette fermeture ne doit pas être confondue avec le planning particulier de La Marelle.

Pour vérifier un lieu, un samedi ou un changement d'horaire, contactez l'équipe au **[02 51 96 39 40](tel:+33251963940)** ou à **[lecarrousel@lsoagglo.fr](mailto:lecarrousel@lsoagglo.fr)**. Ce sont les coordonnées publiées par l'agglomération; elles remplacent les numéros figurant sur certaines fiches d'annuaire.

## Avant une première visite

Prévoyez les affaires habituelles de votre enfant, notamment de quoi le changer ou le nourrir. Vous n'avez pas besoin de préparer une activité: votre enfant peut prendre le temps de découvrir le lieu sans être poussé à jouer avec les autres.

Vérifiez **la commune, le local, la semaine paire ou impaire et la période de vacances** avant de partir. Si vous venez avec une poussette ou avez besoin d'un accès adapté, demandez les conditions d'accessibilité du lieu concerné: elles peuvent varier d'une salle à l'autre.

## LAEP, crèche et relais petite enfance: quelle différence ?

Dans une **crèche**, l'enfant peut être accueilli sans ses parents. Dans un **LAEP**, l'adulte accompagnant reste sur place: ce n'est pas un service de garde.

Le **relais petite enfance (RPE)** renseigne plutôt sur les modes d'accueil, les assistantes maternelles et les démarches des parents employeurs. Si vous recherchez une solution de garde, consultez par exemple le [RPE de Vendée Grand Littoral](https://www.vendeegrandlittoral.fr/rpe-relais-petite-enfance/).

## Trouver un autre lieu près de chez soi

La Marelle et Le Carroussel ne couvrent pas toute la Vendée. Pour élargir votre recherche, consultez l'[annuaire Être parents en Vendée](https://etreparent85.fr/fr/annuaire) ou le service [monenfant.fr](https://www.monenfant.fr/) de la Caf. Faites confirmer les horaires et les modalités par le lieu choisi.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(11)/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/index.md

---
title: "Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ?"
subtitle: Deux lieux concrets pour jouer, rencontrer d'autres familles et prendre une pause avec son enfant.
summary: Les lieux d'accueil enfants-parents offrent des temps de jeu et de rencontre aux familles. Découvrez La Marelle et Le Carroussel en Vendée.
slug: lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit
status: published
publishedAt: 2026-11-22T18:03:12+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Vendée
  region: Pays de la Loire
topic:
  key: parentalite|vendee|lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit|2026
  keywords:
    - lieux accueil enfants parents Vendée
    - LAEP Vendée
    - La Marelle Vendée Grand Littoral
    - Le Carroussel Les Sables-d'Olonne
image:
  src: "/images/articles/2026/11/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit.webp"
  alt: "Vue historique des Sables-d’Olonne en Vendée, illustration géographique"
sources:
  - title: Caf - Lieu d'accueil enfants-parents (LAEP)
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Vendée Grand Littoral - La Marelle, LAEP itinérant
    url: https://www.vendeegrandlittoral.fr/laep-lieux-daccueil-enfant-parent/
  - title: Être parents en Vendée - Le Carroussel
    url: https://etreparent85.fr/fr/annuaire/lieu-d-039-accueil-enfants-parents-le-carrousel
  - title: Vendée Grand Littoral - Relais Petite Enfance
    url: https://www.vendeegrandlittoral.fr/rpe-relais-petite-enfance/
---

Envie de sortir avec votre tout-petit sans prévoir une activité ni réserver une place ? Les lieux d'accueil enfants-parents (LAEP) permettent aux jeunes enfants de jouer et aux adultes de rencontrer d'autres familles. En Vendée, certains accueillent les familles dans un lieu fixe, d'autres se déplacent entre plusieurs communes.

**Ce ne sont pas des modes de garde:** un parent, un grand-parent ou un autre adulte familier reste avec l'enfant et en garde la responsabilité.

## Comment fonctionne un LAEP ?

Les enfants explorent les jeux à leur rythme. Ils peuvent observer les autres, rester près de leur accompagnant ou participer spontanément aux jeux. Les adultes échangent avec les accueillants ou d'autres parents, sans obligation de parler ni de participer à une activité.

Selon la [Caf](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), ces lieux s'adressent aux enfants de moins de six ans accompagnés d'un adulte référent. L'accès est libre, généralement gratuit et sans inscription. Une faible participation peut toutefois être demandée dans certains lieux. Les échanges se déroulent dans un cadre respectueux de l'anonymat et de la confidentialité.

## Deux lieux à découvrir en Vendée

### La Marelle, dans quatre communes de Vendée Grand Littoral

La Marelle est un LAEP itinérant présent à **Angles, Grosbreuil, Moutiers-les-Mauxfaits et Talmont-Saint-Hilaire**. Deux professionnelles de la petite enfance accueillent les enfants de moins de six ans avec leur accompagnant, ainsi que les futurs parents.

L'accueil est **gratuit, anonyme et sans inscription**. Vous pouvez arriver et repartir librement pendant la permanence.

Les lieux et les jours varient selon les communes. Les horaires peuvent aussi changer pendant les vacances scolaires. Consultez le [planning de La Marelle sur le site de Vendée Grand Littoral](https://www.vendeegrandlittoral.fr/laep-lieux-daccueil-enfant-parent/) avant de vous déplacer.

### Le Carroussel, aux Sables-d'Olonne

Le Carroussel propose un espace de jeux et de rencontres pour les familles avec des enfants de moins de six ans. L'accueil est **gratuit, anonyme et sans inscription**.

La [fiche du Carroussel sur Être parents en Vendée](https://etreparent85.fr/fr/annuaire/lieu-d-039-accueil-enfants-parents-le-carrousel) annonce des permanences les lundis, mardis, jeudis et un samedi sur deux, en matinée. Vérifiez les créneaux avant votre visite, notamment pendant les vacances, au **06 89 92 50 26** ou au **02 44 60 90 04**.

## Avant une première visite

Prévoyez les affaires habituelles de votre enfant, notamment de quoi le changer ou le nourrir. Vous n'avez pas besoin de préparer une activité: votre enfant peut prendre le temps de découvrir le lieu sans être poussé à jouer avec les autres.

Vérifiez la permanence du jour et les conditions d'accès avec une poussette ou en cas de mobilité réduite. Pour La Marelle, l'accessibilité peut dépendre du local utilisé dans chaque commune.

## LAEP, crèche et relais petite enfance: quelle différence ?

Dans une **crèche**, l'enfant peut être accueilli sans ses parents. Dans un **LAEP**, l'adulte accompagnant reste sur place: ce n'est pas un service de garde.

Le **relais petite enfance (RPE)** informe plutôt sur les modes d'accueil, les assistantes maternelles et les démarches des parents employeurs. Si vous recherchez une solution de garde, consultez par exemple le [RPE de Vendée Grand Littoral](https://www.vendeegrandlittoral.fr/rpe-relais-petite-enfance/).

## Trouver un autre lieu près de chez soi

La Marelle et Le Carroussel ne couvrent pas toute la Vendée. Pour élargir votre recherche, consultez l'[annuaire Être parents en Vendée](https://etreparent85.fr/fr/annuaire/lieu-d-039-accueil-enfants-parents-le-carrousel) en revenant à sa rubrique annuaire, ou utilisez le service [monenfant.fr](https://www.monenfant.fr/) de la Caf. Confirmez toujours les horaires et les modalités auprès du lieu choisi.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-var-ou-aller-avec-son-enfant/ | Lieux d'accueil enfants-parents dans le Var: où aller avec son enfant ? | parentalite | Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/la-roche-sur-yon-en-famille-une-journee-gratuite-ou-a-petit-prix-meme-en-hiver/ | La Roche-sur-Yon en famille: une journée gratuite ou à petit prix, même en hiver | bons-plans | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/evenements/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/ | Noël 2026 au Puy du Fou en famille: spectacles et visite en hiver | evenements | Les Epesses, Vendée, Pays de la Loire
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/aquarium-de-vendee-en-famille-des-poissons-de-nos-cotes-aux-mers-tropicales/ | Aquarium de Vendée en famille: des poissons de nos côtes aux mers tropicales | sorties | Talmont-Saint-Hilaire, Vendée, Pays de la Loire
- /articles/maison/jardin-familial-en-vendee-que-planter-et-preparer-a-l-automne/ | Jardin familial en Vendée: que planter et préparer à l’automne ? | maison | Vendée, Pays de la Loire
- /articles/vie-pratique/vendee-sans-voiture-avec-des-enfants-ou-est-ce-vraiment-pratique/ | Vendée sans voiture avec des enfants: où est-ce vraiment pratique? | vie-pratique | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/activites/o-fun-park-en-famille-en-basse-saison-2026-activites-tarifs-et-ages/ | O'Fun Park en famille en basse saison 2026: activités, tarifs et âges | activites | Le Bernard, Vendée, Pays de la Loire
- /articles/evenements/ci-t-as-la-trouille-2026-a-saint-jean-de-monts-que-faire-et-que-reserver/ | Ci t’as la trouille 2026 à Saint-Jean-de-Monts: que faire et que réserver ? | evenements | Saint-Jean-de-Monts, Vendée, Pays de la Loire
- /articles/voyages/noirmoutier-avec-des-enfants-faut-il-garder-la-voiture-sur-l-ile/ | Noirmoutier avec des enfants: faut-il garder la voiture sur l'île? | voyages | Noirmoutier-en-l'Île, Vendée, Pays de la Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/mode-de-garde-en-guadeloupe-comment-les-relais-petite-enfance-aident-les-parents/ | Mode de garde en Guadeloupe: comment les relais petite enfance aident les parents | parentalite | Guadeloupe, Guadeloupe
- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie

### Historique Radar lié

- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- refresh | /articles/evenements/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/ | 2026-12-04T17:28:57.489Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
