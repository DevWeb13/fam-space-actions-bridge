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
title: "Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine?"
subtitle: Fermeture du 23 décembre au 5 janvier, puis durée, prix, repas et accès pour choisir avec des enfants
summary: La Maison du Coco à Saint-Leu annonce sa fermeture du 23 décembre 2026 au 5 janvier 2027 inclus. Ensuite, choisissez entre l'atelier dès 5 ans et la visite libre du domaine à 5 € dès 3 ans.
slug: maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine
status: published
publishedAt: 2026-09-11T02:02:10+02:00
updatedAt: 2026-12-10T23:26:22.876Z
category: cuisine
readingTime: 3
location:
  city: Saint-Leu
  department: La Réunion
  region: La Réunion
topic:
  key: cuisine|saint-leu|maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine|2026
  keywords:
    - Maison du Coco Saint-Leu
    - atelier coco La Réunion
image:
  src: /images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine.webp
  alt: Noix de coco vertes poussant sur un cocotier à La Réunion
affiliate:
  enabled: true
  type: travel
  destination: Saint-Leu
sources:
  - title: Maison du Coco - fermeture, tarifs et informations pratiques
    url: https://www.maisonducocoreunion.com/
    accessedAt: 2026-12-25
  - title: Domaine de la Pointe des Châteaux - visite libre
    url: https://www.domainepointedeschateaux.fr/
    accessedAt: 2026-12-25
  - title: ILOHA - hébergements
    url: https://www.iloha.fr/hebergement/
    accessedAt: 2026-12-25
  - title: Office de tourisme de l'Ouest - atelier et parcours
    url: https://www.ouest-lareunion.com/les-artisans/coco-la-vedette/la-maison-du-coco
  - title: Comité Réunionnais du Tourisme - parking et accès
    url: https://www.reunion.fr/offres/domaine-de-la-pointe-des-chateaux-la-maison-du-coco-saint-leu-fr-570732/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(09)/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/index.md
  targetSha: 2ace47220d176e18b7af0c9b437220470449ce17
  targetUrl: /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/
  decision: Savoir si la Maison du Coco est ouverte pendant les vacances de fin d'année, et sinon choisir entre atelier sur réservation et visite libre du domaine selon l'âge des enfants
  affiliationPotential: Conserver l'hébergement Booking.com existant (Iloha Seaview Hotel à Saint-Leu, bungalow familial avec kitchenette) et le lien KAYAK location de voiture, après revérification de l'identité et des couchages ; aucun nouveau partenaire
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-26
    peakEnd: 2026-12-02
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 257
    recentImpressions: 95
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Maison du Coco Saint-Leu
      - atelier coco La Réunion
reviewAt: 2027-01-06
---

<!-- article-image-credit -->
*Photo: [mwanasimba from La Réunion](https://commons.wikimedia.org/wiki/File:Noix_de_coco_sur_le_cocotier_(3476055384).jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

**Fermeture de fin d'année : la Maison du Coco annonce sur son site officiel qu'elle sera fermée du 23 décembre 2026 au 5 janvier 2027 inclus.** Ne vous déplacez pas pendant cette période sans avoir vérifié directement auprès de l'exploitant, car l'annonce ne détaille pas séparément l'atelier, la visite du domaine, les boutiques et la restauration. Pour une autre sortie pendant les vacances, vous pouvez aussi [visiter la Cité du Volcan en famille](/articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/).

En dehors de cette fermeture, à Saint-Leu, choisissez l'atelier de la Maison du Coco pour apprendre à transformer la noix de coco avec les enfants, ou la promenade dans le domaine agricole pour une halte plus souple. Les deux formules sont payantes, mais seuls les participants à l'atelier doivent réserver.

## Atelier coco: à partir de 5 ans

<!-- article-image-body:01 -->

![Contenants artisanaux fabriqués à partir de noix de coco à La Réunion](/images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine-body-01.webp)

*Photo: [Marie-angele.joly](https://commons.wikimedia.org/wiki/File:Artisanat_de_la_R%C3%A9union.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pendant environ deux heures, découvrez les usages du cocotier, manipulez la noix, participez aux préparations, au tressage des palmes et aux dégustations. Les séances commencent à 10 h ou 14 h.

Les tarifs annoncés par l'exploitant sont de **19 € par adulte**, **14 € pour les 5-17 ans**, les associations et les personnes en situation de handicap, et 16 € pour les étudiants et les seniors dès 60 ans. Deux adultes et deux enfants de 5 à 17 ans paient ainsi 66 € au tarif ordinaire.

[Réservez auprès de la Maison du Coco](https://www.maisonducocoreunion.com/) ou réservez par téléphone au 06 92 76 95 39, notamment pour payer avec des Chèques-Vacances ou le Pass Loisirs.

## Visite libre du domaine: 5 € dès 3 ans

Le [Domaine de la Pointe des Châteaux](https://www.domainepointedeschateaux.fr/) propose une promenade sans réservation dans le verger créole, le sentier botanique et la ferme pédagogique. Cette formule ne comprend pas les explications de l'atelier coco. L'entrée coûte 5 € par visiteur à partir de 3 ans, sans tarif réduit. Les boutiques seules restent accessibles gratuitement.

Avec des enfants trop jeunes pour l'atelier, cette promenade permet d'adapter la durée à leur rythme. Hors fermeture annoncée, le domaine, les boutiques et le snack ouvrent habituellement tous les jours de 9 h 30 à 16 h 30. Vérifiez les éventuelles fermetures ponctuelles avant de partir.

## Déjeuner sur place

Le Coco Gourmand propose des plats chauds de 11 h 30 à 14 h, sans réservation, ainsi que des collations en dehors de ce créneau. Le pique-nique est interdit dans le domaine. Pour l'atelier du matin, déjeunez après la séance; pour celui de 14 h, mangez avant.

## Accès et accessibilité

Adresse: **134 rue Georges Pompidou, 97436 Saint-Leu**. Un parking privé est signalé par le Comité Réunionnais du Tourisme. En bus, l'exploitant indique la ligne Car Jaune O1 jusqu'à RDT Colimaçons, puis environ 600 m en descente, ou les lignes Kar'Ouest 30 et 37 jusqu'à Maison Mourouguin, à environ 200 m. Vérifiez les horaires aller et retour.

L'atelier, la boutique et le snack accueillent les personnes à mobilité réduite, mais certaines pentes du domaine peuvent compliquer la promenade. Avec une poussette, renseignez-vous auprès de l'accueil sur les chemins adaptés. Seuls les chiens guides ou d'assistance sont admis parmi les animaux de compagnie.

[Itinéraire Google Maps](https://www.google.com/maps/search/?api=1&query=134+rue+Georges+Pompidou+97436+Saint-Leu+La+Reunion). Contact: [06 92 76 95 39](tel:+262692769539) ou [06 92 03 82 04](tel:+262692038204), ou [contact@domainepointedeschateaux.fr](mailto:contact@domainepointedeschateaux.fr).

## Prolonger le séjour à Saint-Leu

À proximité, l'[Iloha Seaview Hotel sur Booking.com](https://www.booking.com/hotel/re/iloha-seaview-hotel.fr.html) propose notamment un bungalow Famille de 55 m² avec trois chambres, dont une chambre enfant avec deux lits simples. L'hôtel propose aussi des chambres Guétali avec deux lits doubles et kitchenette sur la terrasse, pensées pour quatre personnes. Vérifiez le prix, la disponibilité et la capacité selon vos dates et l'âge des enfants avant de réserver. Pour explorer plusieurs secteurs de l'île, vous pouvez également [comparer les locations de voiture sur KAYAK](https://www.kayak.fr/Reunion-Locations-de-voiture.200.crc.html).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(09)/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/index.md

---
title: "Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine?"
subtitle: Durée, prix, repas et accès pour choisir la formule la plus simple avec des enfants
summary: À Saint-Leu, choisissez entre l'atelier coco de deux heures dès 5 ans et la visite libre du domaine à 5 € dès 3 ans. Tarifs, réservation et accès en famille.
slug: maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine
status: published
publishedAt: 2026-09-11T02:02:10+02:00
updatedAt: 2026-12-10T23:26:22.876Z
category: cuisine
readingTime: 3
location:
  city: Saint-Leu
  department: La Réunion
  region: La Réunion
topic:
  key: cuisine|saint-leu|maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine|2026
  keywords:
    - Maison du Coco Saint-Leu
    - atelier coco La Réunion
image:
  src: /images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine.webp
  alt: Noix de coco vertes poussant sur un cocotier à La Réunion
affiliate:
  enabled: true
  type: travel
  destination: Saint-Leu
sources:
  - title: Maison du Coco - tarifs et informations pratiques
    url: https://www.maisonducocoreunion.com/
  - title: Domaine de la Pointe des Châteaux - visite libre
    url: https://www.domainepointedeschateaux.fr/
  - title: ILOHA - hébergements
    url: https://www.iloha.fr/hebergement/
  - title: Office de tourisme de l'Ouest - atelier et parcours
    url: https://www.ouest-lareunion.com/les-artisans/coco-la-vedette/la-maison-du-coco
  - title: Comité Réunionnais du Tourisme - parking et accès
    url: https://www.reunion.fr/offres/domaine-de-la-pointe-des-chateaux-la-maison-du-coco-saint-leu-fr-570732/
---

<!-- article-image-credit -->
*Photo: [mwanasimba from La Réunion](https://commons.wikimedia.org/wiki/File:Noix_de_coco_sur_le_cocotier_(3476055384).jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Saint-Leu, choisissez l'atelier de la Maison du Coco pour apprendre à transformer la noix de coco avec les enfants, ou la promenade dans le domaine agricole pour une halte plus souple. Les deux formules sont payantes, mais seuls les participants à l'atelier doivent réserver.

## Atelier coco: à partir de 5 ans

<!-- article-image-body:01 -->

![Contenants artisanaux fabriqués à partir de noix de coco à La Réunion](/images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine-body-01.webp)

*Photo: [Marie-angele.joly](https://commons.wikimedia.org/wiki/File:Artisanat_de_la_R%C3%A9union.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pendant environ deux heures, découvrez les usages du cocotier, manipulez la noix, participez aux préparations, au tressage des palmes et aux dégustations. Les séances commencent à 10 h ou 14 h.

Les tarifs annoncés par l'exploitant sont de **19 € par adulte**, **14 € pour les 5-17 ans**, les associations et les personnes en situation de handicap, et 16 € pour les étudiants et les seniors dès 60 ans. Deux adultes et deux enfants de 5 à 17 ans paient ainsi 66 € au tarif ordinaire.

[Réservez auprès de la Maison du Coco](https://www.maisonducocoreunion.com/) ou réservez par téléphone au 06 92 76 95 39, notamment pour payer avec des Chèques-Vacances ou le Pass Loisirs.

## Visite libre du domaine: 5 € dès 3 ans

Le [Domaine de la Pointe des Châteaux](https://www.domainepointedeschateaux.fr/) propose une promenade sans réservation dans le verger créole, le sentier botanique et la ferme pédagogique. Cette formule ne comprend pas les explications de l'atelier coco. L'entrée coûte 5 € par visiteur à partir de 3 ans, sans tarif réduit. Les boutiques seules restent accessibles gratuitement.

Avec des enfants trop jeunes pour l'atelier, cette promenade permet d'adapter la durée à leur rythme. Le domaine, les boutiques et le snack ouvrent habituellement tous les jours de 9 h 30 à 16 h 30. Vérifiez les éventuelles fermetures ponctuelles avant de partir.

## Déjeuner sur place

Le Coco Gourmand propose des plats chauds de 11 h 30 à 14 h, sans réservation, ainsi que des collations en dehors de ce créneau. Le pique-nique est interdit dans le domaine. Pour l'atelier du matin, déjeunez après la séance; pour celui de 14 h, mangez avant.

## Accès et accessibilité

Adresse: **134 rue Georges Pompidou, 97436 Saint-Leu**. Un parking privé est signalé par le Comité Réunionnais du Tourisme. En bus, l'exploitant indique la ligne Car Jaune O1 jusqu'à RDT Colimaçons, puis environ 600 m en descente, ou les lignes Kar'Ouest 30 et 37 jusqu'à Maison Mourouguin, à environ 200 m. Vérifiez les horaires aller et retour.

L'atelier, la boutique et le snack accueillent les personnes à mobilité réduite, mais certaines pentes du domaine peuvent compliquer la promenade. Avec une poussette, renseignez-vous auprès de l'accueil sur les chemins adaptés. Seuls les chiens guides ou d'assistance sont admis parmi les animaux de compagnie.

[Itinéraire Google Maps](https://www.google.com/maps/search/?api=1&query=134+rue+Georges+Pompidou+97436+Saint-Leu+La+Reunion). Contact: [06 92 76 95 39](tel:+262692769539) ou [06 92 03 82 04](tel:+262692038204), ou [contact@domainepointedeschateaux.fr](mailto:contact@domainepointedeschateaux.fr).

## Prolonger le séjour à Saint-Leu

À proximité, l'[Iloha Seaview Hotel sur Booking.com](https://www.booking.com/hotel/re/iloha-seaview-hotel.fr.html) propose notamment un bungalow familial avec trois chambres et kitchenette. L'hôtel propose aussi des chambres Guétali pour deux adultes et deux enfants, avec kitchenette. Vérifiez le prix et la capacité selon vos dates et l'âge des enfants. Pour explorer plusieurs secteurs de l'île, vous pouvez également [comparer les locations de voiture sur KAYAK](https://www.kayak.fr/Reunion-Locations-de-voiture.200.crc.html).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/cuisine/atelier-de-cuisine-nicoise-a-nice-faut-il-reserver-avec-des-enfants/ | Atelier de cuisine niçoise à Nice: faut-il réserver avec des enfants? | cuisine | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/aquarium-reunion-fermeture-2026-visite-famille/ | Aquarium de La Réunion fermé depuis le 17 août 2026: quand pourra-t-on revenir en famille ? | sorties | Saint-Gilles-les-Bains, La Réunion, La Réunion
- /articles/sorties/canoe-raft-sur-la-riviere-des-marsouins-une-premiere-descente-en-famille-a-saint-benoit/ | Canoë raft sur la rivière des Marsouins: une première descente en famille à Saint-Benoît | sorties | Saint-Benoît, La Réunion, La Réunion
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | Visiter la Cité du Volcan en famille à La Réunion | voyages | Le Tampon, La Réunion, La Réunion
- /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois | activites | Saint-Paul, La Réunion, La Réunion
- /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine? | cuisine | Saint-Leu, La Réunion, La Réunion
- /articles/voyages/canyoning-a-langevin-en-famille-le-petit-galet-une-premiere-descente-sans-saut-obligatoire/ | Canyoning à Langevin en famille: le Petit Galet, une première descente sans saut obligatoire | voyages | Saint-Joseph, La Réunion, La Réunion
- /articles/voyages/cilaos-en-famille-que-voir-en-une-journee-ou-avec-une-nuit-sur-place/ | Cilaos en famille: que voir en une journée ou avec une nuit sur place | voyages | Cilaos, La Réunion, La Réunion
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/ | Kayak transparent à Trou d’Eau: découvrir le lagon en famille | activites | Saint-Paul, La Réunion, La Réunion
- /articles/parentalite/kaz-1000-jours-au-port-ateliers-gratuits-pour-les-futurs-et-jeunes-parents/ | Kaz’1000 jours au Port: ateliers gratuits pour les futurs et jeunes parents | parentalite | Le Port, La Réunion, La Réunion
- /articles/maison/ameliorer-son-logement-a-la-reunion-qui-peut-demander-l-aide-departementale/ | Améliorer son logement à La Réunion: qui peut demander l'aide départementale? | maison | Saint-Denis, La Réunion, La Réunion
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/cuisine/croustade-gasconne-aux-pommes-une-recette-familiale-sans-alcool/ | Croustade gasconne aux pommes: une recette familiale sans alcool | cuisine | Gers, Occitanie
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | 2026-12-10T23:26:22.968Z
- refresh | /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | 2026-12-09T17:32:05.922Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | 2026-11-12T22:37:09.211Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
