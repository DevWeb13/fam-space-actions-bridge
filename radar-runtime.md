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
title: "LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement"
subtitle: Quatre secteurs où trouver un accueil gratuit, sans inscription, avec son tout-petit
summary: Adresses, âges et horaires des lieux d'accueil enfants-parents à Sannois, Jouy-le-Moutier, Saint-Leu-la-Forêt et dans le Sausseron, avec les précautions à connaître avant de venir.
slug: laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement
status: published
publishedAt: 2026-12-16T10:55:33+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Val-d'Oise
  region: Île-de-France
topic:
  key: parentalite|val-d-oise|laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement|2026
  keywords:
    - LAEP Val-d'Oise
    - lieu accueil enfants parents
    - petite enfance Val-d'Oise
    - sortie gratuite bébé
image:
  src: /images/articles/2026/12/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement.webp
  alt: Vue aérienne de Saint-Leu-la-Forêt et Taverny au bord de la forêt de Montmorency, dans le Val-d'Oise
sources:
  - title: "CAF: lieu d'accueil enfants-parents"
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "CAF du Val-d'Oise: lieux d'accueil enfants-parents"
    url: https://www.caf.fr/allocataires/caf-du-val-d-oise/offre-de-service/vie-personnelle/lieux-d-accueil-enfants-parents
  - title: "Sannois: lieu d'accueil enfant-parent"
    url: https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfant-parent
  - title: "Sannois: LAEP du Moulin Vert"
    url: https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfants-parents-laep-du-moulin-vert
  - title: "Jouy-le-Moutier: parentalité et LAEP"
    url: https://www.jouylemoutier.fr/services-demarches/la-petite-enfance/parentalite/
  - title: "Saint-Leu-la-Forêt: RPE et lieux d'accueil"
    url: https://www.saint-leu-la-foret.fr/lieux-dechanges-et-dactivites/
  - title: "Association A Vos Jeux: LAEP Ludopoucet"
    url: https://avosjeux.odoo.com/lieu-d-accueil-enfants-parents
  - title: "Association A Vos Jeux: changements d'horaires à la rentrée 2026"
    url: https://avosjeux.odoo.com/blog/actualites-1/changements-septembre-2026-51
  - title: "Auvers-sur-Oise: petite enfance"
    url: https://www.ville-auverssuroise.fr/scolaire-et-jeunesse/petite-enfance
  - title: "Communauté de communes Sausseron Impressionnistes: LAEP itinérant"
    url: https://www.sausseron-impressionnistes.fr/index.php/lieux-daccueil-enfants-parents-2/
  - title: "Communauté de communes Sausseron Impressionnistes: petite enfance"
    url: https://www.sausseron-impressionnistes.fr/index.php/petite-enfance/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/index.md
  targetSha: 2788c57b3bfb981f8edea6b773b6630f471470e8
  targetUrl: /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/
  decision: Trouver un LAEP près de chez soi dans le Val-d'Oise, y compris à Enghien-les-Bains et dans le secteur de Pontoise, avec adresse, âge accueilli et créneau à confirmer avant de se déplacer
  affiliationPotential: "Absence d'affiliation naturelle: service public gratuit de parentalité, aucun hébergement ni billet à ajouter"
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: uncertain
    basis: "Visibilité récente : 63 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-20
    peakEnd: 2026-12-22
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 63
    recentImpressions: 20
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.28
    focusQueries:
      - laep saint leu la foret
      - laep herblay
      - laep pontoise
      - laep autour de moi
      - laep enghien
---

## Mission retenue
Refresh de l'article LAEP dans le Val-d'Oise: ajouter les secteurs demandés par les lecteurs et absents de la sélection actuelle, sans retirer les quatre secteurs déjà décrits (Sannois, Jouy-le-Moutier, Saint-Leu-la-Forêt, Sausseron).

## Pourquoi cette mission
Baisse rapide d'impressions (63 puis 20 sur trois jours) avec des requêtes par commune: Saint-Leu-la-Forêt est déjà couvert, mais Herblay, Pontoise et Enghien ne le sont pas. La lacune est indépendante du signal: une famille de ces secteurs ne trouve pas de réponse concrète dans l'article.

## Décision du lecteur
Savoir quel LAEP viser près de chez soi dans le Val-d'Oise, à quel âge, quel jour et à quelle adresse, et quoi confirmer avant une première visite.

## Faits à traiter
- Ajouter Enghien-les-Bains: le portail citoyen de la ville liste un Lieu Accueil Enfants Parents au 3 rue Jean Monnet, 95880 Enghien-les-Bains, téléphone 01 39 64 68 73. Les créneaux et l'âge accueilli restent à établir sur une source officielle récente; sans confirmation, donner adresse et contact en invitant à confirmer le créneau, sans inventer d'horaire.
- Ajouter Vauréal, utile au secteur de Pontoise: flyer officiel de la ville (septembre 2025) annonçant un accueil tous les mercredis de 9 h à 12 h hors vacances scolaires, sans rendez-vous, pour les enfants non scolarisés accompagnés d'un adulte ou les futurs parents, Maison de la Petite Enfance, 4 avenue Gandhi, infos au 01 34 24 53 54, espace anonyme et gratuit. Revérifier que ce créneau vaut toujours pour 2026-2027 avant de l'affirmer.
- Herblay et Pontoise: aucune source officielle confirmant un LAEP dans ces communes n'a été trouvée à ce stade. Ne les ajouter que si une source officielle ou directement responsable (mairie, CAF du Val-d'Oise, monenfant.fr) le confirme; sinon, orienter explicitement ces lecteurs vers monenfant.fr et le lieu vérifié le plus proche déjà décrit, sans affirmer qu'il n'existe pas de LAEP dans leur commune.
- Préserver l'existant: principe du LAEP (gratuit, sans inscription, adulte présent, pas une garderie), les quatre secteurs actuels avec leurs précautions (âge minimal incertain à Sannois, horaires divergents à Saint-Leu-la-Forêt et dans le Sausseron), et le renvoi à monenfant.fr recommandé par la CAF du Val-d'Oise.
- Mettre à jour la mention de vérification et les précautions de reprise après les fêtes de fin d'année si les sources le permettent.

## Sources de départ
- Portail citoyen d'Enghien-les-Bains, activités: https://www.espace-citoyens.net/elb/espace-citoyens/Activites/IndexActivitesPubliques
- Ville de Vauréal, flyer LAEP 2025: https://vaureal.fr/sites/vaureal/files/document/2025-09/flyer-laep-2025.pdf
- CAF du Val-d'Oise, lieux d'accueil enfants-parents: https://www.caf.fr/allocataires/caf-du-val-d-oise/offre-de-service/vie-personnelle/lieux-d-accueil-enfants-parents

## Affiliation
Aucune: service public gratuit, sans logique de déplacement ni de réservation. Ne pas ajouter d'hébergement.

## Continuations internes
- Le guide général des LAEP prend le relais sur le fonctionnement commun; ne pas le redévelopper.
- Si Herblay ou Pontoise se confirment plus tard sur source officielle, ils relèveront d'un refresh ultérieur, pas d'une affirmation anticipée.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/index.md

---
title: "LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement"
subtitle: Quatre secteurs où trouver un accueil gratuit, sans inscription, avec son tout-petit
summary: Adresses, âges et horaires des lieux d'accueil enfants-parents à Sannois, Jouy-le-Moutier, Saint-Leu-la-Forêt et dans le Sausseron, avec les précautions à connaître avant de venir.
slug: laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement
status: published
publishedAt: 2026-12-16T10:55:33+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Val-d'Oise
  region: Île-de-France
topic:
  key: parentalite|val-d-oise|laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement|2026
  keywords:
    - LAEP Val-d'Oise
    - lieu accueil enfants parents
    - petite enfance Val-d'Oise
    - sortie gratuite bébé
image:
  src: "/images/articles/2026/12/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement.webp"
  alt: "Vue aérienne de Saint-Leu-la-Forêt et Taverny au bord de la forêt de Montmorency, dans le Val-d'Oise"
sources:
  - title: "CAF: lieu d'accueil enfants-parents"
    url: https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "CAF du Val-d'Oise: lieux d'accueil enfants-parents"
    url: https://www.caf.fr/allocataires/caf-du-val-d-oise/offre-de-service/vie-personnelle/lieux-d-accueil-enfants-parents
  - title: "Sannois: lieu d'accueil enfant-parent"
    url: https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfant-parent
  - title: "Sannois: LAEP du Moulin Vert"
    url: https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfants-parents-laep-du-moulin-vert
  - title: "Jouy-le-Moutier: parentalité et LAEP"
    url: https://www.jouylemoutier.fr/services-demarches/la-petite-enfance/parentalite/
  - title: "Saint-Leu-la-Forêt: RPE et lieux d'accueil"
    url: https://www.saint-leu-la-foret.fr/lieux-dechanges-et-dactivites/
  - title: "Association A Vos Jeux: LAEP Ludopoucet"
    url: https://avosjeux.odoo.com/lieu-d-accueil-enfants-parents
  - title: "Association A Vos Jeux: changements d'horaires à la rentrée 2026"
    url: https://avosjeux.odoo.com/blog/actualites-1/changements-septembre-2026-51
  - title: "Auvers-sur-Oise: petite enfance"
    url: https://www.ville-auverssuroise.fr/scolaire-et-jeunesse/petite-enfance
  - title: "Communauté de communes Sausseron Impressionnistes: LAEP itinérant"
    url: https://www.sausseron-impressionnistes.fr/index.php/lieux-daccueil-enfants-parents-2/
  - title: "Communauté de communes Sausseron Impressionnistes: petite enfance"
    url: https://www.sausseron-impressionnistes.fr/index.php/petite-enfance/
---
<!-- article-image-credit -->
*Photo: [Tab59](https://commons.wikimedia.org/wiki/File:Vue_a%C3%A9rienne_de_la_banlieue_nord_de_Paris_en_bordure_de_la_for%C3%AAt_de_Montmorency.jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Envie de sortir avec votre bébé, de partager un moment de jeu ou de rencontrer d'autres parents ? Dans le Val-d'Oise, plusieurs lieux d'accueil enfants-parents (LAEP) vous reçoivent gratuitement, sans inscription préalable. Les enfants y découvrent des jeux à leur rythme pendant que les adultes peuvent discuter avec d'autres familles ou avec les accueillants.

Voici quatre secteurs où trouver un accueil, avec les âges, les jours et les contacts à connaître. Les horaires étant parfois modifiés pendant les vacances scolaires, mieux vaut les confirmer avant une première visite.

## À quoi ressemble une visite en LAEP ?

L'enfant peut jouer, observer les autres ou rester près de la personne qui l'accompagne. Rien ne l'oblige à participer à une activité. L'adulte reste présent et responsable de lui pendant toute la séance: un LAEP n'est pas une garderie.

L'accueil est fondé sur la liberté de venir, l'anonymat et la confidentialité. Selon la [CAF](https://www.caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), les LAEP s'adressent, dans le cadre national, aux enfants de moins de six ans accompagnés d'un parent ou d'un adulte référent. Chaque lieu peut néanmoins retenir une limite d'âge plus basse. La [CAF du Val-d'Oise](https://www.caf.fr/allocataires/caf-du-val-d-oise/offre-de-service/vie-personnelle/lieux-d-accueil-enfants-parents) présente notamment des accueils destinés aux moins de trois ans.

## Quatre secteurs où aller avec son enfant

### Sannois: le Moulin Vert

Le Moulin Vert se trouve au **1, rue Maurice Bertrand, à Sannois**. Il accueille les familles **le jeudi de 9 h 30 à 11 h 30, hors vacances scolaires**, gratuitement et sans inscription. Les enfants viennent avec un adulte référent.

**Attention si votre bébé a moins de trois mois:** les deux pages de la mairie ne concordent pas. [L'une indique un accueil dès deux mois](https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfant-parent), tandis que [la fiche du Moulin Vert parle de trois mois](https://www.ville-sannois.fr/mon-quotidien/petite-enfance/lieu-daccueil-enfants-parents-laep-du-moulin-vert). Toutes deux indiquent une limite supérieure de quatre ans. Pour un très jeune bébé, confirmez les conditions au **01 39 82 60 40**.

### Jouy-le-Moutier: l'île aux enfants

L'île aux enfants accueille les familles **au Beffroi, 17, allée des Éguérets**, **les mardis et vendredis de 9 h 30 à 11 h 30, hors vacances scolaires**. L'accès est libre, gratuit et sans inscription.

Le lieu est destiné aux **enfants de 0 à 4 ans**, accompagnés d'un parent ou d'un grand-parent. Il s'adresse principalement aux familles qui habitent Jouy-le-Moutier. Si vous résidez ailleurs, demandez si vous pouvez venir avant de vous déplacer. La [ville détaille les conditions](https://www.jouylemoutier.fr/services-demarches/la-petite-enfance/parentalite/). Contact du centre social: **01 34 43 50 50**.

### Saint-Leu-la-Forêt: Ludopoucet

À la **Maison pour Tous, 64, rue du Château**, le LAEP Ludopoucet, animé par l'association A Vos Jeux, reçoit gratuitement et sans inscription les **enfants de 0 à 5 ans** avec un parent ou un grand-parent. Les frères et sœurs de six ans ou plus ne peuvent pas accéder à cet accueil, et les professionnels de la petite enfance n'y accompagnent pas les enfants.

Le **mercredi de 9 h 30 à 12 h** figure parmi les horaires affichés par [l'association](https://avosjeux.odoo.com/lieu-d-accueil-enfants-parents) et par [la mairie](https://www.saint-leu-la-foret.fr/lieux-dechanges-et-dactivites/). Les autres plages diffèrent selon les pages, et l'association a [annoncé des changements d'horaires à partir de septembre 2026](https://avosjeux.odoo.com/blog/actualites-1/changements-septembre-2026-51). **Confirmez donc les créneaux réellement assurés**, particulièrement pendant les petites vacances ou en juillet, au **09 51 80 98 42**.

Un détail pratique: l'association conseille d'apporter des chaussons ou des chaussettes pour les espaces de jeu.

### Auvers-sur-Oise et le Sausseron: un LAEP itinérant

Dans le secteur d'Auvers-sur-Oise, le LAEP de la communauté de communes Sausseron Impressionnistes se déplace entre plusieurs communes. L'accueil est **gratuit, anonyme et sans inscription**. Il est notamment destiné aux jeunes enfants accompagnés de leurs parents ou grands-parents; les futurs parents peuvent aussi être accueillis.

Les informations institutionnelles ne donnent pas exactement la même fréquence: [une page intercommunale évoque les mardis et mercredis de 9 h 30 à 11 h 30](https://www.sausseron-impressionnistes.fr/index.php/lieux-daccueil-enfants-parents-2/), tandis qu'[une autre annonce deux mercredis par mois](https://www.sausseron-impressionnistes.fr/index.php/petite-enfance/). La [ville d'Auvers-sur-Oise](https://www.ville-auverssuroise.fr/scolaire-et-jeunesse/petite-enfance) présente également le principe de cet accueil itinérant.

**Le lieu et les dates doivent être confirmés auprès de l'équipe au 07 85 12 84 37.** Ne partez pas directement à la Maison des familles d'Auvers-sur-Oise sans connaître l'adresse de la séance prévue.

## Et si votre commune n'est pas dans cette sélection ?

Le portail [monenfant.fr, recommandé par la CAF du Val-d'Oise](https://www.caf.fr/allocataires/caf-du-val-d-oise/offre-de-service/vie-personnelle/lieux-d-accueil-enfants-parents), permet de rechercher un LAEP près de chez vous. Avant de vous rendre sur place, vérifiez l'âge accueilli, les éventuelles conditions de résidence, la possibilité de venir avec plusieurs enfants et les fermetures scolaires. Pour les besoins d'accessibilité, contactez directement l'équipe.

Pour comprendre plus largement le fonctionnement de ces lieux, consultez aussi [notre guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/).

*Informations vérifiées sur les sites des organismes responsables le 16 décembre 2026. Les programmes de fin d'année et de reprise en janvier peuvent modifier les accueils habituels.*

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/cuisine/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/ | Manger local dans le Val-d'Oise: paniers, fermes et repas de saison | cuisine | Val-d'Oise, Île-de-France
- /articles/maison/donner-acheter-d-occasion-ou-reparer-dans-le-val-d-oise-cinq-adresses-utiles/ | Donner, acheter d’occasion ou réparer dans le Val-d’Oise: cinq adresses utiles | maison | Cergy, Val-d'Oise, Île-de-France
- /articles/voyages/rejoindre-l-aeroport-paris-cdg-en-famille-rer-b-bus-9517-ou-taxi/ | Aéroport CDG en famille: RER B, bus 9517 ou taxi en 2026? | voyages | Roissy-en-France, Val-d'Oise, Île-de-France
- /articles/vie-pratique/transports-scolaires-dans-le-val-d-oise-imagine-r-csb-ou-scol-r-en-2026-2027/ | Transports scolaires dans le Val-d’Oise: Imagine R, CSB ou Scol’R en 2026-2027 ? | vie-pratique | Cergy, Val-d'Oise, Île-de-France
- /articles/activites/sherwood-parc-avec-des-enfants-quel-billet-choisir-avant-de-reserver/ | Sherwood Parc avec des enfants: quel billet choisir avant de réserver? | activites | Viarmes, Val-d'Oise, Île-de-France
- /articles/evenements/festival-du-cirque-du-val-d-oise-2026-en-famille-tarifs-horaires-et-conseils/ | Festival du Cirque du Val d'Oise 2026 en famille: tarifs, horaires et conseils | evenements | Domont, Val-d'Oise, Île-de-France
- /articles/sorties/gardiens-temps-villarceaux-famille-2026/ | Les gardiens du temps à Villarceaux: une dernière visite-jeu le 24 octobre | sorties | Chaussy, Val-d'Oise, Île-de-France
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est

### Historique Radar lié

- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T17:24:32.028Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | 2026-12-21T14:23:18.771Z
- refresh | /articles/cuisine/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/ | 2026-12-13T16:36:57.523Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/voyages/rejoindre-l-aeroport-paris-cdg-en-famille-rer-b-bus-9517-ou-taxi/ | 2026-10-15T09:28:56.552Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
