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
title: "Ardèche: où trouver un lieu d'accueil enfants-parents près de chez soi ?"
subtitle: Sept lieux ou réseaux recensés pour jouer avec son tout-petit et rencontrer d'autres familles
summary: En Ardèche, les lieux d'accueil enfants-parents permettent aux moins de 6 ans de jouer avec un proche. Voici les sept réseaux recensés et comment préparer une visite.
slug: ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi
status: published
publishedAt: 2026-11-18T12:04:43+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Ardèche
  region: Auvergne-Rhône-Alpes
topic:
  key: parentalite|ardeche|ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi|2026
  keywords:
    - lieu accueil enfants parents Ardèche
    - LAEP Ardèche
    - sortie bébé Ardèche
image:
  src: /images/articles/2026/11/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi.webp
  alt: La rivière Ardèche au niveau du village de Vogüé, paysage du département de l'Ardèche
sources:
  - title: Département de l'Ardèche - lieux de rencontres enfants-parents
    url: https://www.ardeche.fr/demarches/enfance-famille/je-suis-parent/je-souhaite-connaitre-les-lieux-de-rencontres-enfants-parents/
  - title: CAF - lieu d'accueil enfants-parents
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Ardèche Rhône Coiron - Caracole
    url: https://ardecherhonecoiron.fr/vivre-a-la-communaute-de-communes/petite-enfance-jeunesse/petite-enfance/
  - title: Rhône-Crussol - Le Petit Cabanon
    url: https://www.rhone-crussol.fr/famille/lieu-daccueil-enfants-parents/
  - title: Communauté de communes des Gorges de l'Ardèche - espace itinérant parents-enfants
    url: https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant
  - title: Communauté de communes des Gorges de l'Ardèche - parents et familles
    url: https://www.cc-gorgesardeche.fr/les-parents
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(11)/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi/index.md
  targetSha: 5cd05c1ea6688a3c27d83e26d7de4a3eae60f5bf
  targetUrl: /articles/parentalite/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi/
  decision: Identifier un lieu d'accueil enfants-parents proche, son adresse et son créneau réel, puis savoir quoi vérifier avant de venir avec son tout-petit.
  affiliationPotential: "Aucune affiliation naturelle: accueils sociaux et parentaux gratuits ou sans réservation commerciale."
  gsc:
    retrievedAt: 2026-12-08T06:37:40.255Z
    dataThrough: 2026-12-06
    signal: uncertain
    basis: "Visibilité récente : 26 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-23
    peakEnd: 2026-11-25
    recentStart: 2026-12-04
    recentEnd: 2026-12-06
    peakImpressions: 26
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 1.25
    focusQueries:
      - lieux d'accueil parents enfants
      - lieu d'accueil enfants-parents
      - lieu d'accueil parents enfants autour de moi
      - accueil parent enfant
      - accueil parents enfants
---

Envie de sortir avec votre bébé ou votre jeune enfant, sans réserver une activité ni suivre un programme ? En Ardèche, les **lieux d'accueil enfants-parents (LAEP)** accueillent les enfants de moins de 6 ans accompagnés d'un parent, d'un grand-parent ou d'un autre adulte familier. Les petits peuvent jouer et rencontrer d'autres enfants, tandis que les adultes échangent ou profitent simplement du moment.

Ce ne sont ni des garderies ni des consultations. On y vient ensemble, sans avoir à expliquer une difficulté particulière.

## Comment fonctionne un LAEP ?

Un espace de jeux est aménagé pour les jeunes enfants. Des professionnels ou bénévoles formés à l'écoute accueillent les familles. Les échanges sont libres: personne n'est obligé de parler ni de participer à une activité dirigée.

Selon la [CAF](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), l'accès est **libre, sans inscription préalable et anonyme**. Il est généralement gratuit, même si une petite participation peut parfois être demandée pour une cotisation ou un goûter. L'enfant reste sous la responsabilité de l'adulte qui l'accompagne: il ne peut pas être déposé seul.

## Où trouver un LAEP en Ardèche ?

Le [Département de l'Ardèche recense sept lieux ou réseaux](https://www.ardeche.fr/demarches/enfance-famille/je-suis-parent/je-souhaite-connaitre-les-lieux-de-rencontres-enfants-parents/):

- **Annonay:** La Farandole.
- **Saint-Péray et Guilherand-Granges:** Le Petit Cabanon.
- **Le Teil et Baix:** Caracole.
- **Aubenas:** Mosaïque.
- **Villeneuve-de-Berg:** L'Envol.
- **Lablachère, Les Vans et Largentière:** L'Îlot petits pas.
- **Bourg-Saint-Andéol et Saint-Martin-d'Ardèche:** Tournebulle.

La liste départementale ne donne pas tous les horaires actualisés. Pour les lieux dont les créneaux ne sont pas détaillés ci-dessous, contactez le **centre médico-social de votre secteur**, comme le recommande le Département.

### Caracole au Teil et à Baix

La [communauté de communes Ardèche Rhône Coiron](https://ardecherhonecoiron.fr/vivre-a-la-communaute-de-communes/petite-enfance-jeunesse/petite-enfance/) annonce les permanences suivantes:

- **Le Teil:** Maison de la Petite Enfance, 1 place Jean Moulin. Lundi et mercredi de 9 h à 12 h, jeudi de 15 h à 18 h.
- **Baix:** salle multi-activités, RD 86, derrière la mairie. Lundi de 9 h à 12 h.

Caracole accueille les enfants jusqu'à la fin de leur cinquième année. Pour confirmer une permanence, appelez le [04 75 52 93 02](tel:+33475529302).

### Le Petit Cabanon à Guilherand-Granges et Saint-Péray

[Rhône-Crussol](https://www.rhone-crussol.fr/famille/lieu-daccueil-enfants-parents/) propose deux créneaux gratuits pour les familles du territoire:

- **Guilherand-Granges:** lundi de 16 h à 18 h 30.
- **Saint-Péray:** mercredi de 9 h à 11 h 30.

La structure demande que l'accompagnant soit un membre de la famille de l'enfant. Pour confirmer l'adresse de la séance et les conditions d'accueil, contactez le [04 75 41 99 19](tel:+33475419919) ou [lepetitcabanon@rhone-crussol.fr](mailto:lepetitcabanon@rhone-crussol.fr).

## Comment préparer une première visite ?

Il n'y a normalement ni dossier ni réservation. Vous pouvez rester peu de temps pour découvrir les lieux, puis repartir selon le rythme de votre enfant. Un bébé qui préfère observer depuis les bras de son parent y a toute sa place.

Avant de partir, vérifiez l'âge accepté, le lieu exact et les éventuelles fermetures, notamment pendant les vacances. Si vous venez avec une poussette ou avez besoin d'un accès adapté, renseignez-vous auprès du lieu.

## Une autre possibilité dans les Gorges de l'Ardèche

Le centre social et culturel intercommunal propose un [espace itinérant parents-enfants](https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant). Il ne s'agit pas d'un LAEP au sens strict: il s'adresse aussi aux futurs parents et aux parents d'enfants de tous âges, accompagnés ou non de leurs enfants, ainsi qu'aux personnes qui gardent des enfants. Des professionnels y proposent écoute, ressources et orientation.

L'accueil est **gratuit, libre et sans rendez-vous**. Les permanences se déroulent le lundi de 9 h 30 à 11 h 30, à tour de rôle dans quatre communes:

- **Vallon-Pont-d'Arc:** centre social et culturel, 62 boulevard Peschaire-Alizon.
- **Grospierres:** maison des associations, près de l'agence postale.
- **Ruoms:** 2 rue des Tournelles, près de l'école Jean Moulin.
- **Lanas:** ancienne école, rue de la mairie.

Ces quatre lieux ne sont pas ouverts simultanément. Consultez [l'agenda de l'organisateur](https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant) pour connaître la commune et la date de la prochaine séance.

La communauté de communes propose également [des rencontres et ateliers pour les familles](https://www.cc-gorgesardeche.fr/les-parents), notamment des temps réservés aux mères seules.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(11)/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi/index.md

---
title: "Ardèche: où trouver un lieu d'accueil enfants-parents près de chez soi ?"
subtitle: Sept lieux ou réseaux recensés pour jouer avec son tout-petit et rencontrer d'autres familles
summary: En Ardèche, les lieux d'accueil enfants-parents permettent aux moins de 6 ans de jouer avec un proche. Voici les sept réseaux recensés et comment préparer une visite.
slug: ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi
status: published
publishedAt: 2026-11-18T12:04:43+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Ardèche
  region: Auvergne-Rhône-Alpes
topic:
  key: parentalite|ardeche|ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi|2026
  keywords:
    - lieu accueil enfants parents Ardèche
    - LAEP Ardèche
    - sortie bébé Ardèche
image:
  src: "/images/articles/2026/11/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi.webp"
  alt: "La rivière Ardèche au niveau du village de Vogüé, paysage du département de l'Ardèche"
sources:
  - title: Département de l'Ardèche - lieux de rencontres enfants-parents
    url: https://www.ardeche.fr/demarches/enfance-famille/je-suis-parent/je-souhaite-connaitre-les-lieux-de-rencontres-enfants-parents/
  - title: CAF - lieu d'accueil enfants-parents
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: Communauté de communes des Gorges de l'Ardèche - espace itinérant parents-enfants
    url: https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant
  - title: Communauté de communes des Gorges de l'Ardèche - parents et familles
    url: https://www.cc-gorgesardeche.fr/les-parents
---

Envie de sortir avec votre bébé ou votre jeune enfant, sans réserver une activité ni suivre un programme ? En Ardèche, les **lieux d'accueil enfants-parents (LAEP)** accueillent les enfants de moins de 6 ans accompagnés d'un parent, d'un grand-parent ou d'un autre adulte familier. Les petits peuvent jouer et rencontrer d'autres enfants, tandis que les adultes échangent ou profitent simplement du moment.

Ce ne sont ni des garderies ni des consultations. On y vient ensemble, sans avoir à expliquer une difficulté particulière.

## Comment fonctionne un LAEP ?

Un espace de jeux est aménagé pour les jeunes enfants. Des professionnels ou bénévoles formés à l'écoute accueillent les familles. Les échanges sont libres: personne n'est obligé de parler ni de participer à une activité dirigée.

Selon la [CAF](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), l'accès est **libre, sans inscription préalable et anonyme**. Il est généralement gratuit, même si une petite participation peut parfois être demandée pour une cotisation ou un goûter. L'enfant reste sous la responsabilité de l'adulte qui l'accompagne: il ne peut pas être déposé seul.

## Où trouver un LAEP en Ardèche ?

Le [Département de l'Ardèche recense sept lieux ou réseaux](https://www.ardeche.fr/demarches/enfance-famille/je-suis-parent/je-souhaite-connaitre-les-lieux-de-rencontres-enfants-parents/):

- **Annonay:** La Farandole.
- **Saint-Péray et Guilherand-Granges:** Le Petit Cabanon.
- **Le Teil et Baix:** Caracole.
- **Aubenas:** Mosaïque.
- **Villeneuve-de-Berg:** L'Envol.
- **Lablachère, Les Vans et Largentière:** L'Îlot petits pas.
- **Bourg-Saint-Andéol et Saint-Martin-d'Ardèche:** Tournebulle.

Ces communes servent de repères géographiques. Elles ne garantissent pas qu'une séance ait lieu à une adresse donnée chaque jour. La page départementale ne fournit pas tous les horaires actualisés. Pour connaître le lieu exact, les jours d'ouverture et les éventuelles fermetures, contactez le **centre médico-social de votre secteur**, comme le recommande le Département. Vérifiez aussi l'âge accueilli par la structure choisie.

## Comment préparer une première visite ?

Il n'y a normalement ni dossier ni réservation. Vous pouvez rester peu de temps pour découvrir les lieux, puis repartir selon le rythme de votre enfant. Un bébé qui préfère observer depuis les bras de son parent y a toute sa place.

Si vous venez avec une poussette ou avez besoin d'un accès adapté, renseignez-vous auprès du lieu avant le déplacement.

## Une autre possibilité dans les Gorges de l'Ardèche

Le centre social et culturel intercommunal propose un [espace itinérant parents-enfants](https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant). Il ne s'agit pas d'un LAEP au sens strict: il s'adresse aussi aux futurs parents et aux parents d'enfants plus âgés, accompagnés ou non de leurs enfants. Des professionnels y proposent écoute, ressources et orientation.

L'accueil est **gratuit, libre et sans rendez-vous**. Les permanences sont annoncées le lundi de 9 h 30 à 11 h 30, en alternance à Vallon-Pont-d'Arc, Grospierres, Ruoms et Lanas. Consultez [l'agenda de l'organisateur](https://www.cc-gorgesardeche.fr/au-quotidien/centre-social-et-culturel-enfance-jeunesse/les-parents-familles/lespace-itinerant) pour connaître la commune et la date de la prochaine séance.

La communauté de communes propose également [des rencontres et ateliers pour les familles](https://www.cc-gorgesardeche.fr/les-parents), notamment des temps réservés aux mères seules.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/ | LAEP: découvrir un lieu d’accueil enfants-parents près de chez soi | parentalite
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/parentalite/laep-en-maine-et-loire-ou-aller-avec-son-bebe-et-comment-se-passe-l-accueil/ | LAEP en Maine-et-Loire: où aller avec son bébé et comment se passe l'accueil ? | parentalite | Maine-et-Loire, Pays de la Loire
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/bons-plans/chateau-d-aubenas-en-famille-gratuites-forfait-et-pass-annuel/ | Château d'Aubenas en famille: gratuités, forfait et pass annuel | bons-plans | Aubenas, Ardèche, Auvergne-Rhône-Alpes
- /articles/parentalite/ardeche-ou-trouver-un-lieu-d-accueil-enfants-parents-pres-de-chez-soi/ | Ardèche: où trouver un lieu d'accueil enfants-parents près de chez soi ? | parentalite | Ardèche, Auvergne-Rhône-Alpes
- /articles/cuisine/ateliers-cuisine-et-patisserie-en-ardeche-avec-des-enfants-trois-adresses-selon-leur-age/ | Ateliers cuisine et pâtisserie en Ardèche avec des enfants: trois adresses selon leur âge | cuisine | Ardèche, Auvergne-Rhône-Alpes
- /articles/maison/composter-en-ardeche-ou-obtenir-un-composteur-et-comment-bien-demarrer/ | Composter en Ardèche: où obtenir un composteur et comment bien démarrer | maison | Privas, Ardèche, Auvergne-Rhône-Alpes
- /articles/sorties/grotte-chauvet-2-en-famille-des-animaux-peints-a-l-enquete-scientifique/ | Grotte Chauvet 2 en famille: des animaux peints à l’enquête scientifique | sorties | Vallon-Pont-d’Arc, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-en-ardeche-peut-on-utiliser-scolaire-le-week-end-et-pendant-les-vacances/ | Transport scolaire en Ardèche: peut-on utiliser Scolaire+ le week-end et pendant les vacances? | vie-pratique | Privas, Ardèche, Auvergne-Rhône-Alpes
- /articles/activites/canoe-en-ardeche-avec-des-enfants-6-ou-12-km-quel-parcours-choisir/ | Canoë en Ardèche avec des enfants: 6 ou 12 km, quel parcours choisir ? | activites | Vallon-Pont-d'Arc, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/castagnade-de-joyeuse-2026-avec-des-enfants-venir-samedi-ou-dimanche/ | Castagnade de Joyeuse 2026 avec des enfants: venir samedi ou dimanche? | evenements | Joyeuse, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/dormir-a-tournon-sur-rhone-pour-prendre-le-train-de-l-ardeche-quel-secteur-choisir/ | Dormir à Tournon-sur-Rhône pour prendre le Train de l'Ardèche: quel secteur choisir? | voyages | Tournon-sur-Rhône, Ardèche, Auvergne-Rhône-Alpes
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/mode-de-garde-en-guadeloupe-comment-les-relais-petite-enfance-aident-les-parents/ | Mode de garde en Guadeloupe: comment les relais petite enfance aident les parents | parentalite | Guadeloupe, Guadeloupe
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- opportunity | /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | 2026-10-13T05:01:12.150Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
