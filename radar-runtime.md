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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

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
title: "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal"
subtitle: Des collections surprenantes aux expositions gratuites du jardin des Carmes
summary: "Parapluies anciens, outils préhistoriques et œuvres d’art: découvrez le musée d’Aurillac en famille, gratuit pour les moins de 26 ans."
slug: le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal
status: published
publishedAt: 2026-12-02T14:00:57+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Aurillac
  department: Cantal
  region: Auvergne-Rhône-Alpes
topic:
  key: sorties|aurillac|le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal|2026
  keywords:
    - musée Aurillac en famille
    - sortie enfants Cantal
    - musée art archéologie Aurillac
image:
  src: /images/articles/2026/12/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal.webp
  alt: Tableau représentant des enfants jouant avec un chat, exposé au musée d'art et d'archéologie d'Aurillac
sources:
  - title: Pays d’Aurillac Tourisme - Collections du musée
    url: https://www.paysaurillactourisme.com/offres/musee-dart-et-darcheologie-aurillac-fr-5076251/
  - title: Ville d’Aurillac - Extension de la gratuité en septembre 2026
    url: https://www.aurillac.fr/musee-a-loeil/
  - title: Musées d’Aurillac - Accueil et expositions
    url: https://musees.aurillac.fr/
  - title: Musées d’Aurillac - Informations pratiques
    url: https://musees.aurillac.fr/visite/
  - title: Musées d’Aurillac - Agenda des animations
    url: https://musees.aurillac.fr/evenements/
affiliate:
  enabled: true
  type: travel
  destination: Aurillac
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/index.md
  targetSha: 396044fbd8977475ffa65b03060b78ef32e1bb3d
  targetUrl: /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/
  decision: Permettre à une famille de choisir entre visite libre des collections, atelier adapté à l'âge des enfants pendant les vacances de Noël et sortie gratuite aux Écuries, en distinguant lieux, frais, réservation et ouvertures.
  affiliationPotential: "Conserver l'option Booking.com déjà intégrée: Urban Style Hotel des Carmes, 20 rue des Carmes, fiche exacte https://www.booking.com/hotel/fr/hoteldelchercitotel.fr.html retrouvée par recherche alternative et recoupée avec le site de l'hôtel et l'office de tourisme. Chambre triple (lit double et simple), piscine couverte, parking privé sur réservation payante: capacité et équipements pour la composition familiale à recontrôler au choix de la chambre. Lit bébé, lit d'appoint et petit-déjeuner enfant mentionnés dans des fiches indexées, mais tarifs, disponibilité et conditions d'annulation non confirmés en temps réel: ne pas garantir. Aucune billetterie partenaire précise et pertinente identifiée pour le musée municipal ou les ateliers."
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: coverage_loss
    basis: "Visibilité récente : 31 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.25), sans recul de classement comparable établi."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 31
    recentImpressions: 8
    commonQueries: 1
    positionDelta: 0.4
    impressionRatio: 0.25
    focusQueries:
      - musée aurillac
      - exposition aurillac
      - musée d'art et d'archéologie d'aurillac
---

## Mission retenue

Actualiser le guide **Le musée d’art et d’archéologie d’Aurillac en famille**, en conservant ses collections permanentes et les informations pratiques, et en intégrant les rendez-vous familiaux vérifiés des vacances de Noël 2026. Le musée et les Écuries sont deux lieux distincts proches du jardin des Carmes.

## Pourquoi cette mission

Dans le snapshot GSC du runtime, article marqué `rapidDrop` avec 31 puis 8 impressions sur deux fenêtres de trois jours; signal `coverage_loss` sans recul de position démontré. Il ne faut pas attribuer arbitrairement la baisse à une erreur SEO. Une lacune indépendante justifie le refresh: l'article décrit génériquement les ateliers, alors que le musée affiche trois séances précises à réserver ou choisir pendant les vacances. La fougasse d'Aigues-Mortes a déjà été corrigée le 13 décembre; Dijon est déjà dans l'historique Radar du 14 décembre et Bergerac a été actualisé le 14 décembre.

## Décision du lecteur

Un parent doit pouvoir choisir le bon programme selon l'âge, la date et son budget, éviter de se présenter à une séance sans réservation et ne pas confondre entrée gratuite au musée et atelier payant.

## Faits à traiter

- **Mardi 22 décembre 2026, 10 h 30-12 h**, « L'art est partout », visite-atelier liée à l'exposition « Unique en son genre », **dès 3 ans avec parent**, **5 € par enfant**, accompagnateur gratuit dans la limite d'un adulte par enfant, **réservation requise**. Réserver la place de l'enfant.
- **Mercredi 23 décembre, 14 h 30-16 h 30**, « P'tites bêtes fantastiques », **7-11 ans**, **5 € par enfant**, **sur réservation**.
- **Mardi 29 décembre, 14 h 30-17 h 30**, « Aurillac en jeu » aux **Écuries**, dans l'exposition « Pentes »: **tout public, gratuit, sans réservation**.
- Conserver les collections parapluies, archéologie, peinture, sciences naturelles, l'adresse du musée **37 rue des Carmes**, l'accessibilité et le téléphone **04 71 45 46 10**; l'accès aux Écuries est gratuit, habituellement **mardi-samedi 14 h-18 h**.
- **Entrée du musée 5 € adulte, gratuit pour les moins de 26 ans, les Aurillacois et tous le premier dimanche du mois** (grille d'information pratique encore partiellement non actualisée à « moins de 18 ans »; privilégier la page d'accueil et l'annonce municipale de septembre 2026).
- **Horaires contradictoires** entre accueil (dimanche-vendredi 14 h-18 h) et page pratique (dimanche-vendredi 11 h-18 h): garder l'avertissement de confirmation avant venue le matin. Fermeture 25 décembre et 1er janvier; fermeture à 17 h les 24 et 31 décembre selon la page pratique.
- Ne pas retirer les crédits images, le lien Destination Cantal, la description des collections ni le passage sur l'hôtel. Indiquer clairement que les ateliers de décembre ne constituent pas une programmation permanente; contrôler le cycle de vie de l'information après les dates.

## Sources de départ

- https://musees.aurillac.fr/evenement/lart-est-partout-art-contemporain/
- https://musees.aurillac.fr/evenement/ptites-betes-fantastiques/
- https://musees.aurillac.fr/evenement/festival-aurillac-en-jeu-2026/
- https://musees.aurillac.fr/evenements/mois/2026-12/
- https://musees.aurillac.fr/
- https://musees.aurillac.fr/visite/
- https://www.aurillac.fr/musee-a-loeil/
- https://www.hoteldescarmes.fr/
- https://www.hoteldescarmes.fr/chambres-sejour-hotel-aurillac-auvergne?RoomId=592

## Affiliation

La prestation principale est une visite municipale et des ateliers: **aucune offre de billetterie partenaire identifiée**. Conserver naturellement l'offre hébergement Booking.com existante pour une famille en week-end, sans ajouter de lien de réservation officiel concurrent ni garantir en temps réel les conditions commerciales. La fiche partenaire exacte est identifiée malgré l'accès direct refusé; adresse et piscine recoupées avec le site hôtelier, chambre triple et conditions de parking sur le site de l'hôtel.

## Continuations internes

- Préserver le lien vers la [Destination Cantal](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/cantal/) pour prolonger le séjour; ne pas développer un guide général d'Aurillac dans cet article.
- Présenter les rendez-vous comme **dates 2026**, sans étirer la page en agenda exhaustif; garder la priorité sur la visite du musée en famille après Noël.
- Ne pas forcer de nouvelle URL, de nouvelle image ou d'`updatedAt` sans correction éditoriale réelle.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/index.md

---
title: "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal"
subtitle: Des collections surprenantes aux expositions gratuites du jardin des Carmes
summary: "Parapluies anciens, outils préhistoriques et œuvres d’art: découvrez le musée d’Aurillac en famille, gratuit pour les moins de 26 ans."
slug: le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal
status: published
publishedAt: 2026-12-02T14:00:57+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Aurillac
  department: Cantal
  region: Auvergne-Rhône-Alpes
topic:
  key: sorties|aurillac|le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal|2026
  keywords:
    - musée Aurillac en famille
    - sortie enfants Cantal
    - musée art archéologie Aurillac
image:
  src: "/images/articles/2026/12/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal.webp"
  alt: "Tableau représentant des enfants jouant avec un chat, exposé au musée d'art et d'archéologie d'Aurillac"
sources:
  - title: Pays d’Aurillac Tourisme - Collections du musée
    url: https://www.paysaurillactourisme.com/offres/musee-dart-et-darcheologie-aurillac-fr-5076251/
  - title: Ville d’Aurillac - Extension de la gratuité en septembre 2026
    url: https://www.aurillac.fr/musee-a-loeil/
  - title: Musées d’Aurillac - Accueil et expositions
    url: https://musees.aurillac.fr/
  - title: Musées d’Aurillac - Informations pratiques
    url: https://musees.aurillac.fr/visite/
  - title: Musées d’Aurillac - Agenda des animations
    url: https://musees.aurillac.fr/evenements/
affiliate:
  enabled: true
  type: travel
  destination: Aurillac
---
<!-- article-image-credit -->
*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_Amigoni_J.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Pourquoi Aurillac est-elle connue pour ses parapluies ? À quoi ressemblaient les outils des premiers habitants du Cantal ? Installé dans les anciens haras nationaux, en plein centre-ville, le musée d’art et d’archéologie permet de passer d’une époque à l’autre au fil de collections très différentes. C’est une bonne idée de sortie lorsque la météo invite à rester au chaud, mais aussi une occasion de découvrir l’histoire locale autrement.

## Des parapluies aux premiers habitants du Cantal

<!-- article-image-body:01 -->

![Armature de parapluie présentée dans les collections du musée d’art et d’archéologie d’Aurillac](/images/articles/2026/12/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal-body-01.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_001.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les parapluies constituent une porte d’entrée originale dans le musée. Leur fabrication fait partie de l’histoire industrielle d’Aurillac. Une sélection de parapluies collectés dans les années 1980 montre notamment comment un objet destiné à protéger de la pluie peut devenir un support publicitaire ou un accessoire de mode.

Avec les enfants, amusez-vous à comparer les motifs et à imaginer le parapluie qu’ils auraient envie de fabriquer.

Les salles archéologiques permettent ensuite de remonter beaucoup plus loin dans le temps. Les outils en pierre, les objets issus de sites antiques et les vestiges médiévaux racontent les transformations de la vie quotidienne dans le Cantal. Parmi eux figurent des éléments provenant de l’ancienne abbaye Saint-Géraud d’Aurillac.

Les amateurs de peinture et de sculpture trouveront aussi des œuvres anciennes et contemporaines. Le parcours présente également des collections de sciences naturelles du Muséum des Volcans. Pour découvrir les différentes collections avant de choisir votre parcours, consultez la [présentation du musée par l’office de tourisme](https://www.paysaurillactourisme.com/offres/musee-dart-et-darcheologie-aurillac-fr-5076251/).

## Les Écuries: une autre exposition, accessible gratuitement

À proximité du musée, dans le jardin des Carmes, les Écuries accueillent des expositions temporaires. Ce second espace possède ses propres horaires et son entrée est libre.

Il ouvre habituellement du mardi au samedi, entre 14h et 18h. Vous pouvez donc y faire un tour le samedi, lorsque les collections du musée sont fermées. Consultez la [programmation des musées municipaux](https://musees.aurillac.fr/) pour savoir quelle exposition est présentée lors de votre passage.

## Ateliers et visites contées pour les enfants

Les musées organisent régulièrement des rendez-vous qui permettent de découvrir les œuvres autrement qu’en visite libre. Selon la programmation, il peut s’agir d’une visite racontée, d’un atelier créatif ou d’une rencontre autour d’une exposition.

L’[agenda officiel](https://musees.aurillac.fr/evenements/) précise les âges conseillés, les lieux, les conditions de participation et les éventuelles réservations. Certaines animations sont organisées aux Écuries plutôt que dans le musée lui-même. Vérifiez bien ces détails avant de venir, particulièrement pendant les vacances scolaires.

## Tarifs: une sortie gratuite pour les jeunes

Depuis le **1er septembre 2026**, la gratuité du musée a été étendue à toutes les personnes âgées de moins de 26 ans, qu’elles habitent Aurillac ou non. La [municipalité a annoncé cette nouvelle mesure](https://www.aurillac.fr/musee-a-loeil/) pour la rentrée 2026-2027. Elle remplace l’ancien seuil de 18 ans, encore visible sur certaines fiches.

Le billet adulte coûte 5 € au plein tarif. Les habitants d’Aurillac bénéficient également de la gratuité. Pour deux parents payant le plein tarif et leurs enfants, la visite revient donc à 10 €.

Autre possibilité pour réduire le budget: l’accès aux collections est gratuit pour tout le monde le premier dimanche de chaque mois.

## Préparer sa visite aux Carmes

Le musée se trouve au centre culturel Pierre-Mendès-France, au **37 rue des Carmes, 15000 Aurillac**. L’entrée se rejoint depuis le jardin des Carmes.

La page d’accueil du musée annonce une ouverture de 14h à 18h, du dimanche au vendredi, tandis que sa fiche pratique indique 11h. Privilégiez une visite l’après-midi ou appelez avant de venir le matin. Le premier dimanche du mois, les deux pages confirment une ouverture de 10h à midi et de 14h à 18h.

La [page des informations pratiques](https://musees.aurillac.fr/visite/) indique notamment les fermetures du 25 décembre, du 1er janvier, du 1er mai et du 1er novembre, ainsi qu’une fermeture avancée à 17h les 24 et 31 décembre.

Le réseau de bus urbains dessert l’arrêt Carmes. Le musée dispose d’un ascenseur et bénéficie du label Tourisme et Handicap. Une place de stationnement adaptée se trouve rue des Carmes; une dépose plus proche peut être organisée en contactant préalablement l’accueil.

Pour vérifier les conditions d’accès avec une poussette, un fauteuil roulant ou les horaires d’une journée particulière, contactez le musée au **04 71 45 46 10**.

## Prolonger la visite par un week-end à Aurillac

Pour les familles venues de plus loin, l’[Urban Style Hotel des Carmes](https://www.booking.com/hotel/fr/hoteldelchercitotel.fr.html), au 20 rue des Carmes, permet de séjourner dans la même rue que le musée. Vérifiez les chambres adaptées à votre famille et les équipements disponibles aux dates choisies.

Pour préparer d’autres découvertes dans le département, retrouvez nos [idées de sorties dans le Cantal en famille](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/cantal/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-dans-le-cantal-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP dans le Cantal: où aller avec un enfant de moins de 6 ans | parentalite | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/maison/diviser-son-terrain-ou-transformer-une-annexe-a-aurillac-le-coaching-gratuit-bimby-bunti/ | Diviser son terrain ou transformer une annexe à Aurillac: le coaching gratuit BIMBY-BUNTI | maison | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/bons-plans/pass-cantal-2026-2027-quels-cheques-utiliser-pour-les-activites-des-enfants/ | PASS CANTAL 2026-2027: quels chèques utiliser pour les activités des enfants ? | bons-plans | Cantal, Auvergne-Rhône-Alpes
- /articles/evenements/fete-d-ete-de-chaudes-aigues-2026-programme-du-week-end-en-famille/ | Fête d'été de Chaudes-Aigues 2026: programme des 31 juillet au 2 août | evenements | Chaudes-Aigues, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/le-lioran-en-famille-en-ete-2026-telepherique-deval-luge-et-forfait-decouverte/ | Le Lioran en famille en été 2026: téléphérique, Déval'luge et forfait découverte | sorties | Le Lioran, Cantal, Auvergne-Rhône-Alpes
- /articles/activites/mac-val-en-famille-a-vitry-sur-seine-visites-ateliers-et-conseils-pratiques/ | MAC VAL en famille à Vitry-sur-Seine: visites, ateliers et conseils pratiques | activites | Vitry-sur-Seine, Val-de-Marne, Île-de-France
- /articles/sorties/chasse-tresor-lisle-sur-tarn-famille-2026/ | Chasse au trésor à Lisle-sur-Tarn: une balade gourmande en famille | sorties | Lisle-sur-Tarn, Tarn, Occitanie
- /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal | sorties | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-salers-visite-degustation-et-budget-avec-des-enfants/ | Maison de la Salers: visite, dégustation et budget avec des enfants | cuisine | Saint-Bonnet-de-Salers, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/pressoria-en-famille-a-ay-champagne-de-la-vigne-aux-bulles/ | Pressoria en famille à Aÿ-Champagne: de la vigne aux bulles | sorties | Aÿ-Champagne, Marne, Grand Est
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
