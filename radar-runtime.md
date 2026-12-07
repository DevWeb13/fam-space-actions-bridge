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
title: "Ravioles du Dauphiné: trois repas simples en famille"
subtitle: Plaques fraîches ou ravioles surgelées, les bons gestes et des accords avec les légumes d’hiver
summary: Quelles ravioles choisir et comment les cuire? Trois façons de les servir en famille, avec des poireaux, un bouillon de légumes ou en gratin.
slug: ravioles-du-dauphine-trois-repas-simples-en-famille
status: published
publishedAt: 2026-11-21T22:08:02+01:00
updatedAt: null
category: cuisine
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: ""
  region: Auvergne-Rhône-Alpes
topic:
  key: cuisine|auvergne-rhone-alpes|ravioles-du-dauphine-trois-repas-simples-en-famille|2026
  keywords:
    - ravioles du Dauphiné
    - cuisson des ravioles
    - repas en famille
    - gratin de ravioles
image:
  src: /images/articles/2026/11/ravioles-du-dauphine-trois-repas-simples-en-famille.webp
  alt: Gratin de ravioles doré dans un plat de cuisson
sources:
  - title: "INAO: Raviole du Dauphiné"
    url: https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
  - title: "Ministère de l’Agriculture: cahier des charges de l’IGP Raviole du Dauphiné"
    url: https://info.agriculture.gouv.fr/boagri/document_administratif-4e22472d-3c9e-40c9-bf99-01353db9fb89/telechargement
  - title: "Saint Jean: les ravioles du Dauphiné IGP"
    url: https://www.saint-jean.fr/les-ravioles-du-dauphine-igp
  - title: "Saint Jean: les ravioles à poêler"
    url: https://www.saint-jean.fr/les-ravioles-a-poeler
  - title: "My Saint Jean: ravioles du Dauphiné Label Rouge IGP, repères de portions"
    url: https://www.mysaintjean.fr/ravioles/87-ravioles-du-dauphine-label-rouge-igp-24-plaques-1440kg-3266140059507.html
  - title: "Mère Maury: conseils de cuisson"
    url: https://www.raviolesmeremaury.com/cuisson-ravioles
  - title: "Saint Jean: ravioles au comté et fondue de poireaux"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/raviole-comte-aop-12-mois-et-fondue-de-poireaux
  - title: "Saint Jean: gratin de ravioles du Dauphiné IGP"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/gratin-de-ravioles?saison=automne-hiver
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/ravioles-du-dauphine-trois-repas-simples-en-famille/index.md
  targetSha: e2baa67f9910dc3bcfabff1a08985eabd2393b26
  targetUrl: /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/
  decision: Pouvoir acheter la juste quantité de ravioles fraîches en plaques ou surgelées pour quatre personnes, puis préparer sans erreur trois repas d'hiver adaptés à la famille.
  affiliationPotential: "Aucune offre partenaire naturelle pour ces trois recettes familiales : ne pas ajouter de réservation, d'hébergement ou de sortie sans rapport."
  gsc:
    retrievedAt: 2026-12-07T09:36:37.317Z
    dataThrough: 2026-12-05
    signal: uncertain
    basis: "Visibilité récente : 59 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-26
    peakEnd: 2026-11-28
    recentStart: 2026-12-03
    recentEnd: 2026-12-05
    peakImpressions: 59
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.143
    focusQueries:
      - ravioles du dauphiné
      - les ravioles
      - ravioles du dauphiné fondue de poireaux bouillon
      - que manger avec des ravioles de romans
      - les ravioles du dauphiné
---

## Mission retenue
Améliorer l'article existant « Ravioles du Dauphiné : trois repas simples en famille » en rendant ses quantités et le choix des formats réellement exploitables au moment des courses. Conserver les trois recettes distinctes : poireaux fondants, bouillon de légumes et gratin.

## Pourquoi cette mission
L'article est signalé en baisse rapide d'impressions, **sans cause SEO démontrée**. Une lacune indépendante est vérifiée : il indique huit à douze plaques pour quatre personnes, mais pas leur masse ni l'équivalence avec des ravioles surgelées vendues au poids. Le lecteur ne sait pas directement combien acheter. Le repère d'allergènes est également absent.

## Décision du lecteur
Choisir un format adapté à la recette et une quantité suffisante pour quatre convives, sans confondre cuisson à l'eau, cuisson au four et ravioles spécialement prévues pour la poêle.

## Faits à traiter
- Source fabricant vérifiée : **quatre plaques fraîches = 240 g**, soit **60 g par plaque** pour ce produit. Ainsi huit à douze plaques représentent environ **480 à 720 g**, sans présenter ce poids comme universel : lire l'emballage.
- Saint Jean conseille **deux plaques/personne en accompagnement, trois en plat unique**. Pour ses surgelées détachées, repère annoncé **125 g/personne en accompagnement et 185 g en plat unique**. Clarifier que ces portions sont indicatives, à adapter aux légumes et aux enfants, et que la recette du gratin utilise précisément **500 g** de surgelées pour quatre.
- Rappeler les allergènes de la spécialité traditionnelle : **blé (gluten), lait et œufs** ; vérifier systématiquement la composition du paquet et les traces mentionnées, surtout en cas d'allergie. Ne pas suggérer de substitution prétendument sûre.
- Préserver les temps et gestes utiles déjà écrits : frais environ **1 minute**, surgelées détachées environ **2 minutes** à l'eau frémissante selon Saint Jean, écumoire plutôt que passoire, cuisson de gratin au four distincte, et consignes de chaque emballage prioritaires.
- Préserver intégralement les trois recettes, ingrédients, durées, astuces, photos et crédits, l'explication IGP, le lien interne vers les recettes d'Isère ; ne pas rallonger par du remplissage ni modifier la date artificiellement.

## Sources de départ
- INAO, ingrédients et identité de la Raviole du Dauphiné IGP : https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
- Saint Jean, frais 4 plaques de 240 g et conseil deux/trois plaques : https://www.mysaintjean.fr/accueil/83-ravioles-du-dauphine-label-rouge-igp-4-plaques-240g-3266140062125.html
- Saint Jean, portions de ravioles surgelées détachées : https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html
- Saint Jean, formats et cuisson frais/surgelé : https://www.saint-jean.fr/les-ravioles-du-dauphine-igp
- Mère Maury, cuisson fragile à l'écumoire : https://www.raviolesmeremaury.com/cuisson-ravioles

## Affiliation
Aucune offre d'hébergement, visite, transport ou billetterie n'est liée à la décision culinaire. Aucune insertion partenaire artificielle.

## Continuations internes
- Un autre article déjà publié, « Ravioles du Dauphiné : trois façons de cuisiner cette spécialité drômoise en famille », aborde les mêmes bases mais propose d'autres recettes (carottes, gratin aux poireaux, poêle). Ne pas les recopier : garder ici l'angle **trois repas d'hiver** et, si utile, renvoyer en une phrase vers les autres préparations.
- Maintenir le lien existant vers « Trois recettes de l'Isère à préparer en famille » seulement si sa route reste valide.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/ravioles-du-dauphine-trois-repas-simples-en-famille/index.md

---
title: "Ravioles du Dauphiné: trois repas simples en famille"
subtitle: Plaques fraîches ou ravioles surgelées, les bons gestes et des accords avec les légumes d’hiver
summary: Quelles ravioles choisir et comment les cuire? Trois façons de les servir en famille, avec des poireaux, un bouillon de légumes ou en gratin.
slug: ravioles-du-dauphine-trois-repas-simples-en-famille
status: published
publishedAt: 2026-11-21T22:08:02+01:00
updatedAt: null
category: cuisine
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: ""
  region: Auvergne-Rhône-Alpes
topic:
  key: cuisine|auvergne-rhone-alpes|ravioles-du-dauphine-trois-repas-simples-en-famille|2026
  keywords:
    - ravioles du Dauphiné
    - cuisson des ravioles
    - repas en famille
    - gratin de ravioles
image:
  src: "/images/articles/2026/11/ravioles-du-dauphine-trois-repas-simples-en-famille.webp"
  alt: "Gratin de ravioles doré dans un plat de cuisson"
sources:
  - title: "INAO: Raviole du Dauphiné"
    url: https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896
  - title: "Ministère de l’Agriculture: cahier des charges de l’IGP Raviole du Dauphiné"
    url: https://info.agriculture.gouv.fr/boagri/document_administratif-4e22472d-3c9e-40c9-bf99-01353db9fb89/telechargement
  - title: "Saint Jean: les ravioles du Dauphiné IGP"
    url: https://www.saint-jean.fr/les-ravioles-du-dauphine-igp
  - title: "Saint Jean: les ravioles à poêler"
    url: https://www.saint-jean.fr/les-ravioles-a-poeler
  - title: "My Saint Jean: ravioles du Dauphiné Label Rouge IGP, repères de portions"
    url: https://www.mysaintjean.fr/ravioles/87-ravioles-du-dauphine-label-rouge-igp-24-plaques-1440kg-3266140059507.html
  - title: "Mère Maury: conseils de cuisson"
    url: https://www.raviolesmeremaury.com/cuisson-ravioles
  - title: "Saint Jean: ravioles au comté et fondue de poireaux"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/raviole-comte-aop-12-mois-et-fondue-de-poireaux
  - title: "Saint Jean: gratin de ravioles du Dauphiné IGP"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/gratin-de-ravioles?saison=automne-hiver
---
<!-- article-image-credit -->
*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Gratin_de_ravioles.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les ravioles du Dauphiné permettent de préparer un repas familial avec peu d’ingrédients. Ces petits carrés de pâte fine, garnis de fromage frais, de comté AOP ou d’emmental français Est-Central IGP et de persil, se prêtent aussi bien au pochage qu’au gratin. Avec des poireaux fondants, dans un bouillon de légumes ou sous une croûte dorée, voici trois façons de les servir en hiver.

Cette [spécialité présentée par l’INAO](https://www.inao.gouv.fr/produit/raviole-du-dauphine-21896) bénéficie d’une indication géographique protégée, ou IGP. Sa fabrication est encadrée dans une [aire délimitée de la Drôme et de l’Isère](https://info.agriculture.gouv.fr/boagri/document_administratif-4e22472d-3c9e-40c9-bf99-01353db9fb89/telechargement), en Auvergne-Rhône-Alpes.

## Fraîches ou surgelées, lesquelles choisir?

<!-- article-image-body:01 -->

![Plaque de ravioles de Romans crues avant cuisson](/images/articles/2026/11/ravioles-du-dauphine-trois-repas-simples-en-famille-body-01.webp)

*Photo: [Marianne Casamance](https://commons.wikimedia.org/wiki/File:Ravioles_de_Romans.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour retrouver la spécialité régionale, cherchez la dénomination **«Raviole du Dauphiné» et le logo IGP**. Le format guidera ensuite la préparation.

- **Les plaques fraîches** conviennent aux deux premières recettes. Les ravioles sont attachées les unes aux autres, avec des feuilles de papier entre les plaques. Dans sa [gamme IGP, Saint Jean](https://www.saint-jean.fr/les-ravioles-du-dauphine-igp) indique une minute de cuisson à l’eau frémissante.
- **Les ravioles surgelées détachées** permettent de prélever la quantité voulue. Le même fabricant annonce deux minutes à l’eau frémissante. C’est aussi le format utilisé pour le gratin ci-dessous.
- **Les ravioles «à poêler»** appartiennent à une gamme distincte, pour laquelle Saint Jean annonce [cinq minutes à la poêle](https://www.saint-jean.fr/les-ravioles-a-poeler). Ces consignes ne s’appliquent pas automatiquement aux plaques fraîches.

Les temps varient selon les produits: suivez toujours les instructions de votre emballage.

## Quelle quantité prévoir?

[Saint Jean conseille](https://www.mysaintjean.fr/ravioles/87-ravioles-du-dauphine-label-rouge-igp-24-plaques-1440kg-3266140059507.html) deux plaques par personne en accompagnement et trois en plat unique. Adaptez ces repères aux appétits et au reste du menu, en servant une première portion plus petite aux enfants.

Pour les deux préparations pochées ci-dessous, comptez huit à douze plaques pour quatre personnes. Le gratin suit des proportions différentes, précisées dans sa recette.

## Pochées, sur des poireaux fondants

Prévoyez environ **10 minutes de préparation et 25 à 30 minutes de cuisson pour les poireaux**, puis quelques minutes pour pocher les ravioles par fournées.

Pour quatre personnes, réunissez huit à douze plaques fraîches, quatre poireaux, une noix de beurre et quelques cuillerées de crème.

Retirez les parties abîmées des poireaux, fendez-les dans la longueur et lavez-les soigneusement avant de les émincer. Faites-les fondre à couvert dans une sauteuse avec le beurre, à feu doux ou moyen. Ajoutez un peu d’eau s’ils accrochent. Lorsqu’ils sont tendres, incorporez la crème et assaisonnez.

Cette préparation simplifie l’association de la [recette de ravioles et fondue de poireaux de Saint Jean](https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/raviole-comte-aop-12-mois-et-fondue-de-poireaux).

Pour le pochage, faites chauffer une grande casserole d’eau légèrement salée. Selon les [conseils de Mère Maury](https://www.raviolesmeremaury.com/cuisson-ravioles), gardez les ravioles au froid jusqu’à ce que l’eau frémisse. Retirez les papiers séparateurs, puis glissez doucement deux ou trois plaques dans la casserole, sans détacher chaque carré à la main.

**Maintenez un frémissement, sans gros bouillons**, et remuez délicatement si nécessaire. Respectez le temps indiqué sur l’emballage, puis prélevez les ravioles à l’écumoire. Évitez de les verser dans une passoire: leur pâte est fragile.

Déposez-les sur les poireaux chauds et servez aussitôt. Préparez les autres fournées au fur et à mesure.

## Dans un bouillon de carottes, poireau et navet

<!-- article-image-body:02 -->

![Carottes, navets, oignons et poireaux frais pour préparer un bouillon](/images/articles/2026/11/ravioles-du-dauphine-trois-repas-simples-en-famille-body-02.webp)

*Photo: [David Monniaux](https://commons.wikimedia.org/wiki/File:Legumes_a_pot_au_feu_p1150471.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Comptez environ **15 minutes de préparation et 20 à 25 minutes de cuisson des légumes**, puis le pochage des ravioles.

Pour quatre bols généreux, prévoyez:

- huit à douze plaques de ravioles fraîches;
- deux carottes;
- un gros poireau;
- un petit navet;
- un oignon;
- 1,2 litre de bouillon de légumes;
- un peu d’huile.

Émincez l’oignon et le poireau soigneusement lavé. Coupez les carottes et le navet en petits dés de taille similaire.

Faites revenir l’oignon dans l’huile, ajoutez les autres légumes et versez le bouillon. Laissez frémir jusqu’à ce que les morceaux soient tendres. Goûtez avant de saler, surtout avec un bouillon du commerce.

Pochez les ravioles dans une casserole séparée, selon la méthode précédente. Répartissez-les à l’écumoire dans les bols, puis ajoutez les légumes et leur bouillon bien chaud. Servez immédiatement.

Cette cuisson séparée facilite le service et évite de chercher les ravioles parmi les légumes. Ajoutez-les seulement au dernier moment pour qu’elles gardent leur tenue.

## En gratin crémeux, avec une salade d’endives

Comptez **10 minutes de préparation et 25 minutes de cuisson, hors préchauffage**.

La [recette de gratin de Saint Jean](https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/gratin-de-ravioles?saison=automne-hiver) prévoit, pour quatre personnes:

- 500 g de ravioles du Dauphiné surgelées détachées;
- 65 cl de crème liquide entière;
- 100 g de gruyère râpé;
- du poivre.

Préchauffez le four à 210 °C. Versez les ravioles encore surgelées dans un plat à gratin, sans décongélation ni pochage préalable. Ajoutez la crème, poivrez et parsemez de gruyère. Enfournez pour environ 25 minutes, en surveillant la coloration.

Le résultat est très crémeux. Pour l’accompagner, émincez des endives et ajoutez quelques lamelles de pomme. Assaisonnez d’une vinaigrette au moment de servir: cette salade apporte du croquant et de la fraîcheur.

Gardez les légumes à côté du gratin pour conserver les proportions et la cuisson de la recette.

Pour un prochain repas, découvrez aussi nos [trois recettes de l’Isère à préparer en famille](/articles/cuisine/3-recettes-de-l-isere-faciles-a-preparer-en-famille/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/cuisine/ateliers-chocolat-avec-des-enfants-trois-experiences-a-comparer-en-france/ | Ateliers chocolat avec des enfants: trois expériences à comparer en France | cuisine
- /articles/voyages/ou-loger-en-martinique-avec-des-enfants-sainte-luce-trois-ilets-ou-le-diamant/ | Où loger en Martinique avec des enfants: Sainte-Luce, Trois-Ilets ou Le Diamant? | voyages | Sainte-Luce, Martinique, Martinique
- /articles/voyages/dormir-au-parc-sainte-croix-avec-des-enfants-lodge-repas-et-acces-au-parc/ | Dormir au Parc Sainte-Croix avec des enfants: lodge, repas et accès au parc | voyages | Rhodes, Moselle, Grand Est
- /articles/voyages/jardin-botanique-de-deshaies-trois-decouvertes-a-faire-en-famille/ | Jardin botanique de Deshaies: trois découvertes à faire en famille | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/activites/observer-biodiversite-famille-sciences-participatives/ | Observer la biodiversité en famille: des sciences participatives simples pour l’été | activites
- /articles/cuisine/halles-de-tours-en-famille-un-panier-d-automne-deux-repas-simples/ | Halles de Tours en famille: un panier d’automne, deux repas simples | cuisine | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes | cuisine | Finistère, Bretagne
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-en-meurthe-et-moselle-producteurs-paniers-et-idees-de-repas/ | Cuisiner local en Meurthe-et-Moselle: producteurs, paniers et idées de repas | cuisine | Meurthe-et-Moselle, Grand Est
- /articles/cuisine/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/ | Manger local dans le Val-d'Oise: paniers, fermes et repas de saison | cuisine | Val-d'Oise, Île-de-France
- /articles/cuisine/cuisine-creole-en-famille-a-la-reunion-quel-atelier-choisir/ | Cuisine créole en famille à La Réunion: quel atelier choisir ? | cuisine | La Réunion
- /articles/cuisine/roquefort-en-famille-visiter-les-caves-et-le-cuisiner-avec-les-enfants/ | Roquefort en famille: visiter les caves et le cuisiner avec les enfants | cuisine | Roquefort-sur-Soulzon, Aveyron, Occitanie
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/madeleines-de-saint-yrieix-une-recette-a-faire-avec-les-enfants/ | Madeleines de Saint-Yrieix: une recette à faire avec les enfants | cuisine | Saint-Yrieix-la-Perche, Haute-Vienne, Nouvelle-Aquitaine
- /articles/cuisine/a-beaune-fabriquer-sa-moutarde-en-famille-et-l-utiliser-en-cuisine/ | À Beaune, fabriquer sa moutarde en famille et l’utiliser en cuisine | cuisine | Beaune, Côte-d'Or, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
