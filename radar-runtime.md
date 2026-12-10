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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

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
  src: /images/articles/2026/09/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine.webp
  alt: Noix de coco vertes poussant sur un cocotier à La Réunion
affiliate:
  enabled: true
  type: travel
  destination: Saint-Leu
radar:
  schemaVersion: 1
  phase: 1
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
---

## Mission retenue

Fiabiliser le guide « Maison du Coco à Saint-Leu: atelier ou visite libre du domaine » à partir des prix, âges et conditions aujourd'hui affichés par l'exploitant. C'est un refresh de l'article existant, pas une nouvelle page.

## Pourquoi cette mission

Sur master, le guide explique la réservation de l'atelier mais ne précise pas le prix de la visite libre; il laisse croire qu'il s'agit seulement d'une promenade sans réservation. Or la visite du domaine agricole coûte **5 € dès 3 ans**. Il résume l'atelier à **19 €** en mentionnant de vieux tarifs contradictoires, alors que la grille officielle précise **19 € pour l'adulte, 14 € pour les 5–17 ans, 16 € pour les étudiants et seniors d'au moins 60 ans** (autres bénéficiaires à reprendre exactement depuis la source). L'atelier est annoncé **à partir de 5 ans**. Le guide qualifie également le lieu d'accessible aux PMR sans préciser que certains chemins du domaine sont pentus. Ces lacunes modifient réellement le choix et le budget familial. Le signal GSC « needs_query_check » n'établit aucune cause SEO; la correction est justifiée indépendamment des impressions.

Les candidats à chute rapide déjà traités par Radar (Toulouse, Nantes, Metz) ne sont pas à reprendre ici; le programme 2027 complet du festival lozérien n'est pas encore confirmé. Nevers et Angers viennent d'être traités. Les autres candidats saisonniers examinés ne présentent pas de lacune indépendante aussi précise et durable.

## Décision du lecteur

Savoir ce qu'une famille peut faire selon l'âge des enfants et le budget: participer à l'atelier, parcourir le domaine sans guide ou passer uniquement en boutique, et préparer le déplacement sans mauvaise surprise.

## Faits à traiter

- **Atelier coco:** durée environ 2 h, départs à 10 h et 14 h, **réservation indispensable**, **à partir de 5 ans**. Tarifs officiels: **19 € dès 18 ans**; **14 € pour les 5–17 ans, associations et personnes porteuses de handicap**; **16 € pour étudiants et seniors dès 60 ans**. L'organisateur peut faire évoluer prix et disponibilités: contrôler au moment d'acheter. Ne pas reprendre comme actuelle une ancienne grille de CGV ou de sites tiers. Exemple facultatif de budget, bien cadré: 2 adultes et 2 enfants de 5–17 ans = **66 €** à ces tarifs.
- **Visite libre du Domaine de la Pointe des Châteaux:** **5 € à partir de 3 ans, sans réservation**, sans présentation guidée de la noix de coco. Les **boutiques seules sont accessibles sans droit d'entrée**. Bien distinguer ce domaine agricole de l'atelier payant et des boutiques gratuites; ne pas laisser supposer que le parcours libre est gratuit. Exemple: 4 visiteurs d'au moins 3 ans = **20 €**.
- **PMR et poussettes:** l'atelier, la boutique et le snack sont accessibles aux PMR, selon l'organisateur, **mais des chemins pentus du domaine peuvent être difficiles d'accès**. Formuler une possibilité de difficulté, pas une interdiction ou une garantie d'accessibilité totale. Vérifier les conditions pour les poussettes plutôt que les supposer.
- **Accès pratique:** même adresse **134 rue Georges-Pompidou à Saint-Leu**; le site officiel précise les bus **Car Jaune O1, arrêt RDT Colimaçons (~600 m en descente)**, ou **Kar'Ouest 30/37, arrêt Maison Mourouguin (~200 m)**. Les horaires du domaine, snack et boutique restent 9 h 30–16 h 30 tous les jours, sous réserve de modifications ponctuelles. Conserver les horaires de repas chaud 11 h 30–14 h et l'interdiction du pique-nique.
- Préserver les contenus vraiment utiles: description des manipulations autour du coco, sentier/verger/ferme, conseils selon temps disponible, photos avec crédits Wikimedia, numéro de téléphone et contact, animaux d'assistance admis, comparaison de location de voiture. Supprimer la conclusion répétitive si les nouveaux repères de prix et d'âge rendent le choix évident.
- Ne pas déduire que les ateliers grand public sont complets de la mention officielle « complet pour l'année scolaire 2026/2027 », qui concerne les visites scolaires.

## Sources de départ

- Maison du Coco, horaires, âges, tarifs, réservations, accessibilité et bus: https://www.maisonducocoreunion.com/
- Domaine de la Pointe des Châteaux, visite libre à 5 €, boutiques gratuites et horaires: https://www.domainepointedeschateaux.fr/
- Office de tourisme de l'Ouest, découverte de l'activité: https://www.ouest-lareunion.com/10-activites-insolites-a-tester-a-la-reunion

## Affiliation

La prestation principale est l'atelier Maison du Coco. Aucune fiche de cette prestation précisément vérifiée sur les plateformes de billetterie partenaires usuelles: conserver l'accès à la réservation chez l'exploitant en l'absence de billet partenaire concurrent. Le lien KAYAK existant sert pour une famille qui loue une voiture sur l'île; ne pas l'ajouter artificiellement au prix de l'atelier. Pour une nuit à Saint-Leu seulement si cela sert naturellement un séjour plus large: [Iloha Seaview Hotel sur Booking](https://www.booking.com/hotel/re/iloha-seaview-hotel.fr.html), avec bungalow familial recensé, sans garantir capacité finale selon les enfants, prix ou disponibilité.

## Continuations internes

- Aucun doublon Maison du Coco repéré dans le catalogue ciblé; garder la catégorie cuisine et l'article actuel.
- Un autre article sur la Maison du Cacao à Pointe-Noire concerne la Guadeloupe et n'est pas un prolongement pratique de cette visite: ne pas le mailler artificiellement.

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
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes | cuisine | Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | 2026-12-09T17:32:05.922Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z
- refresh | /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | 2026-11-12T22:37:09.211Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
