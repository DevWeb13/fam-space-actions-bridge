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
title: "Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants?"
subtitle: Des premiers voyages en fusée aux mystères des trous noirs
summary: Choisissez une séance du planétarium de Saint-Étienne adaptée à vos enfants, dès 5 ans, et préparez votre sortie avec les tarifs et conseils de réservation.
slug: planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants
status: published
publishedAt: 2026-12-06T16:56:42+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Saint-Étienne
  department: Loire
  region: Auvergne-Rhône-Alpes
topic:
  key: activites|saint-etienne|planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants|2026
  keywords:
    - planétarium Saint-Étienne
    - astronomie en famille
    - sortie enfants Loire
    - activité scientifique
image:
  src: /images/articles/2026/12/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants.webp
  alt: Vue extérieure du planétarium de Saint-Étienne en 2019
sources:
  - title: "Planétarium de Saint-Étienne: séances publiques"
    url: https://planetarium.saint-etienne.fr/seances/seances-publiques/
  - title: "Planétarium de Saint-Étienne: tarifs"
    url: https://planetarium.saint-etienne.fr/seances/seances-publiques/tarifs/
  - title: "Planétarium de Saint-Étienne: accès et horaires"
    url: https://planetarium.saint-etienne.fr/chns/
  - title: "Planétarium de Saint-Étienne: nouveautés 2026"
    url: https://planetarium.saint-etienne.fr/2026-nf/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Étienne
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(12)/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/index.md
  targetSha: dd47bbe8cc7c4a8387967b3a6f95144b15cf6231
  targetUrl: /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/
  decision: Choisir, pendant les vacances de Noël 2026, le jour et l'horaire d'une séance du planétarium de Saint-Étienne adaptés à l'âge du plus jeune enfant, puis réserver en connaissance du format classique ou 3D et du budget famille.
  affiliationPotential: "Conserver le lien Booking.com existant vers l'appartement Fauriel Aimé (cours Fauriel), revérifié par recherche web le 20 décembre 2026 : 4 personnes, une chambre avec lit king size, canapé-lit double dans le séjour, cuisine équipée séparée ; disponibilités, tarifs et conditions à formuler au conditionnel, à vérifier à la réservation."
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: uncertain
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-13
    peakEnd: 2026-12-15
    recentStart: 2026-12-16
    recentEnd: 2026-12-18
    peakImpressions: 25
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.333
    focusQueries:
      - planétarium saint etienne
      - planetarium age minimum
      - planetarium saint etienne
      - tarif planetarium
      - planétarium saint etienne programme
---

## Mission retenue
Refresh de l'article « Planétarium de Saint-Étienne en famille : quelles séances choisir selon l'âge des enfants ? », publié le 6 décembre 2026. L'article explique bien le choix par âge, les tarifs et l'accès, mais il ne donne pas le programme concret des vacances de Noël, déjà commencées, et il ignore plusieurs films effectivement programmés pendant ces vacances.

## Pourquoi cette mission
Le snapshot du jour signale une chute rapide de visibilité (25 impressions du 13 au 15 décembre, puis 7 du 16 au 18 ; cause non établie, aucune requête comparable). Ce signal seul ne justifie rien, mais l'examen de l'article montre une lacune indépendante et datée : les familles qui cherchent le programme de Noël tombent sur un renvoi vague au calendrier, alors que le programme officiel jour par jour est publié. Les candidats examinés avant lui n'offraient pas d'amélioration aussi nette : Saint-Malo, La Barben, Moufl'et Compagnie et Loches ont été rafraîchis les 19 et 20 décembre, l'article Dinosaures de Marseille a été mis à jour le 19 décembre au soir avec les animations de Noël, et les tarifs du musée automobile de Reims sont inchangés sur la page officielle.

## Décision du lecteur
Permettre à une famille de repérer, selon l'âge de son plus jeune enfant, les séances des vacances de Noël 2026 qui lui conviennent, les jours où elles ont lieu, et ce qu'elles coûteront, sans devoir ouvrir le tableau officiel complet.

## Faits à traiter
- Ajouter le programme de Noël officiel (19 décembre 2026 au 3 janvier 2027) sous une forme utile, sans recopier tout le tableau : en semaine quatre séances par jour (11 h, 14 h, 15 h 30, 17 h), le week-end deux séances (14 h 30 et 16 h 15), pas de séance de 17 h les 24 et 31 décembre, fermeture les 25 décembre et 1er janvier. Donner des repères par âge plutôt qu'une liste exhaustive, par exemple les jours des films dès 5 ans et ceux des films dès 9 ans, et lier la page officielle du programme de Noël.
- Compléter le choix par âge avec les films programmés à Noël mais absents de l'article : « Voyage d'étoiles, rencontre de deux mondes » (dès 5 ans, fonds marins et Terre-Lune-Soleil), et dès 7 ans « Au-delà du Soleil », « Voyager, à la découverte des planètes géantes 3D », « Lucia, le secret des étoiles filantes 3D » et « Polaris, le mystère de la nuit polaire 3D ». Ne pas transformer l'article en catalogue : une phrase utile par film suffit.
- Préserver ce qui fonctionne : le déroulement film puis médiation (environ 1 h 10), le seuil de 5 ans, le conseil pour les fratries, les tarifs revérifiés inchangés le 20 décembre 2026 (classique 8,40 € / 7,60 € résident / 6,40 € réduit ; 3D 11 € / 9,90 € / 8,80 €), l'exemple de budget famille, l'arrivée 15 minutes avant, les billets en ligne ni échangeables ni remboursables, l'adresse, les bus M6 et M2, l'ascenseur et les deux emplacements fauteuil.
- Actualiser la date de vérification des tarifs et mentionner, si la rédaction le juge utile, les moyens de paiement acceptés sur la page tarifs officielle (chèques-vacances déjà cité, Pass Culture, Pass Région, Laboge), sans affirmer de condition d'éligibilité non lue.
- Le lien direct vers le programme de Noël doit remplacer le renvoi indirect via la page des nouveautés 2026.

## Sources de départ
- Programme Noël officiel : https://planetarium.saint-etienne.fr/seances/seances-publiques/programme-noel/
- Séances publiques et âges des films : https://planetarium.saint-etienne.fr/seances/seances-publiques/
- Fiche « Voyage d'étoiles » (dès 5 ans) : https://planetarium.saint-etienne.fr/films/voyet/
- Tarifs officiels : https://planetarium.saint-etienne.fr/seances/seances-publiques/tarifs/

## Affiliation
Conserver l'hébergement existant, l'appartement Fauriel Aimé sur Booking.com, dans le quartier du planétarium. Identité et caractéristiques revérifiées par recherche web le 20 décembre 2026 (fiche retrouvée hors accès direct) : cours Fauriel, 4 personnes, chambre avec lit king size, canapé-lit double, cuisine équipée séparée, ascenseur. La rédaction peut préciser ces couchages au lieu de la formule vague actuelle, en gardant disponibilités, équipements enfants et conditions au conditionnel. Aucune autre affiliation naturelle : la billetterie est celle du planétarium.

## Continuations internes
- Le marché de Noël de Saint-Étienne 2026 peut prendre le relais pour compléter la journée pendant les vacances, sans redévelopper ses horaires dans cet article.
- Le Pass 4 musées à Saint-Étienne reste la page de référence sur ce pass ; ne pas le recalculer ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(12)/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/index.md

---
title: "Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants?"
subtitle: Des premiers voyages en fusée aux mystères des trous noirs
summary: Choisissez une séance du planétarium de Saint-Étienne adaptée à vos enfants, dès 5 ans, et préparez votre sortie avec les tarifs et conseils de réservation.
slug: planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants
status: published
publishedAt: 2026-12-06T16:56:42+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Saint-Étienne
  department: Loire
  region: Auvergne-Rhône-Alpes
topic:
  key: activites|saint-etienne|planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants|2026
  keywords:
    - planétarium Saint-Étienne
    - astronomie en famille
    - sortie enfants Loire
    - activité scientifique
image:
  src: "/images/articles/2026/12/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants.webp"
  alt: "Vue extérieure du planétarium de Saint-Étienne en 2019"
sources:
  - title: "Planétarium de Saint-Étienne: séances publiques"
    url: https://planetarium.saint-etienne.fr/seances/seances-publiques/
  - title: "Planétarium de Saint-Étienne: tarifs"
    url: https://planetarium.saint-etienne.fr/seances/seances-publiques/tarifs/
  - title: "Planétarium de Saint-Étienne: accès et horaires"
    url: https://planetarium.saint-etienne.fr/chns/
  - title: "Planétarium de Saint-Étienne: nouveautés 2026"
    url: https://planetarium.saint-etienne.fr/2026-nf/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Étienne
---
<!-- article-image-credit -->
*Photo: [AlSepPhoenix](https://commons.wikimedia.org/wiki/File:Planetarium_Saint-Etienne.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Observer les anneaux de Saturne, comprendre comment une fusée décolle ou découvrir ce qui se cache derrière une étoile filante: au planétarium de Saint-Étienne, dans la Loire, les enfants explorent l'espace sous un écran en forme de dôme. Cette sortie scientifique en intérieur associe spectacle et découverte, avec plusieurs films conçus pour différents âges.

## Une séance qui va au-delà du cinéma

Le film occupe environ la première demi-heure. Un médiateur prend ensuite le relais pour explorer le ciel et répondre aux questions du public. Comptez environ 1 h 10 pour la séance, hors accueil.

Les images enveloppent le spectateur, ce qui rend la découverte particulièrement immersive. Pour une première visite avec un enfant sensible à l'obscurité ou aux impressions de mouvement, une projection classique peut être préférable à la 3D.

Le planétarium indique que ses séances ne conviennent pas aux moins de 5 ans. Au-delà, les âges recommandés correspondent principalement à la difficulté des sujets abordés.

## Quel film choisir avec les enfants?

<!-- article-image-body:01 -->

![Décollage de la fusée Saturn V de la mission Apollo 11 le 16 juillet 1969, photographie historique de la NASA](/images/articles/2026/12/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants-body-01.webp)

<!-- /article-image-body:01 -->

### Dès 5 ans: les fusées et les dinosaures

**3-2-1 Décollage !** constitue une bonne introduction pour les petits passionnés de machines et d'expériences. Une aventure animée sert de point de départ pour comprendre la propulsion des fusées.

**Dinosaures, une histoire de survie** intéressera davantage les enfants attirés par les animaux préhistoriques. Le film permet notamment de faire le lien entre l'évolution des espèces et les oiseaux actuels.

### Dès 7 ans: les planètes et les constellations

**La Grande Aventure du système solaire**, proposée en 3D depuis le 20 octobre 2026, invite à comparer les mondes qui entourent notre Soleil. C'est un choix intéressant pour les enfants qui commencent à connaître le nom des planètes.

**One Sky, légendes du ciel** offre une approche différente, mêlant astronomie et récits issus de plusieurs cultures. À privilégier si votre enfant aime les histoires autant que les sciences.

### Dès 9 ans: les grandes questions de l'espace

**Des étoiles aux trous noirs, l'univers invisible dévoilé** s'adresse aux jeunes curieux qui veulent comprendre comment les scientifiques étudient des phénomènes impossibles à observer directement à l'œil nu.

**L'Aventure Apollo 3D** conviendra plutôt aux passionnés de conquête spatiale et d'histoire des missions lunaires.

Pour une fratrie d'âges différents, choisissez d'abord un sujet accessible au plus jeune. La médiation qui accompagne le film permet aussi aux aînés d'approfondir leurs connaissances.

Consultez le [catalogue des séances publiques](https://planetarium.saint-etienne.fr/seances/seances-publiques/) pour retrouver les films et accéder au calendrier de réservation. Tous les titres ne sont pas projetés chaque jour.

## Quel budget prévoir?

Voici les [tarifs officiels](https://planetarium.saint-etienne.fr/seances/seances-publiques/tarifs/) affichés au 6 décembre 2026 pour une séance:

- Projection classique: 8,40 € au plein tarif non-résident, 7,60 € au plein tarif résident et 6,40 € au tarif réduit.
- Projection 3D: respectivement 11 €, 9,90 € et 8,80 €.

Les moins de 25 ans bénéficient du tarif réduit sur justificatif. Le tarif résident concerne Saint-Étienne, Saint-Victor, Rochetaillée et Terrenoire, également sur justificatif.

Pour deux adultes non-résidents et deux enfants au tarif réduit, comptez **29,60 € en classique ou 39,60 € en 3D**. Le supplément de 10 € pour la famille peut aider à choisir entre les deux formats.

Les chèques-vacances sont acceptés. Vérifiez la grille tarifaire avant de réserver, notamment pour une visite en 2027.

## Réserver et rejoindre le planétarium

La salle dispose de 82 places, dont deux emplacements pour fauteuils roulants. Un ascenseur est disponible. Réservez de préférence avant votre déplacement, particulièrement pendant les vacances scolaires, et arrivez 15 minutes en avance: une fois la projection commencée, l'entrée n'est plus possible. Les billets achetés en ligne ne sont ni échangeables ni remboursables.

Le planétarium se trouve à l'Espace Fauriel, au 28 rue Pierre et Dominique Ponchardier, à Saint-Étienne. En bus, les arrêts les plus proches sont Centre de Congrès (M6) et Résidence Guinard (M2). Retrouvez les [informations d'accès et les horaires](https://planetarium.saint-etienne.fr/chns/) ou contactez l'accueil au 04 77 33 43 01 pour préparer une visite nécessitant un aménagement particulier.

Pour les vacances de Noël 2026, le programme est accessible depuis l'[annonce des nouveautés du 27 novembre](https://planetarium.saint-etienne.fr/2026-nf/). Le planétarium ferme le 25 décembre et le 1er janvier. Choisissez votre créneau dans le calendrier des projections plutôt que de vous fier aux horaires de l'accueil téléphonique.

## Prolonger la sortie le temps d'un week-end

Si vous venez de plus loin, [l'appartement Fauriel Aimé](https://www.booking.com/hotel/fr/fauriel-saint-etienne.fr.html), cours Fauriel, est une piste d'hébergement dans le quartier du planétarium. Vérifiez la capacité, les équipements pour les enfants et les disponibilités avant de réserver.

Pour compléter votre programme, découvrez aussi nos [idées de sorties en famille dans la Loire](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/loire/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/pass-4-musees-a-saint-etienne-est-il-interessant-pour-une-famille/ | Pass 4 musées à Saint-Étienne: est-il intéressant pour une famille? | bons-plans | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ? | activites | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/activites/port-aux-cerises-a-draveil-quelle-activite-choisir-selon-l-age-des-enfants/ | Port aux Cerises à Draveil: quelle activité choisir selon l'âge des enfants? | activites | Draveil, Essonne, Île-de-France
- /articles/sorties/chateau-de-boutheon-avec-des-enfants-chateau-parc-ou-billet-couple/ | Château de Bouthéon avec des enfants: château, parc ou billet couplé? | sorties | Andrézieux-Bouthéon, Loire, Auvergne-Rhône-Alpes
- /articles/activites/escape-game-du-chateau-de-la-roche-en-famille-alerte-submersion-des-10-ans/ | Escape game du Château de la Roche en famille: Alerte Submersion dès 10 ans | activites | Saint-Priest-la-Roche, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/voyages/charlieu-en-famille-abbaye-musees-et-balades-dans-la-loire/ | Charlieu en famille: abbaye, musées et balades dans la Loire | voyages | Charlieu, Loire, Auvergne-Rhône-Alpes
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/cantine-et-periscolaire-a-roanne-les-demarches-avant-la-rentree-2026/ | Cantine et périscolaire à Roanne: les démarches avant la rentrée 2026 | vie-pratique | Roanne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/l-aiguille-du-midi-en-famille-a-partir-de-quel-age-monter-a-3-842-metres/ | L'Aiguille du Midi en famille: à partir de quel âge monter à 3 842 mètres ? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/grotte-de-niaux-en-famille-decouvrir-les-animaux-du-salon-noir/ | Grotte de Niaux en famille: découvrir les animaux du Salon Noir | activites | Niaux, Ariège, Occitanie
- /articles/activites/parc-des-loups-du-gevaudan-en-famille-observer-les-meutes-sans-confondre-legende-et-vrai-loup/ | Parc des Loups du Gévaudan en famille: observer les meutes sans confondre légende et vrai loup | activites | Saint-Léger-de-Peyre, Lozère, Occitanie
- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/catamaran-en-famille-a-la-reunion-preparer-sa-premiere-sortie/ | Catamaran en famille à La Réunion: préparer sa première sortie | activites | La Réunion
- /articles/activites/la-cite-de-l-accordeon-a-tulle-en-famille-une-visite-a-ecouter-et-a-explorer/ | La Cité de l'accordéon à Tulle en famille: une visite à écouter et à explorer | activites | Tulle, Corrèze, Nouvelle-Aquitaine
- /articles/activites/au-gosier-decouvrir-la-vie-marine-en-famille-a-l-aquarium-de-la-guadeloupe/ | Au Gosier, découvrir la vie marine en famille à l’Aquarium de la Guadeloupe | activites | Le Gosier, Guadeloupe, Guadeloupe
- /articles/activites/les-alignements-de-carnac-en-famille-comprendre-les-menhirs-et-choisir-sa-visite/ | Les alignements de Carnac en famille: comprendre les menhirs et choisir sa visite | activites | Carnac, Morbihan, Bretagne
- /articles/activites/chateau-de-savigny-les-beaune-en-famille-avions-voitures-et-pompiers/ | Château de Savigny-lès-Beaune en famille: avions, voitures et pompiers | activites | Savigny-lès-Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/marais-salants-de-guerande-en-famille-quelle-visite-choisir/ | Marais salants de Guérande en famille: quelle visite choisir? | activites | Guérande, Loire-Atlantique, Pays de la Loire
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique

### Historique Radar lié

- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-11T17:34:51.991Z
- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-26T12:36:41.860Z
- opportunity | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T18:37:09.008Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-11-14T19:29:50.155Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-12-01T04:34:37.966Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
