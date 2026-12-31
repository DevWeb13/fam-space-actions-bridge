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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille"
subtitle: "Pochées aux carottes, gratinées aux poireaux ou dorées à la poêle: quelles ravioles et quelles quantités pour quatre ?"
summary: Trois recettes de ravioles du Dauphiné pour quatre, avec les quantités adaptées aux accompagnements et les cuissons propres aux plaques fraîches et aux surgelées.
slug: ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille
status: published
publishedAt: 2026-12-04T14:00:07+01:00
updatedAt: 2026-12-15T21:36:25.684Z
category: cuisine
readingTime: 6
location:
  city: ""
  department: Drôme
  region: Auvergne-Rhône-Alpes
topic:
  key: cuisine|drome|ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille|2026
  keywords:
    - ravioles du Dauphiné
    - recettes ravioles en famille
    - cuisson ravioles
    - gratin de ravioles aux poireaux
image:
  src: /images/articles/2026/12/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille.webp
  alt: Ravioles de Romans cuites, spécialité culinaire du Dauphiné
sources:
  - title: INAO - Raviole du Dauphiné
    url: https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
  - title: Drôme Tourisme - Comment déguster la Raviole du Dauphiné
    url: https://www.drome-cestmanature.com/lactudrome/gastronomie/la-bonne-recette-pour-deguster-les-ravioles/
  - title: Saint Jean - Ravioles du Dauphiné traditionnelles
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/20/fr
  - title: Saint Jean - Cassolette de ravioles sauce au saumon
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/12/fr
  - title: Saint Jean - Ravioles du Dauphiné IGP en gratin
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/4/fr
  - title: Saint Jean - Ravioles frites
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/14/fr
  - title: My Saint Jean - Ravioles du Dauphiné IGP quatre plaques 240 g
    url: https://www.mysaintjean.fr/accueil/83-ravioles-du-dauphine-label-rouge-igp-4-plaques-240g-3266140062125.html
  - title: My Saint Jean - Ravioles du Dauphiné surgelées détachées et portions
    url: https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html
  - title: Saint Jean - Gamme de ravioles à poêler
    url: https://www.saint-jean.fr/les-ravioles-a-poeler
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(12)/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/index.md
  targetSha: 880348bfbf8153235de54b35fa059dcf4b3db93a
  targetUrl: /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/
  decision: Choisir vite la préparation adaptée au format de ravioles que l'on a et au temps dont on dispose, puis réussir la recette choisie pour quatre personnes
  affiliationPotential: "Absence d'affiliation naturelle: recette à préparer à la maison, aucune offre partenaire à ajouter et aucun lien d'affiliation existant à conserver"
  gsc:
    retrievedAt: 2026-12-31T20:22:02.209Z
    dataThrough: 2026-12-29
    signal: coverage_loss
    basis: "Visibilité récente : 312 impressions sur trois jours, puis 65 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.072), sans recul de classement comparable établi."
    peakStart: 2026-12-05
    peakEnd: 2026-12-07
    recentStart: 2026-12-27
    recentEnd: 2026-12-29
    peakImpressions: 312
    recentImpressions: 65
    commonQueries: 1
    positionDelta: 0.318
    impressionRatio: 0.072
    focusQueries:
      - ravioles du dauphiné
      - ravioles du dauphine
      - les ravioles
      - ravioles de romans
      - ravioles de dauphiné
---

## Mission retenue

Recentrer l'article drômois sur sa valeur propre: ses trois recettes pour quatre (pochées aux carottes, gratin aux poireaux et au comté, dorées à la poêle avec sauce au fromage blanc), chacune liée à un format précis de ravioles.

## Pourquoi cette mission

Signal Search Console du snapshot du jour: chute rapide d'exposition (312 impressions sur le pic des 5 au 7 décembre, 65 sur les 27 au 29 décembre), diagnostiquée en perte de couverture sur les requêtes génériques « ravioles du dauphiné », « ravioles de romans » et « les ravioles », sans recul de classement comparable. Depuis, l'article Isère paru le 18 décembre traite déjà le choix du produit, l'IGP, les formats et la cuisson de base: l'article drômois redéveloppe ces mêmes sujets au lieu de mettre en avant ses recettes, qui sont sa différence réelle.

## Décision du lecteur

Quelle préparation choisir selon le format acheté (plaques fraîches, surgelées détachées, gamme à poêler) et le temps disponible, et quelle quantité prévoir pour quatre selon que le plat est unique ou accompagné.

## Faits à traiter

- Ajouter en tête un repère de choix rapide: préparation, format adapté, temps total (environ 20 minutes pour les pochées, environ 45 minutes pour le gratin) et renvoi à la recette correspondante.
- Préserver les trois recettes et leurs repères vérifiés: 8 plaques en accompagnement ou 12 en plat unique pour quatre, 125 g ou 185 g par personne en surgelées détachées, cuissons indicatives du fabricant (1 minute à l'eau frémissante pour certaines plaques fraîches, 2 minutes pour les surgelées, gratin 25 à 30 minutes, poêle environ 5 minutes pour le produit cité).
- Préserver l'alerte sur les allergènes (blé, lait, œufs) et la distinction entre surgelées détachées classiques et gamme spécialement vendue « à poêler ».
- Revérifier ces repères sur les fiches Saint Jean et My Saint Jean déjà en sources avant toute réécriture; ne changer aucune quantité sans source.
- Alléger ce qui duplique l'article Isère (reconnaître l'IGP, plaques contre surgelées, cuisson de base) en ne gardant ici que ce que chaque recette exige concrètement.

## Sources de départ

- INAO, Raviole du Dauphiné: https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
- My Saint Jean, portions des surgelées détachées: https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html
- My Saint Jean, plaques fraîches 240 g: https://www.mysaintjean.fr/accueil/83-ravioles-du-dauphine-label-rouge-igp-4-plaques-240g-3266140062125.html
- Saint Jean, gamme de ravioles à poêler: https://www.saint-jean.fr/les-ravioles-a-poeler
- Drôme Tourisme, déguster la Raviole du Dauphiné: https://www.drome-cestmanature.com/lactudrome/gastronomie/la-bonne-recette-pour-deguster-les-ravioles/

## Affiliation

Aucune: sujet de cuisine à la maison, sans logique de déplacement ni d'achat réservable. Ne pas ajouter d'hébergement ni d'offre partenaire.

## Continuations internes

- L'article « Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson » prend le relais sur le choix du produit, l'IGP et la cuisson de base: y renvoyer explicitement au lieu de redévelopper ces sujets ici.
- Conserver le lien existant vers « Ravioles du Dauphiné: trois repas simples en famille » pour les autres menus.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(12)/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/index.md

---
title: "Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille"
subtitle: "Pochées aux carottes, gratinées aux poireaux ou dorées à la poêle: quelles ravioles et quelles quantités pour quatre ?"
summary: Trois recettes de ravioles du Dauphiné pour quatre, avec les quantités adaptées aux accompagnements et les cuissons propres aux plaques fraîches et aux surgelées.
slug: ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille
status: published
publishedAt: 2026-12-04T14:00:07+01:00
updatedAt: 2026-12-15T21:36:25.684Z
category: cuisine
readingTime: 6
location:
  city: ""
  department: Drôme
  region: Auvergne-Rhône-Alpes
topic:
  key: cuisine|drome|ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille|2026
  keywords:
    - ravioles du Dauphiné
    - recettes ravioles en famille
    - cuisson ravioles
    - gratin de ravioles aux poireaux
image:
  src: /images/articles/2026/12/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille.webp
  alt: Ravioles de Romans cuites, spécialité culinaire du Dauphiné
sources:
  - title: INAO - Raviole du Dauphiné
    url: https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
  - title: Drôme Tourisme - Comment déguster la Raviole du Dauphiné
    url: https://www.drome-cestmanature.com/lactudrome/gastronomie/la-bonne-recette-pour-deguster-les-ravioles/
  - title: Saint Jean - Ravioles du Dauphiné traditionnelles
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/20/fr
  - title: Saint Jean - Cassolette de ravioles sauce au saumon
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/12/fr
  - title: Saint Jean - Ravioles du Dauphiné IGP en gratin
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/4/fr
  - title: Saint Jean - Ravioles frites
    url: https://www.saint-jean.fr/front/customized/action/recipe-pdf/14/fr
  - title: My Saint Jean - Ravioles du Dauphiné IGP quatre plaques 240 g
    url: https://www.mysaintjean.fr/accueil/83-ravioles-du-dauphine-label-rouge-igp-4-plaques-240g-3266140062125.html
  - title: My Saint Jean - Ravioles du Dauphiné surgelées détachées et portions
    url: https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html
  - title: Saint Jean - Gamme de ravioles à poêler
    url: https://www.saint-jean.fr/les-ravioles-a-poeler
---

<!-- article-image-credit -->
*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Ravioles_de_romans_cuits.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans la Drôme, autour de Romans-sur-Isère et du Royans, les ravioles se cuisinent à l'eau, au four ou à la poêle. Pour réussir ces trois repas familiaux, le point décisif est de ne pas confondre les plaques fraîches, les ravioles surgelées détachées et les produits vendus spécialement « à poêler ». Les quantités dépendent aussi de ce qui accompagne les ravioles.

## Quelles ravioles acheter pour quatre personnes ?

<!-- article-image-body:01 -->

![Plaque de ravioles de Romans crues, avec leurs petits carrés de pâte farcie](/images/articles/2026/12/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille-body-01.webp)

*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Ravioles_de_Romans.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

- **Pour les ravioles pochées:** préférez les plaques fraîches, faciles à plonger délicatement dans l'eau frémissante. Selon les [repères de Saint Jean](https://www.mysaintjean.fr/accueil/83-ravioles-du-dauphine-label-rouge-igp-4-plaques-240g-3266140062125.html), prévoyez deux plaques par personne en accompagnement et trois pour un plat unique. Pour quatre personnes, cela représente **8 plaques en accompagnement ou 12 en plat unique**, soit deux ou trois paquets de quatre. Si votre paquet de quatre plaques pèse 240 g, comptez respectivement **480 g ou 720 g**. Vérifiez le poids sur l'emballage avant l'achat.
- **Pour le gratin:** choisissez des ravioles surgelées détachées dont le paquet prévoit une cuisson directe au four. Les **500 g** de la recette ci-dessous s'accompagnent de poireaux et d'une salade.
- **Pour la poêle:** choisissez des ravioles du Dauphiné surgelées détachées dont la cuisson à la poêle est prévue. La gamme commerciale « [ravioles à poêler](https://www.saint-jean.fr/les-ravioles-a-poeler) » de Saint Jean est différente: suivez les indications de son propre emballage plutôt que de lui appliquer automatiquement cette recette.

Pour les [surgelées détachées Saint Jean](https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html): **125 g par personne en accompagnement, 185 g en plat unique**, soit **500 g ou 740 g pour quatre**. Avec des sachets de 500 g, un sachet suffit pour l'accompagnement et deux sont nécessaires pour préparer 740 g; gardez le reste au congélateur sans le laisser décongeler. Ce sont des repères fabricant, pas des portions imposées aux enfants: ajustez-les aux âges, aux appétits et à la place des légumes dans le repas. Pour approfondir les formats frais ou surgelés et découvrir trois autres menus, consultez nos [trois repas simples autour des ravioles du Dauphiné](/articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/).

La [Raviole du Dauphiné est protégée par une IGP depuis 2009](https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896). Pour identifier cette spécialité, cherchez la dénomination « Raviole du Dauphiné » et le logo IGP sur l'emballage. Sa fine pâte contient du blé tendre et des œufs; sa farce associe fromage blanc, comté AOP ou emmental français Est-Central IGP et persil. Les allergènes à surveiller sont notamment le **blé (gluten), le lait et les œufs**; vérifiez la liste et les éventuelles traces sur le produit choisi. [Drôme Tourisme](https://www.drome-cestmanature.com/lactudrome/gastronomie/la-bonne-recette-pour-deguster-les-ravioles/) rappelle sa préparation traditionnelle dans un bouillon de poule, avant les nombreuses variantes actuelles.

## 1. Ravioles pochées au beurre et aux carottes

<!-- article-image-body:02 -->

![Ravioles de Romans en cours de cuisson dans une casserole d'eau](/images/articles/2026/12/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille-body-02.webp)

*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Ravioles_-_cuisson.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Comptez environ **20 minutes**, préparation et cuisson comprises. Cette recette avec carottes donne quatre portions modérées; pour de plus gros appétits, augmentez les ravioles selon les repères ci-dessus.

**Ingrédients pour quatre personnes**

- 8 plaques de ravioles fraîches (480 g si chaque plaque pèse 60 g)
- 3 carottes
- 30 g de beurre
- 1 cuillère à soupe de persil haché
- Sel et poivre

**Préparation**

1. Épluchez les carottes et taillez-les en fines rondelles. Faites-les revenir dans la moitié du beurre, ajoutez un peu d'eau et couvrez une dizaine de minutes, jusqu'à ce qu'elles soient tendres.
2. Chauffez une grande casserole d'eau légèrement salée. Dès qu'elle bout, baissez le feu pour maintenir un léger frémissement.
3. Retirez délicatement le papier séparant les plaques. Plongez-les dans l'eau à l'aide d'une écumoire, en plusieurs fois si nécessaire. Séparez doucement les petits carrés.
4. Pour certaines plaques fraîches, [Saint Jean indique une minute à l'eau frémissante](https://www.saint-jean.fr/front/customized/action/recipe-pdf/20/fr). Vérifiez toujours votre emballage. Récupérez les ravioles à l'écumoire plutôt que de les verser dans une passoire: elles sont fragiles.
5. Répartissez-les directement dans les assiettes avec les carottes, le reste du beurre et le persil.

Si vous remplacez les plaques par des ravioles surgelées, respectez la cuisson propre au produit, sans décongélation lorsqu'elle n'est pas prévue. [Saint Jean indique par exemple deux minutes à l'eau frémissante pour ses surgelées](https://www.saint-jean.fr/front/customized/action/recipe-pdf/12/fr). Pour les enfants qui aiment les sauces douces, remplacez le beurre ajouté au service par une petite cuillerée de crème.

## 2. Gratin de ravioles aux poireaux et au comté

<!-- article-image-body:03 -->

![Tian de ravioles aux poireaux présenté dans un plat](/images/articles/2026/12/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille-body-03.webp)

*Photo: [fred\_v](https://commons.wikimedia.org/wiki/File:Tian_de_ravioles_aux_poireaux.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Prévoyez environ **45 minutes**, préparation des poireaux comprise.

**Ingrédients pour quatre personnes**

- 500 g de ravioles surgelées détachées, adaptées à la cuisson au four
- 2 poireaux
- 45 cl de crème liquide
- 20 cl de lait
- 80 g de comté râpé
- 15 g de beurre
- Poivre et une pincée de muscade facultative

**Préparation**

1. Préchauffez le four à 200 °C. Lavez les poireaux, émincez-les et faites-les fondre au beurre pendant 12 à 15 minutes. Laissez évaporer l'excès d'eau.
2. Dans un plat à gratin peu profond, répartissez les poireaux et les ravioles encore surgelées, **uniquement si le produit prévoit cette cuisson directe**.
3. Mélangez le lait et la crème, poivrez et versez sur les ravioles. Elles doivent être suffisamment immergées pour cuire sans sécher. Ajoutez un peu de lait si nécessaire.
4. Parsemez de comté et enfournez environ 25 à 30 minutes. Vérifiez que les ravioles sont tendres et bien chaudes à cœur avant de servir.

Cette durée est indicative pour la variante aux légumes. La [recette de gratin direct de Saint Jean](https://www.saint-jean.fr/front/customized/action/recipe-pdf/4/fr), sans poireaux, prévoit 25 minutes à 210 °C avec ses ravioles surgelées et une sauce couvrante. Ajustez durée et température à l'emballage et à votre four.

Vous pouvez remplacer les poireaux par du potimarron coupé en petits dés et précuit jusqu'à ce qu'il soit tendre. Servez avec une salade de mâche. Pour une autre idée de gratin régional, découvrez aussi la [ficelle picarde, à base de crêpes et de champignons](https://www.fam-space.fr/articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/).

## 3. Ravioles dorées à la poêle et sauce au fromage blanc

Avec les crudités et la sauce froide, les **400 g pour quatre (100 g par personne)** conviennent à un repas léger. Pour de plus gros appétits, augmentez la quantité de ravioles selon les repères précédents.

**Ingrédients pour quatre personnes**

- 400 g de ravioles du Dauphiné surgelées détachées adaptées à la cuisson à la poêle
- 2 cuillères à soupe d'huile de tournesol
- 200 g de fromage blanc
- 1 cuillère à soupe de ciboulette ciselée
- Un filet de jus de citron
- 2 carottes râpées et quelques feuilles de mâche
- Sel et poivre

**Préparation**

1. Mélangez le fromage blanc, la ciboulette et le citron. Réservez au réfrigérateur pendant la cuisson.
2. Chauffez une grande poêle avec un peu d'huile. Ajoutez une première portion de ravioles encore surgelées, en une seule couche, **si leur mode d'emploi autorise cette cuisson sans décongélation**.
3. Faites-les dorer à feu moyen en les retournant délicatement. Procédez en plusieurs fournées pour éviter de les entasser.
4. Suivez le temps indiqué par le fabricant et assurez-vous que les ravioles sont bien chaudes à cœur. La [recette de ravioles frites de Saint Jean](https://www.saint-jean.fr/front/customized/action/recipe-pdf/14/fr) utilise des ravioles du Dauphiné surgelées directement à la poêle et donne un repère de cinq minutes pour ce produit.
5. Servez aussitôt avec les crudités et la sauce à part.

Pour l'apéritif plutôt qu'un repas, **250 g de ravioles pour quatre** suffisent comme petite bouchée à partager, à ajuster aux autres choses servies. Les enfants peuvent préparer la sauce froide pendant qu'un adulte s'occupe de la poêle.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/cuisiner-la-banane-en-martinique-du-ti-nain-au-gouter-familial/ | Cuisiner la banane en Martinique: du ti-nain au goûter familial | cuisine | Martinique
- /articles/cuisine/roquefort-en-famille-visiter-les-caves-et-le-cuisiner-avec-les-enfants/ | Roquefort en famille: visiter les caves et le cuisiner avec les enfants | cuisine | Roquefort-sur-Soulzon, Aveyron, Occitanie
- /articles/cuisine/pommes-de-normandie-du-panier-aux-repas-de-la-semaine/ | Pommes de Normandie: du panier aux repas de la semaine | cuisine | Normandie
- /articles/cuisine/a-granville-cuisiner-saint-jacques-bulots-et-moules-en-famille/ | À Granville, cuisiner Saint-Jacques, bulots et moules en famille | cuisine | Granville, Manche, Normandie
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/bons-plans/grignan-montelimar-suze-la-rousse-les-trois-chateaux-de-la-drome-en-famille-sans-payer-plein-tarif-a-chaque-fois/ | Grignan, Montélimar, Suze-la-Rousse: les trois châteaux de la Drôme en famille sans payer plein tarif à chaque fois | bons-plans | Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/sorties/la-ferme-aux-crocodiles-en-famille-une-sortie-d-hiver-a-pierrelatte/ | La Ferme aux Crocodiles en famille: une sortie d’hiver à Pierrelatte | sorties | Pierrelatte, Drôme, Auvergne-Rhône-Alpes
- /articles/maison/poterie-a-dieulefit-en-famille-ateliers-et-savoir-faire/ | Poterie à Dieulefit en famille: ateliers et savoir-faire | maison | Dieulefit, Drôme, Auvergne-Rhône-Alpes
- /articles/maison/a-crest-amenager-sa-maison-avec-la-chignole/ | À Crest, aménager sa maison avec La Chignole | maison | Crest, Drôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/drome-sans-voiture-avec-des-enfants-train-cars-et-bus-pour-se-deplacer/ | Drôme sans voiture avec des enfants: train, cars et bus pour se déplacer | vie-pratique | Drôme, Auvergne-Rhône-Alpes
- /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | Palais idéal du facteur Cheval en famille: visite et conseils à Hauterives | activites | Hauterives, Drôme, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-grignan-dates-tarifs-et-visite-en-famille/ | Noël 2026 au château de Grignan: dates, tarifs et visite en famille | evenements | Grignan, Drôme, Auvergne-Rhône-Alpes
- /articles/activites/cite-du-chocolat-valrhona-a-la-toussaint-2026-quel-atelier-choisir-selon-l-age/ | Cité du Chocolat Valrhona à la Toussaint 2026: animations et ateliers avec des enfants | activites | Tain-l'Hermitage, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/grand-marche-de-fort-de-france-en-famille-epices-fruits-pays-et-cuisine-creole-a-rapporter-au-gite/ | Grand Marché de Fort-de-France en famille: épices, fruits pays et cuisine créole à rapporter au gîte | cuisine | Fort-de-France, Martinique, Martinique
- /articles/cuisine/confiserie-florian-aux-gorges-du-loup-en-famille-visite-gratuite-degustation-et-douceurs-aux-fleurs/ | Confiserie Florian aux Gorges du Loup en famille: visite gratuite, dégustation et douceurs aux fleurs | cuisine | Tourrettes-sur-Loup, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/brocciu-frais-ou-passu-en-corse-du-sud-le-choisir-et-le-cuisiner-en-famille/ | Brocciu frais ou passu en Corse-du-Sud: le choisir et le cuisiner en famille | cuisine | Corse-du-Sud, Corse
- /articles/cuisine/marche-de-saint-girons-le-samedi-en-famille-quoi-gouter-quoi-rapporter/ | Marché de Saint-Girons le samedi en famille: quoi goûter, quoi rapporter | cuisine | Saint-Girons, Ariège, Occitanie

### Historique Radar lié

- refresh | /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | 2026-12-27T06:22:51.721Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T21:36:25.780Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | 2026-12-15T09:53:45.649Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z
- refresh | /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | 2026-11-26T02:34:51.940Z
- refresh | /articles/activites/palais-ideal-du-facteur-cheval-en-famille-visite-et-conseils-a-hauterives/ | 2026-11-10T15:36:17.613Z
- opportunity | /articles/activites/cite-du-chocolat-valrhona-a-la-toussaint-2026-quel-atelier-choisir-selon-l-age/ | 2026-10-05T14:27:51.219Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
