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
title: "Petit Cocotier au Morne-Rouge: découvrir la vanille en famille"
subtitle: "Visite guidée de la vanilleraie: horaires, durée, tarifs et conseils avec des enfants"
summary: "Préparez la visite de Petit Cocotier au Morne-Rouge: réservation, budget familial, durée indicative, accès et découverte des cultures tropicales."
slug: petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille
status: published
publishedAt: 2026-11-26T14:11:04+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Le Morne-Rouge
  department: Martinique
  region: Martinique
topic:
  key: sorties|le-morne-rouge|petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille|2026
  keywords:
    - Petit Cocotier
    - vanilleraie en Martinique
    - sortie en famille au Morne-Rouge
image:
  src: /images/articles/2026/11/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille.webp
  alt: Végétation tropicale sur le sentier de l'Aileron de la montagne Pelée au Morne-Rouge
sources:
  - title: "Vanille Volcan: visite de l’agro-ferme tropicale"
    url: https://www.vanillevolcan.com/visiteagrofermetropicale
  - title: "Muséum national d’Histoire naturelle: la vanille"
    url: https://www.mnhn.fr/fr/vanille
  - title: "Petit Cocotier: horaires, réservation et accueil des enfants"
    url: https://www.petitcocotier.co/
  - title: "Martinique Tourisme: informations pratiques et climat"
    url: https://www.martinique.org/en/travel/pratical-info
  - title: "Martinique Tourisme: Ferme Vanille Petit Cocotier"
    url: https://www.martinique.org/fr/que-faire/sites-naturels-publics/ferme-vanille-unesco-petit-cocotier
affiliate:
  enabled: true
  type: travel
  destination: Le Morne-Rouge
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/index.md
  targetSha: fb3d85e2ca85e9d29e9fe56d4c9dc91f5ef32f89
  targetUrl: /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/
  decision: Permettre à une famille de décider si la visite de Petit Cocotier convient à ses enfants et à son programme, avec des horaires, une durée, un tarif, une adresse et des conditions d’accès présentés sans ambiguïté.
  affiliationPotential: Conserver l’offre Booking.com existante après vérification de la même fiche; ne pas affirmer de disponibilité ni de prix de séjour sans recherche datée. Aucune billetterie partenaire pertinente pour la visite n’a été identifiée.
  gsc:
    retrievedAt: 2026-12-15T06:35:48.400Z
    dataThrough: 2026-12-12
    signal: needs_query_check
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-10
    recentEnd: 2026-12-12
    peakImpressions: 23
    recentImpressions: 7
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Petit Cocotier
      - vanilleraie en Martinique
      - sortie en famille au Morne-Rouge
---

Au Morne-Rouge, dans le nord de la Martinique, Petit Cocotier accueille les visiteurs dans sa ferme familiale, sur les flancs de la montagne Pelée. Sa [promenade commentée à travers les cultures et la vanilleraie](https://www.vanillevolcan.com/visiteagrofermetropicale) se termine par une dégustation de jus de fruits frais. Pour les enfants curieux de ce qui pousse, c’est l’occasion de découvrir les plantes derrière des saveurs familières.

## La vanille, à découvrir avant la pâtisserie

<!-- article-image-body:01 -->

![Gousses vertes de vanille sur un vanillier au Jardin des parfums et des épices à La Réunion](/images/articles/2026/11/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille-body-01.webp)

*Photo: [B.navez](https://commons.wikimedia.org/wiki/File:Vanilla_planifolia_cluster_of_green_pods.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

À quoi ressemble la plante qui parfume un gâteau? Le vanillier est une orchidée qui pousse sous forme de liane. Ce que l’on appelle couramment une gousse est son fruit, comme l’explique le [Muséum national d’Histoire naturelle](https://www.mnhn.fr/fr/vanille).

Sur place, proposez aux enfants de suivre la tige du regard et de repérer son support. Avec les plus grands, une question peut ouvrir la discussion avec le guide: quelles étapes séparent la plante de la vanille utilisée en cuisine?

La découverte s’élargit aux autres cultures tropicales de la ferme. Pour donner un fil conducteur aux plus jeunes, quelques pistes suffisent:

- Demander quelle partie d’une plante se mange.
- Comparer une plante qui pousse au sol et une autre qui grimpe.
- Chercher à quoi ressemble la plante d’un fruit connu.

Le programme décrit une promenade accompagnée d’explications sur les plantes, l’histoire et les cultures locales. Aucun atelier de cuisine, de cueillette ou de pollinisation n’y est annoncé. Les fleurs et les fruits visibles varient selon le cycle des plantes: mieux vaut venir pour découvrir la ferme que pour assister à une récolte précise.

## Un format à choisir selon le rythme des enfants

Cette visite peut plaire aux enfants qui aiment observer et poser des questions. Avec un plus jeune, choisissez quelques découvertes concrètes plutôt que de chercher à lui faire suivre toutes les explications.

La réservation indique une **durée variable** pour la visite principale, tandis que [Martinique Tourisme](https://www.martinique.org/fr/que-faire/sites-naturels-publics/ferme-vanille-unesco-petit-cocotier) annonce un créneau de 10 h à 11 h 30. Prévoyez donc environ une heure et demie, plus une marge, sans considérer cette durée comme garantie. Faites confirmer le temps de marche et l’heure de fin avant d’enchaîner avec une autre activité.

La distance, les pentes et les éventuelles marches ne sont pas détaillées dans la présentation. **L’accès en poussette n’est pas confirmé.** Avec un bébé, un enfant qui fatigue vite ou une personne ayant des difficultés à marcher, demandez des précisions sur le parcours avant de réserver.

## Réserver et préparer l’arrivée

Au 16 décembre 2026, [Petit Cocotier](https://www.petitcocotier.co/) annonce des visites **à 10 h les mardis, jeudis et samedis**, sur réservation en ligne obligatoire, possible jusqu’à 30 minutes avant le départ sous réserve de places. Réservez de préférence plus tôt.

La page de réservation affiche un prix promotionnel de 6 € au lieu de 12 €, sans date de fin confirmée. Martinique Tourisme indique pour sa part une fourchette adulte de 6 à 10 €. L’exploitant annonce la gratuité pour les enfants jusqu’à 14 ans. Pour deux adultes et deux enfants bénéficiant de cette gratuité, le total serait de 12 € au tarif promotionnel, ou de 24 € au tarif de référence affiché. Vérifiez le prix applicable et la limite d’âge exacte lors de la réservation.

Lors de la réservation, renseignez toute la famille et vérifiez le total, le créneau retenu ainsi que les conditions d’annulation. Pour les questions sur le parcours ou l’accueil des enfants, l’adresse publiée est [vanille@petitcocotier.co](mailto:vanille@petitcocotier.co).

L’adresse publiée par Martinique Tourisme est **quartier Sica, 97260 Le Morne-Rouge**. Utilisez le point de rendez-vous communiqué avec votre confirmation pour préparer l’itinéraire. Si vous venez en voiture, faites préciser l’emplacement du stationnement et l’endroit où retrouver le guide.

Vous devez encore choisir un véhicule pour le séjour? Notre guide pour [louer une voiture en Martinique avec des enfants](/articles/vie-pratique/louer-une-voiture-en-martinique-en-famille-bien-choisir-et-preparer-ses-trajets/) détaille les points à vérifier, des sièges enfants au coffre.

## Prévoir une tenue pour marcher dehors

Emportez des chaussures fermées à semelle adhérente, de l’eau, un chapeau et une protection légère contre la pluie. Le [Comité martiniquais du tourisme](https://www.martinique.org/en/travel/pratical-info) situe la saison humide de juin à novembre, mais une averse reste à anticiper le reste de l’année.

Les modalités de maintien ou de report en cas de pluie ne sont pas précisées dans la présentation de la visite. Demandez-les à l’exploitant, avec les conditions attendues sur le terrain, si la météo rend votre venue incertaine.

## Passer quelques jours dans le nord de l’île

Pour intégrer la visite à un séjour au Morne-Rouge, la [maison 972B-Coin de verdure au pied de la Montagne Pelée, proposée sur Booking.com](https://www.booking.com/hotel/mq/972b-coin-de-verdure-au-pied-de-la-montagne-pelee-le-morne-rouge.fr.html), est une piste à examiner. Située à National 3, Habitation Gutemberg, l’annonce décrit deux chambres avec chacune un lit double, deux salles de bains, une cuisine équipée et un parking privé gratuit. Un lit bébé pour les 0 à 3 ans est annoncé sur demande, selon disponibilité; aucun lit d’appoint n’est proposé. Un bain à remous est également annoncé: avec de jeunes enfants, renseignez-vous sur sa sécurisation. Vérifiez les disponibilités, les couchages adaptés à votre famille, le prix total, les conditions d’annulation et les éventuels frais ou caution pour vos dates. Indiquez l’âge des enfants et consultez l’itinéraire jusqu’au rendez-vous de la ferme avant de réserver.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/index.md

---
title: "Petit Cocotier au Morne-Rouge: découvrir la vanille en famille"
subtitle: Une balade guidée entre vanilleraie et cultures tropicales, suivie d’une dégustation de jus
summary: Au Morne-Rouge, Petit Cocotier ouvre sa ferme tropicale aux visiteurs. Découvrez le programme et les repères utiles pour préparer cette sortie en famille.
slug: petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille
status: published
publishedAt: 2026-11-26T14:11:04+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Le Morne-Rouge
  department: Martinique
  region: Martinique
topic:
  key: sorties|le-morne-rouge|petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille|2026
  keywords:
    - Petit Cocotier
    - vanilleraie en Martinique
    - sortie en famille au Morne-Rouge
image:
  src: "/images/articles/2026/11/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille.webp"
  alt: "Végétation tropicale sur le sentier de l'Aileron de la montagne Pelée au Morne-Rouge"
sources:
  - title: "Vanille Volcan: visite de l’agro-ferme tropicale"
    url: https://www.vanillevolcan.com/visiteagrofermetropicale
  - title: "Muséum national d’Histoire naturelle: la vanille"
    url: https://www.mnhn.fr/fr/vanille
  - title: "Petit Cocotier: horaires, réservation et accueil des enfants"
    url: https://www.petitcocotier.co/
  - title: "Martinique Tourisme: informations pratiques et climat"
    url: https://www.martinique.org/en/travel/pratical-info
affiliate:
  enabled: true
  type: travel
  destination: Le Morne-Rouge
---

Au Morne-Rouge, dans le nord de la Martinique, Petit Cocotier accueille les visiteurs dans sa ferme familiale, sur les flancs de la montagne Pelée. Sa [promenade commentée à travers les cultures et la vanilleraie](https://www.vanillevolcan.com/visiteagrofermetropicale) se termine par une dégustation de jus de fruits frais. Pour les enfants curieux de ce qui pousse, c’est l’occasion de découvrir les plantes derrière des saveurs familières.

## La vanille, à découvrir avant la pâtisserie

<!-- article-image-body:01 -->

![Gousses vertes de vanille sur un vanillier au Jardin des parfums et des épices à La Réunion](/images/articles/2026/11/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille-body-01.webp)

*Photo: [B.navez](https://commons.wikimedia.org/wiki/File:Vanilla_planifolia_cluster_of_green_pods.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

À quoi ressemble la plante qui parfume un gâteau? Le vanillier est une orchidée qui pousse sous forme de liane. Ce que l’on appelle couramment une gousse est son fruit, comme l’explique le [Muséum national d’Histoire naturelle](https://www.mnhn.fr/fr/vanille).

Sur place, proposez aux enfants de suivre la tige du regard et de repérer son support. Avec les plus grands, une question peut ouvrir la discussion avec le guide: quelles étapes séparent la plante de la vanille utilisée en cuisine?

La découverte s’élargit aux autres cultures tropicales de la ferme. Pour donner un fil conducteur aux plus jeunes, quelques pistes suffisent:

- Demander quelle partie d’une plante se mange.
- Comparer une plante qui pousse au sol et une autre qui grimpe.
- Chercher à quoi ressemble la plante d’un fruit connu.

Le programme décrit une promenade accompagnée d’explications sur les plantes, l’histoire et les cultures locales. Aucun atelier de cuisine, de cueillette ou de pollinisation n’y est annoncé. Les fleurs et les fruits visibles varient selon le cycle des plantes: mieux vaut venir pour découvrir la ferme que pour assister à une récolte précise.

## Un format à choisir selon le rythme des enfants

Cette visite peut plaire aux enfants qui aiment observer et poser des questions. Avec un plus jeune, choisissez quelques découvertes concrètes plutôt que de chercher à lui faire suivre toutes les explications.

L’exploitant indique une **durée variable**, sans préciser de temps de marche. Faites confirmer la durée prévue pour votre créneau avant d’enchaîner avec une autre activité.

La distance, les pentes et les éventuelles marches ne sont pas détaillées dans la présentation. **L’accès en poussette n’est pas confirmé.** Avec un bébé, un enfant qui fatigue vite ou une personne ayant des difficultés à marcher, demandez des précisions sur le parcours avant de réserver.

## Réserver et préparer l’arrivée

Au 26 novembre 2026, [Petit Cocotier](https://www.petitcocotier.co/) indique des départs **à 10 h le mardi, le jeudi et le samedi**, avec inscription préalable sur Internet. L’exploitant affiche un tarif à partir de 6 € et annonce la visite offerte aux enfants jusqu’à 14 ans.

Lors de la réservation, renseignez toute la famille et vérifiez le total, le créneau retenu ainsi que les conditions d’annulation. Pour les questions sur le parcours ou l’accueil des enfants, l’adresse publiée est [andre@petitcocotier.co](mailto:andre@petitcocotier.co).

Utilisez le point de rendez-vous communiqué avec votre confirmation pour préparer l’itinéraire. Si vous venez en voiture, faites préciser l’emplacement du stationnement et l’endroit où retrouver le guide.

Vous devez encore choisir un véhicule pour le séjour? Notre guide pour [louer une voiture en Martinique avec des enfants](/articles/vie-pratique/louer-une-voiture-en-martinique-en-famille-bien-choisir-et-preparer-ses-trajets/) détaille les points à vérifier, des sièges enfants au coffre.

## Prévoir une tenue pour marcher dehors

Emportez des chaussures fermées à semelle adhérente, de l’eau, un chapeau et une protection légère contre la pluie. Le [Comité martiniquais du tourisme](https://www.martinique.org/en/travel/pratical-info) situe la saison humide de juin à novembre, mais une averse reste à anticiper le reste de l’année.

Les modalités de maintien ou de report en cas de pluie ne sont pas précisées dans la présentation de la visite. Demandez-les à l’exploitant, avec les conditions attendues sur le terrain, si la météo rend votre venue incertaine.

## Passer quelques jours dans le nord de l’île

Pour intégrer la visite à un séjour au Morne-Rouge, la [maison 972B-Coin de verdure au pied de la Montagne Pelée, proposée sur Booking.com](https://www.booking.com/hotel/mq/972b-coin-de-verdure-au-pied-de-la-montagne-pelee-le-morne-rouge.fr.html), est une piste à examiner. L’annonce présente deux chambres et une cuisine équipée, utile pour préparer les repas en famille. Vérifiez les disponibilités, indiquez l’âge des enfants et consultez l’itinéraire jusqu’au rendez-vous de la ferme avant de réserver.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/zoo-de-martinique-en-famille-tarifs-poussette-et-visite-de-l-habitation-latouche/ | Zoo de Martinique en famille: tarifs, poussette et visite de l'Habitation Latouche | activites | Le Carbet, Martinique, Martinique
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/voyages/ilet-chancel-en-famille-kayak-iguanes-et-vestiges/ | Îlet Chancel en famille: kayak, iguanes et vestiges | voyages | Le Robert, Martinique, Martinique
- /articles/voyages/ou-loger-en-martinique-avec-des-enfants-sainte-luce-trois-ilets-ou-le-diamant/ | Où loger en Martinique avec des enfants: Sainte-Luce, Trois-Ilets ou Le Diamant? | voyages | Sainte-Luce, Martinique, Martinique
- /articles/activites/habitation-clement-en-famille-sculptures-jardin-et-maison-creole/ | Habitation Clément en famille: sculptures, jardin et maison créole | activites | Le François, Martinique, Martinique
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique
- /articles/maison/garder-sa-maison-fraiche-en-martinique-ombre-ventilation-et-brasseurs-d-air/ | Garder sa maison fraîche en Martinique: ombre, ventilation et brasseurs d'air | maison | Martinique, Martinique
- /articles/evenements/stage-de-danse-cnd-a-fort-de-france-ce-que-les-parents-doivent-verifier-avant-l-inscription/ | Stage de danse CND à Fort-de-France: ce que les parents doivent vérifier avant l'inscription | evenements | Fort-de-France, Martinique, Martinique
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique
- /articles/vie-pratique/fort-de-france-trois-ilets-en-famille-quelle-navette-prendre-sans-voiture/ | Fort-de-France - Trois-Îlets en famille: quelle navette prendre sans voiture ? | vie-pratique | Martinique, Martinique
- /articles/evenements/chante-nwel-a-ducos-le-28-novembre-2026-une-soiree-de-noel-creole-en-famille/ | Chanté Nwel à Ducos le 28 novembre 2026: une soirée de Noël créole en famille | evenements | Ducos, Martinique, Martinique
- /articles/evenements/fete-patronale-sainte-marie-martinique-2026/ | Fête patronale de Sainte-Marie en Martinique 2026: programme des 15 et 16 août | evenements | Sainte-Marie, Martinique, Martinique
- /articles/activites/ateliers-manga-saint-esprit-2026/ | Ateliers manga au Saint-Esprit en Martinique: trois mercredis pour les jeunes fans | activites | Le Saint-Esprit, Martinique, Martinique
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
