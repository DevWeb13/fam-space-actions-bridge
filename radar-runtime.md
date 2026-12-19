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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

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
radar:
  schemaVersion: 1
  phase: 1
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
---

## Mission retenue
Refresh ciblé du guide de compostage et de tri des déchets alimentaires au Havre Seine Métropole, pour aider les habitants en pavillon et en appartement à choisir le service réellement accessible près de chez eux.

## Pourquoi cette mission
Le snapshot GSC signale une baisse rapide de 24 à 4 impressions entre deux fenêtres de trois jours, mais son signal « uncertain » ne prouve aucune perte de classement. La lecture intégrale de l'article sur master révèle deux améliorations indépendantes et vérifiables : « un composteur individuel à disposition de chaque foyer » généralise abusivement une offre que la Métropole distingue entre pavillons et immeubles; et la section « sans jardin » ne donne aucun repère sur les derniers quartiers équipés, bien que le déploiement récent soit documenté officiellement. La requête « bioseau le havre » mérite aussi un parcours de retrait explicite.

## Décision du lecteur
Identifier la bonne solution en fonction du type de logement et de son adresse, savoir comment la demander ou repérer le point disponible, puis trier sans confondre consignes de compostage et collecte alimentaire.

## Faits à traiter
- Corriger la promesse trop générale « un composteur individuel ... à chaque foyer » : la collectivité propose un formulaire pour le compostage en pavillon, un autre pour les équipements au pied des immeubles; toute implantation sur domaine public est étudiée au préalable. Ne promettre ni livraison immédiate ni acceptation automatique d'une demande.
- Conserver les démarches et liens utiles déjà présents : formulaires individuels/collectifs, maître-composteur, carte de collecte, TriPratik, bioseau mis à disposition, ateliers Jardin au Naturel, exemple de routine familiale et crédits des trois images. Expliquer concrètement comment trouver un point de retrait du bioseau avec le filtre de la carte officielle, sans publier d'adresse de retrait non confirmée.
- Actualiser les repères géographiques avec prudence : la Métropole annonce 47 points d'apport volontaire mis en service à partir du 16 novembre 2026 à Perret et Notre-Dame et 26 à partir du 14 décembre 2026 à Saint-Vincent. Rappeler que ce sont des mises en service progressives, non la preuve qu'une borne existe déjà à chaque adresse; consulter la carte actualisée pour le point exact. Ne pas recopier des dates de réunions de quartier déjà passées.
- Préserver les consignes distinctes pour le composteur domestique, le compostage collectif selon les indications affichées, la borne pour déchets alimentaires et le bac marron collecté à domicile : restes carnés et coquillages admis en collecte alimentaire selon dispositif, sacs plastiques même biodégradables exclus; ne pas étendre ces consignes au composteur domestique.
- Rester bref et utile, sans modifier l'article pour la seule date ni attribuer la chute d'impressions à un défaut SEO établi.

## Sources de départ
- Le Havre Seine Métropole, composter en pavillon ou habitat collectif : https://www.lehavreseinemetropole.fr/amonservice/composter-en-pavillon-ou-en-habitat-collectif
- Le Havre Seine Métropole, trier mes déchets et carte des points de retrait : https://www.lehavreseinemetropole.fr/amonservice/trier-mes-dechets
- Saint-Vincent, annonce officielle du 30 novembre 2026 : https://www.lehavreseinemetropole.fr/actualites/les-points-de-collecte-des-dechets-alimentaires-arrivent-dans-le-quartier-saint-vincent
- Perret et Notre-Dame, annonce officielle du 30 octobre 2026 : https://www.lehavreseinemetropole.fr/actualites/le-deploiement-du-tri-des-dechets-alimentaires-se-poursuit-avec-les-quartiers-perret-et

## Affiliation
Aucun partenaire pertinent pour cette démarche locale de tri; les équipements gratuits et les sources de la collectivité suffisent.

## Continuations internes
Le guide général de conservation des restes de repas déjà lié reste pertinent, mais ne pas dupliquer ses conseils alimentaires. Les guides de compostage du Grand Reims, du Lot et de Charente-Maritime concernent d'autres territoires et ne doivent pas être présentés comme applicables au Havre.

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
