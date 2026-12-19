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
title: "Dinosaures de Provence à Marseille: les fossiles à découvrir en famille"
subtitle: Au Muséum du Palais Longchamp, une plongée dans la Provence d'il y a 73 millions d'années
summary: Au Muséum de Marseille, découvrez en famille les dinosaures de Provence, leurs fossiles et le travail des paléontologues. Tarifs et visite.
slug: dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille
status: published
publishedAt: 2026-12-08T22:03:41+01:00
updatedAt: null
eventEndsAt: 2027-06-20
category: evenements
readingTime: 5
location:
  city: Marseille
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: evenements|marseille|dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille|2026
  keywords:
    - Dinosaures de Provence Marseille
    - exposition dinosaures Palais Longchamp
    - Muséum histoire naturelle Marseille famille
    - sortie dinosaures Bouches-du-Rhône
image:
  src: /images/articles/2026/12/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille.webp
  alt: Façade du Muséum d'histoire naturelle au Palais Longchamp à Marseille
sources:
  - title: "Ville de Marseille: Dinosaures de Provence, exposition et informations pratiques"
    url: https://musees.marseille.fr/dinosaures-de-provence
  - title: "Ville de Marseille: sur les traces des dinosaures de Provence"
    url: https://musees.marseille.fr/sur-les-traces-des-dinosaures-de-provence-au-museum-dhistoire-naturelle
  - title: "Ville de Marseille: Défi Dino Dessins"
    url: https://musees.marseille.fr/defi-dino-dessins?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: liste des expositions du Muséum"
    url: https://musees.marseille.fr/liste-des-expositions?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: animations flash Dinosaures de Provence"
    url: https://musees.marseille.fr/animations-flash-dinosaures-de-provence-mhnm
  - title: "Ville de Marseille: tarifs du Muséum"
    url: https://musees.marseille.fr/tarifs?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: accès et horaires du Muséum"
    url: https://musees.marseille.fr/visite?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: accueil des familles dans les musées"
    url: https://musees.marseille.fr/familles?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: Paroles de fossiles"
    url: https://musees.marseille.fr/animations-paroles-de-fossiles-mhnm
affiliate:
  enabled: true
  type: travel
  destination: Marseille
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/index.md
  targetSha: a4d4aa8a210101faecb9e9ff6452d245fde7ddc1
  targetUrl: /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/
  decision: Organiser la visite de Dinosaures de Provence avec des enfants selon leur âge et la date, en distinguant exposition libre, animations guidées, activités sans réservation, horaires exceptionnels et coût réellement applicable.
  affiliationPotential: Conserver l'hébergement Booking L'éclat des 5 Avenues à Marseille (appartement deux chambres pour quatre, cuisine, kit bébé annoncé) pour les familles en séjour; aucune billetterie partenaire précise de cette exposition n'a été vérifiée, donc conserver le service municipal utile sans créer d'offre fictive. Prix, disponibilité, parking et annulation de l'hébergement à confirmer selon dates.
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: needs_query_check
    basis: "Visibilité récente : 60 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-10
    peakEnd: 2026-12-12
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 60
    recentImpressions: 16
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Dinosaures de Provence Marseille
      - exposition dinosaures Palais Longchamp
      - Muséum histoire naturelle Marseille famille
      - sortie dinosaures Bouches-du-Rhône
---

<!-- article-image-credit -->
*Photo: [Moumousse13](https://commons.wikimedia.org/wiki/File:Palais_Longchamps_MHN_Marseille.JPG) - [CC BY 2.5](https://creativecommons.org/licenses/by/2.5/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Des dinosaures ont vécu en Provence, bien avant l'existence de Marseille et de ses paysages actuels. Leurs traces se découvrent aujourd'hui au **Muséum d'histoire naturelle**, dans l'aile droite du Palais Longchamp. Jusqu'au **20 juin 2027**, l'exposition « Dinosaures de Provence » emmène les familles 73 millions d'années en arrière, à la rencontre des fossiles découverts dans la région et des scientifiques qui les étudient.

Conçue avec le Muséum d'Aix-en-Provence, cette sortie ne se limite pas à regarder des images de dinosaures: elle raconte ce que les chercheurs savent réellement de ces animaux et comment ils l'ont appris.

## Des œufs, des dents et des empreintes trouvés en Provence

<!-- article-image-body:01 -->

![Moulage de squelette de Rhabdodon photographié en 2009, distinct des pièces de l'exposition marseillaise](/images/articles/2026/12/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille-body-01.webp)

*Photo: [Ghedoghedo](https://commons.wikimedia.org/wiki/File:Rhabdodon_skeleton.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La région d'Aix-en-Provence est réputée pour ses gisements d'œufs de dinosaures. Les recherches ont également mis au jour des **ossements, des dents et des empreintes de pas**. Ces traces ne racontent pas toutes la même chose: un os aide à comprendre l'anatomie, une dent donne des indices sur l'alimentation, tandis qu'une empreinte renseigne sur les déplacements.

Parmi les dinosaures provençaux présentés dans le [parcours de l'exposition](https://musees.marseille.fr/dinosaures-de-provence), le **Rhabdodon**, un herbivore du Crétacé, permet de sortir des espèces très connues des livres et du cinéma. La visite revient également sur Philippe Matheron, l'un des pionniers de la paléontologie en Provence au XIXe siècle.

Avec les enfants, une question donne un bon fil conducteur: **« Comment sait-on qu'un dinosaure est passé ici si personne ne l'a jamais vu? »** Cherchez ensemble ce que chaque type de fossile peut révéler, en observant les pièces et leurs légendes.

## Fossile ou reconstitution: apprendre à faire la différence

Un fossile est un reste ou une trace d'un être vivant ancien conservé dans la roche. Une reconstitution, au contraire, propose une image de l'animal à partir des indices disponibles. La forme du squelette peut être étayée par des os retrouvés, mais la couleur exacte de sa peau relève souvent d'une interprétation.

La [présentation du Muséum](https://musees.marseille.fr/sur-les-traces-des-dinosaures-de-provence-au-museum-dhistoire-naturelle) invite justement à suivre les découvertes scientifiques et l'évolution des représentations de ces animaux.

## Dessins, collections permanentes et animations

Jusqu'au **11 avril 2027**, l'escalier d'honneur présente **16 dessins de dinosaures** réalisés par des visiteurs et des passionnés. Ce [« Défi Dino Dessins »](https://musees.marseille.fr/defi-dino-dessins?museum=museum-dhistoire-naturelle-de-marseille-mhnm) est gratuit à découvrir. Les œuvres ont déjà été sélectionnées: ce n'est pas un concours auquel les enfants peuvent encore s'inscrire, mais une occasion de comparer différentes visions de ces animaux.

Le Muséum propose aussi son parcours permanent **« Terre d'évolution »**, consacré au vivant et à son évolution. Son accès est gratuit, indépendamment du billet de l'exposition temporaire. Cette [autre exposition du Muséum](https://musees.marseille.fr/liste-des-expositions?museum=museum-dhistoire-naturelle-de-marseille-mhnm) permet de prolonger la sortie sans multiplier les lieux à visiter.

Pendant les vacances, du **19 décembre 2026 au 2 janvier 2027**, deux animations permettent d'approfondir la visite avec un médiateur scientifique:

- Dès 7 ans: les [animations flash](https://musees.marseille.fr/animations-flash-dinosaures-de-provence-mhnm), d'environ 20 minutes, ont lieu à 15h les mardis, mercredis et samedis. Inscrivez-vous sur place, sous réserve de places disponibles.
- Dès 6 ans: [Paroles de fossiles](https://musees.marseille.fr/animations-paroles-de-fossiles-mhnm) propose des interventions de 5 à 20 minutes, sans inscription préalable, selon l'affluence. Les médiateurs interviennent du mardi au samedi entre 11h et 12h30 puis entre 16h30 et 17h30, sauf les 24, 25 et 31 décembre et le 1er janvier.

Ces deux animations sont sans supplément pour les adultes munis du billet de l'exposition et gratuites pour les enfants.

## Quel budget pour une visite en famille?

Les tarifs de l'exposition temporaire sont de **6 € pour un adulte au plein tarif** et **3 € au tarif réduit**, sous conditions. **L'entrée est gratuite pour les moins de 18 ans**. Le **premier dimanche de chaque mois**, l'exposition est gratuite pour tous. 

Les [conditions tarifaires des musées municipaux](https://musees.marseille.fr/tarifs?museum=museum-dhistoire-naturelle-de-marseille-mhnm) précisent les justificatifs à présenter pour bénéficier d'une réduction ou d'une gratuité. Les animations ou ateliers peuvent avoir leurs propres conditions: ne les confondez pas avec le simple billet d'entrée.

Pour la visite libre de l'exposition, vous pouvez acheter un billet à la billetterie du musée ou via la [billetterie municipale](https://billetterie-musees.marseille.fr). 

## Horaires, accès et précautions avant de partir

**Adresse:** Muséum d'histoire naturelle, **Palais Longchamp, aile droite, boulevard Philippon, 13004 Marseille**.

Le musée est habituellement ouvert **du mardi au dimanche de 9h à 12h30 et de 13h30 à 18h**, avec fermeture hebdomadaire le lundi, sauf les lundis de Pâques et de Pentecôte. La billetterie ferme **30 minutes avant la fermeture du musée**. Les fermetures annoncées comprennent les **1er janvier, 1er mai, 1er et 11 novembre et 25 décembre**.

**Attention pendant les fêtes: le musée ferme à 16h les 24 et 31 décembre 2026.** Les horaires habituels reprennent les autres jours d'ouverture.

Les transports les plus directs sont le **métro M1, station Cinq-Avenues Longchamp**, et le **tramway T2, arrêt Longchamp**. Les [informations d'accès du Muséum](https://musees.marseille.fr/visite?museum=museum-dhistoire-naturelle-de-marseille-mhnm) précisent également un point important: **le bâtiment n'est pas accessible aux personnes à mobilité réduite**. En cas de besoin particulier, contactez l'équipe avant de prévoir la sortie.

Avec un jeune enfant, prévoyez aussi de laisser la poussette à l'accueil: les deux niveaux du Muséum ne sont pas accessibles en poussette, selon les [consignes d'accueil des familles](https://musees.marseille.fr/familles?museum=museum-dhistoire-naturelle-de-marseille-mhnm).

Enfin, **un fort épisode de vent peut entraîner la fermeture du parc Longchamp et empêcher l'accès au Muséum**. Avant de partir, notamment par jour de mistral, vérifiez l'ouverture auprès de l'accueil au **04 91 14 59 50**.

## Prolonger la visite le temps d'un week-end

Si vous venez de plus loin, le quartier des Cinq-Avenues permet de séjourner près du Palais Longchamp. [L'éclat des 5 Avenues](https://www.booking.com/hotel/fr/eclat-des-5-avenues-marseille.fr.html) propose un appartement pour quatre personnes, avec deux chambres et une cuisine équipée. Les deux chambres disposent chacune d'un lit double. Un lit bébé et une chaise haute sont annoncés, ainsi qu'une place de stationnement payante sur demande. Vérifiez les disponibilités, les équipements bébé et les conditions de réservation pour vos dates.

Pour organiser les autres journées, retrouvez nos [idées de sorties et conseils de séjour à Marseille en famille](https://www.fam-space.fr/destinations/provence-alpes-cote-d-azur/bouches-du-rhone/marseille/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/index.md

---
title: "Dinosaures de Provence à Marseille: les fossiles à découvrir en famille"
subtitle: Au Muséum du Palais Longchamp, une plongée dans la Provence d'il y a 73 millions d'années
summary: Au Muséum de Marseille, découvrez en famille les dinosaures de Provence, leurs fossiles et le travail des paléontologues. Tarifs et visite.
slug: dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille
status: published
publishedAt: 2026-12-08T22:03:41+01:00
updatedAt: null
eventEndsAt: 2027-06-20
category: evenements
readingTime: 5
location:
  city: Marseille
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: evenements|marseille|dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille|2026
  keywords:
    - Dinosaures de Provence Marseille
    - exposition dinosaures Palais Longchamp
    - Muséum histoire naturelle Marseille famille
    - sortie dinosaures Bouches-du-Rhône
image:
  src: "/images/articles/2026/12/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille.webp"
  alt: "Façade du Muséum d'histoire naturelle au Palais Longchamp à Marseille"
sources:
  - title: "Ville de Marseille: Dinosaures de Provence, exposition et informations pratiques"
    url: https://musees.marseille.fr/dinosaures-de-provence
  - title: "Ville de Marseille: sur les traces des dinosaures de Provence"
    url: https://musees.marseille.fr/sur-les-traces-des-dinosaures-de-provence-au-museum-dhistoire-naturelle
  - title: "Ville de Marseille: Défi Dino Dessins"
    url: https://musees.marseille.fr/defi-dino-dessins?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: liste des expositions du Muséum"
    url: https://musees.marseille.fr/liste-des-expositions?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: animations flash Dinosaures de Provence"
    url: https://musees.marseille.fr/animations-flash-sur-la-piste-des-dinosaures-de-provence-mhnm
  - title: "Ville de Marseille: tarifs du Muséum"
    url: https://musees.marseille.fr/tarifs?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: accès et horaires du Muséum"
    url: https://musees.marseille.fr/visite?museum=museum-dhistoire-naturelle-de-marseille-mhnm
  - title: "Ville de Marseille: accueil des familles dans les musées"
    url: https://musees.marseille.fr/familles?museum=museum-dhistoire-naturelle-de-marseille-mhnm
affiliate:
  enabled: true
  type: travel
  destination: Marseille
---
<!-- article-image-credit -->
*Photo: [Moumousse13](https://commons.wikimedia.org/wiki/File:Palais_Longchamps_MHN_Marseille.JPG) - [CC BY 2.5](https://creativecommons.org/licenses/by/2.5/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Des dinosaures ont vécu en Provence, bien avant l'existence de Marseille et de ses paysages actuels. Leurs traces se découvrent aujourd'hui au **Muséum d'histoire naturelle**, dans l'aile droite du Palais Longchamp. Jusqu'au **20 juin 2027**, l'exposition « Dinosaures de Provence » emmène les familles 73 millions d'années en arrière, à la rencontre des fossiles découverts dans la région et des scientifiques qui les étudient.

Conçue avec le Muséum d'Aix-en-Provence, cette sortie ne se limite pas à regarder des images de dinosaures: elle raconte ce que les chercheurs savent réellement de ces animaux et comment ils l'ont appris.

## Des œufs, des dents et des empreintes trouvés en Provence

<!-- article-image-body:01 -->

![Moulage de squelette de Rhabdodon photographié en 2009, distinct des pièces de l'exposition marseillaise](/images/articles/2026/12/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille-body-01.webp)

*Photo: [Ghedoghedo](https://commons.wikimedia.org/wiki/File:Rhabdodon_skeleton.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La région d'Aix-en-Provence est réputée pour ses gisements d'œufs de dinosaures. Les recherches ont également mis au jour des **ossements, des dents et des empreintes de pas**. Ces traces ne racontent pas toutes la même chose: un os aide à comprendre l'anatomie, une dent donne des indices sur l'alimentation, tandis qu'une empreinte renseigne sur les déplacements.

Parmi les dinosaures provençaux présentés dans le [parcours de l'exposition](https://musees.marseille.fr/dinosaures-de-provence), le **Rhabdodon**, un herbivore du Crétacé, permet de sortir des espèces très connues des livres et du cinéma. La visite revient également sur Philippe Matheron, l'un des pionniers de la paléontologie en Provence au XIXe siècle.

Avec les enfants, une question donne un bon fil conducteur: **« Comment sait-on qu'un dinosaure est passé ici si personne ne l'a jamais vu? »** Cherchez ensemble ce que chaque type de fossile peut révéler, en observant les pièces et leurs légendes.

## Fossile ou reconstitution: apprendre à faire la différence

Un fossile est un reste ou une trace d'un être vivant ancien conservé dans la roche. Une reconstitution, au contraire, propose une image de l'animal à partir des indices disponibles. La forme du squelette peut être étayée par des os retrouvés, mais la couleur exacte de sa peau relève souvent d'une interprétation.

La [présentation du Muséum](https://musees.marseille.fr/sur-les-traces-des-dinosaures-de-provence-au-museum-dhistoire-naturelle) invite justement à suivre les découvertes scientifiques et l'évolution des représentations de ces animaux.

## Dessins, collections permanentes et animations

Jusqu'au **11 avril 2027**, l'escalier d'honneur présente **16 dessins de dinosaures** réalisés par des visiteurs et des passionnés. Ce [« Défi Dino Dessins »](https://musees.marseille.fr/defi-dino-dessins?museum=museum-dhistoire-naturelle-de-marseille-mhnm) est gratuit à découvrir. Les œuvres ont déjà été sélectionnées: ce n'est pas un concours auquel les enfants peuvent encore s'inscrire, mais une occasion de comparer différentes visions de ces animaux.

Le Muséum propose aussi son parcours permanent **« Terre d'évolution »**, consacré au vivant et à son évolution. Son accès est gratuit, indépendamment du billet de l'exposition temporaire. Cette [autre exposition du Muséum](https://musees.marseille.fr/liste-des-expositions?museum=museum-dhistoire-naturelle-de-marseille-mhnm) permet de prolonger la sortie sans multiplier les lieux à visiter.

Certaines dates comportent également des **animations flash avec un médiateur scientifique**, proposées à partir de 7 ans pour une durée annoncée de 20 minutes. L'activité est gratuite pour les enfants et comprise dans le droit d'entrée des adultes. Des séances sont annoncées à 15h les mardis, mercredis et samedis pendant les vacances du 19 décembre 2026 au 3 janvier 2027, hors fermetures. Consultez [les dates des animations](https://musees.marseille.fr/animations-flash-sur-la-piste-des-dinosaures-de-provence-mhnm): la réservation au 04 91 14 59 55 est conseillée.

## Quel budget pour une visite en famille?

Les tarifs de l'exposition temporaire sont de **6 € pour un adulte au plein tarif** et **3 € au tarif réduit**, sous conditions. **L'entrée est gratuite pour les moins de 18 ans**. Le **premier dimanche de chaque mois**, l'exposition est gratuite pour tous. 

Les [conditions tarifaires des musées municipaux](https://musees.marseille.fr/tarifs?museum=museum-dhistoire-naturelle-de-marseille-mhnm) précisent les justificatifs à présenter pour bénéficier d'une réduction ou d'une gratuité. Les animations ou ateliers peuvent avoir leurs propres conditions: ne les confondez pas avec le simple billet d'entrée.

Pour la visite libre de l'exposition, vous pouvez acheter un billet à la billetterie du musée ou via la [billetterie municipale](https://billetterie-musees.marseille.fr). 

## Horaires, accès et précautions avant de partir

**Adresse:** Muséum d'histoire naturelle, **Palais Longchamp, aile droite, boulevard Philippon, 13004 Marseille**.

Le musée est habituellement ouvert **du mardi au dimanche de 9h à 12h30 et de 13h30 à 18h**, avec fermeture hebdomadaire le lundi, sauf les lundis de Pâques et de Pentecôte. La billetterie ferme **30 minutes avant la fermeture du musée**. Les fermetures annoncées comprennent les **1er janvier, 1er mai, 1er et 11 novembre et 25 décembre**.

Les transports les plus directs sont le **métro M1, station Cinq-Avenues Longchamp**, et le **tramway T2, arrêt Longchamp**. Les [informations d'accès du Muséum](https://musees.marseille.fr/visite?museum=museum-dhistoire-naturelle-de-marseille-mhnm) précisent également un point important: **le bâtiment n'est pas accessible aux personnes à mobilité réduite**. En cas de besoin particulier, contactez l'équipe avant de prévoir la sortie.

Avec un jeune enfant, prévoyez aussi de laisser la poussette à l'accueil: les deux niveaux du Muséum ne sont pas accessibles en poussette, selon les [consignes d'accueil des familles](https://musees.marseille.fr/familles?museum=museum-dhistoire-naturelle-de-marseille-mhnm).

Enfin, **un fort épisode de vent peut entraîner la fermeture du parc Longchamp et empêcher l'accès au Muséum**. Avant de partir, notamment par jour de mistral, vérifiez l'ouverture auprès de l'accueil au **04 91 14 59 50**.

## Prolonger la visite le temps d'un week-end

Si vous venez de plus loin, le quartier des Cinq-Avenues permet de séjourner près du Palais Longchamp. [L'éclat des 5 Avenues](https://www.booking.com/hotel/fr/eclat-des-5-avenues-marseille.fr.html) propose un appartement pour quatre personnes, avec deux chambres et une cuisine équipée. Un lit bébé est également annoncé. Vérifiez les disponibilités pour vos dates et la composition de votre famille.

Pour organiser les autres journées, retrouvez nos [idées de sorties et conseils de séjour à Marseille en famille](https://www.fam-space.fr/destinations/provence-alpes-cote-d-azur/bouches-du-rhone/marseille/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/visiter-le-museum-du-havre-avec-des-enfants-que-decouvrir/ | Visiter le Muséum du Havre avec des enfants: que découvrir ? | activites | Le Havre, Seine-Maritime, Normandie
- /articles/evenements/ete-marseillais-2026-en-famille/ | Que faire avec les enfants pendant l’Été Marseillais 2026 ? | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/musee-calisson-aix-visite-enfants-2026/ | Musée du Calisson à Aix-en-Provence: une enquête gourmande pour les enfants en 2026 | sorties | Aix-en-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/herofestival-marseille-2026-en-famille-billets-gratuite-enfants-et-conseils/ | HeroFestival Marseille 2026 en famille: billets, gratuité enfants et conseils | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/chateau-d-if-a-marseille-en-famille-bateau-visite-et-tarifs/ | Château d'If à Marseille en famille: bateau, visite et tarifs | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/mucem-en-famille-billets-gratuites-et-conseils-pour-la-visite/ | Mucem Marseille en famille: tarifs 2026, billets et gratuités | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/maison/dechets-tri-mobile-a-marseille-quoi-apporter-sans-aller-a-la-decheterie/ | Déchets’tri mobile à Marseille: quoi apporter sans aller à la déchèterie? | maison | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | Tous en Sons ! 2026 à Marseille: spectacles enfants, âges et tarifs | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | Foire aux santons de Marseille 2026: horaires et visite en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-de-la-mer-2026-a-marseille-avec-des-enfants-quelle-escale-choisir-le-18-octobre/ | Fête de la mer 2026 à Marseille avec des enfants: quelle escale choisir? | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/evenements/mucem-a-la-toussaint-2026-quelle-activite-en-ribambelle-choisir-selon-l-age/ | Mucem à la Toussaint 2026: le programme En Ribambelle avec des enfants | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/sorties/cosquer-mediterranee-avec-des-enfants-age-poussette-tarifs/ | Cosquer Méditerranée avec des enfants: que peut-on visiter selon leur âge? | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/ | Parc animalier de La Barben en famille: préparer sa visite en hiver | activites | La Barben, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/cassis-en-famille-hors-saison-calanques-en-bateau-et-balades/ | Cassis en famille hors saison: calanques en bateau et balades | voyages | Cassis, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/pont-de-gau-en-famille-en-automne-et-en-hiver-flamants-roses-et-marais/ | Pont de Gau en famille en automne et en hiver: flamants roses et marais | voyages | Saintes-Maries-de-la-Mer, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/saint-remy-de-provence-en-famille-glanum-musees-et-entrees-gratuites/ | Saint-Rémy-de-Provence en famille: Glanum, musées et entrées gratuites | bons-plans | Saint-Rémy-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est

### Historique Radar lié

- opportunity | /articles/sorties/cosquer-mediterranee-avec-des-enfants-age-poussette-tarifs/ | 2026-10-03T11:22:17.769Z
- opportunity | /articles/evenements/fete-de-la-mer-2026-a-marseille-avec-des-enfants-quelle-escale-choisir-le-18-octobre/ | 2026-10-06T16:58:51.946Z
- opportunity | /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | 2026-10-23T15:29:55.218Z
- refresh | /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | 2026-11-18T02:27:50.959Z
- opportunity | /articles/evenements/mucem-a-la-toussaint-2026-quelle-activite-en-ribambelle-choisir-selon-l-age/ | 2026-10-04T10:54:39.216Z
- opportunity | /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | 2026-10-31T13:29:50.851Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
