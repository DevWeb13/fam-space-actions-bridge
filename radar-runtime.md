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

## Candidat validé de la phase précédente

---
title: "Ateliers parfum à Grasse en famille: lesquels choisir selon l'âge ?"
subtitle: "Fragonard, Molinard ou Galimard: création dès 4 ans, prix des accompagnants et visites gratuites"
summary: Quel atelier de parfum choisir avec des enfants à Grasse? Formules dès 4 ou 5 ans, prix réels, flacons, accompagnants et réservations chez Molinard, Galimard et Fragonard.
slug: ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age
status: published
publishedAt: 2026-11-20T17:58:31+01:00
updatedAt: null
category: activites
readingTime: 5
location:
  city: Grasse
  department: Alpes-Maritimes
  region: Provence-Alpes-Côte d’Azur
topic:
  key: activites|grasse|ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age|2026
  keywords:
    - atelier parfum Grasse enfant
    - parfumerie Grasse en famille
    - visite usine parfum Grasse gratuite
image:
  src: /images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age.webp
  alt: Vue extérieure du Musée international de la parfumerie à Grasse, au printemps
sources:
  - title: Pays de Grasse Tourisme - Le Petit Parfumeur Molinard
    url: https://www.paysdegrassetourisme.fr/le-petit-parfumeur-parfumerie-molinard-7235540/
  - title: Fragonard - FAQ ateliers et visites
    url: https://usines-parfum.fragonard.com/contact/
  - title: Fragonard - Usine historique
    url: https://usines-parfum.fragonard.com/usines/usine-historique/
  - title: Fragonard - Ateliers 2026
    url: https://www.fragonard.com/fr-int/ateliers-2026
  - title: Expérience Côte d'Azur - Atelier enfant Fragonard
    url: https://www.experiencecotedazur.com/grasse/atelier-enfant-a-grasse-sans-creation-de-parfum%2Bparfumerie-fragonard
  - title: Galimard - Atelier de création au Studio des Fragrances
    url: https://www.galimard.com/produit/atelier-de-creation-de-parfum-a-grasse-particuliers-2
  - title: Galimard - Visite et atelier Pause Cologne
    url: https://www.galimard.com/produit/atelier-pause-cologne-a-grasse-2
  - title: Destination Côte d'Azur - Musée international de la parfumerie
    url: https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/
  - title: Fragonard - Visites guidées gratuites
    url: https://usines-parfum.fragonard.com/visite/
affiliate:
  enabled: true
  type: travel
  destination: Grasse
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(11)/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/index.md
  targetSha: efcd4b2b558bda74db6ee9bd0a268cb9c10b2fc0
  targetUrl: /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/
  decision: Choisir un véritable atelier adapté à l'âge et au budget des enfants, en distinguant création, simple découverte, prix de l'accompagnant et réservation.
  affiliationPotential: Conserver l'atelier Fragonard déjà identifié sur Tiqets et l'hébergement Booking.com à Grasse. L'atelier Pause Cologne de Galimard n'a pas d'offre partenaire équivalente vérifiée; ne pas inventer de lien affilié.
  gsc:
    retrievedAt: 2026-12-03T10:45:23.799Z
    dataThrough: 2026-12-01
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-22
    peakEnd: 2026-11-24
    recentStart: 2026-11-29
    recentEnd: 2026-12-01
    peakImpressions: 23
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.5
    focusQueries:
      - parfum enfant grasse
---

<!-- article-image-credit -->
*Photo: [Hugues1817](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_International_de_la_parfumerie_de_Grasse.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Grasse, dans les Alpes-Maritimes, les enfants peuvent découvrir les senteurs, fabriquer une eau de Cologne ou composer un parfum plus élaboré. Entre Fragonard, Molinard et Galimard, les activités ne commencent pas au même âge et le prix d'un accompagnant peut changer le budget. Voici comment choisir sans confondre simple découverte et véritable création.

## De 4 à 8 ans: sentir ou fabriquer son premier parfum

<!-- article-image-body:01 -->

![Vue de la parfumerie Molinard à Grasse photographiée en 1989](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-01.webp)

*Photo: [Christof Halbe](https://commons.wikimedia.org/wiki/File:Grasse,_Parfumerie_Molinard.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Fragonard, pour jouer avec les odeurs dès 4 ans.** L'atelier « Petit Parfumeur » s'adresse aux 4-7 ans accompagnés d'un adulte. Il comprend environ 20 minutes de découverte olfactive et une visite d'environ 30 minutes de la Fabrique des Fleurs, au 17 route de Cannes. **L'enfant ne crée pas de parfum.** La [fiche Expérience Côte d'Azur](https://www.experiencecotedazur.com/grasse/atelier-enfant-a-grasse-sans-creation-de-parfum%2Bparfumerie-fragonard) mentionne 11 € par duo, mais signale que l'offre n'est plus disponible à la réservation sur cette plateforme. Ne prévoyez pas le déplacement sans avoir confirmé une séance accessible.

**Molinard, pour repartir avec un flacon dès 4 ans.** L'atelier « Le Petit Parfumeur » accueille les 4-8 ans, encadrés par un ambassadeur de la maison. Pendant **30 minutes**, l'enfant utilise **18 essences** pour composer une eau de parfum et personnaliser son flacon de **30 ml**. [Pays de Grasse Tourisme](https://www.paysdegrassetourisme.fr/le-petit-parfumeur-parfumerie-molinard-7235540/) annonce **32 € par enfant**, avec des séances à 10 h, 15 h et 17 h selon les places disponibles, au **60 boulevard Victor-Hugo**. La présence d'un parent dans l'atelier et son éventuel coût ne sont pas précisés dans cette fiche: confirmez-les auprès de Molinard.

Pour les 4 ans, Molinard est l'option de création présentée ici; Fragonard propose une découverte sans fabrication de flacon.

## Dès 5 ans: créer une eau de Cologne chez Galimard

À l'[Usine-Musée Galimard, la « Pause Cologne »](https://www.galimard.com/produit/atelier-pause-cologne-a-grasse-2) combine une visite guidée avec un court atelier. Après avoir senti différentes eaux de Cologne, chacun en mélange **3 à 5** et repart avec un flacon de **15 ml**. La formule dure environ **1 h à 1 h 15**, dont **15 à 20 minutes de création**, et accueille les enfants **dès 5 ans**.

**Budget:** **18 € par personne qui crée**, mais Galimard demande **au moins deux créations payantes par réservation**, soit **36 € minimum**. Un parent qui crée avec un enfant paie donc 36 € pour deux flacons; deux enfants qui créent et un parent qui accompagne sans créer paient également 36 €. **L'accompagnant en visite seule est gratuit.** Pour un seul enfant créateur, ne comptez pas pouvoir acheter une unique place à 18 €.

L'atelier se déroule au **73 route de Cannes**, et non au Studio des Fragrances. **Réservation en ligne obligatoire** pour créer; la visite seule est accessible sans réservation. Galimard autorise, selon ses modalités, une modification ou annulation sans frais **jusqu'à 24 heures avant** le rendez-vous. Cette formule courte permet de fabriquer un souvenir sans s'engager dans l'atelier plus technique du Studio.

## Dès 8 ans: composer une fragrance

<!-- article-image-body:02 -->

![Vue de la parfumerie Galimard à Grasse](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-02.webp)

*Photo: [Weefemwe](https://commons.wikimedia.org/wiki/File:Parfumerie_Galimard.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

**Fragonard propose un mini-atelier dès 8 ans et un atelier cologne dès 12 ans.** Attention: sa [FAQ](https://usines-parfum.fragonard.com/contact/) indique également, dans une réponse générale, que les moins de 12 ans ne peuvent pas participer aux cours de création. Pour un enfant de **8 à 11 ans**, faites donc confirmer l'accès au mini-atelier sur le créneau choisi avant de payer. Chaque personne entrant dans la salle, y compris un parent accompagnateur, doit posséder son propre billet. Réservez à l'avance et présentez-vous environ **15 minutes avant**: les retardataires ne sont pas acceptés. Les ateliers pour enfants ont principalement lieu pendant certaines vacances scolaires hors été.

**Galimard, pour une création plus approfondie.** Au **Studio des Fragrances, 5 route de Pégomas**, chaque créateur dispose d'un orgue de **126 notes** et repart avec un flacon de **100 ml**. La séance dure **1 h 30 à 1 h 45**. Galimard accueille les enfants **dès 8 ans** et conseille, sans la rendre obligatoire sur sa fiche, la présence d'un adulte. Les tarifs sont de **65 € par adulte créateur**, **55 € par enfant de moins de 15 ans** et **10 € par accompagnant sans création**, à raison d'un accompagnant maximum par création. Un enfant de 10 ans et un parent observateur paieraient donc **65 € au total**; si tous deux créent un parfum, **120 €**. Les séances sont sur réservation et aucun retardataire n'est admis. Pour cet atelier réservé sur le site Galimard, une modification ou annulation sans frais reste possible jusqu'à **24 heures avant** le rendez-vous, sous réserve de respecter les modalités indiquées par le parfumeur. Cette séance demande davantage de patience que la Pause Cologne.

**Une formule plus courte chez Fragonard:** [l'atelier « Fleur de l'année » avec visite de la Fabrique des Fleurs, proposé sur Tiqets](https://www.tiqets.com/fr/grasse-attractions-c66941/tickets-for-perfume-workshop-guided-tour-perfume-factory-grasse-p1031834/) associe la création d'un flacon de 12 ml et une visite guidée, pour environ 45 minutes. Il ne s'agit pas du « Petit Parfumeur » pour les 4-7 ans. Vérifiez l'âge minimum et les créneaux affichés avant d'acheter.

## Deux visites pour découvrir le parfum à petit prix

<!-- article-image-body:03 -->

![Orgue à parfum et flacons exposés au Musée international de la parfumerie de Grasse](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-03.webp)

*Photo: [LhuA](https://commons.wikimedia.org/wiki/File:Orgue_%C3%A0_parfum_-_Mus%C3%A9e_international_de_la_parfumerie_-_Grasse.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

**L'usine historique Fragonard, gratuite.** Au 20 boulevard Fragonard, on découvre les techniques de fabrication, les machines et les flacons. La [visite guidée gratuite](https://usines-parfum.fragonard.com/visite/) dure environ 30 à 45 minutes. Une famille n'a pas besoin de réserver: elle se présente à l'accueil, où les départs sont organisés selon l'affluence. L'usine historique est fermée le 25 décembre.

**Le Musée international de la parfumerie.** Au 2 boulevard du Jeu de Ballon, le musée retrace l'histoire du parfum et présente des matières premières, des objets et des techniques. Selon la [fiche touristique actualisée le 20 octobre 2026](https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/), l'entrée est à **6 € par adulte et gratuite pour les moins de 18 ans**. L'ouverture est annoncée de 10 h à 18 h de septembre à juin, avec des fermetures exceptionnelles certains premiers lundis du mois. Le site dispose d'aménagements d'accessibilité, notamment pour les personnes en fauteuil roulant.

L'usine permet d'observer la fabrication; le musée élargit la découverte à l'histoire et aux usages du parfum. Une seule visite peut suffire après un atelier.

## Trois idées de demi-journée en famille

**De 4 à 7 ans:** Molinard permet de créer un flacon dès 4 ans. Dès 5 ans, la Pause Cologne de Galimard convient aussi, à condition de réserver deux créations. Fragonard reste une option de découverte sans création uniquement si une séance « Petit Parfumeur » est disponible.

**De 8 à 11 ans:** la Pause Cologne demande moins de temps et de budget que le Studio des Fragrances. Pour le mini-atelier Fragonard, vérifiez l'âge autorisé sur le créneau exact et le billet de l'adulte avant de réserver.

**Avec un adolescent:** le Studio des Fragrances s'adresse à ceux qui veulent prendre le temps de composer une formule personnelle. Pour une découverte plus légère, une visite d'usine gratuite ou le musée peut suffire.

## Préparer le déplacement

Les lieux ne sont pas tous voisins. L'usine historique Fragonard et le musée sont dans le centre, tandis que la **Fabrique des Fleurs (17 route de Cannes)**, **Galimard Pause Cologne (73 route de Cannes)** et le **Studio des Fragrances (5 route de Pégomas)** sont des adresses distinctes: vérifiez le lieu inscrit sur la confirmation avant de partir. Galimard annonce un **grand parking gratuit** à l'Usine-Musée, pour la Pause Cologne. Pour le musée, la [fiche Destination Côte d'Azur](https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/) mentionne les parkings Cours Honoré Cresp, Notre-Dame-des-Fleurs et La Foux, ainsi que l'arrêt de bus Thouron.

Les ateliers demandent généralement une réservation, contrairement à la visite familiale gratuite de Fragonard. **Tarifs et conditions revérifiés en décembre 2026**: les créneaux peuvent changer. Si votre famille est sensible aux odeurs fortes, privilégiez une activité olfactive plutôt que plusieurs ateliers successifs.

## Rester à Grasse pour le week-end

Pour visiter le musée et l'usine historique à votre rythme, dormir en centre-ville peut être pratique. L'[Appartement de charme au cœur de Grasse sur Booking.com](https://www.booking.com/hotel/fr/appartement-de-charme-au-coeur-de-grasse.fr.html) annonce trois chambres, une cuisine équipée et un parking privé gratuit. Vérifiez le prix total, la capacité et les disponibilités pour vos dates avant de réserver.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/index.md

---
title: "Ateliers parfum à Grasse en famille: lesquels choisir selon l'âge ?"
subtitle: Découvrir les odeurs dès 4 ans, créer son flacon ou visiter une parfumerie sans se ruiner
summary: À Grasse, les enfants peuvent reconnaître des senteurs, composer leur parfum ou visiter une usine. Âges, prix et idées de demi-journée en famille.
slug: ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age
status: published
publishedAt: 2026-11-20T17:58:31+01:00
updatedAt: null
category: activites
readingTime: 5
location:
  city: Grasse
  department: Alpes-Maritimes
  region: Provence-Alpes-Côte d’Azur
topic:
  key: activites|grasse|ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age|2026
  keywords:
    - atelier parfum Grasse enfant
    - parfumerie Grasse en famille
    - visite usine parfum Grasse gratuite
image:
  src: "/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age.webp"
  alt: "Vue extérieure du Musée international de la parfumerie à Grasse, au printemps"
sources:
  - title: Pays de Grasse Tourisme - Le Petit Parfumeur Molinard
    url: https://www.paysdegrassetourisme.fr/le-petit-parfumeur-parfumerie-molinard-7235540/
  - title: Fragonard - FAQ ateliers et visites
    url: https://usines-parfum.fragonard.com/contact/
  - title: Fragonard - Usine historique
    url: https://usines-parfum.fragonard.com/usines/usine-historique/
  - title: Fragonard - Ateliers 2026
    url: https://www.fragonard.com/fr-int/ateliers-2026
  - title: Expérience Côte d’Azur - Atelier enfant Fragonard
    url: https://www.experiencecotedazur.com/grasse/atelier-enfant-a-grasse-sans-creation-de-parfum%2Bparfumerie-fragonard
  - title: Galimard - Atelier de création à Grasse
    url: https://www.galimard.com/produit/atelier-de-creation-de-parfum-a-grasse-particuliers-2
  - title: Destination Côte d’Azur - Musée international de la parfumerie
    url: https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/
  - title: Fragonard - Visites guidées gratuites
    url: https://usines-parfum.fragonard.com/visite/
affiliate:
  enabled: true
  type: travel
  destination: Grasse
---
<!-- article-image-credit -->
*Photo: [Hugues1817](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_International_de_la_parfumerie_de_Grasse.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Grasse, dans les Alpes-Maritimes, les familles peuvent découvrir le parfum autrement qu'en boutique: reconnaître des odeurs, observer les étapes de fabrication ou composer une fragrance à emporter. Selon l'âge et l'envie de l'enfant, une courte initiation ou un atelier de création sera plus adapté. Voici comment choisir, avec des visites gratuites pour compléter la sortie.

## De 4 à 8 ans: sentir ou fabriquer son premier parfum

<!-- article-image-body:01 -->

![Vue de la parfumerie Molinard à Grasse photographiée en 1989](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-01.webp)

*Photo: [Christof Halbe](https://commons.wikimedia.org/wiki/File:Grasse,_Parfumerie_Molinard.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Fragonard, pour jouer avec les odeurs dès 4 ans.** L'atelier « Petit Parfumeur » s'adresse aux 4-7 ans accompagnés d'un adulte. Il comprend environ 20 minutes de découverte olfactive et une visite d'environ 30 minutes de la Fabrique des Fleurs, au 17 route de Cannes. **L'enfant ne crée pas de parfum.** La [fiche Expérience Côte d'Azur](https://www.experiencecotedazur.com/grasse/atelier-enfant-a-grasse-sans-creation-de-parfum%2Bparfumerie-fragonard) mentionne 11 € par duo, mais signale que l'offre n'est plus disponible à la réservation sur cette plateforme. Ne prévoyez pas le déplacement sans avoir confirmé une séance accessible.

**Molinard, pour repartir avec un flacon dès 4 ans.** L'atelier « Le Petit Parfumeur » est conçu pour les 4-8 ans. Pendant 30 minutes, l'enfant utilise 18 essences pour créer une eau de parfum et personnaliser son flacon de 30 ml. [Pays de Grasse Tourisme](https://www.paysdegrassetourisme.fr/le-petit-parfumeur-parfumerie-molinard-7235540/) annonce **32 € par enfant**, avec des séances à 10 h, 15 h et 17 h, selon les disponibilités. Rendez-vous au 60 boulevard Victor-Hugo. Vérifiez auprès de Molinard les conditions de présence d'un parent.

Pour les plus jeunes, la différence est essentielle: Fragonard propose une découverte des senteurs, Molinard une création à emporter.

## Dès 8 ans: composer une fragrance

<!-- article-image-body:02 -->

![Vue de la parfumerie Galimard à Grasse](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-02.webp)

*Photo: [Weefemwe](https://commons.wikimedia.org/wiki/File:Parfumerie_Galimard.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Fragonard propose un mini-atelier dès 8 ans et un atelier cologne dès 12 ans. Sa [FAQ](https://usines-parfum.fragonard.com/contact/) précise que chaque personne entrant dans la salle doit avoir une place payante, y compris un adulte qui ne compose pas. Il faut réserver et arriver environ 15 minutes avant le début de la séance. Les ateliers pour enfants se tiennent principalement pendant certaines vacances scolaires hors été: consultez les créneaux avant de partir.

**Galimard, pour une création plus approfondie.** Au Studio des Fragrances, 5 route de Pégomas, les participants composent leur parfum à partir d'un orgue de 126 notes et repartent avec un flacon de 100 ml. La séance dure **1 h 30 à 1 h 45**. L'atelier est accessible dès 8 ans, avec la présence d'un adulte conseillée pour les enfants. Galimard affiche **65 € par adulte**, **55 € pour les moins de 15 ans** et **10 € pour un accompagnant non créateur**, dans la limite d'un par création. Les séances sont sur réservation et les retardataires ne sont pas admis. Cette formule convient surtout aux enfants assez patients et aux adolescents intéressés par la création.

**Une formule plus courte chez Fragonard:** [l'atelier « Fleur de l'année » avec visite de la Fabrique des Fleurs, proposé sur Tiqets](https://www.tiqets.com/fr/grasse-attractions-c66941/tickets-for-perfume-workshop-guided-tour-perfume-factory-grasse-p1031834/) associe la création d'un flacon de 12 ml et une visite guidée, pour environ 45 minutes. Il ne s'agit pas du « Petit Parfumeur » pour les 4-7 ans. Vérifiez l'âge minimum et les créneaux affichés avant d'acheter.

## Deux visites pour découvrir le parfum à petit prix

<!-- article-image-body:03 -->

![Orgue à parfum et flacons exposés au Musée international de la parfumerie de Grasse](/images/articles/2026/11/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age-body-03.webp)

*Photo: [LhuA](https://commons.wikimedia.org/wiki/File:Orgue_%C3%A0_parfum_-_Mus%C3%A9e_international_de_la_parfumerie_-_Grasse.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

**L'usine historique Fragonard, gratuite.** Au 20 boulevard Fragonard, on découvre les techniques de fabrication, les machines et les flacons. La [visite guidée gratuite](https://usines-parfum.fragonard.com/visite/) dure environ 30 à 45 minutes. Une famille n'a pas besoin de réserver: elle se présente à l'accueil, où les départs sont organisés selon l'affluence. L'usine historique est fermée le 25 décembre.

**Le Musée international de la parfumerie.** Au 2 boulevard du Jeu de Ballon, le musée retrace l'histoire du parfum et présente des matières premières, des objets et des techniques. Selon la [fiche touristique actualisée le 20 octobre 2026](https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/), l'entrée est à **6 € par adulte et gratuite pour les moins de 18 ans**. L'ouverture est annoncée de 10 h à 18 h de septembre à juin, avec des fermetures exceptionnelles certains premiers lundis du mois. Le site dispose d'aménagements d'accessibilité, notamment pour les personnes en fauteuil roulant.

L'usine permet d'observer la fabrication; le musée élargit la découverte à l'histoire et aux usages du parfum. Une seule visite peut suffire après un atelier.

## Trois idées de demi-journée en famille

**De 4 à 7 ans:** privilégiez Molinard pour créer un flacon, ou Fragonard si une séance de découverte olfactive est effectivement proposée. Complétez par une promenade dans le centre plutôt que par un deuxième atelier.

**De 8 à 11 ans:** choisissez un mini-atelier Fragonard selon le calendrier, puis une visite d'usine gratuite. Pour une sortie moins coûteuse, le musée est une bonne alternative à l'atelier payant.

**Avec un adolescent:** réservez une séance de création chez Galimard si le temps passé à composer lui plaît. Une pause dans Grasse ensuite sera plus agréable qu'une succession d'ateliers.

## Préparer le déplacement

Les lieux ne sont pas tous voisins. L'usine historique et le musée sont dans le centre, tandis que la Fabrique des Fleurs et le Studio Galimard sont plus éloignés. Évitez de prévoir tous les trajets à pied. Pour le musée, la [fiche Destination Côte d'Azur](https://cotedazurfrance.fr/offres/musee-international-de-la-parfumerie-grasse-fr-3001129/) mentionne les parkings Cours Honoré Cresp, Notre-Dame-des-Fleurs et La Foux, ainsi que l'arrêt de bus Thouron.

Les ateliers exigent généralement une réservation, contrairement à la visite familiale gratuite de Fragonard. Les tarifs, horaires et âges indiqués ont été contrôlés en novembre 2026, mais les créneaux et conditions peuvent changer. Si votre famille est sensible aux odeurs fortes, préférez une seule activité olfactive dans la journée.

## Rester à Grasse pour le week-end

Pour visiter le musée et l'usine historique à votre rythme, dormir en centre-ville peut être pratique. L'[Appartement de charme au cœur de Grasse sur Booking.com](https://www.booking.com/hotel/fr/appartement-de-charme-au-coeur-de-grasse.fr.html) annonce trois chambres, une cuisine équipée et un parking privé gratuit. Vérifiez le prix total, la capacité et les disponibilités pour vos dates avant de réserver.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/ateliers-cuisine-parent-enfant-a-paris-lesquels-choisir-selon-l-age-et-le-budget/ | Ateliers cuisine parent-enfant à Paris: lesquels choisir selon l’âge et le budget ? | cuisine | Paris, Paris, Île-de-France
- /articles/sorties/toussaint-2026-au-louvre-lens-quelle-activite-choisir-selon-l-age/ | Toussaint 2026 au Louvre-Lens: quelle activité choisir selon l'âge? | sorties | Lens, Pas-de-Calais, Hauts-de-France
- /articles/parentalite/maison-des-1-000-premiers-jours-a-grasse-peut-on-venir-sans-rendez-vous/ | Maison des 1 000 premiers jours à Grasse: peut-on venir sans rendez-vous? | parentalite | Grasse, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/ateliers-de-cuisine-pour-enfants-a-montpellier-ou-aller-selon-leur-age/ | Ateliers de cuisine pour enfants à Montpellier: où aller selon leur âge? | cuisine | Montpellier, Hérault, Occitanie
- /articles/cuisine/ateliers-cuisine-et-patisserie-en-ardeche-avec-des-enfants-trois-adresses-selon-leur-age/ | Ateliers cuisine et pâtisserie en Ardèche avec des enfants: trois adresses selon leur âge | cuisine | Ardèche, Auvergne-Rhône-Alpes
- /articles/bons-plans/musees-gratuits-autour-de-rouen-lesquels-choisir-avec-des-enfants/ | Musées gratuits autour de Rouen: lesquels choisir avec des enfants ? | bons-plans | Rouen, Seine-Maritime, Normandie
- /articles/activites/port-aux-cerises-a-draveil-quelle-activite-choisir-selon-l-age-des-enfants/ | Port aux Cerises à Draveil: quelle activité choisir selon l'âge des enfants? | activites | Draveil, Essonne, Île-de-France
- /articles/cuisine/ateliers-de-patisserie-parent-enfant-en-bretagne-quelle-formule-choisir/ | Ateliers de pâtisserie parent-enfant en Bretagne: quelle formule choisir? | cuisine | Bretagne
- /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/ | Ateliers parfum à Grasse en famille: lesquels choisir selon l'âge ? | activites | Grasse, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/littoral-des-alpes-maritimes-en-famille-se-deplacer-sans-voiture/ | Littoral des Alpes-Maritimes en famille: se déplacer sans voiture | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | Parc Phoenix à Nice en famille: serre tropicale, animaux et jeux | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/ | Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ? | evenements | Menton, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | Noël 2026 à Cannes en famille: marché du centre et Palm Beach | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | Festival des Jeux de Cannes 2027 en famille: billets, âges et visite | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/iles-de-lerins-en-famille-quelle-ile-choisir-et-comment-organiser-la-traversee/ | Îles de Lérins en famille: quelle île choisir et comment organiser la traversée ? | voyages | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | Festival Enfantillages 2026 à Valbonne: spectacles et cinéma en famille | evenements | Valbonne, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-a-nice-2026-en-famille-village-spectacles-gratuits-et-creche-que-choisir/ | Noël à Nice 2026 en famille: village, spectacles et crèche | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d'Azur
- /articles/sorties/villa-ephrussi-de-rothschild-en-famille-que-voir-dans-la-villa-et-les-jardins/ | Villa Ephrussi de Rothschild en famille: que voir dans la villa et les jardins? | sorties | Saint-Jean-Cap-Ferrat, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/futuroscope-en-famille-choisir-les-attractions-selon-la-taille-et-les-envies/ | Futuroscope en famille: choisir les attractions selon la taille et les envies | activites | Chasseneuil-du-Poitou, Vienne, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-10-26T03:35:31.605Z
- refresh | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-11-23T16:28:22.944Z
- opportunity | /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | 2026-10-28T09:26:08.391Z
- opportunity | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-10-31T22:36:58.800Z
- refresh | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-11-17T13:33:26.086Z
- opportunity | /articles/evenements/noel-a-nice-2026-en-famille-village-spectacles-gratuits-et-creche-que-choisir/ | 2026-10-25T04:31:33.540Z
- refresh | /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | 2026-11-27T09:00:22.858Z
- opportunity | /articles/sorties/toussaint-2026-au-louvre-lens-quelle-activite-choisir-selon-l-age/ | 2026-10-07T19:13:00.627Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
