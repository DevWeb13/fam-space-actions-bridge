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
title: "À pas contés 2027 à Dijon: quels spectacles choisir en famille?"
subtitle: Du 5 au 19 février, le spectacle vivant à découvrir dès le plus jeune âge
summary: Le festival À pas contés revient à Dijon du 5 au 19 février 2027. Découvrez comment choisir une séance adaptée à vos enfants et préparer votre sortie.
slug: a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille
status: published
publishedAt: 2026-11-29T07:04:07+01:00
updatedAt: null
eventEndsAt: 2027-02-19
category: evenements
readingTime: 4
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: evenements|dijon|a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille|2026
  keywords:
    - festival À pas contés 2027
    - spectacles enfants Dijon
    - sortie famille Côte-d'Or février
image:
  src: /images/articles/2026/11/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille.webp
  alt: Porte Guillaume et place Darcy à Dijon en février 2021
sources:
  - title: "Ville de Dijon: festival À pas contés"
    url: https://www.dijon.fr/agenda/festival-a-pas-contes/
  - title: "Association Bourguignonne Culturelle: festival"
    url: https://abcdijon.org/a-pas-contes/
  - title: "ABC: informations et tarifs du festival"
    url: https://abcdijon.org/a-pas-contes/tarifs-a-pas-contes/
  - title: "La Minoterie: programme de saison 2026-2027"
    url: https://www.laminoterie-jeunepublic.fr/sites/product/files/2026-09/Programme%20de%20saison%2026-27%20VD%C3%A9f-avec%20compression.pdf
  - title: "La Minoterie: informations pratiques"
    url: https://www.laminoterie-jeunepublic.fr/infos-pratiques
affiliate:
  enabled: true
  type: travel
  destination: Dijon
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/index.md
  targetSha: db7866ec8d0d53e42912a79abc41c1ef1f8277f6
  targetUrl: /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/
  decision: Choisir un spectacle du festival À pas contés 2027 adapté à l'âge de chaque enfant, parmi le programme désormais dévoilé, et réserver les bonnes séances en famille
  affiliationPotential: Conserver la carte hébergement Booking existante via Stay22 pour l'ibis Styles Dijon Central, 3 place Grangier, dont la suite famille communicante et la suite avec lits superposés accueillent jusqu'à 4 personnes selon Accor ; vérifier capacité, âge du couchage supérieur, tarifs et disponibilités à la réservation, sans affirmer de prix daté
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: needs_query_check
    basis: "Visibilité récente : 80 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-01
    peakEnd: 2026-12-03
    recentStart: 2026-12-22
    recentEnd: 2026-12-24
    peakImpressions: 80
    recentImpressions: 20
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - festival À pas contés 2027
      - spectacles enfants Dijon
      - sortie famille Côte-d'Or février
---

## Mission retenue
Refresh de l'article sur le festival À pas contés 2027 à Dijon, 27e édition du 5 au 19 février 2027 à Dijon et en Côte-d'Or, organisé par l'Association Bourguignonne Culturelle (abc).

## Pourquoi cette mission
L'article, publié le 29 novembre 2026, dit encore que le programme complet reste à confirmer, ne cite qu'un seul spectacle annoncé (Mon ami·e à La Minoterie) et indique que les prix et l'ouverture des ventes restent à confirmer. Or l'abc a dévoilé la 27e édition lors de son marché d'hiver des 11 et 12 décembre 2026, avec des places de spectacles dès 6 mois, et les fiches spectacles de février 2027 sont désormais en ligne avec bouton de réservation, âges et durées. Le lecteur qui arrive aujourd'hui ne peut donc pas choisir concrètement, alors que les séances familiales du week-end se réservent tôt.

## Décision du lecteur
Choisir, selon l'âge de ses enfants, une ou deux séances précises du festival, avec leurs dates, durées et lieux, et savoir comment et quand réserver.

## Faits à traiter
- Remplacer l'état « programme à confirmer » par le programme dévoilé : retenir une sélection familiale par âge à partir des fiches officielles abc, par exemple À quoi rêvent les méduses dès 2 ans (25 minutes, 9 et 10 février), Keur Mame Boye dès 5 ans (35 minutes, 6 et 7 février), L'ours dès 5 ans (30 minutes, 16 et 17 février), et conserver Mon ami·e dès 6 ans à La Minoterie (12, 14 et 15 février, dimanche 14 février à 16 h, 50 minutes, 7 à 10 € selon la brochure de la salle). Vérifier chaque date, âge, durée, lieu et caractère tout public ou scolaire sur la fiche abc avant écriture ; ne pas présenter une séance scolaire comme ouverte aux familles.
- Actualiser la billetterie : les fiches abc affichent la réservation en ligne ; vérifier les tarifs 2027 par spectacle, l'existence ou non d'un pass, les billets suspendus et les conditions d'achat auprès de l'accueil de l'abc, 4 passage Darcy, sans reprendre les tarifs d'une édition précédente.
- Préserver ce qui reste vrai et utile : choix selon l'âge et la durée, adresse et accès de La Minoterie (75 avenue Jean Jaurès, tram T2 arrêt Jaurès), guichet 30 minutes avant sous réserve de places, signaler un emplacement fauteuil roulant à la réservation, vérifier l'adresse exacte de chaque salle sur le billet.
- Corriger toute formulation qui laisserait croire que chaque spectacle convient dès la naissance : l'âge de référence est celui de la fiche du spectacle choisi.

## Sources de départ
- Association Bourguignonne Culturelle, dévoilement de la 27e édition et places dès 6 mois : https://abcdijon.org/events/event/marche-dhiver-agriculturel/
- Association Bourguignonne Culturelle, fiches spectacles de février 2027, par exemple https://abcdijon.org/events/event/keur-mame-boye/ , https://abcdijon.org/events/event/a-quoi-revent-les-meduses/ , https://abcdijon.org/events/event/lours-2/ et https://abcdijon.org/events/event/mon-ami%c2%b7e/
- Ville de Dijon, fiche du festival, dates du 5 au 19 février 2027 : https://www.dijon.fr/agenda/festival-a-pas-contes/

## Affiliation
Conserver la carte hébergement existante pour l'ibis Styles Dijon Central, place Grangier, utile aux familles qui restent un week-end entre deux spectacles. Identité et adresse confirmées par la fiche Accor (3 place Grangier, 21000 Dijon), qui annonce une suite famille avec chambres communicantes et une suite avec lits superposés, chacune jusqu'à 4 personnes. Ne pas ajouter de lien de réservation officiel concurrent dans le corps, et garder une formulation conditionnelle sur capacité exacte, âge admis pour le couchage supérieur, tarifs et disponibilités. Aucune offre billet partenaire n'est nécessaire : la billetterie du festival reste la voie de réservation des spectacles.

## Continuations internes
- Le guide des visites et sorties à Dijon en famille déjà lié dans l'article prend le relais pour compléter le week-end entre deux séances ; ne pas redévelopper ce sujet ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/index.md

---
title: "À pas contés 2027 à Dijon: quels spectacles choisir en famille?"
subtitle: Du 5 au 19 février, le spectacle vivant à découvrir dès le plus jeune âge
summary: Le festival À pas contés revient à Dijon du 5 au 19 février 2027. Découvrez comment choisir une séance adaptée à vos enfants et préparer votre sortie.
slug: a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille
status: published
publishedAt: 2026-11-29T07:04:07+01:00
updatedAt: null
eventEndsAt: 2027-02-19
category: evenements
readingTime: 4
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: evenements|dijon|a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille|2026
  keywords:
    - festival À pas contés 2027
    - spectacles enfants Dijon
    - sortie famille Côte-d'Or février
image:
  src: "/images/articles/2026/11/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille.webp"
  alt: "Porte Guillaume et place Darcy à Dijon en février 2021"
sources:
  - title: "Ville de Dijon: festival À pas contés"
    url: https://www.dijon.fr/agenda/festival-a-pas-contes/
  - title: "Association Bourguignonne Culturelle: festival"
    url: https://abcdijon.org/a-pas-contes/
  - title: "ABC: informations et tarifs du festival"
    url: https://abcdijon.org/a-pas-contes/tarifs-a-pas-contes/
  - title: "La Minoterie: programme de saison 2026-2027"
    url: https://www.laminoterie-jeunepublic.fr/sites/product/files/2026-09/Programme%20de%20saison%2026-27%20VD%C3%A9f-avec%20compression.pdf
  - title: "La Minoterie: informations pratiques"
    url: https://www.laminoterie-jeunepublic.fr/infos-pratiques
affiliate:
  enabled: true
  type: travel
  destination: Dijon
---

Un premier spectacle avec un bébé, une découverte du cirque avec un enfant de primaire ou une sortie au théâtre avec un adolescent: le festival **À pas contés** permet de partager des expériences artistiques à différents âges. Sa 27e édition se tiendra **du 5 au 19 février 2027 à Dijon et en Côte-d'Or**, comme le confirme la [ville de Dijon](https://www.dijon.fr/agenda/festival-a-pas-contes/).

Organisé par l'Association Bourguignonne Culturelle (ABC), ce rendez-vous international mêle plusieurs disciplines, du théâtre aux arts visuels en passant par la danse et la musique. Au 29 novembre 2026, le programme complet de 2027 reste à confirmer. Certaines salles ont toutefois déjà annoncé leurs rendez-vous.

## Choisir un spectacle selon l'âge de ses enfants

Le festival ne se limite pas aux histoires racontées sur scène. Une création sans paroles, une chorégraphie ou un spectacle de cirque peuvent aussi offrir une belle première rencontre avec le spectacle vivant.

- **Avec un bébé ou un tout-petit:** recherchez les créations expressément destinées à son âge, puis regardez leur durée et leurs conditions d'accueil. Une séance courte en dehors de la sieste est souvent préférable à une longue sortie.
- **En maternelle:** les propositions visuelles ou musicales peuvent être particulièrement intéressantes, selon les goûts de l'enfant. Vérifiez l'âge minimum indiqué pour chaque représentation.
- **À partir de l'école primaire:** les histoires plus développées et les créations abordant des sujets comme l'amitié peuvent ouvrir une discussion après la séance. Avec des frères et sœurs d'âges différents, choisissez une proposition accessible au plus jeune.

L'[organisateur du festival](https://abcdijon.org/a-pas-contes/) annonce des créations destinées à tous les âges, y compris dès la naissance. Cela ne signifie pas que chaque spectacle convient aux nourrissons: fiez-vous à la fiche de la représentation choisie.

## Un rendez-vous déjà annoncé pour les 6 ans et plus

La Minoterie, lieu culturel dédié à la jeunesse à Dijon, accueillera **Mon ami·e**, une création de cirque autour des relations entre enfants. Son [programme de saison 2026-2027](https://www.laminoterie-jeunepublic.fr/sites/product/files/2026-09/Programme%20de%20saison%2026-27%20VD%C3%A9f-avec%20compression.pdf) indique un âge conseillé à partir de 6 ans et des représentations les 12, 14 et 15 février.

Le **dimanche 14 février à 16 h** constitue un créneau pratique pour une sortie familiale. Le spectacle dure 50 minutes et la brochure annonce des places de 7 à 10 €. La halle accueillera également un espace de jeux inspiré d'une cour de récréation. Les autres représentations ont lieu en semaine: vérifiez auprès de la salle lesquelles sont accessibles au public individuel avant de réserver.

La Minoterie se trouve au 75 avenue Jean Jaurès. Le tram T2, arrêt Jaurès, est une solution pratique car les places de stationnement sont peu nombreuses à proximité. Un espace d'attente accueille les familles avant les représentations. Retrouvez les [conditions d'accueil de La Minoterie](https://www.laminoterie-jeunepublic.fr/infos-pratiques/), notamment pour les besoins liés au handicap.

## Réserver ses places et prévoir son budget

Les représentations se choisissent individuellement. Aucun forfait donnant accès à l'ensemble du festival n'a été confirmé pour 2027. En dehors du tarif annoncé pour Mon ami·e, les prix de cette édition et la date d'ouverture des ventes restent à confirmer.

L'ABC indique plusieurs possibilités pour acheter ses places dans ses [informations de billetterie](https://abcdijon.org/a-pas-contes/tarifs-a-pas-contes/): en ligne, auprès de son accueil au 4 passage Darcy à Dijon ou par courriel à accueil@abcdijon.org. Le numéro de la billetterie est le 03 80 30 98 99.

Le guichet sur le lieu du spectacle ouvre 30 minutes avant la séance, sous réserve de places disponibles. L'organisateur annonce également un dispositif de billets suspendus permettant de bénéficier de places gratuites: renseignez-vous auprès de l'accueil de l'ABC pour connaître les disponibilités. Pour une séance adaptée à un âge précis, surtout le week-end, privilégiez la réservation dès que les ventes ouvrent. Si vous avez besoin d'un emplacement accessible en fauteuil roulant, signalez-le lors de votre réservation.

## Organiser une journée ou un week-end à Dijon

La salle Devosge, au 7 rue Devosge, figure sur la fiche municipale du festival, mais toutes les représentations ne s'y déroulent pas. Repérez l'adresse exacte sur chaque billet avant d'organiser vos déplacements.

Pour un week-end, répartir les spectacles sur deux journées permet de varier les disciplines et de découvrir le centre historique entre les séances.

Pour dormir dans le centre entre deux représentations, l'[ibis Styles Dijon Central](https://www.booking.com/hotel/fr/ibis-central.fr.html), place Grangier, propose des chambres familiales. Si vous choisissez une chambre avec lits superposés, attention: le couchage supérieur est réservé aux enfants de 6 à 10 ans. Vérifiez les disponibilités et la capacité selon l'âge de vos enfants avant de réserver.

Pour compléter le séjour entre les spectacles, retrouvez nos idées de [visites et sorties à Dijon en famille](https://www.fam-space.fr/destinations/bourgogne-franche-comte/cote-d-or/dijon/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | Festival des Petits Explorateurs 2026 à Dijon: ateliers, horaires et tarifs | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | Foire de Dijon 2026 avec les enfants: gratuités, ateliers et Ferme Côte-d'Or | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/parentalite/cercles-de-parents-en-cote-d-or-trois-seances-gratuites-pour-echanger-pendant-les-premieres-annees/ | Cercles de Parents en Côte-d'Or: trois séances gratuites pour échanger pendant les premières années | parentalite | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-plein-sens-a-charleville-mezieres-quels-spectacles-voir-en-famille-en-fevrier-2027/ | Festival Plein sens à Charleville-Mézières: quels spectacles voir en famille en février 2027 ? | evenements | Charleville-Mézières, Ardennes, Grand Est
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/sorties/a-dijon-decouvrir-la-gastronomie-en-famille-a-la-cite/ | À Dijon, découvrir la gastronomie en famille à la Cité | sorties | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | Électroménager en panne à Dijon: réparer ou acheter reconditionné | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | Fête foraine de Dijon 2026: dates, horaires et budget avec les enfants | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/bons-plans/vacaf-2026-en-cote-d-or-jusqu-a-80-du-sejour-pris-en-charge/ | VACAF 2026 en Côte-d'Or: jusqu'à 80 % du séjour pris en charge | bons-plans | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/chateau-de-savigny-les-beaune-en-famille-avions-voitures-et-pompiers/ | Château de Savigny-lès-Beaune en famille: avions, voitures et pompiers | activites | Savigny-lès-Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/cuisine/a-beaune-fabriquer-sa-moutarde-en-famille-et-l-utiliser-en-cuisine/ | À Beaune, fabriquer sa moutarde en famille et l’utiliser en cuisine | cuisine | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/voyages/week-end-dans-l-auxois-en-famille-chateau-de-bussy-rabutin-et-semur-en-auxois/ | Week-end dans l'Auxois en famille: château de Bussy-Rabutin et Semur-en-Auxois | voyages | Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/visiter-l-abbaye-de-fontenay-avec-des-enfants-meme-en-hiver/ | Visiter l'abbaye de Fontenay avec des enfants, même en hiver | sorties | Marmagne, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane

### Historique Radar lié

- refresh | /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | 2026-12-16T07:29:10.731Z
- refresh | /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | 2026-12-14T09:35:55.439Z
- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-12-08T22:28:20.074Z
- refresh | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-11-28T09:34:30.839Z
- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-11-22T15:52:27.624Z
- refresh | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-11-12T12:32:06.313Z
- opportunity | /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | 2026-10-30T03:27:02.483Z
- opportunity | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-10-29T14:26:32.277Z
- opportunity | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-10-25T17:34:53.718Z
- opportunity | /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | 2026-10-21T16:31:41.000Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
