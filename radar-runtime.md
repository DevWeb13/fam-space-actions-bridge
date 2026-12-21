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
title: "La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants"
subtitle: Concerts pour bébés, récits au piano et formats courts pour choisir une première rencontre avec la musique classique.
summary: "Du 27 au 31 janvier 2027, découvrez Beethoven à Nantes avec les enfants: concerts adaptés, tarifs familiaux, réservations et déplacements."
slug: la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants
status: published
publishedAt: 2026-12-08T17:34:51+01:00
updatedAt: null
eventEndsAt: 2027-01-31
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants|2026
  keywords:
    - Folle Journée Nantes 2027 en famille
    - Beethoven avec les enfants
    - concerts pour bébés Nantes
image:
  src: /images/articles/2026/12/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants.webp
  alt: Orchestre de Paimbœuf photographié lors de La Folle Journée de Nantes en 2007
sources:
  - title: "Nantes Métropole: La Folle Journée de Nantes 2027"
    url: https://metropole.nantes.fr/que-faire-a-nantes/agenda/80296223_la-folle-journee-de-nantes-2027-ouverture-billetterie-le-5-decembre
  - title: "La Folle Journée: venir en famille"
    url: https://follejournee.fr/fr/page/venir-avec-des-enfants
  - title: "Orchestre Lamoureux: Bébé Concerts Beethoven à Nantes"
    url: https://orchestrelamoureux.com/concerts/bebe-concerts-beethoven-2/
  - title: "La Folle Journée: programmation scolaire du vendredi 29 janvier 2027"
    url: https://framaforms.org/sites/default/files/forms/files/programmation_scolaire_-_vendredi_29_janvier_2027.pdf
  - title: "Quatuor Anches Hantées: Un Orchestre en Poche pour les 0-3 ans à Nantes"
    url: https://www.quatuorancheshantees.com/lautre-saison-nantes-44-concert-pour-les-0-3-ans/
  - title: "Simon Zaoui: présentation de la série Sabine et Simon racontent"
    url: https://www.simonzaoui.com/
  - title: "La Folle Journée: constellation des lieux"
    url: https://follejournee.fr/fr/page/constellation-des-lieux
  - title: "La Folle Journée: billetterie et tarifs"
    url: https://follejournee.fr/fr/infos-pratiques/reservations
  - title: "La Folle Journée: FAQ 2027"
    url: https://follejournee.fr/fr/page/faq-1
  - title: "La Folle Journée: modifications du programme"
    url: https://follejournee.fr/fr/page/liste-des-erratum
  - title: "Seven Urban Suites Nantes Centre: chambres et capacités d’accueil"
    url: https://www.7urbansuites.fr/rooms
  - title: "Seven Urban Suites Nantes Centre: équipement des appartements deux pièces"
    url: https://www.7urbansuites.fr/suite
affiliate:
  enabled: true
  type: travel
  destination: Nantes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/index.md
  targetSha: a495a3557629070d480f87796068b25b7197297b
  targetUrl: /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/
  decision: Une famille qui prépare la Folle Journée de Nantes 2027 sait quoi faire si le concert visé est complet, comment venir en train à tarif festival, et quelles règles d'accès aux salles changent son organisation avec des enfants.
  affiliationPotential: "Hébergement existant à conserver: Seven Urban Suites Nantes Centre sur Booking.com, 10 rue Konrad Adenauer, appartement pour quatre avec coin cuisine revérifié par repli web; prix et disponibilités à vérifier aux dates du festival."
  gsc:
    retrievedAt: 2026-12-21T08:55:29.845Z
    dataThrough: 2026-12-19
    signal: needs_query_check
    basis: "Visibilité récente : 93 impressions sur trois jours, puis 25 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-11
    peakEnd: 2026-12-13
    recentStart: 2026-12-17
    recentEnd: 2026-12-19
    peakImpressions: 93
    recentImpressions: 25
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Folle Journée Nantes 2027 en famille
      - Beethoven avec les enfants
      - concerts pour bébés Nantes
---

## Mission retenue
Refresh de l'article sur la Folle Journée de Nantes 2027 en famille, publié le 8 décembre 2026. Le choix des concerts selon l'âge, le tarif Tribu, la Grande Halle à 2 € et les transports Naolib sont déjà bien traités. Il manque trois informations pratiques apparues ou précisées depuis: la bourse officielle de revente, les offres de train festival et les règles d'accès aux salles satellites.

## Pourquoi cette mission
Le snapshot du jour marque cet article en chute rapide d'impressions, cause non établie. Surtout, la FAQ officielle annonce l'ouverture des ventes de la bourse officielle de revente Reelax Tickets le vendredi 18 décembre, après la publication de l'article. Une famille qui trouve son concert complet n'a aujourd'hui aucune réponse dans la page, alors que la billetterie est ouverte depuis le 5 décembre et que les places partent.

## Décision du lecteur
Savoir, avant de réserver ou de se déplacer, comment obtenir des places si le concert visé est complet, comment venir à Nantes en train à tarif réduit, et à quelle heure arriver selon la salle, pour organiser la journée sans stress avec des enfants.

## Faits à traiter
- Bourse officielle de revente et d'achat Reelax Tickets: ouverture des ventes le vendredi 18 décembre 2026, plateforme officielle liée depuis la FAQ du festival. Point décisif à dire clairement: elle concerne uniquement les billets au tarif plein. Une famille au tarif Tribu ou réduit ne doit pas compter dessus pour compléter ses places à ce tarif.
- Train: billet Live TER Pays de la Loire à 5 € le trajet sur les trains et cars régionaux utilisés pour se rendre au festival; billet festival SNCF Voyageurs TER BreizhGo à tarif réduit au départ des gares bretonnes, réservations ouvertes depuis le 10 décembre sur le site SNCF BreizhGo. Vérifier les conditions exactes sur les pages officielles avant d'affirmer un prix ou une période.
- Accès aux salles: lieux satellites (Espace CIC Ouest, Conservatoire, Lieu Unique, Chapelle de l'Immaculée, Musée d'arts, Théâtre Graslin, Planétarium) accessibles uniquement 30 minutes avant le concert; entrée par le parvis de la Grande Halle à la Cité des Congrès pendant les travaux du Grand Auditorium; places numérotées salle Orphée, auditorium du Conservatoire et Théâtre Graslin, placement libre ailleurs; accès pouvant être refusé après le début du concert.
- Détails famille utiles de la FAQ: vestiaire et dépôt de bagages à la Cité des Congrès à 2 €; nourriture, bouteilles d'eau et gourdes autorisées sur le site mais pas de repas dans les salles; billet de concert au Musée d'arts donnant accès gratuit au musée le jour même.
- À préserver tel quel: les concerts bébés et leurs réserves (créneau scolaire du 29 janvier à confirmer), le tarif Tribu et ses justificatifs, la Grande Halle à 2 € avec vente le 14 janvier 2027, la gratuité Naolib deux heures avant et après, la navette Cité-Conservatoire du vendredi au dimanche, et l'hébergement existant.

## Sources de départ
- La Folle Journée, FAQ officielle 2027: bourse Reelax et limite tarif plein, TER Live 5 € et BreizhGo, accès satellites 30 minutes avant, places numérotées, vestiaire, nourriture et gourdes. https://www.follejournee.fr/page/faq-1
- La Folle Journée, page venir en famille et liste des erratums déjà citées dans l'article, à reconsulter pour tout changement de programme. https://follejournee.fr/fr/page/venir-avec-des-enfants
- TER Pays de la Loire et SNCF BreizhGo, pages officielles des offres festival, à ouvrir pour les conditions exactes avant rédaction.

## Affiliation
Conserver l'hébergement existant: Seven Urban Suites Nantes Centre sur Booking.com, 10 rue Konrad Adenauer à Nantes. Identité, adresse, appartement une chambre pour quatre personnes et coin cuisine revérifiés ce jour par repli web (fiche Expedia du même établissement et pages de l'hôtel déjà citées dans l'article). Ne pas affirmer de prix ni de disponibilité pour les dates du festival: formulation conditionnelle invitant à vérifier capacité, prix total, lit bébé et annulation à la réservation. Aucun billet partenaire à ajouter, la billetterie du festival étant directe.

## Continuations internes
- Le guide du musée Dobrée en famille déjà lié en fin d'article reste le relais pour une visite le lendemain, sans le redévelopper.
- Ne pas créer de nouvel article sur la billetterie ou les transports du festival: tout tient dans ce refresh.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/index.md

---
title: "La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants"
subtitle: Concerts pour bébés, récits au piano et formats courts pour choisir une première rencontre avec la musique classique.
summary: "Du 27 au 31 janvier 2027, découvrez Beethoven à Nantes avec les enfants: concerts adaptés, tarifs familiaux, réservations et déplacements."
slug: la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants
status: published
publishedAt: 2026-12-08T17:34:51+01:00
updatedAt: null
eventEndsAt: 2027-01-31
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants|2026
  keywords:
    - Folle Journée Nantes 2027 en famille
    - Beethoven avec les enfants
    - concerts pour bébés Nantes
image:
  src: "/images/articles/2026/12/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants.webp"
  alt: "Orchestre de Paimbœuf photographié lors de La Folle Journée de Nantes en 2007"
sources:
  - title: "Nantes Métropole: La Folle Journée de Nantes 2027"
    url: https://metropole.nantes.fr/que-faire-a-nantes/agenda/80296223_la-folle-journee-de-nantes-2027-ouverture-billetterie-le-5-decembre
  - title: "La Folle Journée: venir en famille"
    url: https://follejournee.fr/fr/page/venir-avec-des-enfants
  - title: "Orchestre Lamoureux: Bébé Concerts Beethoven à Nantes"
    url: https://orchestrelamoureux.com/concerts/bebe-concerts-beethoven-2/
  - title: "La Folle Journée: programmation scolaire du vendredi 29 janvier 2027"
    url: https://framaforms.org/sites/default/files/forms/files/programmation_scolaire_-_vendredi_29_janvier_2027.pdf
  - title: "Quatuor Anches Hantées: Un Orchestre en Poche pour les 0-3 ans à Nantes"
    url: https://www.quatuorancheshantees.com/lautre-saison-nantes-44-concert-pour-les-0-3-ans/
  - title: "Simon Zaoui: présentation de la série Sabine et Simon racontent"
    url: https://www.simonzaoui.com/
  - title: "La Folle Journée: constellation des lieux"
    url: https://follejournee.fr/fr/page/constellation-des-lieux
  - title: "La Folle Journée: billetterie et tarifs"
    url: https://follejournee.fr/fr/infos-pratiques/reservations
  - title: "La Folle Journée: FAQ 2027"
    url: https://follejournee.fr/fr/page/faq-1
  - title: "La Folle Journée: modifications du programme"
    url: https://follejournee.fr/fr/page/liste-des-erratum
  - title: "Seven Urban Suites Nantes Centre: chambres et capacités d’accueil"
    url: https://www.7urbansuites.fr/rooms
  - title: "Seven Urban Suites Nantes Centre: équipement des appartements deux pièces"
    url: https://www.7urbansuites.fr/suite
affiliate:
  enabled: true
  type: travel
  destination: Nantes
---

Du **27 au 31 janvier 2027**, La Folle Journée invite les familles à écouter de la musique classique en direct, à la Cité des Congrès et dans plusieurs lieux de Nantes. Pour cette édition [« Galaxies Beethoven »](https://metropole.nantes.fr/que-faire-a-nantes/agenda/80296223_la-folle-journee-de-nantes-2027-ouverture-billetterie-le-5-decembre), le festival célèbre les 200 ans de la mort du compositeur et explore ses influences comme son héritage.

Avec les enfants, plusieurs portes d’entrée sont possibles: un concert conçu pour les bébés, une histoire accompagnée au piano ou un orchestre dont on découvre les instruments. Inutile de connaître les sonates de Beethoven pour apprécier une mélodie, un changement de rythme ou les gestes des musiciens.

## Avec un tout-petit, choisir un concert conçu pour lui

La [sélection officielle pour les familles](https://follejournee.fr/fr/page/venir-avec-des-enfants) comprend deux propositions pour les bébés: l’Orchestre Lamoureux et le Quatuor Anches Hantées.

**Samedi 30 janvier à 9h45**, le Quatuor Anches Hantées annonce [*Un Orchestre en Poche*, pour les 0-3 ans](https://www.quatuorancheshantees.com/lautre-saison-nantes-44-concert-pour-les-0-3-ans/), à la Cité des Congrès. La fiche des artistes ne précise ni la salle ni la durée: consultez ces indications dans la billetterie avant de réserver. Ce rendez-vous du week-end peut constituer à lui seul la sortie du matin.

Le [*Bébé Concerts Beethoven* de l’Orchestre Lamoureux](https://orchestrelamoureux.com/concerts/bebe-concerts-beethoven-2/), dirigé par Adrien Perruchon, propose de chanter, danser et jouer autour de la musique du compositeur, jusqu’à l’*Ode à la joie*. Attention au créneau du vendredi 29 janvier à 9h30, salle Orphée: le [programme scolaire](https://framaforms.org/sites/default/files/forms/files/programmation_scolaire_-_vendredi_29_janvier_2027.pdf) le présente comme réservé aux grandes sections de maternelle. Son ouverture aux familles avec bébés doit donc être confirmée auprès de la billetterie.

Pour une première expérience, gardez du temps libre après le concert plutôt que d’enchaîner immédiatement avec une autre séance. Demandez aussi à la salle où laisser la poussette: son entrée dans l’auditorium n’est pas garantie par les informations disponibles.

## Une histoire au piano pour les plus grands

Dans *Sabine et Simon racontent Beethoven*, Sabine Quindou raconte et Simon Zaoui joue du piano. Le récit donne des personnages et des situations auxquels rattacher la musique: une piste intéressante pour un enfant qui aime les histoires et découvre les concerts.

Le pianiste présente [cette série de concerts-contes à partir de 7 ans](https://www.simonzaoui.com/). Ce repère concerne la série dans son ensemble. Pour Nantes, choisissez votre séance dans la billetterie tout public et vérifiez sa durée ainsi que ses indications d’âge.

Avec un enfant déjà à l’aise pendant une écoute suivie, vous pouvez aussi choisir une œuvre instrumentale. Avant la sortie, écouter brièvement le début de la *Cinquième Symphonie* lui donnera, par exemple, un motif à reconnaître si elle figure au programme retenu. Sur place, chercher quel instrument reprend une mélodie ou regarder les archets bouger ensemble peut nourrir son attention.

## La Grande Halle pour écouter un format court

À la Cité des Congrès, le kiosque C. Bechstein propose des **concerts gratuits de 20 minutes**, mais l’accès à la Grande Halle est payant. Le billet spécifique coûte **2 €**, avec une ouverture des ventes annoncée le **14 janvier 2027**, dans la limite des places disponibles. Un billet daté du jour est nécessaire, selon la [FAQ du festival](https://follejournee.fr/fr/page/faq-1).

Cette formule permet d’écouter un concert court et de découvrir les stands sans réserver plusieurs séances en salle. Consultez les horaires du kiosque pour choisir votre moment de venue. Le billet de la Halle ne remplace pas celui d’un concert en auditorium.

## Réserver les billets et comprendre le tarif Tribu

La [billetterie officielle](https://follejournee.fr/fr/infos-pratiques/reservations) est ouverte depuis le **5 décembre 2026**. Les concerts sont annoncés de **2 à 39 €**, avec un prix propre à chaque séance. **Chaque spectateur doit avoir son billet, bébés compris.**

Le tarif **Tribu** accorde une réduction de **50 % du plein tarif** pour **1 ou 2 adultes accompagnés de 2 à 6 enfants de 0 à 18 ans révolus**. Il est proposé sur l’ensemble des concerts, dans la limite des places disponibles, uniquement en ligne et aux guichets du festival.

Avec un seul enfant, cette offre ne s’applique pas. Les moins de 30 ans bénéficient toutefois d’un tarif réduit de 50 %. Pour les billets à tarif réduit ou Tribu, transmettez les justificatifs demandés depuis votre espace client ou à la billetterie afin de recevoir vos billets.

Avant de payer, vérifiez le montant total pour toute la famille et le lieu de chaque concert. Consultez également les [modifications officielles du programme](https://follejournee.fr/fr/page/liste-des-erratum), puis revenez sur cette page à l’approche de la sortie.

## Repérer les salles et les déplacements

<!-- article-image-body:01 -->

![La Cité des Congrès de Nantes photographiée depuis la rue Valmy](/images/articles/2026/12/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants-body-01.webp)

*Photo: [LisaRlld](https://commons.wikimedia.org/wiki/File:La-cite-nantes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le grand auditorium de la Cité des Congrès ferme temporairement pour travaux. En 2027, le festival se répartit donc davantage dans Nantes. La [liste officielle des lieux](https://follejournee.fr/fr/page/constellation-des-lieux) distingue notamment:

- **La Cité des Congrès**, au 5 rue de Valmy.
- **L’Espace CIC Ouest**, au 2 avenue Jean-Claude Bonduelle.
- **Le Conservatoire**, au 4 rue Gaëtan Rondeau.

Le Conservatoire est un lieu distinct de la Cité. Si vous retenez deux concerts, l’intervalle doit permettre de sortir de salle, de faire le trajet et de s’installer au rendez-vous suivant.

Selon la [FAQ 2027](https://follejournee.fr/fr/page/faq-1), un billet de concert daté du jour donne accès gratuitement aux bus, tramways et busways Naolib **deux heures avant et deux heures après le concert**. Cette gratuité exclut la navette aéroport, les TER, les tram-trains et les parkings-relais. Une navette gratuite entre la Cité et le Conservatoire est également annoncée du vendredi au dimanche.

## Rester une nuit pour profiter de Nantes

Pour transformer le festival en petit séjour, choisissez d’abord votre concert, puis cherchez un logement adapté à la composition de votre famille.

Sur l’île de Nantes, au 10 rue Konrad Adenauer, vous pouvez [consulter les appartements pour quatre du Seven Urban Suites Nantes Centre](https://www.booking.com/hotel/fr/urban-suites-cite-des-congres.fr.html). L’appartement deux pièces dispose d’une chambre, d’un séjour avec canapé convertible et d’un coin cuisine équipé: pratique pour préparer un repas entre deux sorties.

Renseignez vos dates et l’âge des enfants pour vérifier la capacité du logement proposé, le prix total et les conditions d’annulation. Avec un bébé, faites confirmer la disponibilité du lit adapté.

Pour une visite le lendemain, notre guide du [musée Dobrée en famille](/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/) présente les jeux et parcours à choisir selon l’âge des enfants.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/folie-plantes-nantes-2026-famille/ | Folie des plantes 2026 à Nantes: un week-end gratuit à découvrir en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | Festi'Mômes 2026 à Nantes: séances, spectacles et tarifs en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/broyeur-de-vegetaux-a-nantes-metropole-acheter-a-plusieurs-ou-profiter-des-operations-gratuites/ | Broyeur de végétaux à Nantes Métropole: acheter à plusieurs ou profiter des opérations gratuites ? | maison | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/tarification-solidaire-naolib-a-nantes-combien-paie-une-famille-et-comment-faire-la-demande/ | Tarification solidaire Naolib à Nantes: combien paie une famille et comment faire la demande? | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/marais-salants-de-guerande-en-famille-quelle-visite-choisir/ | Marais salants de Guérande en famille: quelle visite choisir? | activites | Guérande, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | 2026-10-17T11:48:00.184Z
- refresh | /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | 2026-12-14T01:34:07.421Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-12-17T19:54:31.454Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z
- refresh | /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | 2026-11-11T11:27:51.931Z
- refresh | /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | 2026-12-10T03:29:43.787Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
