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

## Candidat validé de la phase précédente

---
title: "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal"
subtitle: Collections du musée, Salon d'hiver aux Écuries et gratuité pour les moins de 26 ans
summary: "Parapluies anciens, archéologie et, jusqu'au 16 janvier 2027, le Salon d'hiver en entrée libre aux Écuries: le musée d'Aurillac en famille, gratuit pour les moins de 26 ans."
slug: le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal
status: published
publishedAt: 2026-12-02T14:00:57+01:00
updatedAt: 2026-12-14T18:32:32.863Z
category: sorties
readingTime: 5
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
  - title: Pays d’Aurillac Tourisme - 77e Salon d’hiver
    url: https://www.paysaurillactourisme.com/offres/77e-salon-dhiver-aurillac-fr-6968278/
  - title: Hôtel des Carmes - Chambre triple et équipements
    url: https://www.hoteldescarmes.fr/chambres-sejour-hotel-aurillac-auvergne?RoomId=592
affiliate:
  enabled: true
  type: travel
  destination: Aurillac
reviewAt: 2027-01-17
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/index.md
  targetSha: ccafc3b90b1eca2dddd5c62acad57a83f42dd97c
  targetUrl: /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/
  decision: Savoir ce qu'une famille peut encore voir au musée d'Aurillac et aux Écuries après les animations de Noël, et quel jour venir sans se tromper de lieu ni d'horaire
  affiliationPotential: "Offre existante à conserver et revérifier: Urban Style Hotel des Carmes sur Booking.com, même rue que le musée, chambre triple et piscine intérieure; aucune nouvelle offre nécessaire"
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: uncertain
    basis: "Visibilité récente : 31 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 31
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - musée aurillac
      - exposition aurillac
      - musée d'art et d'archéologie d'aurillac
---

<!-- article-image-credit -->
*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_Amigoni_J.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Pourquoi Aurillac est-elle connue pour ses parapluies? Comment vivaient les premiers habitants du Cantal? Installé dans les anciens haras nationaux, au centre-ville, le musée d'art et d'archéologie réunit des collections très différentes: objets du quotidien, vestiges, peintures et sciences naturelles. On peut le visiter en famille toute l'année. Jusqu'au **16 janvier 2027**, les Écuries, dans le jardin des Carmes, ajoutent une raison de venir avec le **77e Salon d'hiver, en entrée libre**.

## Explorer les collections: parapluies, archéologie et œuvres d'art

<!-- article-image-body:01 -->

![Armature de parapluie présentée dans les collections du musée d’art et d’archéologie d’Aurillac](/images/articles/2026/12/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal-body-01.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_001.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les parapluies racontent un pan de l'histoire industrielle d'Aurillac. Une sélection d'objets collectés dans les années 1980 révèle notamment leurs usages comme accessoires de mode ou supports publicitaires. Avec de jeunes enfants, comparez les motifs et imaginez ensemble le parapluie qu'ils aimeraient fabriquer.

Dans les collections archéologiques, les outils de pierre, les objets antiques et les vestiges médiévaux permettent de remonter le temps. Certains proviennent de l'ancienne abbaye Saint-Géraud. Le musée présente aussi des peintures et sculptures anciennes et contemporaines, ainsi que des collections de sciences naturelles du Muséum des Volcans. La [présentation des collections par l'office de tourisme](https://www.paysaurillactourisme.com/offres/musee-dart-et-darcheologie-aurillac-fr-5076251/) aide à repérer ce qui intéressera le plus les enfants avant la visite.

## Aux Écuries: le Salon d'hiver jusqu'au 16 janvier 2027

Dans le jardin des Carmes, les **Écuries** accueillent des expositions temporaires dont **l'entrée est libre**, habituellement **du mardi au samedi, de 14 h à 18 h**. C'est un lieu distinct du musée, proche mais avec ses propres horaires: le musée, lui, est fermé le samedi.

Jusqu'au **samedi 16 janvier 2027**, on y voit le [77e Salon d'hiver](https://www.paysaurillactourisme.com/offres/77e-salon-dhiver-aurillac-fr-6968278/), aux **35 rue des Carmes**, avec pour invitées d'honneur la peintre Nathalie Chambon et la sculptrice Laetitia Ribière. L'office de tourisme l'annonce **du lundi au samedi, de 14 h à 18 h, en entrée libre**, avec des **fermetures les 1er, 3, 4, 10 et 11 janvier**. Sa fiche affiche aussi un horaire le dimanche, sans que ce soit confirmé par le texte: si vous comptez venir un dimanche, vérifiez l'ouverture avant de vous déplacer.

Dans une autre salle des Écuries, l'exposition **« Pentes »** explore les pentes en général et celles du Cantal en particulier, leurs origines, leur représentation et la façon de les habiter. Les musées la présentent comme une exposition **évolutive et interactive, à voir jusqu'en 2027**, sans date de fin précise annoncée.

Les animations de Noël sont terminées et l'[agenda officiel des musées](https://musees.aurillac.fr/evenements/) n'annonce pas d'autre rendez-vous après le 29 décembre 2026 au moment de notre vérification. Les musées organisent des visites racontées et des ateliers au fil de l'année: consultez l'agenda si vous venez à une autre date, et vérifiez toujours si le rendez-vous se déroule au musée ou aux Écuries.

## Prix du musée: gratuit pour les moins de 26 ans

Depuis le **1er septembre 2026**, la [Ville d'Aurillac a étendu la gratuité aux moins de 26 ans](https://www.aurillac.fr/musee-a-loeil/), sans condition de résidence. Les habitants d'Aurillac bénéficient également de l'entrée gratuite, sur justificatif. L'accès aux collections est **gratuit pour tous le premier dimanche de chaque mois**.

Le tarif plein adulte est de **5 €** et le tarif réduit affiché de **3,50 €** selon les justificatifs. Pour deux parents au plein tarif et leurs enfants de moins de 26 ans, la visite libre coûte donc **10 € au total**. Attention: la gratuité de la visite ne rend pas les ateliers payants gratuits. Certaines pages pratiques conservent encore l'ancien seuil de 18 ans; l'annonce municipale de septembre 2026 et l'accueil du musée indiquent bien 26 ans.

## Adresse, horaires et accessibilité

Le musée d'art et d'archéologie se trouve au **centre culturel Pierre-Mendès-France, 37 rue des Carmes, 15000 Aurillac**; l'accès se fait par le jardin des Carmes. Les bus urbains desservent l'arrêt **Carmes**.

L'[accueil des musées](https://musees.aurillac.fr/) et la mairie annoncent **du dimanche au vendredi de 14 h à 18 h**. La [fiche pratique](https://musees.aurillac.fr/visite/) indique encore une ouverture à 11 h. Le musée est **fermé le samedi**. Le **premier dimanche du mois**, les deux sources indiquent **10 h-12 h et 14 h-18 h**. Si vous envisagez une visite le matin, confirmez l'ouverture auprès de l'accueil.

La fiche pratique indique également une **fermeture les 25 décembre, 1er janvier, 1er mai et 1er novembre**, ainsi qu'une **fermeture anticipée à 17 h les 24 et 31 décembre**. Un atelier programmé le matin peut avoir son propre horaire, distinct de celui des collections.

Le musée dispose d'un ascenseur et bénéficie de la marque Tourisme et Handicap. Une place de stationnement adaptée est indiquée rue des Carmes, à environ **150 mètres**; une dépose plus proche peut être organisée en appelant à l'avance. Pour confirmer l'accès avec une poussette, un fauteuil ou des besoins particuliers, téléphonez au **04 71 45 46 10**.

## Passer une nuit près du musée

Pour un week-end dans le Cantal, l'[Urban Style Hotel des Carmes sur Booking.com](https://www.booking.com/hotel/fr/hoteldelchercitotel.fr.html) se trouve au **20 rue des Carmes**, dans la même rue que le musée. Il possède une **piscine intérieure chauffée**; l'établissement propose notamment une chambre triple de **25 m²**, avec **un lit double de 160 cm et un lit simple de 90 cm**, ainsi qu'un **parking privé sur réservation, payant**.

Des chambres familiales et des lits bébé sur demande sont également annoncés. Le nombre de couchages autorisés varie selon la chambre; saisissez le nombre et l'âge de tous les enfants pour voir les options adaptées. Les conditions affichées mentionnent un **lit bébé gratuit sous réserve de disponibilité**, un **lit d'appoint à 10 € par nuit** et un **petit-déjeuner à 5 € pour les moins de 13 ans**: ces conditions sont à **confirmer lors de la réservation**, tout comme l'accès à la piscine, le prix total, le parking et les conditions d'annulation.

Pour prolonger la visite par d'autres découvertes, retrouvez nos [idées de sorties dans le Cantal en famille](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/cantal/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/index.md

---
title: "Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal"
subtitle: Des collections surprenantes aux expositions gratuites du jardin des Carmes
summary: "Parapluies anciens, outils préhistoriques et œuvres d’art: découvrez le musée d’Aurillac en famille, gratuit pour les moins de 26 ans."
slug: le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal
status: published
publishedAt: 2026-12-02T14:00:57+01:00
updatedAt: 2026-12-14T18:32:32.863Z
category: sorties
readingTime: 5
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
  - title: Musées d’Aurillac - Atelier L’art est partout du 22 décembre 2026
    url: https://musees.aurillac.fr/evenement/lart-est-partout-art-contemporain/
  - title: Musées d’Aurillac - Atelier P’tites bêtes fantastiques du 23 décembre 2026
    url: https://musees.aurillac.fr/evenement/ptites-betes-fantastiques/
  - title: Musées d’Aurillac - Aurillac en jeu aux Écuries le 29 décembre 2026
    url: https://musees.aurillac.fr/evenement/festival-aurillac-en-jeu-2026/
  - title: Hôtel des Carmes - Chambre triple et équipements
    url: https://www.hoteldescarmes.fr/chambres-sejour-hotel-aurillac-auvergne?RoomId=592
affiliate:
  enabled: true
  type: travel
  destination: Aurillac
reviewAt: 2026-12-30
---

<!-- article-image-credit -->
*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_Amigoni_J.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Pourquoi Aurillac est-elle connue pour ses parapluies? Comment vivaient les premiers habitants du Cantal? Installé dans les anciens haras nationaux, au centre-ville, le musée d'art et d'archéologie réunit des collections très différentes: objets du quotidien, vestiges, peintures et sciences naturelles. On peut le visiter en famille toute l'année, et profiter d'ateliers ou d'animations à certaines dates.

## Explorer les collections: parapluies, archéologie et œuvres d'art

<!-- article-image-body:01 -->

![Armature de parapluie présentée dans les collections du musée d’art et d’archéologie d’Aurillac](/images/articles/2026/12/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal-body-01.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%E2%80%99art_et_d%E2%80%99arch%C3%A9ologie_d%E2%80%99Aurillac_001.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les parapluies racontent un pan de l'histoire industrielle d'Aurillac. Une sélection d'objets collectés dans les années 1980 révèle notamment leurs usages comme accessoires de mode ou supports publicitaires. Avec de jeunes enfants, comparez les motifs et imaginez ensemble le parapluie qu'ils aimeraient fabriquer.

Dans les collections archéologiques, les outils de pierre, les objets antiques et les vestiges médiévaux permettent de remonter le temps. Certains proviennent de l'ancienne abbaye Saint-Géraud. Le musée présente aussi des peintures et sculptures anciennes et contemporaines, ainsi que des collections de sciences naturelles du Muséum des Volcans. La [présentation des collections par l'office de tourisme](https://www.paysaurillactourisme.com/offres/musee-dart-et-darcheologie-aurillac-fr-5076251/) aide à repérer ce qui intéressera le plus les enfants avant la visite.

## Noël 2026: trois animations selon l'âge et l'envie

Les rendez-vous suivants ont été annoncés par les musées d'Aurillac pour **décembre 2026**. Ils sont ponctuels et ne remplacent pas la visite libre habituelle.

- **Mardi 22 décembre, de 10 h 30 à 12 h:** [« L'art est partout »](https://musees.aurillac.fr/evenement/lart-est-partout-art-contemporain/), une visite-atelier au musée dans l'exposition « Unique en son genre » avec lectures et manipulations artistiques, **dès 3 ans, avec un parent**. **5 € par enfant**, accompagnateur gratuit dans la limite d'un adulte par enfant. **Réservation obligatoire:** le musée demande de réserver uniquement la place de l'enfant.
- **Mercredi 23 décembre, de 14 h 30 à 16 h 30:** [« P'tites bêtes fantastiques »](https://musees.aurillac.fr/evenement/ptites-betes-fantastiques/), un atelier créatif au musée destiné aux **7-11 ans** pour inventer des créatures à partir d'éléments naturels. **5 € par enfant, sur réservation**.
- **Mardi 29 décembre, de 14 h 30 à 17 h 30:** [« Aurillac en jeu »](https://musees.aurillac.fr/evenement/festival-aurillac-en-jeu-2026/), des jeux de société à découvrir dans l'exposition « Pentes », **aux Écuries dans le jardin des Carmes**. **Tout public, gratuit, sans réservation**.

Vérifiez les places restantes pour les ateliers auprès du musée.

Les musées organisent d'autres visites racontées et ateliers au fil de l'année. Consultez leur [agenda officiel](https://musees.aurillac.fr/evenements/) si vous venez à une autre date.

## Les Écuries: une exposition gratuite distincte du musée

Dans le jardin des Carmes, les **Écuries** accueillent des expositions temporaires dont **l'entrée est libre**. Elles ouvrent habituellement **du mardi au samedi, de 14 h à 18 h**, contrairement au musée qui est fermé le samedi. Les lieux sont proches, mais possèdent leurs propres horaires.

L'exposition présentée lors de votre passage et les animations éventuelles sont indiquées sur le [site des musées d'Aurillac](https://musees.aurillac.fr/). Si vous venez spécialement pour une activité, vérifiez toujours si son rendez-vous se déroule au musée ou aux Écuries.

## Prix du musée: gratuit pour les moins de 26 ans

Depuis le **1er septembre 2026**, la [Ville d'Aurillac a étendu la gratuité aux moins de 26 ans](https://www.aurillac.fr/musee-a-loeil/), sans condition de résidence. Les habitants d'Aurillac bénéficient également de l'entrée gratuite, sur justificatif. L'accès aux collections est **gratuit pour tous le premier dimanche de chaque mois**.

Le tarif plein adulte est de **5 €** et le tarif réduit affiché de **3,50 €** selon les justificatifs. Pour deux parents au plein tarif et leurs enfants de moins de 26 ans, la visite libre coûte donc **10 € au total**. Attention: la gratuité de la visite ne rend pas les ateliers payants gratuits. Certaines pages pratiques conservent encore l'ancien seuil de 18 ans; l'annonce municipale de septembre 2026 et l'accueil du musée indiquent bien 26 ans.

## Adresse, horaires et accessibilité

Le musée d'art et d'archéologie se trouve au **centre culturel Pierre-Mendès-France, 37 rue des Carmes, 15000 Aurillac**; l'accès se fait par le jardin des Carmes. Les bus urbains desservent l'arrêt **Carmes**.

L'[accueil des musées](https://musees.aurillac.fr/) et la mairie annoncent **du dimanche au vendredi de 14 h à 18 h**. La [fiche pratique](https://musees.aurillac.fr/visite/) indique encore une ouverture à 11 h. Le musée est **fermé le samedi**. Le **premier dimanche du mois**, les deux sources indiquent **10 h-12 h et 14 h-18 h**. Si vous envisagez une visite le matin, confirmez l'ouverture auprès de l'accueil.

La fiche pratique indique également une **fermeture les 25 décembre, 1er janvier, 1er mai et 1er novembre**, ainsi qu'une **fermeture anticipée à 17 h les 24 et 31 décembre**. Un atelier programmé le matin peut avoir son propre horaire, distinct de celui des collections.

Le musée dispose d'un ascenseur et bénéficie de la marque Tourisme et Handicap. Une place de stationnement adaptée est indiquée rue des Carmes, à environ **150 mètres**; une dépose plus proche peut être organisée en appelant à l'avance. Pour confirmer l'accès avec une poussette, un fauteuil ou des besoins particuliers, téléphonez au **04 71 45 46 10**.

## Passer une nuit près du musée

Pour un week-end dans le Cantal, l'[Urban Style Hotel des Carmes sur Booking.com](https://www.booking.com/hotel/fr/hoteldelchercitotel.fr.html) se trouve au **20 rue des Carmes**, dans la même rue que le musée. Il possède une **piscine intérieure chauffée**; l'établissement propose notamment une chambre triple de **25 m²**, avec **un lit double de 160 cm et un lit simple de 90 cm**, ainsi qu'un **parking privé sur réservation, payant**.

Des chambres familiales et des lits bébé sur demande sont également annoncés. Le nombre de couchages autorisés varie selon la chambre; saisissez le nombre et l'âge de tous les enfants pour voir les options adaptées. Les conditions affichées mentionnent un **lit bébé gratuit sous réserve de disponibilité**, un **lit d'appoint à 10 € par nuit** et un **petit-déjeuner à 5 € pour les moins de 13 ans**: ces conditions sont à **confirmer lors de la réservation**, tout comme l'accès à la piscine, le prix total, le parking et les conditions d'annulation.

Pour prolonger la visite par d'autres découvertes, retrouvez nos [idées de sorties dans le Cantal en famille](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/cantal/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-dans-le-cantal-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP dans le Cantal: où aller avec un enfant de moins de 6 ans | parentalite | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/maison/diviser-son-terrain-ou-transformer-une-annexe-a-aurillac-le-coaching-gratuit-bimby-bunti/ | Diviser son terrain ou transformer une annexe à Aurillac: le coaching gratuit BIMBY-BUNTI | maison | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/bons-plans/pass-cantal-2026-2027-quels-cheques-utiliser-pour-les-activites-des-enfants/ | PASS CANTAL 2026-2027: quels chèques utiliser pour les activités des enfants ? | bons-plans | Cantal, Auvergne-Rhône-Alpes
- /articles/evenements/fete-d-ete-de-chaudes-aigues-2026-programme-du-week-end-en-famille/ | Fête d'été de Chaudes-Aigues 2026: programme des 31 juillet au 2 août | evenements | Chaudes-Aigues, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/le-lioran-en-famille-en-ete-2026-telepherique-deval-luge-et-forfait-decouverte/ | Le Lioran en famille en été 2026: téléphérique, Déval'luge et forfait découverte | sorties | Le Lioran, Cantal, Auvergne-Rhône-Alpes
- /articles/voyages/murat-en-famille-le-village-du-cantal-distingue-par-l-onu-tourisme/ | Murat en famille: le village du Cantal distingué par l'ONU Tourisme | voyages | Murat, Cantal, Auvergne-Rhône-Alpes
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | Le musée d’art et d’archéologie d’Aurillac en famille: parapluies et trésors du Cantal | sorties | Aurillac, Cantal, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-salers-visite-degustation-et-budget-avec-des-enfants/ | Maison de la Salers: visite, dégustation et budget avec des enfants | cuisine | Saint-Bonnet-de-Salers, Cantal, Auvergne-Rhône-Alpes
- /articles/sorties/historial-jeanne-d-arc-a-rouen-en-famille-parcours-age-des-enfants-et-billet-ou-rouen-pass/ | Historial Jeanne d'Arc à Rouen en famille: parcours, âge des enfants et billet ou Rouen Pass | sorties | Rouen, Seine-Maritime, Normandie
- /articles/sorties/sentier-des-ocres-de-roussillon-en-famille-court-ou-long-que-choisir-avec-les-enfants/ | Sentier des Ocres de Roussillon en famille: court ou long, que choisir avec les enfants ? | sorties | Roussillon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/zoo-de-mulhouse-en-famille-organiser-la-visite-selon-l-age-et-la-saison/ | Zoo de Mulhouse en famille: organiser la visite selon l'âge et la saison | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/sorties/palais-des-beaux-arts-de-lille-en-famille-le-musee-des-enfants-gratuit-puis-les-collections-pendant-les-travaux/ | Palais des Beaux-Arts de Lille en famille: le Musée des enfants gratuit, puis les collections pendant les travaux | sorties | Lille, Nord, Hauts-de-France
- /articles/sorties/bastia-en-famille-a-pied-du-vieux-port-a-la-citadelle-avec-ou-sans-guide/ | Bastia en famille à pied: du Vieux-Port à la citadelle, avec ou sans guide | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/chateau-de-beynac-en-famille-gratuit-avant-10-ans-mais-pas-sans-monter/ | Château de Beynac en famille: gratuit avant 10 ans, mais pas sans monter | sorties | Beynac-et-Cazenac, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/sorties/musee-des-confluences-en-famille-papillons-animaux-et-entree-gratuite-pour-les-enfants/ | Musée des Confluences en famille: papillons, animaux et entrée gratuite pour les enfants | sorties | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/sorties/canoe-raft-sur-la-riviere-des-marsouins-une-premiere-descente-en-famille-a-saint-benoit/ | Canoë raft sur la rivière des Marsouins: une première descente en famille à Saint-Benoît | sorties | Saint-Benoît, La Réunion, La Réunion
- /articles/sorties/gouffre-de-proumeyssac-avec-des-enfants-visite-classique-ou-descente-en-nacelle/ | Gouffre de Proumeyssac avec des enfants: visite classique ou descente en nacelle ? | sorties | Audrix, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/a-sainte-rose-decouvrir-le-grand-cul-de-sac-marin-en-bateau-en-famille/ | À Sainte-Rose, découvrir le Grand Cul-de-Sac Marin en bateau en famille | sorties | Sainte-Rose, Guadeloupe, Guadeloupe

### Historique Radar lié

- refresh | /articles/sorties/le-musee-d-art-et-d-archeologie-d-aurillac-en-famille-parapluies-et-tresors-du-cantal/ | 2026-12-14T18:32:32.936Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
