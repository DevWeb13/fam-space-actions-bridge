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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
title: "Car liO dans le Tarn avec des enfants: ligne 703 Albi-Castres, tarifs et billets"
subtitle: Horaires du samedi et du dimanche, réservation, prix selon l'âge et agences d'Albi et de Castres
summary: Ligne 703 Albi-Castres le week-end, billet à 2 €, gratuité des moins de 4 ans, achat des billets et horaires d'agence pour voyager en car liO dans le Tarn avec des enfants.
slug: prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles
status: published
publishedAt: 2026-09-02T22:01:45+02:00
updatedAt: 2026-09-15T09:44:24+02:00
category: vie-pratique
readingTime: 5
location:
  city: Albi
  department: Tarn
  region: Occitanie
topic:
  key: vie-pratique|albi|prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles|2026
  keywords:
    - car liO Tarn famille
    - transport enfants Tarn
image:
  src: /images/articles/2026/09/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles.webp
  alt: Un car liO Iveco Crossway à la gare routière de Nîmes
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(09)/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/index.md
  targetSha: 40ec35bd85a85f0f1cd6f524ec6e4d5e11f9c9e9
  targetUrl: /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/
  decision: Savoir si un aller-retour Albi-Castres en car liO 703 est réellement faisable en famille le jour choisi, surtout le samedi, le dimanche et pendant les petites vacances, et à quel prix pour chaque enfant
  affiliationPotential: "Absence d'affiliation naturelle pour ce sujet de transport local du quotidien: ne pas ajouter d'offre partenaire"
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: uncertain
    basis: "Visibilité récente : 31 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-19
    recentEnd: 2026-12-21
    peakImpressions: 31
    recentImpressions: 10
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.182
    focusQueries:
      - boutique lio albi
      - lio 703
      - tarn bus 703 horaires 2026
      - 703 albi castres
      - bus lio 703 horaires
sources:
  - title: Fiche horaire officielle de la ligne 703 Albi-Castres, valable du 1er septembre 2026 au 31 août 2027
    url: https://storage.googleapis.com/is-wp-90-prod/uploads-prod/2026/08/OC-0726-FHliO-81-703-web.pdf
    accessedAt: 2026-12-23
  - title: Titres et tarifs liO Car
    url: https://www.lio-occitanie.fr/titres-et-tarifs/titres-et-tarifs-lio-car/
    accessedAt: 2026-12-23
  - title: Annuaire des services régionaux des mobilités, agences du Tarn
    url: https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/
    accessedAt: 2026-12-23
  - title: Horaires et plans liO
    url: https://www.lio-occitanie.fr/horaires-et-plans/
    accessedAt: 2026-12-23
  - title: "Achats de titres liO Car: des nouveautés dans le Tarn"
    url: https://www.lio-occitanie.fr/actualites/achats-de-titres-lio-car-des-nouveautes-dans-le-tarn/
    accessedAt: 2026-12-23
---

<!-- article-image-credit -->
*Photo: [Yehnu](https://commons.wikimedia.org/wiki/File:Car_liO_%C3%A0_la_gare_routi%C3%A8re_de_N%C3%AEmes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans le Tarn, le car liO peut éviter de prendre la voiture pour certains trajets du quotidien ou certaines sorties en famille. Le réseau dessert notamment Albi, Castres, Gaillac, Carmaux, Graulhet, Lavaur, Cordes-sur-Ciel, Lacaune ou encore Lautrec. Entre Albi et Castres, la ligne 703 est l'axe le plus simple à utiliser en famille, à condition de bien regarder le jour choisi: le service du week-end n'a rien à voir avec celui de la semaine.

## Ligne 703 Albi-Castres: fréquente en semaine, rare le week-end

D'après la [fiche horaire officielle de la ligne 703](https://storage.googleapis.com/is-wp-90-prod/uploads-prod/2026/08/OC-0726-FHliO-81-703-web.pdf), valable du 1er septembre 2026 au 31 août 2027, les départs de semaine sont fréquents dans les deux sens, de 6 h 15 à 19 h 15 depuis la gare routière d'Albi comme depuis celle de Castres, pour environ 52 minutes de trajet entre les deux gares routières. Certains départs ne circulent que certains jours ou en période scolaire: vérifiez la colonne du jour exact avant de caler une correspondance ou un rendez-vous.

Le samedi, le service tombe à cinq départs par sens. Depuis Albi gare routière: 8 h 45, 12 h 15, 14 h 15, 16 h 30 et 18 h 35. Depuis Castres gare routière: 7 h 45, 11 h, 13 h 15, 15 h 30 et 17 h 15. Pour une journée à Castres depuis Albi, le retour se joue donc entre 15 h 30 et 17 h 15: mieux vaut choisir son programme en fonction de ces deux cars plutôt que l'inverse.

Le dimanche et les jours fériés, il ne reste que deux départs par sens: d'Albi à 10 h 15 et 16 h 15, de Castres à 9 h 15 et 15 h 15. Cela permet une sortie courte et bien calée, pas une journée improvisée. La fiche indique en plus une réservation pour les dimanches et les jours fériés au 08 05 60 81 00, le vendredi avant 16 h pour le dimanche et la veille avant 16 h pour un jour férié: passez cet appel avant de compter sur ces cars. La fiche liste aussi les jours fériés où ce service circule, dont le 25 décembre et le 1er janvier; le 1er mai n'y figure pas.

Dans tous les cas, présentez-vous à l'arrêt 5 minutes avant l'horaire du car, comme le demande la fiche. Avec des enfants, ce petit quart d'heure d'avance évite de courir après le seul retour de l'après-midi.

## Combien coûte un trajet avec des enfants?

La tarification régionale liO Car affiche un **billet unitaire à 2 €**, valable 2 heures avec correspondance possible pendant cette durée, et la **gratuité pour les enfants de moins de 4 ans**. Un pass de 10 voyages est proposé à 15 €. Pour les trajets répétés, par exemple ceux d'un collégien ou d'un lycéen entre Albi et Castres, regardez aussi l'abonnement mensuel jeunes de moins de 26 ans à 20 € et l'abonnement mensuel tout public à 44 €.

Concrètement, un aller-retour Albi-Castres pour deux adultes et un enfant de 6 ans coûte 12 € en billets unitaires, et un bébé de moins de 4 ans ne paie pas. Attention à un cas particulier: les arrêts de la ligne 703 situés sur le réseau libéA à Albi relèvent de la tarification libéA pour un trajet effectué uniquement entre ces arrêts, selon la note de la fiche horaire. Avant un trajet inhabituel, vérifiez la [page officielle des titres et tarifs liO Car](https://www.lio-occitanie.fr/titres-et-tarifs/titres-et-tarifs-lio-car/).

## Où acheter le billet dans le Tarn?

Depuis le 4 mai 2026, les titres liO Car dans le Tarn peuvent être achetés ou rechargés de plusieurs façons. Vous pouvez notamment:

- acheter un titre à bord du car;
- utiliser l'application liO Occitanie ou Fairtiq pour voyager sans carte sans contact;
- acheter ou recharger certains titres sur la e-boutique liO;
- passer par les agences commerciales d'Albi ou de Castres.

Si vous possédez déjà une carte Pastel ou une carte sans contact liO, elle peut continuer à être utilisée. La Région indique également que la carte liO est gratuite lors de sa première édition, alors que la première carte Pastel coûte 10 € hors usage scolaire.

Les détails sur le changement de système dans le département sont regroupés sur la [page officielle consacrée aux achats de titres dans le Tarn](https://www.lio-occitanie.fr/actualites/achats-de-titres-lio-car-des-nouveautes-dans-le-tarn/).

## Le point à ne pas négliger: vérifier l'horaire du jour

Depuis le 1er septembre 2026, les lignes du Tarn fonctionnent avec leurs horaires 2026-2027. La page liO des [horaires et plans](https://www.lio-occitanie.fr/horaires-et-plans/) publie les fiches de chaque ligne, par exemple 701 entre Albi et Carmaux, 702 entre Albi, Gaillac et Saint-Sulpice, 703 entre Albi et Castres ou 704 entre Gaillac, Graulhet et Castres.

Ne vous contentez pas d'une ancienne capture d'écran ou d'un horaire enregistré plusieurs mois auparavant. Le réseau publie aussi les changements temporaires et perturbations dans son [espace d'information trafic](https://plan.lio-occitanie.fr/fr/infos-trafic). C'est particulièrement utile avec de jeunes enfants, car une attente imprévue ou une correspondance manquée complique vite la journée.

Pour une sortie, regardez d'abord le retour, puis seulement l'activité prévue. Le site liO propose plusieurs idées de sorties accessibles en car dans le Tarn, notamment Lautrec, Sorèze, Lacaune ou Carmaux. Si vous envisagez une journée au Garric, notre guide de [Cap'Découverte en famille](https://www.fam-space.fr/articles/activites/cap-decouverte-en-famille-activites-tarifs-et-conseils-pour-organiser-la-journee/) permet aussi de vérifier ce qui vaut le déplacement une fois sur place.

## Albi et Castres: les deux agences utiles en cas de besoin

<!-- article-image-body:01 -->

![Le bâtiment voyageurs de la gare de Castres dans le Tarn](/images/articles/2026/09/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles-body-01.webp)

*Photo: [Matgrt](https://commons.wikimedia.org/wiki/File:BV_gare_de_Castres_-_2024.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'agence commerciale d'Albi se trouve **2 place Jean Jaurès, 81000 Albi**. En période scolaire, elle ouvre du lundi au vendredi de 7 h 30 à 12 h puis de 14 h à 18 h, avec le mercredi matin jusqu'à 12 h 30. Pendant les petites vacances scolaires, les horaires changent: du lundi au vendredi de 8 h à 12 h 30 puis de 14 h à 17 h 15, avec là aussi le mercredi matin jusqu'à 12 h 30. Le mercredi, visez donc le matin dans les deux cas.

L'agence commerciale de Castres se situe au **Pôle d'Échanges Multimodal, 110 avenue Albert 1er, 81100 Castres**. L'annuaire officiel ne publie pas ses horaires: vérifiez l'[annuaire officiel des services régionaux des mobilités](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/) avant de vous déplacer.

Pour une question qui ne peut pas être réglée en ligne, le service régional des mobilités est joignable au [0 806 800 350](tel:0806800350), service gratuit plus prix d'un appel.

## La checklist familiale avant de monter dans le car

Pour éviter les mauvaises surprises, gardez quatre vérifications simples:

1. ouvrez la fiche horaire correspondant exactement à votre ligne et à la période de circulation;
2. le dimanche ou un jour férié, réservez au 08 05 60 81 00 dans les délais indiqués sur la fiche;
3. vérifiez l'info trafic le jour même et préparez votre titre de transport, ou prévoyez son achat à bord;
4. notez l'horaire du dernier retour raisonnable pour votre famille et arrivez 5 minutes avant.

Le réseau liO rend plusieurs déplacements tarnais accessibles pour un budget modéré, mais la fréquence varie fortement d'un jour à l'autre. Pour une famille, la meilleure économie n'est donc pas seulement le billet à 2 €: c'est surtout de choisir un trajet dont le retour est suffisamment simple pour ne pas transformer la sortie en casse-tête.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(09)/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/index.md

---
title: "Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles"
subtitle: Ce qu'il faut vérifier avant de partir entre Albi, Castres, Gaillac, Carmaux ou les villages desservis
summary: Tarif à 2 €, gratuité des moins de 4 ans, achat des billets, horaires et points de vigilance pour voyager en car liO dans le Tarn avec des enfants.
slug: prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles
status: published
publishedAt: 2026-09-02T22:01:45+02:00
updatedAt: 2026-09-15T09:44:24+02:00
category: vie-pratique
readingTime: 4
location:
  city: Albi
  department: Tarn
  region: Occitanie
topic:
  key: vie-pratique|albi|prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles|2026
  keywords:
    - car liO Tarn famille
    - transport enfants Tarn
image:
  src: "/images/articles/2026/09/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles.webp"
  alt: "Un car liO Iveco Crossway à la gare routière de Nîmes"
---
<!-- article-image-credit -->
*Photo: [Yehnu](https://commons.wikimedia.org/wiki/File:Car_liO_%C3%A0_la_gare_routi%C3%A8re_de_N%C3%AEmes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans le Tarn, le car liO peut éviter de prendre la voiture pour certains trajets du quotidien ou certaines sorties en famille. Le réseau dessert notamment Albi, Castres, Gaillac, Carmaux, Graulhet, Lavaur, Cordes-sur-Ciel, Lacaune ou encore Lautrec. Pour un parent, les deux questions les plus importantes sont simples: combien coûte réellement le trajet et où vérifier l'horaire qui s'applique le jour du départ?

## Combien coûte un trajet avec des enfants?

La tarification régionale liO Car affiche un **billet unitaire à 2 €** et la **gratuité pour les enfants de moins de 4 ans**. Un pass de 10 voyages est proposé à 15 €. La Région précise toutefois que certains tarifs peuvent varier selon la ligne ou le département: avant un trajet inhabituel, le plus sûr reste donc de vérifier la [page officielle des titres et tarifs liO Car](https://www.lio-occitanie.fr/titres-et-tarifs/titres-et-tarifs-lio-car/).

Pour une famille qui voyage occasionnellement, le billet unitaire reste le choix le plus simple. Pour des trajets répétés, comparez le coût avec le pass 10 voyages ou les abonnements avant d'acheter.

## Où acheter le billet dans le Tarn?

Depuis le 4 mai 2026, les titres liO Car dans le Tarn peuvent être achetés ou rechargés de plusieurs façons. Vous pouvez notamment:

- acheter un titre à bord du car;
- utiliser l'application liO Occitanie ou Fairtiq pour voyager sans carte sans contact;
- acheter ou recharger certains titres sur la e-boutique liO;
- passer par les agences commerciales d'Albi ou de Castres.

Si vous possédez déjà une carte Pastel ou une carte sans contact liO, elle peut continuer à être utilisée. La Région indique également que la carte liO est gratuite lors de sa première édition, alors que la première carte Pastel coûte 10 € hors usage scolaire.

Les détails sur le changement de système dans le département sont regroupés sur la [page officielle consacrée aux achats de titres dans le Tarn](https://www.lio-occitanie.fr/actualites/achats-de-titres-lio-car-des-nouveautes-dans-le-tarn/).

## Le point à ne pas négliger: vérifier l'horaire du jour

Depuis le 1er septembre 2026, les lignes du Tarn fonctionnent avec leurs horaires 2026-2027. La page liO des [horaires et plans](https://www.lio-occitanie.fr/horaires-et-plans/) publie les fiches de chaque ligne, par exemple 701 entre Albi et Carmaux, 702 entre Albi, Gaillac et Saint-Sulpice, 703 entre Albi et Castres ou 704 entre Gaillac, Graulhet et Castres.

Ne vous contentez pas d'une ancienne capture d'écran ou d'un horaire enregistré plusieurs mois auparavant. Le réseau publie aussi les changements temporaires et perturbations dans son [espace d'information trafic](https://plan.lio-occitanie.fr/fr/infos-trafic). C'est particulièrement utile avec de jeunes enfants, car une attente imprévue ou une correspondance manquée complique vite la journée.

## Pour une sortie, choisissez d'abord le trajet retour

Avec des enfants, il est souvent plus prudent de regarder le retour avant même de fixer l'heure de départ. Certaines destinations ont beaucoup moins de passages en soirée, le week-end ou pendant les vacances scolaires.

Le site liO propose plusieurs idées de sorties accessibles en car dans le Tarn, notamment Lautrec, Sorèze, Lacaune ou Carmaux. Pour certaines destinations, le trajet en car est annoncé à 2 €. Si vous envisagez une journée au Garric, notre guide de [Cap'Découverte en famille](https://www.fam-space.fr/articles/activites/cap-decouverte-en-famille-activites-tarifs-et-conseils-pour-organiser-la-journee/) permet aussi de vérifier ce qui vaut le déplacement une fois sur place.

Avant de partir, contrôlez donc dans cet ordre: l'arrêt exact, l'heure du retour, les éventuelles perturbations, puis seulement l'activité ou la visite prévue.

## Albi et Castres: les deux agences utiles en cas de besoin

<!-- article-image-body:01 -->

![Le bâtiment voyageurs de la gare de Castres dans le Tarn](/images/articles/2026/09/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles-body-01.webp)

*Photo: [Matgrt](https://commons.wikimedia.org/wiki/File:BV_gare_de_Castres_-_2024.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'agence commerciale d'Albi se trouve **2 place Jean Jaurès, 81000 Albi**. En période scolaire, les horaires annoncés sont du lundi au vendredi de 7h30 à 12h puis de 14h à 18h, avec une ouverture le mercredi de 7h30 à 12h30.

L'agence commerciale de Castres se situe au **Pôle d'Échanges Multimodal, 110 avenue Albert 1er, 81100 Castres**. Les horaires pouvant changer selon la période, vérifiez l'[annuaire officiel des services régionaux des mobilités](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/) avant de vous déplacer.

Pour une question qui ne peut pas être réglée en ligne, le service régional des mobilités est joignable au [0 806 800 350](tel:0806800350), service gratuit plus prix d'un appel.

## La checklist familiale avant de monter dans le car

Pour éviter les mauvaises surprises, gardez quatre vérifications simples:

1. ouvrez la fiche horaire correspondant exactement à votre ligne et à la période de circulation;
2. vérifiez l'info trafic le jour même;
3. préparez votre titre de transport ou prévoyez son achat à bord;
4. notez l'horaire du dernier retour raisonnable pour votre famille.

Le réseau liO rend plusieurs déplacements tarnais accessibles pour un budget modéré, mais la fréquence varie fortement d'un axe à l'autre. Pour une famille, la meilleure économie n'est donc pas seulement le billet à 2 €: c'est surtout de choisir un trajet dont le retour est suffisamment simple pour ne pas transformer la sortie en casse-tête.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/ateliers-de-cuisine-pour-enfants-dans-le-tarn-quatre-adresses-a-comparer/ | Ateliers de cuisine pour enfants dans le Tarn: quatre adresses à comparer | cuisine | Albi, Tarn, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/ | Visiter le Gard sans voiture avec des enfants: les trajets qui fonctionnent | vie-pratique | Gard, Occitanie
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/vie-pratique/sud-des-landes-sans-voiture-en-famille-quel-train-et-quel-bus-prendre/ | Sud des Landes sans voiture en famille: quel train et quel bus prendre ? | vie-pratique | Landes, Nouvelle-Aquitaine
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/vie-pratique/transport-scolaire-en-aveyron-que-faire-apres-la-date-limite-d-inscription/ | Transport scolaire en Aveyron: que faire après la date limite d'inscription ? | vie-pratique | Rodez, Aveyron, Occitanie
- /articles/sorties/musee-des-jouets-de-montauban-en-famille-que-voir-que-faire-et-a-quel-prix/ | Musée des Jouets de Montauban en famille: que voir, que faire et à quel prix ? | sorties | Montauban, Tarn-et-Garonne, Occitanie
- /articles/bons-plans/albi-en-famille-a-petit-budget-deux-programmes-entre-patrimoine-et-musee/ | Albi en famille à petit budget: deux programmes entre patrimoine et musée | bons-plans | Albi, Tarn, Occitanie
- /articles/maison/acheter-son-premier-logement-dans-l-albigeois-jusqu-a-8-000-avec-ma-prime-1re-clef/ | Acheter son premier logement dans l'Albigeois: jusqu'à 8 000 € avec Ma Prime 1re Clef | maison | Albi, Tarn, Occitanie
- /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/ | Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles | vie-pratique | Albi, Tarn, Occitanie
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/activites/cap-decouverte-en-famille-activites-tarifs-et-conseils-pour-organiser-la-journee/ | Cap'Découverte en famille: activités, tarifs et conseils pour organiser la journée | activites | Le Garric, Tarn, Occitanie
- /articles/sorties/chasse-tresor-lisle-sur-tarn-famille-2026/ | Chasse au trésor à Lisle-sur-Tarn: une balade gourmande en famille | sorties | Lisle-sur-Tarn, Tarn, Occitanie
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-11-30T08:37:37.808Z
- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-12-15T12:49:46.041Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-06T21:35:30.246Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-11-28T17:27:47.953Z
- refresh | /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | 2026-12-16T13:46:25.456Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
