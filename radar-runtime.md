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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Refresh de l'article « Dinosaures de Provence à Marseille: les fossiles à découvrir en famille », pour distinguer l'exposition temporaire au Muséum du Palais Longchamp et les activités réellement proposées aux enfants pendant les vacances de Noël 2026.

## Pourquoi cette mission
Le snapshot GSC signale 60 puis 16 impressions sur deux fenêtres de trois jours, avec diagnostic « needs_query_check »: aucune perte de classement n'est démontrée. Une lacune indépendante existe cependant: l'article omet la fermeture exceptionnelle du Muséum à 16 h les jeudis 24 et 31 décembre 2026 et l'animation officielle « Paroles de fossiles » (dès 6 ans, sans réservation). De plus, la fiche actuelle des animations flash indique une réservation *sur place, selon les places disponibles*, alors que le texte envoie les familles vers une réservation conseillée au téléphone. Ce sont des informations pratiques qui changent la décision du lecteur.

## Décision du lecteur
Choisir la formule compatible avec l'âge et le temps disponible, savoir s'il faut réserver une animation et éviter de trouver le Muséum fermé prématurément.

## Faits à traiter
- Préserver l'exposition du 10 octobre 2026 au 20 juin 2027, au Muséum (aile droite), l'approche paléontologique, ses fossiles, « Défi Dino Dessins » jusqu'au 11 avril 2027, la gratuité du parcours permanent, les 6 € / 3 € de l'exposition, la gratuité avant 18 ans et le premier dimanche de chaque mois.
- Ajouter, sans allonger inutilement: fermetures à 16 h les 24 et 31 décembre; maintien des fermetures du 25 décembre et du 1er janvier; rappeler les horaires ordinaires et la pause méridienne. La billetterie ferme normalement 30 minutes avant, sans inférer automatiquement l'heure de dernière admission exceptionnelle.
- Rectifier l'animation flash « Dinosaures de Provence »: à 15 h les mardis, mercredis et samedis du 19 décembre au 2 janvier (hors fermetures); dès 7 ans, environ 20 min; gratuite pour les enfants, comprise dans le droit d'entrée exposition des adultes; **réservation sur place selon disponibilité** d'après la fiche actuelle. Ne pas présenter l'ancienne consigne téléphonique comme obligatoire.
- Mentionner « Paroles de fossiles » dans l'exposition du 19 décembre au 2 janvier, du mardi au samedi de 11 h à 12 h 30 et 16 h 30 à 17 h 30, sauf 24/25/31 décembre et 1er janvier: dès 6 ans, courtes interventions de 5 à 20 minutes, sans réservation, adultes avec entrée expo, enfants gratuits. Les créneaux sont des plages d'animation, pas une visite continue d'une heure et demie.
- En complément facultatif et bref, les livrets-jeux gratuits du parcours permanent (dès 6 ans, environ 20 min, à demander à l'accueil, sans réservation), sans les faire passer pour une activité spécifique à l'exposition des dinosaures.
- Préserver les contraintes PMR et poussettes, risque de fermeture du parc par mistral, accès métro/tram, coordonnées du musée, photo et crédit du visuel Rhabdodon, image hero, lien interne Marseille. Éviter les conseils génériques et la duplication de l'agenda.
- Vérification hébergement: Booking, fiche exacte « L'éclat des 5 Avenues », 58 rue Chape, deux chambres avec lits doubles, 4 voyageurs, cuisine équipée, kit bébé (lit/chaise haute), parking privé payant sous conditions; aucune disponibilité ni condition tarifaire datée vérifiée. Le lien existant est pertinent.

## Sources de départ
- Exposition et horaires officiels: https://musees.marseille.fr/dinosaures-de-provence
- Visite et fermetures de Noël: https://musees.marseille.fr/visite?museum=museum-dhistoire-naturelle-de-marseille-mhnm
- Animations flash (fiche actuelle): https://musees.marseille.fr/animations-flash-dinosaures-de-provence-mhnm
- Paroles de fossiles: https://musees.marseille.fr/animations-paroles-de-fossiles-mhnm
- Livrets-jeux: https://musees.marseille.fr/livrets-jeux-museum-mhnm?museum=museum-dhistoire-naturelle-de-marseille-mhnm
- Tarifs et accessibilité: https://musees.marseille.fr/tarifs?museum=museum-dhistoire-naturelle-de-marseille-mhnm

## Affiliation
L'offre Booking existante reste utile pour un séjour en famille. Ne pas remplacer la billetterie municipale par une offre partenaire non identifiée et ne pas ajouter d'affiliation artificielle.

## Continuations internes
Pour les autres sorties et l'organisation du séjour, conserver le renvoi vers la destination Fam Space Marseille, dont la page publique est accessible. Ne pas dupliquer ses propositions de visites ni les événements indépendants du Palais Longchamp.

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
