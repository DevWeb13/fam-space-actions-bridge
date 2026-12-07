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
title: "Ravioles du Dauphiné: trois repas simples en famille"
subtitle: Plaques fraîches ou ravioles surgelées, les bons gestes et des accords avec les légumes d’hiver
summary: "Ravioles du Dauphiné pour quatre : quantités en plaques et grammes, choix frais ou surgelé, allergènes et trois repas d'hiver."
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
  - title: "My Saint Jean: ravioles du Dauphiné Label Rouge IGP, poids et repères des plaques fraîches"
    url: https://www.mysaintjean.fr/ravioles/87-ravioles-du-dauphine-label-rouge-igp-24-plaques-1440kg-3266140059507.html
  - title: "My Saint Jean: ravioles surgelées détachées, repères de portions"
    url: https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html
  - title: "Mère Maury: conseils de cuisson"
    url: https://www.raviolesmeremaury.com/cuisson-ravioles
  - title: "Saint Jean: ravioles au comté et fondue de poireaux"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/raviole-comte-aop-12-mois-et-fondue-de-poireaux
  - title: "Saint Jean: gratin de ravioles du Dauphiné IGP"
    url: https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/gratin-de-ravioles?saison=automne-hiver
radar:
  schemaVersion: 1
  phase: 2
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

Pour retrouver la spécialité régionale, cherchez la dénomination **« Raviole du Dauphiné » et le logo IGP**. Le format guidera ensuite la préparation.

- **Les plaques fraîches** conviennent aux deux premières recettes. Les ravioles sont attachées les unes aux autres, avec des feuilles de papier entre les plaques. Dans sa [gamme IGP, Saint Jean](https://www.saint-jean.fr/les-ravioles-du-dauphine-igp) indique une minute de cuisson à l’eau frémissante.
- **Les ravioles surgelées détachées** permettent de prélever la quantité voulue. Le même fabricant annonce deux minutes à l’eau frémissante. C’est aussi le format utilisé pour le gratin ci-dessous.
- **Les ravioles «à poêler»** appartiennent à une gamme distincte, pour laquelle Saint Jean annonce [cinq minutes à la poêle](https://www.saint-jean.fr/les-ravioles-a-poeler). Ces consignes ne s’appliquent pas automatiquement aux plaques fraîches.

Les temps varient selon les produits : suivez toujours les instructions de votre emballage.

## Quelle quantité prévoir pour quatre personnes ?

Pour les **plaques fraîches**, [Saint Jean propose 24 plaques pour 1,44 kg](https://www.mysaintjean.fr/ravioles/87-ravioles-du-dauphine-label-rouge-igp-24-plaques-1440kg-3266140059507.html), soit **60 g par plaque** pour ce produit. Le fabricant recommande **deux plaques par personne en accompagnement** ou **trois en plat principal**. Pour quatre personnes, les huit à douze plaques utilisées dans les deux recettes pochées représentent donc **environ 480 à 720 g**, selon le format acheté.

Avec des **ravioles du Dauphiné surgelées détachées**, [Saint Jean donne un autre repère](https://www.mysaintjean.fr/ravioles/16-ravioles-surgelees-3266140050788.html) : **125 g par personne en accompagnement**, ou **185 g en plat principal**, soit **500 à 740 g pour quatre**. Ces quantités sont indicatives : vérifiez le poids et les consignes sur l'emballage, adaptez-les aux appétits et aux légumes servis, et proposez d'abord une portion plus petite aux enfants. Le gratin ci-dessous emploie précisément **500 g**, conformément à sa recette.

**Allergènes :** la Raviole du Dauphiné traditionnelle contient du **blé (gluten), du lait et des œufs**. En cas d'allergie, vérifiez toujours la liste des ingrédients et les mentions de traces de chaque paquet, ainsi que celles des autres produits de la recette.

## Pochées, sur des poireaux fondants

Prévoyez environ **10 minutes de préparation et 25 à 30 minutes de cuisson pour les poireaux**, puis quelques minutes pour pocher les ravioles par fournées.

Pour quatre personnes, réunissez huit à douze plaques fraîches, quatre poireaux, une noix de beurre et quelques cuillerées de crème.

Retirez les parties abîmées des poireaux, fendez-les dans la longueur et lavez-les soigneusement avant de les émincer. Faites-les fondre à couvert dans une sauteuse avec le beurre, à feu doux ou moyen. Ajoutez un peu d’eau s’ils accrochent. Lorsqu’ils sont tendres, incorporez la crème et assaisonnez.

Cette préparation simplifie l’association de la [recette de ravioles et fondue de poireaux de Saint Jean](https://www.saint-jean.fr/les-recettes-creatives/fiche-produit/raviole-comte-aop-12-mois-et-fondue-de-poireaux).

Pour le pochage, faites chauffer une grande casserole d’eau légèrement salée. Selon les [conseils de Mère Maury](https://www.raviolesmeremaury.com/cuisson-ravioles), gardez les ravioles au froid jusqu’à ce que l’eau frémisse. Retirez les papiers séparateurs, puis glissez doucement deux ou trois plaques dans la casserole, sans détacher chaque carré à la main.

**Maintenez un frémissement, sans gros bouillons**, et remuez délicatement si nécessaire. Respectez le temps indiqué sur l’emballage, puis prélevez les ravioles à l’écumoire. Évitez de les verser dans une passoire : leur pâte est fragile.

Déposez-les sur les poireaux chauds et servez aussitôt. Préparez les autres fournées au fur et à mesure.

## Dans un bouillon de carottes, poireau et navet

<!-- article-image-body:02 -->

![Carottes, navets, oignons et poireaux frais pour préparer un bouillon](/images/articles/2026/11/ravioles-du-dauphine-trois-repas-simples-en-famille-body-02.webp)

*Photo: [David Monniaux](https://commons.wikimedia.org/wiki/File:Legumes_a_pot_au_feu_p1150471.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Comptez environ **15 minutes de préparation et 20 à 25 minutes de cuisson des légumes**, puis le pochage des ravioles.

Pour quatre bols généreux, prévoyez :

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

Le résultat est très crémeux. Pour l’accompagner, émincez des endives et ajoutez quelques lamelles de pomme. Assaisonnez d’une vinaigrette au moment de servir : cette salade apporte du croquant et de la fraîcheur.

Gardez les légumes à côté du gratin pour conserver les proportions et la cuisson de la recette.

Pour changer de préparation, découvrez également les [ravioles du Dauphiné aux carottes, en gratin de poireaux ou dorées à la poêle](/articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/). Vous pouvez aussi essayer nos [trois recettes de l’Isère à préparer en famille](/articles/cuisine/3-recettes-de-l-isere-faciles-a-preparer-en-famille/).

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
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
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

### Historique Radar lié

- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
