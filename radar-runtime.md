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
title: "Muséum de Toulouse en famille: des cristaux aux squelettes"
subtitle: Une sortie scientifique pour découvrir les minéraux et la diversité du vivant
summary: Explorez les cristaux, les fossiles et les animaux au Muséum de Toulouse. Préparez votre visite en famille avec les horaires, tarifs et bons plans.
slug: museum-de-toulouse-en-famille-des-cristaux-aux-squelettes
status: published
publishedAt: 2026-12-08T13:04:12+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: sorties|toulouse|museum-de-toulouse-en-famille-des-cristaux-aux-squelettes|2026
  keywords:
    - Muséum de Toulouse
    - exposition minéraux Toulouse
    - sortie famille Haute-Garonne
    - musée histoire naturelle Toulouse
image:
  src: /images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes.webp
  alt: Mur des squelettes d'animaux exposés au Muséum de Toulouse
sources:
  - title: "Muséum de Toulouse: exposition Minéraux"
    url: https://museum.toulouse-metropole.fr/mineraux/
  - title: "Muséum de Toulouse: parcours permanent"
    url: https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/
  - title: "Muséum de Toulouse: horaires, tarifs et accès"
    url: https://museum.toulouse-metropole.fr/horaires-tarifs-acces/
  - title: "Muséum de Toulouse: informations pratiques"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/
  - title: "Muséum de Toulouse: foire aux questions"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/foire-aux-questions/
  - title: "Muséum: Atelier des p'tits cailloux"
    url: https://museum.toulouse-metropole.fr/latelier-des-ptits-cailloux/
  - title: "Muséum: Tout ce qui brille"
    url: https://museum.toulouse-metropole.fr/visite-de-la-reserve-du-museum-pour-les-tout-petits-tout-ce-qui-brille/
  - title: "Muséum: visite guidée Minéraux"
    url: https://museum.toulouse-metropole.fr/visite-guidee-de-lexposition-mineraux-bien-plus-que-des-cailloux/
  - title: "Muséum: agenda Minéraux"
    url: https://museum.toulouse-metropole.fr/agenda/mot-cle/expo-mineraux/
  - title: "Lagrange: appartements Toulouse Saint-Michel"
    url: https://www.lagrange-aparthotel.com/toulouse/
affiliate:
  enabled: true
  type: travel
  destination: Toulouse
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/index.md
  targetSha: 4262c142391a7b766653c372af9753e2a82cd063
  targetUrl: /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/
  decision: Choisir au Muséum de Toulouse un parcours et une activité adaptés à l'âge des enfants (3-6 ans ou dès 7 ans), savoir quand s'inscrire sur place et quel billet prévoir pour la visite pendant les vacances.
  affiliationPotential: Conserver le Toulouse City Pass Tiqets comme option pour un séjour comprenant plusieurs visites et le Lagrange Aparthotel Toulouse Saint-Michel sur Booking.com pour les familles qui restent à Toulouse; aucune vente distincte à pousser pour les animations déjà incluses dans l'entrée.
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: uncertain
    basis: "Visibilité récente : 28 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-11
    peakEnd: 2026-12-13
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 28
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - d'autres encore
reviewAt: 2027-02-01
---

<!-- article-image-credit -->
*Photo: [Didier Descouens](https://commons.wikimedia.org/wiki/File:MHNT_Mur_des_squelettes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Près du Jardin des Plantes, le Muséum d'histoire naturelle de Toulouse propose aux familles un voyage entre les profondeurs de la Terre et la diversité du vivant. Jusqu'au **4 juillet 2027**, l'exposition « Minéraux, bien plus que des cailloux » invite à observer cristaux et roches. Les collections permanentes, avec leurs fossiles et leurs squelettes d'animaux, offrent une autre découverte, accessible toute l'année hors fermetures annoncées.

## Des cristaux aux objets du quotidien

<!-- article-image-body:01 -->

![Quartz hyalin provenant de Chine, conservé dans les collections du Muséum de Toulouse](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-01.webp)

*Photo: [Pymouss](https://commons.wikimedia.org/wiki/File:Mus%C3%A9um_Toulouse_-_quartz_hyalin.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans l'[exposition Minéraux](https://museum.toulouse-metropole.fr/mineraux/), les enfants découvrent notamment le quartz, la malachite et l'azurite. Leurs couleurs et leurs formes permettent de comparer des spécimens avant de s'intéresser à leur composition.

Le parcours raconte ensuite comment les humains ont exploité les minéraux, des outils préhistoriques aux composants de téléphones et de batteries. Avec les plus grands, c'est l'occasion de discuter de leur utilité et des conséquences environnementales de leur extraction.

L'exposition temporaire demande environ **une heure**. Elle est accessible aux personnes à mobilité réduite. **Attention aux poussettes:** le musée demande de les laisser dans l'espace prévu à cet effet avant d'accéder à l'exposition située au sous-sol. Des porte-bébés peuvent être prêtés à l'accueil, sur demande et contre une pièce d'identité.

## Des fossiles et un mur de squelettes

Le [parcours permanent](https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/) permet de comparer des animaux grâce à leurs squelettes. Pourquoi certains os sont-ils allongés, d'autres massifs? Observer la structure des corps donne aux enfants une autre manière de reconnaître les espèces.

Les fossiles racontent des environnements disparus. D'autres espaces abordent la biodiversité et les relations entre les organismes vivants. Avec de jeunes enfants, mieux vaut choisir quelques salles selon leurs centres d'intérêt que chercher à tout voir.

## Quels ateliers choisir selon l'âge des enfants?

Jusqu'au **31 janvier 2027**, plusieurs animations accompagnent l'exposition. Elles sont comprises dans le billet d'entrée, mais l'inscription se fait sur place le jour même, selon les places disponibles. Acheter son entrée en ligne ne réserve donc pas une animation.

- **De 3 à 6 ans :** [l'Atelier des p'tits cailloux](https://museum.toulouse-metropole.fr/latelier-des-ptits-cailloux/) propose une découverte des minéraux adaptée aux petits. Les séances commencent dès 10h40 les jours programmés pendant les vacances.
- **De 3 à 6 ans :** [Tout ce qui brille !](https://museum.toulouse-metropole.fr/visite-de-la-reserve-du-museum-pour-les-tout-petits-tout-ce-qui-brille/) permet de découvrir la Réserve du Muséum pendant 40 minutes, à 11h. Des séances sont notamment annoncées les 19, 20, 22, 23, 24, 26, 27, 29, 30 et 31 décembre ainsi que le 2 janvier.
- **À partir de 7 ans :** la [visite guidée de l'exposition Minéraux](https://museum.toulouse-metropole.fr/visite-guidee-de-lexposition-mineraux-bien-plus-que-des-cailloux/) aborde en cinq étapes la formation des minéraux, leurs propriétés et leurs usages. Présentez-vous cinq minutes avant le départ.

Choisissez une animation en priorité et renseignez-vous dès votre arrivée. Consultez le [programme des animations liées aux minéraux](https://museum.toulouse-metropole.fr/agenda/mot-cle/expo-mineraux/) pour les séances correspondant à votre date, notamment les 24 et 31 décembre où le musée ferme plus tôt.

## Combien de temps prévoir?

Le Muséum estime à **environ deux heures** la visite des collections permanentes; l'exposition sur les minéraux nécessite environ une heure supplémentaire. Selon l'âge des enfants et les salles choisies, prévoyez donc une visite plus courte et ciblée, ou une bonne partie de la demi-journée pour parcourir les deux ensembles.

Le musée signale une affluence souvent plus forte autour de 15h les week-ends et pendant les vacances scolaires. Les matinées sont une option plus calme. Selon ses [informations pratiques](https://museum.toulouse-metropole.fr/infos-pratiques/), le billet est valable toute la journée: vous pouvez quitter le musée pour déjeuner, puis y revenir.

## Tarifs et gratuités: quel billet choisir?

Pendant une exposition temporaire, les [tarifs officiels](https://museum.toulouse-metropole.fr/horaires-tarifs-acces/) affichés en décembre 2026 sont de **12 € au plein tarif** et **8 € au tarif réduit**, notamment pour les 6-17 ans. L'entrée est gratuite pour les moins de 6 ans. Ces billets donnent accès aux collections permanentes et à l'exposition temporaire. Hors période d'exposition temporaire, les tarifs annoncés sont de **9 € et 5 €**.

Le **premier dimanche du mois**, la collection permanente est gratuite avec un billet à retirer sur place le jour même. L'exposition temporaire reste payante au **tarif réduit de 8 €**, sauf autre motif de gratuité. Une famille peut ainsi choisir de découvrir uniquement les salles permanentes sans payer d'entrée ce jour-là.

Le musée accepte aussi le **Pass Tourisme** et le **Pass Explorateurs** parmi ses dispositifs de gratuité. Pour un séjour comprenant plusieurs visites, le [Toulouse City Pass vendu sur Tiqets](https://www.tiqets.com/fr/activites-attractions-toulouse-c66619/billets-pour-toulouse-city-pass-p1006751/) inclut l'accès au Muséum, d'autres lieux et un carnet de dix trajets en transports publics. Il est valable 72 heures après activation. Comparez les visites réellement prévues: pour le Muséum seul, le billet individuel reste généralement le choix le plus simple.

## Horaires et accès au Muséum

<!-- article-image-body:02 -->

![Entrée du Jardin des Plantes et du Muséum de Toulouse, allées Jules-Guesde](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-02.webp)

*Photo: [Traumrune](https://commons.wikimedia.org/wiki/File:Jardin-Plantes-entree_02.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le Muséum se trouve au **35 allées Jules-Guesde, 31000 Toulouse**, près des stations **Carmes** et **Palais-de-Justice** (ligne B du métro). Les salles d'exposition sont ouvertes **du mardi au dimanche, de 10h à 18h**.

Elles sont fermées les lundis, le **1er janvier**, le **1er mai**, le **25 décembre** et **du 1er au 14 septembre**. Les **24 et 31 décembre**, la fermeture est avancée à **16h**. La réservation en ligne est conseillée, en particulier pendant les vacances. Vérifiez les éventuelles modifications d'horaires avant votre visite.

Après le musée, le Jardin des Plantes voisin permet de prolonger la sortie dehors si le temps le permet.

Pour un week-end à Toulouse, le [Lagrange Aparthotel Toulouse Saint-Michel](https://www.booking.com/hotel/fr/privila-ge-appart-guillaumet.fr.html) propose notamment des appartements équipés d'une kitchenette, dont certaines configurations peuvent accueillir quatre personnes, à proximité du Muséum. Les appartements pour quatre personnes disposent d'un lit double et d'un canapé-lit; le parking est payant. Une caution pouvant atteindre 500 € est annoncée: vérifiez son montant et ses modalités, ainsi que les couchages, les équipements bébé et les conditions de réservation pour vos dates. Vous trouverez d'autres propositions sur notre page [Toulouse en famille](https://www.fam-space.fr/destinations/occitanie/haute-garonne/toulouse/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/index.md

---
title: "Muséum de Toulouse en famille: des cristaux aux squelettes"
subtitle: Une sortie scientifique pour découvrir les minéraux et la diversité du vivant
summary: Explorez les cristaux, les fossiles et les animaux au Muséum de Toulouse. Préparez votre visite en famille avec les horaires, tarifs et bons plans.
slug: museum-de-toulouse-en-famille-des-cristaux-aux-squelettes
status: published
publishedAt: 2026-12-08T13:04:12+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: sorties|toulouse|museum-de-toulouse-en-famille-des-cristaux-aux-squelettes|2026
  keywords:
    - Muséum de Toulouse
    - exposition minéraux Toulouse
    - sortie famille Haute-Garonne
    - musée histoire naturelle Toulouse
image:
  src: "/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes.webp"
  alt: "Mur des squelettes d'animaux exposés au Muséum de Toulouse"
sources:
  - title: "Muséum de Toulouse: exposition Minéraux"
    url: https://museum.toulouse-metropole.fr/mineraux/
  - title: "Muséum de Toulouse: parcours permanent"
    url: https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/
  - title: "Muséum de Toulouse: horaires, tarifs et accès"
    url: https://museum.toulouse-metropole.fr/horaires-tarifs-acces/
  - title: "Muséum de Toulouse: informations pratiques"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/
  - title: "Muséum de Toulouse: foire aux questions"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/foire-aux-questions/
affiliate:
  enabled: true
  type: travel
  destination: Toulouse
---
<!-- article-image-credit -->
*Photo: [Didier Descouens](https://commons.wikimedia.org/wiki/File:MHNT_Mur_des_squelettes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Près du Jardin des Plantes, le Muséum d'histoire naturelle de Toulouse propose aux familles un voyage entre les profondeurs de la Terre et la diversité du vivant. Jusqu'au **4 juillet 2027**, l'exposition « Minéraux, bien plus que des cailloux » invite à observer cristaux et roches. Les collections permanentes, avec leurs fossiles et leurs squelettes d'animaux, offrent une autre découverte, accessible toute l'année hors fermetures annoncées.

## Des cristaux aux objets du quotidien

<!-- article-image-body:01 -->

![Quartz hyalin provenant de Chine, conservé dans les collections du Muséum de Toulouse](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-01.webp)

*Photo: [Pymouss](https://commons.wikimedia.org/wiki/File:Mus%C3%A9um_Toulouse_-_quartz_hyalin.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans l'[exposition Minéraux](https://museum.toulouse-metropole.fr/mineraux/), les enfants découvrent notamment le quartz, la malachite et l'azurite. Leurs couleurs et leurs formes permettent de comparer des spécimens avant de s'intéresser à leur composition.

Le parcours raconte ensuite comment les humains ont exploité les minéraux, des outils préhistoriques aux composants de téléphones et de batteries. Avec les plus grands, c'est l'occasion de discuter de leur utilité et des conséquences environnementales de leur extraction.

L'exposition temporaire demande environ **une heure**. Elle est accessible aux personnes à mobilité réduite. **Attention aux poussettes:** le musée demande de les laisser dans l'espace prévu à cet effet avant d'accéder à l'exposition située au sous-sol. Des porte-bébés peuvent être prêtés à l'accueil, sur demande et contre une pièce d'identité.

## Des fossiles et un mur de squelettes

Le [parcours permanent](https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/) permet de comparer des animaux grâce à leurs squelettes. Pourquoi certains os sont-ils allongés, d'autres massifs? Observer la structure des corps donne aux enfants une autre manière de reconnaître les espèces.

Les fossiles racontent des environnements disparus. D'autres espaces abordent la biodiversité et les relations entre les organismes vivants. Avec de jeunes enfants, mieux vaut choisir quelques salles selon leurs centres d'intérêt que chercher à tout voir.

## Combien de temps prévoir?

Le Muséum estime à **environ deux heures** la visite des collections permanentes; l'exposition sur les minéraux nécessite environ une heure supplémentaire. Selon l'âge des enfants et les salles choisies, prévoyez donc une visite plus courte et ciblée, ou une bonne partie de la demi-journée pour parcourir les deux ensembles.

Le musée signale une affluence souvent plus forte autour de 15h les week-ends et pendant les vacances scolaires. Les matinées sont une option plus calme. Selon ses [informations pratiques](https://museum.toulouse-metropole.fr/infos-pratiques/), le billet est valable toute la journée: vous pouvez quitter le musée pour déjeuner, puis y revenir.

## Tarifs et gratuités: quel billet choisir?

Pendant une exposition temporaire, les [tarifs officiels](https://museum.toulouse-metropole.fr/horaires-tarifs-acces/) affichés en décembre 2026 sont de **12 € au plein tarif** et **8 € au tarif réduit**, notamment pour les 6-17 ans. L'entrée est gratuite pour les moins de 6 ans. Ces billets donnent accès aux collections permanentes et à l'exposition temporaire. Hors période d'exposition temporaire, les tarifs annoncés sont de **9 € et 5 €**.

Le **premier dimanche du mois**, la collection permanente est gratuite avec un billet à retirer sur place le jour même. L'exposition temporaire reste payante au **tarif réduit de 8 €**, sauf autre motif de gratuité. Une famille peut ainsi choisir de découvrir uniquement les salles permanentes sans payer d'entrée ce jour-là.

Le musée accepte aussi le **Pass Tourisme** et le **Pass Explorateurs** parmi ses dispositifs de gratuité. Pour un séjour comprenant plusieurs visites, le [Toulouse City Pass vendu sur Tiqets](https://www.tiqets.com/fr/activites-attractions-toulouse-c66619/billets-pour-toulouse-city-pass-p1006751/) inclut l'accès au Muséum, d'autres lieux et un carnet de dix trajets en transports publics. Il est valable 72 heures après activation. Comparez les visites réellement prévues: pour le Muséum seul, le billet individuel reste généralement le choix le plus simple.

## Horaires et accès au Muséum

<!-- article-image-body:02 -->

![Entrée du Jardin des Plantes et du Muséum de Toulouse, allées Jules-Guesde](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-02.webp)

*Photo: [Traumrune](https://commons.wikimedia.org/wiki/File:Jardin-Plantes-entree_02.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le Muséum se trouve au **35 allées Jules-Guesde, 31000 Toulouse**, près des stations **Carmes** et **Palais-de-Justice** (ligne B du métro). Les salles d'exposition sont ouvertes **du mardi au dimanche, de 10h à 18h**.

Elles sont fermées les lundis, le **1er janvier**, le **1er mai**, le **25 décembre** et **du 1er au 14 septembre**. Les **24 et 31 décembre**, la fermeture est avancée à **16h**. La réservation en ligne est conseillée, en particulier pendant les vacances. Vérifiez les éventuelles modifications d'horaires avant votre visite.

Après le musée, le Jardin des Plantes voisin permet de prolonger la sortie dehors si le temps le permet.

Pour un week-end à Toulouse, le [Lagrange Aparthotel Toulouse Saint-Michel](https://www.booking.com/hotel/fr/privila-ge-appart-guillaumet.fr.html) propose notamment des appartements équipés d'une kitchenette, dont certaines configurations peuvent accueillir quatre personnes, à proximité du Muséum. Vérifiez la capacité et la disponibilité pour vos dates. Vous trouverez d'autres propositions sur notre page [Toulouse en famille](https://www.fam-space.fr/destinations/occitanie/haute-garonne/toulouse/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/pass-explorateurs-toulouse-en-famille-quand-est-il-vraiment-rentable/ | Pass Explorateurs Toulouse en famille: quand est-il vraiment rentable? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/un-ete-au-bord-du-lac-toulouse-2026-famille/ | Un été au bord du lac à Toulouse: activités gratuites en famille à la Reynerie | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-en-famille-quels-avions-visiter-avec-les-enfants/ | Aeroscopia en famille: quels avions visiter avec les enfants? | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | Festival BD Colomiers 2026 en famille: programme, tarifs et accès | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/evenements/festival-cite-en-jeux-2026-a-colomiers-quel-jour-choisir-avec-des-enfants/ | Festival Cité en Jeux 2026 à Colomiers: quel jour choisir avec des enfants | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/voyages/saint-bertrand-de-comminges-avec-des-enfants-village-seul-ou-grande-boucle-a-pied/ | Saint-Bertrand-de-Comminges avec des enfants: village seul ou grande boucle à pied? | voyages | Saint-Bertrand-de-Comminges, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-a-blagnac-en-famille-tarifs-avions-et-conseils-de-visite/ | Aeroscopia à Blagnac en famille: tarifs, avions et conseils de visite | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/sorties/observer-les-dauphins-en-famille-en-martinique/ | Observer les dauphins en famille en Martinique | sorties | Martinique
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/sorties/montclar-en-famille-en-hiver-ski-luge-et-activites-pour-decouvrir-la-neige/ | Montclar en famille en hiver: ski, luge et activités pour découvrir la neige | sorties | Montclar, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur
- /articles/sorties/ardelaine-a-saint-pierreville-decouvrir-la-laine-en-famille/ | Ardelaine à Saint-Pierreville: découvrir la laine en famille | sorties | Saint-Pierreville, Ardèche, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-11T05:36:32.395Z
- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-26T20:35:41.449Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- opportunity | /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | 2026-10-29T23:28:55.064Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
