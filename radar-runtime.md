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
title: "Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine?"
subtitle: Durée, prix, repas et accès pour choisir la formule la plus simple avec des enfants
summary: À Saint-Leu, choisissez entre l'atelier coco de deux heures dès 5 ans et la visite libre du domaine à 5 € dès 3 ans. Tarifs, réservation et accès en famille.
slug: maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine
status: published
publishedAt: 2026-09-11T02:02:10+02:00
updatedAt: 2026-09-11T20:48:07+02:00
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
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(09)/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/index.md
  targetSha: 3e843194e5974533b459cdb2c5e8da34a8528901
  targetUrl: /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/
  decision: Choisir à Saint-Leu entre atelier coco réservé aux 5 ans et plus, visite libre payante dès 3 ans et simple passage gratuit aux boutiques, en connaissant le budget familial, les horaires et les limites d'accessibilité avant de se déplacer.
  affiliationPotential: "Aucune billetterie partenaire exacte pour l'atelier Maison du Coco vérifiée parmi Tiqets, GetYourGuide et Klook: lien de réservation directe utile seulement faute d'offre affiliée pertinente. Conserver la location de voiture Kayak existante pour un séjour à La Réunion. Pour une famille qui séjourne à Saint-Leu, Iloha Seaview Hotel possède des logements familiaux, dont un bungalow familial référencé sur Booking; vérifier prix et disponibilité, sans forcer cet hébergement dans un guide de visite courte."
  gsc:
    retrievedAt: 2026-12-10T06:11:22.881Z
    dataThrough: 2026-12-07
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-24
    peakEnd: 2026-11-30
    recentStart: 2026-12-01
    recentEnd: 2026-12-07
    peakImpressions: 265
    recentImpressions: 183
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Maison du Coco Saint-Leu
      - atelier coco La Réunion
sources:
  - title: Maison du Coco - tarifs et informations pratiques
    url: https://www.maisonducocoreunion.com/
  - title: Domaine de la Pointe des Châteaux - visite libre
    url: https://www.domainepointedeschateaux.fr/
  - title: ILOHA - hébergements
    url: https://www.iloha.fr/hebergement/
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

Les tarifs annoncés par l'exploitant sont de **19 € par adulte**, **14 € pour les 5–17 ans**, les associations et les personnes en situation de handicap, et 16 € pour les étudiants et les seniors dès 60 ans. Deux adultes et deux enfants de 5 à 17 ans paient ainsi 66 € au tarif ordinaire.

[Réservez auprès de la Maison du Coco](https://www.maisonducocoreunion.com/) et vérifiez les disponibilités avant de partir.

## Visite libre du domaine: 5 € dès 3 ans

Le [Domaine de la Pointe des Châteaux](https://www.domainepointedeschateaux.fr/) propose une promenade sans réservation dans le verger créole, le sentier botanique et la ferme pédagogique. Cette formule ne comprend pas les explications de l'atelier coco. L'entrée coûte 5 € par visiteur à partir de 3 ans, sans tarif réduit. Les boutiques seules restent accessibles gratuitement.

Avec des enfants trop jeunes pour l'atelier, cette promenade permet d'adapter la durée à leur rythme. Le domaine, les boutiques et le snack ouvrent habituellement tous les jours de 9 h 30 à 16 h 30.

## Déjeuner sur place

Le Coco Gourmand propose des plats chauds de 11 h 30 à 14 h, sans réservation, ainsi que des collations en dehors de ce créneau. Le pique-nique est interdit dans le domaine. Pour l'atelier du matin, déjeunez après la séance; pour celui de 14 h, mangez avant.

## Accès et accessibilité

Adresse: **134 rue Georges Pompidou, 97436 Saint-Leu**. Un parking privé est signalé. En bus, l'exploitant indique la ligne Car Jaune O1 jusqu'à RDT Colimaçons, puis environ 600 m en descente, ou les lignes Kar'Ouest 30 et 37 jusqu'à Maison Mourouguin, à environ 200 m. Vérifiez les horaires aller et retour.

L'atelier, la boutique et le snack accueillent les personnes à mobilité réduite, mais certaines pentes du domaine peuvent compliquer la promenade. Avec une poussette, renseignez-vous auprès de l'accueil sur les chemins adaptés. Seuls les chiens guides ou d'assistance sont admis parmi les animaux de compagnie.

[Itinéraire Google Maps](https://www.google.com/maps/search/?api=1&query=134+rue+Georges+Pompidou+97436+Saint-Leu+La+Reunion). Contact: [06 92 76 95 39](tel:+262692769539) ou [contact@domainepointedeschateaux.fr](mailto:contact@domainepointedeschateaux.fr).

## Prolonger le séjour à Saint-Leu

À proximité, l'[Iloha Seaview Hotel sur Booking.com](https://www.booking.com/hotel/re/iloha-seaview-hotel.fr.html) propose notamment un bungalow familial avec trois chambres et kitchenette. Vérifiez le prix et la capacité selon vos dates et l'âge des enfants. Pour explorer plusieurs secteurs de l'île, vous pouvez également [comparer les locations de voiture sur KAYAK](https://www.kayak.fr/Reunion-Locations-de-voiture.200.crc.html).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(09)/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/index.md

---
title: "Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine?"
subtitle: Durée, prix, repas et accès pour choisir la formule la plus simple avec des enfants
summary: À Saint-Leu, la Maison du Coco propose un atelier de 2 h sur réservation et un domaine agricole à parcourir librement. Voici quoi choisir en famille.
slug: maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine
status: published
publishedAt: 2026-09-11T02:02:10+02:00
updatedAt: 2026-09-11T20:48:07+02:00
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
  src: "/images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine.webp"
  alt: "Noix de coco vertes poussant sur un cocotier à La Réunion"
affiliate:
  enabled: true
  type: travel
  destination: Saint-Leu
---
<!-- article-image-credit -->
*Photo: [mwanasimba from La Réunion](https://commons.wikimedia.org/wiki/File:Noix_de_coco_sur_le_cocotier_(3476055384).jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À la Maison du Coco de Saint-Leu, il faut distinguer deux expériences. L'atelier découverte est une activité encadrée de deux heures, à réserver à l'avance. Le Domaine de la Pointe des Châteaux peut, lui, se parcourir librement sans réservation. Pour une famille, le bon choix dépend surtout du temps disponible et de l'envie de participer aux manipulations autour de la noix de coco.

## Pour l'atelier, réservez avant de vous déplacer

<!-- article-image-body:01 -->

![Contenants artisanaux fabriqués à partir de noix de coco à La Réunion](/images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine-body-01.webp)

*Photo: [Marie-angele.joly](https://commons.wikimedia.org/wiki/File:Artisanat_de_la_R%C3%A9union.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La Maison du Coco indique que l'atelier découverte se fait uniquement sur réservation. L'Office de Tourisme de l'Ouest précise deux départs, à 10h et à 14h, pour une durée d'environ 2 h.

Le site de la Maison du Coco affiche actuellement 19 € pour l'atelier. Ses conditions générales de vente, mises à jour en janvier 2026, présentent toutefois encore une grille différente selon l'âge et le profil des participants. Vérifiez donc le tarif réellement proposé au moment de la réservation avant de valider pour toute la famille.

L'atelier est participatif: découverte des usages du cocotier, manipulation et transformation de la noix, préparations autour du coco, initiation au tressage des palmes et dégustation de différents produits issus du cocotier. C'est la formule la plus intéressante si les enfants aiment toucher, fabriquer et goûter plutôt qu'écouter une visite classique.

Vous pouvez [réserver l'atelier auprès de la Maison du Coco](https://www.maisonducocoreunion.com/).

## Si vous voulez rester libres, le domaine se visite sans réservation

Le Domaine de la Pointe des Châteaux entoure la Maison du Coco. L'Office de Tourisme de l'Ouest indique qu'il est possible de s'y promener sans réservation, notamment dans le verger créole, le sentier botanique et autour de la ferme pédagogique.

Cette option convient mieux si vous avez de jeunes enfants, un horaire incertain ou simplement envie d'une halte courte. Elle permet aussi de découvrir le lieu sans devoir caler la journée sur l'heure fixe d'un atelier.

Le domaine et les boutiques sont annoncés ouverts tous les jours de 9h30 à 16h30. Avant un déplacement spécialement prévu pour cette visite, regardez tout de même les informations du jour sur le site officiel, car les horaires et conditions d'accès peuvent changer.

## Pour déjeuner sur place, ne prévoyez pas de pique-nique

Le Café Coco sert le déjeuner sur place. La Maison du Coco annonce actuellement un service du midi de 11h30 à 14h, sans réservation.

Point important pour organiser la journée: le pique-nique n'est pas autorisé sur le site. Si vous prévoyez l'atelier de 10h, vous pouvez donc enchaîner naturellement avec le déjeuner. Avec celui de 14h, mieux vaut manger avant.

## Accès à Saint-Leu et informations à garder sous la main

La Maison du Coco se trouve au **134 rue Georges Pompidou, 97436 Saint-Leu**, au Domaine de la Pointe des Châteaux. Le site est signalé comme disposant d'un parking privé et accueillant les personnes à mobilité réduite par Île de la Réunion Tourisme.

Pour préparer le trajet, ouvrez [l'adresse dans Google Maps](https://www.google.com/maps/search/?api=1&query=134+rue+Georges+Pompidou+97436+Saint-Leu+La+Reunion).

Pour joindre directement l'accueil, vous pouvez appeler le [06 92 76 95 39](tel:+262692769539) ou écrire à [contact@domainepointedeschateaux.fr](mailto:contact@domainepointedeschateaux.fr).

Les animaux de compagnie ne sont pas acceptés, à l'exception des chiens guides ou d'assistance.

Si cette halte s'inscrit dans un séjour avec plusieurs visites sur l'île, [comparer les locations de voiture à La Réunion sur KAYAK](https://www.kayak.fr/Reunion-Locations-de-voiture.200.crc.html) peut être utile avant de construire l'itinéraire.

## En pratique, quelle formule choisir avec des enfants?

Choisissez l'atelier si vous pouvez bloquer deux heures et si les enfants aiment les activités participatives. Il apporte beaucoup plus qu'une simple promenade puisque le coco est manipulé, transformé et dégusté.

Choisissez plutôt la visite libre du domaine si vous voulez conserver un programme souple, si l'attention des enfants risque de ne pas tenir deux heures ou si vous cherchez seulement une étape gourmande et nature à Saint-Leu.

Dans les deux cas, retenez les trois points qui évitent les mauvaises surprises: l'atelier doit être réservé, le pique-nique est interdit et le domaine ferme à 16h30 selon les horaires actuellement affichés.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/cuisine/atelier-de-cuisine-nicoise-a-nice-faut-il-reserver-avec-des-enfants/ | Atelier de cuisine niçoise à Nice: faut-il réserver avec des enfants? | cuisine | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/aquarium-reunion-fermeture-2026-visite-famille/ | Aquarium de La Réunion fermé depuis le 17 août 2026: quand pourra-t-on revenir en famille ? | sorties | Saint-Gilles-les-Bains, La Réunion, La Réunion
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | Visiter la Cité du Volcan en famille à La Réunion | voyages | Le Tampon, La Réunion, La Réunion
- /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois | activites | Saint-Paul, La Réunion, La Réunion
- /articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/ | Kayak transparent à Trou d’Eau: découvrir le lagon en famille | activites | Saint-Paul, La Réunion, La Réunion
- /articles/maison/ameliorer-son-logement-a-la-reunion-qui-peut-demander-l-aide-departementale/ | Améliorer son logement à La Réunion: qui peut demander l'aide départementale? | maison | Saint-Denis, La Réunion, La Réunion
- /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine? | cuisine | Saint-Leu, La Réunion, La Réunion
- /articles/voyages/cilaos-en-famille-que-voir-en-une-journee-ou-avec-une-nuit-sur-place/ | Cilaos en famille: que voir en une journée ou avec une nuit sur place | voyages | Cilaos, La Réunion, La Réunion
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/parentalite/kaz-1000-jours-au-port-ateliers-gratuits-pour-les-futurs-et-jeunes-parents/ | Kaz’1000 jours au Port: ateliers gratuits pour les futurs et jeunes parents | parentalite | Le Port, La Réunion, La Réunion
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France

### Historique Radar lié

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
