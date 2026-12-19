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

### Vérification des hébergements et repli Booking.com

**Obligatoire à chaque phase qui sélectionne, ajoute ou revérifie un hébergement**, y compris pour un lien déjà présent dans un article. Un refus de consultation automatisée de Booking.com n'est ni une preuve de lien cassé ni une raison de renoncer à la vérification.

1. Essaie la fiche partenaire exacte. Si l'accès direct est bloqué (antirobot, 403, challenge ou page illisible), **passe immédiatement à la recherche web** : recherche le nom exact de l'établissement avec la ville et `site:booking.com/hotel/`, puis l'URL ou le slug de la fiche. Compare les résultats pour identifier **le même établissement**, pas seulement un homonyme.
2. À partir de la fiche retrouvée, vérifie les éléments utiles à la décision familiale : identité et adresse, capacité, chambres et couchages, équipements enfants/cuisine/parking, éventuelle caution et conditions particulières. Si un point décisif est ambigu, recoupe-le avec le site de l'établissement, un office de tourisme ou une autre fiche fiable. Une ancienne page indexée ne suffit pas à confirmer une condition susceptible d'avoir changé.
3. **Tarifs par dates, disponibilités et conditions de réservation ou d'annulation :** ne les affirme comme vérifiés que si une consultation actuelle et autorisée les établit réellement. Sinon, conserve une formulation conditionnelle invitant à vérifier à la réservation. Ne prétends pas avoir testé l'attribution d'une commission si le suivi du lien ne peut pas être contrôlé.
4. Si l'identité de la fiche ou un critère familial indispensable reste invérifiable après la recherche alternative, cherche **une autre offre partenaire pertinente et vérifiable**, sans conserver d'affirmation douteuse. En revanche, **ne remplace pas et ne supprime pas un hébergement pertinent uniquement parce que Booking.com refuse l'accès direct**.
5. Contrôle que l'URL retenue correspond bien à l'établissement décrit et préserve le lien partenaire existant lorsqu'il est pertinent. Utilise les sources officielles pour corroborer les faits, sans ajouter dans le corps un lien de réservation officiel concurrent lorsqu'un lien partenaire pertinent existe.

Dans le rapport, indique les vérifications **effectivement obtenues par le repli web**, et signale seulement les informations essentielles qui restent non confirmées. Ne répète pas « Booking.com bloque l'accès » comme unique bilan si la fiche a pu être retrouvée autrement. N'essaie pas de contourner techniquement les protections du site et n'exige aucun abonnement ou service supplémentaire.

## Candidat validé de la phase précédente

---
title: "Composter au Havre Seine Métropole: les solutions avec ou sans jardin"
subtitle: Composteur gratuit, équipement partagé et collecte des déchets alimentaires
summary: En maison ou en appartement, découvrez comment trier vos déchets alimentaires, obtenir un composteur gratuit et récupérer un bioseau.
slug: composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin
status: published
publishedAt: 2026-11-29T11:04:55+01:00
updatedAt: null
category: maison
readingTime: 3
location:
  city: ""
  department: Seine-Maritime
  region: Normandie
topic:
  key: maison|seine-maritime|composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin|2026
  keywords:
    - composteur gratuit Le Havre Seine Métropole
    - collecte déchets alimentaires
    - compostage collectif Seine-Maritime
image:
  src: /images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin.webp
  alt: Quatre bacs de compostage remplis de déchets végétaux dans un jardin
sources:
  - title: "Le Havre Seine Métropole: composter en pavillon ou en habitat collectif"
    url: https://www.lehavreseinemetropole.fr/amonservice/composter-en-pavillon-ou-en-habitat-collectif
  - title: "Le Havre Seine Métropole: trier mes déchets"
    url: https://www.lehavreseinemetropole.fr/amonservice/trier-mes-dechets
  - title: Guide du tri des déchets alimentaires
    url: https://www.lehavreseinemetropole.fr/sites/default/files/media/downloads/Guide%20des%20d%C3%A9chets%20alimentaires%202024.pdf
  - title: "Le Havre Seine Métropole: déploiement à Perret et Notre-Dame"
    url: https://www.lehavreseinemetropole.fr/actualites/le-deploiement-du-tri-des-dechets-alimentaires-se-poursuit-avec-les-quartiers-perret-et
  - title: "Le Havre Seine Métropole: déploiement à Saint-Vincent"
    url: https://www.lehavreseinemetropole.fr/actualites/les-points-de-collecte-des-dechets-alimentaires-arrivent-dans-le-quartier-saint-vincent
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(11)/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/index.md
  targetSha: 2a484fc8eb9239d396520861841af8d5aaf1b2bc
  targetUrl: /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/
  decision: Selon son logement et son quartier au Havre Seine Métropole, savoir s'il faut demander un composteur individuel ou partagé, utiliser une borne ou un bac marron, où obtenir un bioseau, et quelles matières déposer dans chaque équipement.
  affiliationPotential: "Aucune affiliation naturelle : les composteurs, bioseaux et points de collecte relèvent des services locaux gratuits; ne pas ajouter d'offre payante artificielle."
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: uncertain
    basis: "Visibilité récente : 24 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-12
    peakEnd: 2026-12-14
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 24
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - bioseau le havre
reviewAt: 2027-06-01
---

Les épluchures du dîner et le marc du café peuvent quitter la poubelle ordinaire, même lorsqu'on vit en appartement. Au Havre et dans les communes environnantes, plusieurs solutions permettent de trier les déchets alimentaires en famille, selon la place disponible chez soi et les équipements du quartier.

## Vous avez un jardin: demander un composteur gratuit

Si vous habitez un pavillon avec jardin, vous pouvez demander gratuitement un composteur individuel à Le Havre Seine Métropole, à raison d'un par foyer. Le formulaire de demande est accessible depuis la [page consacrée au compostage](https://www.lehavreseinemetropole.fr/amonservice/composter-en-pavillon-ou-en-habitat-collectif).

Choisissez un emplacement accessible toute l'année, sur la terre et près d'une réserve de feuilles mortes. Le compost mûr pourra enrichir le sol du potager ou des massifs.

## Vous vivez en immeuble: envisager un équipement partagé

<!-- article-image-body:01 -->

![Composteurs collectifs au pied des immeubles du quartier de la Bellangerais à Rennes](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-01.webp)

*Photo: [Jacques Le Letty](https://commons.wikimedia.org/wiki/File:Composteur_collectif_%C3%A0_Rennes.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Si votre résidence possède un espace extérieur commun, discutez avec les voisins et le gestionnaire de l'immeuble de la possibilité d'installer un composteur collectif. Prévoyez ensemble l'entretien du bac et l'approvisionnement en matière sèche.

La collectivité propose un formulaire pour les résidences sur sa page consacrée au compostage. Pour installer un équipement dans un quartier sur le domaine public, contactez le maître composteur de la métropole: une étude de faisabilité précède toute installation.

## Sans jardin: repérer la collecte des déchets alimentaires

<!-- article-image-body:02 -->

![Bioseau destiné à la collecte des déchets de cuisine](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-02.webp)

<!-- /article-image-body:02 -->

Certains foyers bénéficient d'un ramassage hebdomadaire des biodéchets dans un bac marron. Des bornes alimentaires sont aussi déployées progressivement sur le territoire. La Métropole prévoit d'équiper les 54 communes d'ici fin 2027. Au Havre, elle a annoncé la mise en service de [47 points à Perret et Notre-Dame](https://www.lehavreseinemetropole.fr/actualites/le-deploiement-du-tri-des-dechets-alimentaires-se-poursuit-avec-les-quartiers-perret-et) à partir du 16 novembre 2026, puis de [26 points à Saint-Vincent](https://www.lehavreseinemetropole.fr/actualites/les-points-de-collecte-des-dechets-alimentaires-arrivent-dans-le-quartier-saint-vincent) à partir du 14 décembre 2026.

Consultez la [carte officielle des points de collecte](https://www.lehavreseinemetropole.fr/amonservice/trier-mes-dechets) ou l'outil [TriPratik](https://tripratik.lehavreseinemetropole.fr/) pour trouver les équipements et les jours de collecte correspondant à votre adresse.

## Où récupérer un bioseau gratuit?

Sur la page officielle de tri indiquée ci-dessus, descendez jusqu'à la carte, cliquez sur « Filtrer » et sélectionnez les points de retrait des bioseaux. Repérez le lieu le plus proche avant de vous déplacer. Ce récipient gratuit sert à transporter les déchets de cuisine vers une borne, un composteur ou un bac marron.

## Quels déchets mettre de côté?

<!-- article-image-body:03 -->

![Déchets de légumes déposés pour former du compost dans un jardin en Bretagne](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-03.webp)

*Photo: [Tsaag Valren](https://commons.wikimedia.org/wiki/File:D%C3%A9chets_de_cuisine_pour_compost.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Les consignes varient selon l'équipement utilisé.

- Composteur domestique: privilégiez les épluchures, le marc de café et les matières végétales sèches. La collectivité déconseille les restes de viande et les coquillages, notamment pour éviter d'attirer des nuisibles.
- Bornes alimentaires: les restes de repas, y compris viande, poisson et coquillages, sont acceptés. Retirez les emballages des produits périmés. N'ajoutez ni déchets verts ni sacs plastiques, même biodégradables.
- Bac marron collecté à domicile: les consignes élargies autorisent également les restes carnés et les coquilles de fruits de mer, en plus des petits déchets verts. Les sacs plastiques, même biodégradables, restent interdits.

Pour un composteur partagé, respectez les consignes affichées sur place. Le [guide officiel des déchets alimentaires](https://www.lehavreseinemetropole.fr/sites/default/files/media/downloads/Guide%20des%20d%C3%A9chets%20alimentaires%202024.pdf) détaille les différentes solutions.

## Installer une routine familiale, même en hiver

Placez le bioseau près du plan de travail et videz-le régulièrement. Une feuille de journal au fond facilite son nettoyage. Si vous utilisez une borne publique, profitez d'un trajet habituel pour y déposer vos déchets.

Avant de jeter un reste de repas encore consommable, consultez nos conseils pour [conserver les plats maison au réfrigérateur](https://www.fam-space.fr/articles/cuisine/restes-de-repas-maison-combien-de-temps-les-garder-au-refrigerateur/).

Au jardin, gardez des feuilles mortes à l'abri pour les mélanger aux apports humides de cuisine. Brassez le mélange à chaque apport. En hiver, la décomposition ralentit naturellement.

Les enfants peuvent participer en mettant les épluchures de côté ou en ajoutant des feuilles sèches avec un adulte. Pour apprendre à mieux utiliser les ressources du jardin, la métropole propose également des ateliers Jardin au Naturel animés par ses maîtres composteurs, accessibles depuis sa page consacrée au compostage.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(11)/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/index.md

---
title: "Composter au Havre Seine Métropole: les solutions avec ou sans jardin"
subtitle: Composteur gratuit, équipement partagé et collecte des déchets alimentaires
summary: En maison ou en appartement, découvrez comment trier vos déchets alimentaires, obtenir un composteur gratuit et récupérer un bioseau.
slug: composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin
status: published
publishedAt: 2026-11-29T11:04:55+01:00
updatedAt: null
category: maison
readingTime: 3
location:
  city: ""
  department: Seine-Maritime
  region: Normandie
topic:
  key: maison|seine-maritime|composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin|2026
  keywords:
    - composteur gratuit Le Havre Seine Métropole
    - collecte déchets alimentaires
    - compostage collectif Seine-Maritime
image:
  src: "/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin.webp"
  alt: "Quatre bacs de compostage remplis de déchets végétaux dans un jardin"
sources:
  - title: "Le Havre Seine Métropole: composter en pavillon ou en habitat collectif"
    url: https://www.lehavreseinemetropole.fr/amonservice/composter-en-pavillon-ou-en-habitat-collectif
  - title: "Le Havre Seine Métropole: trier mes déchets"
    url: https://www.lehavreseinemetropole.fr/amonservice/trier-mes-dechets
  - title: Guide du tri des déchets alimentaires
    url: https://www.lehavreseinemetropole.fr/sites/default/files/media/downloads/Guide%20des%20d%C3%A9chets%20alimentaires%202024.pdf
---

Les épluchures du dîner et le marc du café peuvent quitter la poubelle ordinaire, même lorsqu'on vit en appartement. Au Havre et dans les communes environnantes, plusieurs solutions permettent de trier les déchets alimentaires en famille, selon la place disponible chez soi et les équipements du quartier.

## Vous avez un jardin: demander un composteur gratuit

Le Havre Seine Métropole met gratuitement un composteur individuel à disposition de chaque foyer. Le formulaire de demande est accessible depuis la [page consacrée au compostage](https://www.lehavreseinemetropole.fr/amonservice/composter-en-pavillon-ou-en-habitat-collectif).

Choisissez un emplacement accessible toute l'année, sur la terre et près d'une réserve de feuilles mortes. Le compost mûr pourra enrichir le sol du potager ou des massifs.

## Vous vivez en immeuble: envisager un équipement partagé

<!-- article-image-body:01 -->

![Composteurs collectifs au pied des immeubles du quartier de la Bellangerais à Rennes](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-01.webp)

*Photo: [Jacques Le Letty](https://commons.wikimedia.org/wiki/File:Composteur_collectif_%C3%A0_Rennes.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Si votre résidence possède un espace extérieur commun, discutez avec les voisins et le gestionnaire de l'immeuble de la possibilité d'installer un composteur collectif. Prévoyez ensemble l'entretien du bac et l'approvisionnement en matière sèche.

La collectivité propose un formulaire pour les résidences sur sa page consacrée au compostage. Pour installer un équipement dans un quartier sur le domaine public, contactez le maître composteur de la métropole: une étude de faisabilité précède toute installation.

## Sans jardin: repérer la collecte des déchets alimentaires

<!-- article-image-body:02 -->

![Bioseau destiné à la collecte des déchets de cuisine](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-02.webp)

<!-- /article-image-body:02 -->

Certains foyers bénéficient d'un ramassage hebdomadaire des biodéchets dans un bac marron. Des bornes alimentaires sont aussi déployées progressivement sur le territoire. Selon les informations de la collectivité actualisées le 29 mai 2026, ce déploiement doit se poursuivre jusqu'en 2027.

Consultez la [carte officielle des points de collecte](https://www.lehavreseinemetropole.fr/amonservice/trier-mes-dechets) ou l'outil [TriPratik](https://tripratik.lehavreseinemetropole.fr/) pour trouver les équipements et les jours de collecte correspondant à votre adresse.

La carte permet également de filtrer les lieux de retrait des bioseaux. Ce petit récipient offert par la collectivité facilite le transport des déchets depuis la cuisine.

## Quels déchets mettre de côté?

<!-- article-image-body:03 -->

![Déchets de légumes déposés pour former du compost dans un jardin en Bretagne](/images/articles/2026/11/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin-body-03.webp)

*Photo: [Tsaag Valren](https://commons.wikimedia.org/wiki/File:D%C3%A9chets_de_cuisine_pour_compost.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Les consignes varient selon l'équipement utilisé.

- Composteur domestique: privilégiez les épluchures, le marc de café et les matières végétales sèches. La collectivité déconseille les restes de viande et les coquillages, notamment pour éviter d'attirer des nuisibles.
- Bornes alimentaires: les restes de repas, y compris viande, poisson et coquillages, sont acceptés. Retirez les emballages des produits périmés. N'ajoutez ni déchets verts ni sacs plastiques, même biodégradables.
- Bac marron collecté à domicile: les consignes élargies autorisent également les restes carnés et les coquilles de fruits de mer, en plus des petits déchets verts. Les sacs plastiques, même biodégradables, restent interdits.

Pour un composteur partagé, respectez les consignes affichées sur place. Le [guide officiel des déchets alimentaires](https://www.lehavreseinemetropole.fr/sites/default/files/media/downloads/Guide%20des%20d%C3%A9chets%20alimentaires%202024.pdf) détaille les différentes solutions.

## Installer une routine familiale, même en hiver

Placez le bioseau près du plan de travail et videz-le régulièrement. Une feuille de journal au fond facilite son nettoyage. Si vous utilisez une borne publique, profitez d'un trajet habituel pour y déposer vos déchets.

Avant de jeter un reste de repas encore consommable, consultez nos conseils pour [conserver les plats maison au réfrigérateur](https://www.fam-space.fr/articles/cuisine/restes-de-repas-maison-combien-de-temps-les-garder-au-refrigerateur/).

Au jardin, gardez des feuilles mortes à l'abri pour les mélanger aux apports humides de cuisine. Brassez le mélange à chaque apport. En hiver, la décomposition ralentit naturellement.

Les enfants peuvent participer en mettant les épluchures de côté ou en ajoutant des feuilles sèches avec un adulte. Pour apprendre à mieux utiliser les ressources du jardin, la métropole propose également des ateliers Jardin au Naturel animés par ses maîtres composteurs, accessibles depuis sa page consacrée au compostage.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/composter-dans-le-lot-les-solutions-avec-ou-sans-jardin/ | Composter dans le Lot: les solutions avec ou sans jardin | maison | Lot, Occitanie
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-en-seine-saint-denis-les-solutions-gratuites-d-est-ensemble/ | Composter en famille en Seine-Saint-Denis: les solutions gratuites d'Est Ensemble | maison | Seine-Saint-Denis, Île-de-France
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/maison/dechets-alimentaires-a-orleans-metropole-s-organiser-avec-ou-sans-jardin/ | Déchets alimentaires à Orléans Métropole: s’organiser avec ou sans jardin | maison | Loiret, Centre-Val de Loire
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/vie-pratique/bibliotheques-de-rouen-emprunter-gratuitement-outils-instruments-et-jeux/ | Bibliothèques de Rouen: quels jeux, instruments et outils emprunter? | vie-pratique | Rouen, Seine-Maritime, Normandie
- /articles/activites/visiter-le-museum-du-havre-avec-des-enfants-que-decouvrir/ | Visiter le Muséum du Havre avec des enfants: que découvrir ? | activites | Le Havre, Seine-Maritime, Normandie
- /articles/evenements/festival-du-livre-jeunesse-de-rouen-2026-quel-jour-et-quelles-activites-choisir-avec-les-enfants/ | Festival du livre jeunesse de Rouen 2026: dates, tarifs et activités en famille | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/rouen-givree-2026-en-famille-marche-de-noel-et-refuge-givre/ | Rouen Givrée 2026 en famille: marché de Noël et Refuge Givré | evenements | Rouen, Seine-Maritime, Normandie
- /articles/voyages/week-end-a-etretat-en-famille-organiser-deux-jours-autour-des-falaises/ | Week-end à Étretat en famille: organiser deux jours autour des falaises | voyages | Étretat, Seine-Maritime, Normandie
- /articles/sorties/parc-de-cleres-avec-des-enfants-le-pass-famille-vaut-il-le-coup/ | Parc de Clères avec des enfants: le pass famille vaut-il le coup? | sorties | Clères, Seine-Maritime, Normandie
- /articles/bons-plans/musees-gratuits-autour-de-rouen-lesquels-choisir-avec-des-enfants/ | Musées gratuits autour de Rouen: lesquels choisir avec des enfants ? | bons-plans | Rouen, Seine-Maritime, Normandie
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/ | Composteur en Charente: comment s'équiper gratuitement et composter à la maison | maison | Charente, Nouvelle-Aquitaine
- /articles/maison/composter-en-haute-loire-quelles-solutions-avec-ou-sans-jardin/ | Composter en Haute-Loire: quelles solutions avec ou sans jardin? | maison | Haute-Loire, Auvergne-Rhône-Alpes
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne

### Historique Radar lié

- refresh | /articles/vie-pratique/bibliotheques-de-rouen-emprunter-gratuitement-outils-instruments-et-jeux/ | 2026-11-21T17:27:45.428Z
- refresh | /articles/vie-pratique/bibliotheques-de-rouen-emprunter-gratuitement-outils-instruments-et-jeux/ | 2026-12-06T17:33:44.101Z
- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z
- opportunity | /articles/evenements/festival-du-livre-jeunesse-de-rouen-2026-quel-jour-et-quelles-activites-choisir-avec-les-enfants/ | 2026-11-02T00:36:18.455Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
