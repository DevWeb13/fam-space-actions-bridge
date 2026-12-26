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
title: "Garbure landaise: la recette familiale traditionnelle"
subtitle: Une marmite pour six personnes, avec légumes, haricots et confit de canard, à préparer sans se presser
summary: Préparez une garbure landaise pour six personnes, ou en demi-marmite pour trois, avec trempage des haricots, cuisson lente et conservation des restes.
slug: garbure-landaise-la-recette-familiale-traditionnelle
status: published
publishedAt: 2026-08-14T06:00:52+02:00
updatedAt: 2026-09-02T20:29:17+02:00
category: cuisine
readingTime: 6
image:
  src: /images/articles/2026/08/garbure-landaise-la-recette-familiale-traditionnelle.webp
  alt: Garbure landaise aux légumes, haricots blancs et confit de canard dans une grande marmite
location:
  city: Mont-de-Marsan
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|mont-de-marsan|garbure-landaise-la-recette-familiale-traditionnelle|2026
  keywords:
    - garbure landaise recette
    - cuisine traditionnelle Landes
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(08)/garbure-landaise-la-recette-familiale-traditionnelle/index.md
  targetSha: c9356b3dffdebde95a8c932bf8cb9c97b0b06b54
  targetUrl: /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/
  decision: Savoir pour combien de personnes la marmite est prévue, adapter les quantités à sa famille et organiser trempage, cuisson et restes sans se tromper
  affiliationPotential: "Aucune affiliation naturelle: recette à préparer à la maison, sans achat ni réservation liés au sujet"
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-09
    peakEnd: 2026-12-15
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 221
    recentImpressions: 63
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - garbure landaise recette
      - cuisine traditionnelle Landes
sources:
  - title: Tourisme Landes, recette de la garbure landaise
    url: https://www.tourismelandes.com/recette-de-la-garbure-landaise/
    accessedAt: 2026-12-26
  - title: Ministère de l'Agriculture, cuisiner fait maison et conservation des restes
    url: https://agriculture.gouv.fr/cuisiner-fait-maison-comment-eviter-les-intoxications-alimentaires
    accessedAt: 2026-12-26
  - title: Ministère de l'Agriculture, les bonnes pratiques de la congélation
    url: https://agriculture.gouv.fr/les-bonnes-pratiques-de-la-congelation
    accessedAt: 2026-12-26
---

La garbure landaise est l'un de ces plats qui résument bien une cuisine familiale: une grande marmite, beaucoup de légumes, des haricots blancs et du confit de canard ajouté en fin de cuisson. Elle demande du temps, mais très peu de gestes compliqués.

La [recette traditionnelle publiée par Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/) rappelle qu'il n'existe pas une seule garbure figée. Les versions changent selon les foyers et les saisons. La base reste une soupe très généreuse, suffisamment complète pour constituer le plat principal du repas.

## Les ingrédients pour six personnes

Les quantités ci-dessous correspondent à six assiettes: la recette de référence sert une demi-cuisse de confit, un manchon et un morceau de jambon par personne, soit 3 cuisses et 6 manchons pour la marmite entière.

Pour rester proche de cette recette landaise, prévoyez:

- 3 poireaux;
- 1 oignon;
- 3 gousses d'ail;
- 1 chou vert, ou à défaut un chou blanc;
- 3 grosses carottes;
- 1 navet;
- 6 pommes de terre, de préférence adaptées à la purée;
- 200 g de haricots blancs, frais ou secs;
- 2 branches de céleri;
- 2 branches de persil;
- 4 cuillères à soupe de graisse de canard ou d'huile;
- du sel et un peu de piment en poudre.

Pour la garniture carnée, la recette de référence utilise 3 cuisses de confit de canard, 6 manchons de confit et un talon de jambon de Bayonne avec sa couenne, ou une belle tranche épaisse.

Pour trois personnes, divisez simplement toutes les quantités par deux, légumes, haricots, eau et garniture compris: comptez alors 1 cuisse et demie et 3 manchons, pour garder une demi-cuisse et un manchon par assiette. La cuisson lente reste la même.

Si vous utilisez des haricots blancs secs, mettez-les à tremper la veille, 8 à 12 heures dans un grand volume d'eau froide. Jetez ensuite l'eau de trempage et rincez les haricots avant de les cuire. C'est le seul point qui demande réellement d'anticiper avant de commencer la recette.

## Préparer la base de légumes

Commencez par faire fondre doucement les cuisses et les manchons de confit dans une sauteuse. Réservez la viande et récupérez la graisse si vous souhaitez l'utiliser pour la soupe.

Nettoyez ensuite tous les légumes. Émincez les poireaux, l'oignon et l'ail. Faites-les revenir doucement environ 10 minutes dans la graisse de canard ou dans l'huile, en remuant régulièrement pour éviter qu'ils colorent trop.

Pendant ce temps, coupez le chou, les carottes, le navet et les pommes de terre en morceaux assez généreux. La garbure n'a pas besoin d'une découpe très fine: les légumes doivent pouvoir cuire longtemps sans disparaître complètement dès le début.

## Une cuisson lente d'environ deux heures

Ajoutez 3 à 4 litres d'eau dans la marmite, selon la quantité de soupe souhaitée, ou environ la moitié pour la demi-marmite de trois personnes. Quand l'eau arrive à ébullition, ajoutez les légumes, les haricots blancs, le céleri, le persil et le jambon.

Salez avec prudence, car le jambon et le confit apportent déjà du sel. Ajoutez un peu de piment, puis laissez frémir environ 2 heures.

La cuisson lente est importante. La recette traditionnelle conseille même de la prolonger jusqu'à ce que certains légumes deviennent très fondants. Vous pouvez retirer un peu de graisse en surface au cours de la cuisson si la soupe vous paraît trop riche.

Gardez toutefois la marmite sous surveillance pendant le mijotage, surtout en présence d'enfants, et vérifiez régulièrement que le liquide ne réduit pas excessivement.

## Ajouter le confit seulement à la fin

Les cuisses et les manchons de confit n'ont pas besoin de cuire pendant deux heures avec les légumes. Ajoutez-les lorsque la soupe est presque prête, ramenez à frémissement et poursuivez la cuisson environ 15 minutes, comme l'indique la [préparation détaillée de Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/).

Cette dernière étape permet aux légumes de prendre le goût du confit sans dessécher inutilement la viande.

Au moment de servir, répartissez la garbure dans des assiettes creuses, avec une demi-cuisse de confit, un manchon et un morceau de jambon par assiette. C'est un plat complet: la recette de référence conseille de ne prévoir autour qu'une entrée légère, ou une salade et un fromage. Une tranche de pain suffit pour accompagner.

Pour la variante du Béarn, avec sa propre garniture, voyez notre [garbure béarnaise en famille](/articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/).

## Ce que les enfants peuvent faire en cuisine

La garbure se prête bien à une préparation familiale parce qu'une grande partie du travail consiste à laver, trier et assembler les ingrédients. Selon leur âge, les enfants peuvent laver les légumes, effeuiller le persil, compter les pommes de terre ou verser les ingrédients froids dans un récipient.

La découpe, la manipulation du confit chaud, la plaque de cuisson et la grande marmite restent à la charge d'un adulte. Pour les plus jeunes, mieux vaut limiter leur participation aux étapes froides et les éloigner du récipient pendant les deux heures de mijotage.

## Peut-on la préparer à l'avance et congeler les restes?

Oui. Tourisme Landes présente la garbure comme un plat qui peut être préparé à l'avance puis réchauffé. C'est pratique pour un déjeuner familial, mais une grande marmite demande un peu d'organisation après la cuisson.

Le [ministère de l'Agriculture recommande pour les restes faits maison](https://agriculture.gouv.fr/cuisiner-fait-maison-comment-eviter-les-intoxications-alimentaires) de ne pas les laisser refroidir plus de 2 heures à température ambiante, de les répartir au besoin en petites quantités pour accélérer le refroidissement, puis de les conserver au réfrigérateur et de les consommer rapidement, au maximum dans les 48 heures.

La congélation des restes est à éviter en principe. Si vous la pratiquez, le ministère demande de le faire le plus près possible de la fin de la préparation, jamais après plusieurs jours au réfrigérateur, en petites portions peu épaisses et conditionnées de façon étanche, étiquetées avec la nature du plat et la date de congélation. Décongelez ensuite au réfrigérateur ou par cuisson directe, jamais à température ambiante, et ne recongelez jamais un plat décongelé, comme le rappelle aussi sa page sur [les bonnes pratiques de la congélation](https://agriculture.gouv.fr/les-bonnes-pratiques-de-la-congelation).

Si vous préparez la garbure la veille, répartissez donc les portions que vous souhaitez conserver dans des récipients adaptés plutôt que d'attendre le refroidissement complet de toute la marmite sur le plan de travail. Réchauffez ensuite seulement la quantité nécessaire jusqu'à ce qu'elle soit bien chaude à coeur.

Elle est particulièrement adaptée aux mois frais, mais rien n'empêche de la cuisiner dès que l'on a envie d'un plat complet et réconfortant.

## À retenir

- La marmite entière sert six personnes: une demi-cuisse, un manchon et un morceau de jambon par assiette; divisez tout par deux pour trois personnes.
- Comptez environ 2 heures de cuisson lente, puis 15 minutes après l'ajout du confit.
- Les haricots secs trempent la veille, 8 à 12 heures dans l'eau froide, eau jetée et rinçage avant cuisson.
- Salez peu au départ, car le jambon et le confit sont déjà salés.
- Plat complet: seulement une entrée légère, ou une salade et un fromage autour.
- Pour une préparation à l'avance, refroidissez et réfrigérez les portions rapidement, sans dépasser 2 heures à température ambiante, et consommez sous 48 heures.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(08)/garbure-landaise-la-recette-familiale-traditionnelle/index.md

---
title: "Garbure landaise: la recette familiale traditionnelle"
subtitle: Une grande marmite de légumes, haricots et confit de canard à préparer sans se presser
summary: Découvrez comment préparer une garbure landaise familiale avec légumes, haricots blancs, jambon et confit de canard, selon la recette locale.
slug: garbure-landaise-la-recette-familiale-traditionnelle
status: published
publishedAt: 2026-08-14T06:00:52+02:00
updatedAt: 2026-09-02T20:29:17+02:00
category: cuisine
readingTime: 5
image:
  src: "/images/articles/2026/08/garbure-landaise-la-recette-familiale-traditionnelle.webp"
  alt: "Garbure landaise aux légumes, haricots blancs et confit de canard dans une grande marmite"
location:
  city: Mont-de-Marsan
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|mont-de-marsan|garbure-landaise-la-recette-familiale-traditionnelle|2026
  keywords:
    - garbure landaise recette
    - cuisine traditionnelle Landes
---

La garbure landaise est l'un de ces plats qui résument bien une cuisine familiale: une grande marmite, beaucoup de légumes, des haricots blancs et du confit de canard ajouté en fin de cuisson. Elle demande du temps, mais très peu de gestes compliqués.

La [recette traditionnelle publiée par Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/) rappelle qu'il n'existe pas une seule garbure figée. Les versions changent selon les foyers et les saisons. La base reste une soupe très généreuse, suffisamment complète pour constituer le plat principal du repas.

## Les ingrédients pour une grande marmite

Pour rester proche de cette recette landaise, prévoyez:

- 3 poireaux;
- 1 oignon;
- 3 gousses d'ail;
- 1 chou vert, ou à défaut un chou blanc;
- 3 grosses carottes;
- 1 navet;
- 6 pommes de terre, de préférence adaptées à la purée;
- 200 g de haricots blancs, frais ou secs;
- 2 branches de céleri;
- 2 branches de persil;
- 4 cuillères à soupe de graisse de canard ou d'huile;
- du sel et un peu de piment en poudre.

Pour la garniture carnée, la recette de référence utilise 3 cuisses de confit de canard, 6 manchons de confit et un talon de jambon de Bayonne avec sa couenne, ou une belle tranche épaisse.

Si vous utilisez des haricots blancs secs, pensez à les faire tremper dans de l'eau froide avant la cuisson. C'est le seul point qui demande réellement d'anticiper avant de commencer la recette.

## Préparer la base de légumes

Commencez par faire fondre doucement les cuisses et les manchons de confit dans une sauteuse. Réservez la viande et récupérez la graisse si vous souhaitez l'utiliser pour la soupe.

Nettoyez ensuite tous les légumes. Émincez les poireaux, l'oignon et l'ail. Faites-les revenir doucement environ 10 minutes dans la graisse de canard ou dans l'huile, en remuant régulièrement pour éviter qu'ils colorent trop.

Pendant ce temps, coupez le chou, les carottes, le navet et les pommes de terre en morceaux assez généreux. La garbure n'a pas besoin d'une découpe très fine: les légumes doivent pouvoir cuire longtemps sans disparaître complètement dès le début.

## Une cuisson lente d'environ deux heures

Ajoutez 3 à 4 litres d'eau dans la marmite, selon la quantité de soupe souhaitée. Quand l'eau arrive à ébullition, ajoutez les légumes, les haricots blancs, le céleri, le persil et le jambon.

Salez avec prudence, car le jambon et le confit apportent déjà du sel. Ajoutez un peu de piment, puis laissez frémir environ 2 heures.

La cuisson lente est importante. La recette traditionnelle conseille même de la prolonger jusqu'à ce que certains légumes deviennent très fondants. Vous pouvez retirer un peu de graisse en surface au cours de la cuisson si la soupe vous paraît trop riche.

Gardez toutefois la marmite sous surveillance pendant le mijotage, surtout en présence d'enfants, et vérifiez régulièrement que le liquide ne réduit pas excessivement.

## Ajouter le confit seulement à la fin

Les cuisses et les manchons de confit n'ont pas besoin de cuire pendant deux heures avec les légumes. Ajoutez-les lorsque la soupe est presque prête, ramenez à frémissement et poursuivez la cuisson environ 15 minutes, comme l'indique la [préparation détaillée de Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/).

Cette dernière étape permet aux légumes de prendre le goût du confit sans dessécher inutilement la viande.

Au moment de servir, répartissez la garbure dans des assiettes creuses avec un morceau de confit et de jambon. Une tranche de pain suffit pour accompagner ce plat très complet.

## Ce que les enfants peuvent faire en cuisine

La garbure se prête bien à une préparation familiale parce qu'une grande partie du travail consiste à laver, trier et assembler les ingrédients. Selon leur âge, les enfants peuvent laver les légumes, effeuiller le persil, compter les pommes de terre ou verser les ingrédients froids dans un récipient.

La découpe, la manipulation du confit chaud, la plaque de cuisson et la grande marmite restent à la charge d'un adulte. Pour les plus jeunes, mieux vaut limiter leur participation aux étapes froides et les éloigner du récipient pendant les deux heures de mijotage.

## Peut-on la préparer à l'avance?

Oui. Tourisme Landes présente la garbure comme un plat qui peut être préparé à l'avance puis réchauffé. C'est pratique pour un déjeuner familial, mais une grande marmite demande un peu d'organisation après la cuisson.

Le [ministère de l'Agriculture recommande pour les restes faits maison](https://agriculture.gouv.fr/cuisiner-fait-maison-comment-eviter-les-intoxications-alimentaires) de ne pas les laisser refroidir plus de 2 heures à température ambiante, de les répartir au besoin en petites quantités pour accélérer le refroidissement, puis de les conserver au réfrigérateur et de les consommer rapidement, au maximum dans les 48 heures.

Si vous préparez la garbure la veille, répartissez donc les portions que vous souhaitez conserver dans des récipients adaptés plutôt que d'attendre le refroidissement complet de toute la marmite sur le plan de travail. Réchauffez ensuite seulement la quantité nécessaire jusqu'à ce qu'elle soit bien chaude à coeur.

Elle est particulièrement adaptée aux mois frais, mais rien n'empêche de la cuisiner dès que l'on a envie d'un plat complet et réconfortant.

## À retenir

- C'est un plat complet à base de légumes, haricots blancs, jambon et confit de canard.
- Comptez environ 2 heures de cuisson lente, puis 15 minutes après l'ajout du confit.
- Les haricots secs doivent être trempés à l'avance.
- Salez peu au départ, car le jambon et le confit sont déjà salés.
- Pour une préparation à l'avance, refroidissez et réfrigérez les portions rapidement, sans dépasser 2 heures à température ambiante.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/basket-landes-avec-des-enfants-quel-match-choisir-a-mont-de-marsan/ | Basket Landes avec des enfants: quel match choisir à Mont-de-Marsan ? | evenements | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/louer-une-maison-dans-les-landes-en-famille-ocean-lac-ou-foret/ | Louer une maison dans les Landes en famille: océan, lac ou forêt? | maison | Landes, Nouvelle-Aquitaine
- /articles/sorties/zoo-de-labenne-avec-des-enfants-quelle-duree-prevoir-et-quel-billet-choisir/ | Zoo de Labenne avec des enfants: quelle durée prévoir et quel billet choisir ? | sorties | Labenne, Landes, Nouvelle-Aquitaine
- /articles/activites/prehistosite-de-brassempouy-en-famille-horaires-ateliers-et-budget-2026/ | PréhistoSite de Brassempouy en famille: horaires, ateliers et budget 2026 | activites | Brassempouy, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/vira-vasa-a-hossegor-quelle-chasse-au-tresor-gratuite-choisir/ | Vira & Vasa à Hossegor: quelle chasse au trésor gratuite choisir? | bons-plans | Soorts-Hossegor, Landes, Nouvelle-Aquitaine
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/vie-pratique/sud-des-landes-sans-voiture-en-famille-quel-train-et-quel-bus-prendre/ | Sud des Landes sans voiture en famille: quel train et quel bus prendre ? | vie-pratique | Landes, Nouvelle-Aquitaine
- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/voyages/biscarrosse-avec-des-enfants-ou-dormir-et-comment-organiser-une-journee-autour-du-lac/ | Biscarrosse avec des enfants: où dormir et comment organiser une journée autour du lac | voyages | Biscarrosse, Landes, Nouvelle-Aquitaine
- /articles/parentalite/premier-week-end-a-hossegor-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Hossegor avec un bébé: lac ou océan, quelles plages choisir ? | parentalite | Hossegor, Landes, Nouvelle-Aquitaine
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/cuisine/croustade-gasconne-aux-pommes-une-recette-familiale-sans-alcool/ | Croustade gasconne aux pommes: une recette familiale sans alcool | cuisine | Gers, Occitanie
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
