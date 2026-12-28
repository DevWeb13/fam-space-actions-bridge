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
title: "Pilao mahorais: recette au poulet, variante au bœuf et riz aux épices"
subtitle: Une recette pour quatre ou six personnes, une cuisson en cocotte et des épices douces pour les enfants.
summary: Préparez un pilao de Mayotte au poulet pour quatre ou six personnes, avec la variante au bœuf, des épices douces et une cuisson expliquée en famille.
slug: pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices
status: published
publishedAt: 2026-12-03T12:04:58+01:00
updatedAt: null
category: cuisine
readingTime: 7
location:
  city: ""
  department: Mayotte
  region: Mayotte
topic:
  key: cuisine|mayotte|pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices|2026
  keywords:
    - pilao mahorais poulet
    - recette pilao Mayotte
    - riz épicé au poulet
image:
  src: /images/articles/2026/12/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices.webp
  alt: Assiette de riz pilaf épicé et de poulet, photographie illustrative d’un plat apparenté
sources:
  - title: Enseignement agricole, Dégustons le monde, Pilao de poulet de Mayotte, p. 21
    url: https://chlorofil.fr/fileadmin/user_upload/03-actions/citoyennete/degustons-recettes.pdf#page=21
  - title: Mayotte Tourisme, La cannelle, une écorce vertueuse
    url: https://www.mayotte-tourisme.com/explorez/terre-de-traditions/la-route-aux-epices/la-cannelle-une-ecorce-vertueuse/
  - title: Corsair, Spécialités culinaires de Mayotte
    url: https://www.flycorsair.com/fr/destination/mayotte/gastronomie
    accessedAt: 2026-12-28
  - title: ANSES, En cuisine, le meilleur ingrédient, c'est l'hygiène !
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: ANSES, Qu'est-ce que Bacillus cereus et comment s'en prémunir ?
    url: https://www.anses.fr/fr/article/qu-est-ce-que-bacillus-cereus-et-comment-s-en-premunir
  - title: Gouvernement du Québec, Cuisson des aliments et températures internes
    url: https://www.quebec.ca/sante/alimentation/salubrite-aliments-prevention-risques/salubrite-aliments-domicile/preparation-aliments-cuisson-securitaires/cuisson-temperatures-internes
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(12)/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/index.md
  targetSha: c541b6284a5d43a890c73063f59aa68937653e63
  targetUrl: /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/
  decision: Choisir entre pilao au poulet et pilao au bœuf, adapter les quantités à sa famille et doser les épices sans pimenter le plat des enfants
  affiliationPotential: "Absence d'affiliation naturelle: recette maison, aucun hébergement ni billet pertinent"
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: coverage_loss
    basis: "Visibilité récente : 178 impressions sur trois jours, puis 60 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.186), sans recul de classement comparable établi."
    peakStart: 2026-12-15
    peakEnd: 2026-12-17
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 178
    recentImpressions: 60
    commonQueries: 2
    positionDelta: 0.81
    impressionRatio: 0.186
    focusQueries:
      - pilao
      - pilao plat
      - pilao mayotte
      - riz pilao
      - pilao poulet
---

À Mayotte comme aux Comores, le pilao est un plat familial de riz cuit dans une sauce tomate-oignon-épices avec la viande. Sa particularité ? Le riz prend le goût de la sauce pendant la cuisson, plutôt que d'être simplement servi à côté du poulet ou du bœuf. Malgré le riz, la viande et les épices réunis dans une même cocotte, ce n'est ni un biryani ni une paëlla: le principe du pilao, c'est ce riz qui mijote dans le jus parfumé de la viande. C'est un repas généreux à partager, sans avoir besoin de préparer plusieurs accompagnements.

Une [recette mahoraise recueillie dans le livret pédagogique *Dégustons le monde*](https://chlorofil.fr/fileadmin/user_upload/03-actions/citoyennete/degustons-recettes.pdf#page=21) associe poulet ou bœuf, riz, tomate, oignons et cumin. D'autres versions jouent davantage sur les épices: [Mayotte Tourisme cite notamment la cannelle](https://www.mayotte-tourisme.com/explorez/terre-de-traditions/la-route-aux-epices/la-cannelle-une-ecorce-vertueuse/), et [Corsair décrit une viande précuite dans une sauce au safran, à l'oignon, à la tomate, à la cannelle et au girofle, parfois avec du curcuma et du piment](https://www.flycorsair.com/fr/destination/mayotte/gastronomie). Il n'y a pas une seule façon de préparer ce plat familial.

La version ci-dessous privilégie le poulet désossé, un parfum doux et une cuisson dans une seule cocotte, avec la variante au bœuf expliquée plus bas. Elle est **adaptée à partir des sources citées, et non testée en cuisine par la rédaction**: les quantités de liquide restent à ajuster selon le riz et le récipient.

## Les ingrédients pour six personnes

<!-- article-image-body:01 -->

![Grains de riz basmati cru, ingrédient de la recette de pilao](/images/articles/2026/12/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices-body-01.webp)

*Photo: [Gaurav Dhwaj Khadka](https://commons.wikimedia.org/wiki/File:Raw_Basmati_Rice.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Préparation:** environ 25 minutes. **Cuisson:** 40 à 50 minutes selon la taille des morceaux. **Repos:** 10 minutes. **Difficulté:** intermédiaire, surtout pour surveiller le riz.

- 900 g de hauts de cuisse de poulet désossés, sans peau, coupés en morceaux de 3 à 4 cm
- 450 g de riz basmati
- 2 oignons
- 2 gousses d'ail
- 1 boîte de tomates concassées de 400 g, avec leur jus
- 1 cuillère à soupe de concentré de tomates
- 1 cuillère à café de cumin moulu
- 1 petit bâton de cannelle
- 2 clous de girofle, facultatifs
- 2 cuillères à soupe d'huile neutre
- 500 à 650 ml d'eau très chaude ou de bouillon peu salé, à ajuster
- Sel et poivre
- Facultatif: un petit morceau de gingembre frais râpé et du piment à servir séparément

Prévoir une grande cocotte à fond épais avec un couvercle qui ferme bien. Un riz basmati classique, et non du riz précuit ou à cuisson rapide, permet de suivre les temps proposés. Ne versez pas toute l'eau d'un coup: les tomates et le poulet apportent déjà du jus.

### Pour quatre personnes

Réduisez les quantités sans changer la méthode ni les temps de cuisson du riz:

- 600 g de poulet désossé, ou 600 g de bœuf à mijoter pour la variante ci-dessous
- 300 g de riz basmati
- 1 gros oignon et 1 à 2 gousses d'ail
- 300 g de tomates concassées avec leur jus, prélevées dans une boîte de 400 g
- 2 cuillères à café de concentré de tomates
- 1 demi-cuillère à café bien pleine de cumin moulu, 1 petit bâton de cannelle et 1 à 2 clous de girofle facultatifs
- 1 cuillère et demie à soupe d'huile neutre
- 350 à 450 ml d'eau très chaude ou de bouillon peu salé: commencez par 350 ml, puis ajustez selon le riz, comme pour six personnes
- Sel, poivre, et les mêmes facultatifs

## Poulet ou bœuf: choisir selon le temps disponible

Le poulet désossé est la version la plus rapide: il colore, mijote quelques minutes dans la sauce, puis finit de cuire avec le riz. Le bœuf demande de s'y prendre nettement plus tôt, et le temps total n'a rien à voir.

Pour un pilao au bœuf, remplacez le poulet par le même poids de bœuf à mijoter, paleron ou gîte par exemple, coupé en cubes de 3 à 4 cm. Dorez-le, construisez la sauce comme ci-dessous, puis ajoutez de l'eau chaude à peine à hauteur de la viande et laissez mijoter à couvert, à feu doux, environ 1 h 30 et parfois jusqu'à 2 h selon le morceau, jusqu'à ce que la viande cède facilement sous une fourchette. N'ajoutez le riz qu'à ce moment-là: vérifiez le liquide restant, réduisez-le un peu s'il est trop abondant ou complétez avec de l'eau chaude s'il en manque, pour retrouver à peu près le niveau décrit à l'étape du riz, puis poursuivez avec la même cuisson du riz et le même repos. Un morceau à griller ne convient pas à ce long mijotage.

## Quelles épices, et en quelle quantité ?

La base de cette version tient en deux épices douces: le cumin moulu et le bâton de cannelle, avec le girofle en facultatif. C'est ce qui parfume le riz sans le pimenter, ce qui convient aux enfants.

Les variantes citées par les sources ajoutent parfois du curcuma ou du safran, mais ce ne sont pas les mêmes épices: le curcuma est une poudre jaune au goût terreux, le safran des filaments au parfum bien distinct. Si vous voulez une couleur plus dorée, ajoutez une demi-cuillère à café de curcuma avec le cumin, ou quelques filaments de safran infusés dans l'eau chaude de cuisson, sans cumuler les deux à pleine dose. Le piment, lui, reste toujours à part, à ajouter dans l'assiette de ceux qui en veulent.

## La préparation, étape par étape

### 1. Tout préparer avant d'allumer le feu

Émincez les oignons et l'ail. Coupez le poulet sur une planche réservée à la viande crue. Rincez rapidement le **riz** à l'eau froide dans une passoire jusqu'à ce que l'eau soit moins trouble, puis égouttez-le bien.

**Ne lavez pas le poulet cru**: cela risque de projeter des micro-organismes autour de l'évier. Lavez-vous les mains après l'avoir manipulé et nettoyez planche et couteau avant de passer à d'autres aliments. L'[ANSES rappelle l'importance de séparer les ustensiles utilisés pour le cru et pour le cuit](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene).

### 2. Construire la sauce parfumée

Chauffez l'huile dans la cocotte à feu moyen. Faites-y revenir le poulet pendant 6 à 8 minutes en le retournant pour colorer plusieurs faces. Réservez-le dans une assiette propre dédiée à sa poursuite de cuisson.

Dans la même cocotte, faites fondre les oignons pendant environ 5 minutes. Ajoutez l'ail, le cumin, la cannelle, les clous de girofle si vous en utilisez et éventuellement le gingembre. Mélangez brièvement, sans laisser brûler les épices. Incorporez les tomates concassées et le concentré, puis laissez réduire environ 5 minutes. Remettez le poulet et son jus dans la cocotte, puis laissez mijoter 5 minutes avant d'ajouter le riz.

Le mélange doit rester humide, mais pas ressembler à une soupe. Cette réduction donne du goût et évite de partir avec trop de liquide avant l'ajout du riz.

### 3. Cuire le riz dans la sauce

Versez le riz égoutté et mélangez doucement pendant une minute pour enrober les grains. Ajoutez **d'abord 500 ml d'eau chaude** pour six personnes, 350 ml pour quatre. Le liquide, additionné à la sauce, doit arriver approximativement au niveau du riz et des morceaux de poulet, sans les noyer. Portez à léger frémissement.

Couvrez, baissez à feu doux et laissez cuire **15 à 20 minutes**, en suivant aussi le temps indiqué sur le paquet de riz. Évitez de remuer continuellement: cela casse les grains et favorise une texture pâteuse. Si le fond devient sec alors que le riz est encore ferme, ajoutez un peu d'eau chaude, par petites quantités, jusqu'à ce que les grains soient tendres.

Le riz doit être tendre et le poulet **cuit à cœur**. Pour contrôler le poulet avec fiabilité, mesurez **au moins 74 °C au centre des plus gros morceaux** avec un thermomètre de cuisine: c'est la [température recommandée pour la volaille par le gouvernement du Québec](https://www.quebec.ca/sante/alimentation/salubrite-aliments-prevention-risques/salubrite-aliments-domicile/preparation-aliments-cuisson-securitaires/cuisson-temperatures-internes). Si le riz est prêt avant le poulet, terminez la cuisson de la viande séparément à la poêle pour éviter de trop cuire les grains.

### 4. Laisser reposer avant de servir

Coupez le feu. Gardez la cocotte couverte 10 minutes, puis aérez délicatement le riz à la fourchette. Retirez le bâton de cannelle et tous les clous de girofle avant de servir, surtout aux enfants. Chacun peut ajouter du piment dans son assiette: il n'est pas nécessaire de pimenter toute la marmite.

## Cuisiner avec les enfants

Avant de sortir le poulet cru, les enfants peuvent peser le riz, mesurer les épices et disposer les ingrédients. Réservez aux adultes le découpage de la viande, la manipulation de la cocotte chaude et les contrôles de cuisson.

## Si le riz est trop sec ou trop mou

**Le riz est encore dur, mais il n'y a presque plus de liquide:** versez quelques cuillères d'eau très chaude, couvrez et prolongez la cuisson de quelques minutes à feu doux. Vérifiez de nouveau avant d'ajouter davantage d'eau.

**Le riz est tendre, mais il reste trop de sauce:** retirez le couvercle pour laisser évaporer brièvement à feu très doux, sans remuer sans cesse. Si les grains sont déjà trop cuits, prolonger la cuisson ne les rendra pas fermes: la prochaine fois, réduisez légèrement le liquide ou le temps.

**Le fond accroche:** baissez le feu immédiatement. Un récipient à fond épais, un couvercle ajusté et un feu doux font une réelle différence. N'essayez pas de gratter une couche brûlée pour la mélanger au reste.

## Garder les restes sans prendre de risque

Le pilao associe du riz cuit et du poulet: évitez de laisser la cocotte plusieurs heures sur la table. Répartissez les restes dans de petits récipients propres, laissez-les tiédir brièvement et placez-les au réfrigérateur **dans les deux heures maximum après cuisson**, entre 0 et 4 °C. Cette règle est rappelée par l'[ANSES dans ses conseils d'hygiène en cuisine](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene).

Soyez particulièrement attentif au riz: l'[ANSES explique que *Bacillus cereus* peut se multiplier dans les féculents cuits laissés à température ambiante](https://www.anses.fr/fr/article/qu-est-ce-que-bacillus-cereus-et-comment-s-en-premunir), et que certaines toxines résistent au réchauffage. Consommez les portions réfrigérées rapidement, de préférence dès le lendemain, et réchauffez-les bien à cœur. Un pilao oublié toute une nuit hors du réfrigérateur doit être jeté, même s'il sent bon.

Pour prolonger cette découverte culinaire, retrouvez notre article sur [les ateliers de cuisine mahoraise en famille à Chiconi](https://www.fam-space.fr/articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/), dont la disponibilité reste à confirmer auprès de l'organisatrice.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(12)/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/index.md

---
title: "Pilao mahorais au poulet: une recette familiale de riz aux épices"
subtitle: Des ingrédients pour six, une cuisson en cocotte et des variantes douces pour les enfants.
summary: Préparez un pilao de Mayotte au poulet pour six personnes, avec des épices douces, une cuisson expliquée et des conseils pour cuisiner en famille.
slug: pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices
status: published
publishedAt: 2026-12-03T12:04:58+01:00
updatedAt: null
category: cuisine
readingTime: 6
location:
  city: ""
  department: Mayotte
  region: Mayotte
topic:
  key: cuisine|mayotte|pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices|2026
  keywords:
    - pilao mahorais poulet
    - recette pilao Mayotte
    - riz épicé au poulet
image:
  src: "/images/articles/2026/12/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices.webp"
  alt: "Assiette de riz pilaf épicé et de poulet, photographie illustrative d’un plat apparenté"
sources:
  - title: Enseignement agricole, Dégustons le monde, Pilao de poulet de Mayotte, p. 21
    url: https://chlorofil.fr/fileadmin/user_upload/03-actions/citoyennete/degustons-recettes.pdf#page=21
  - title: Mayotte Tourisme, La cannelle, une écorce vertueuse
    url: https://www.mayotte-tourisme.com/explorez/terre-de-traditions/la-route-aux-epices/la-cannelle-une-ecorce-vertueuse/
  - title: ANSES, En cuisine, le meilleur ingrédient, c'est l'hygiène !
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: ANSES, Qu'est-ce que Bacillus cereus et comment s'en prémunir ?
    url: https://www.anses.fr/fr/article/qu-est-ce-que-bacillus-cereus-et-comment-s-en-premunir
  - title: Gouvernement du Québec, Cuisson des aliments et températures internes
    url: https://www.quebec.ca/sante/alimentation/salubrite-aliments-prevention-risques/salubrite-aliments-domicile/preparation-aliments-cuisson-securitaires/cuisson-temperatures-internes
---

À Mayotte, le pilao est un plat de riz cuit avec de la viande, des tomates et des épices. Sa particularité ? Le riz prend le goût de la sauce pendant la cuisson, plutôt que d'être simplement servi à côté du poulet. C'est un repas généreux à partager, sans avoir besoin de préparer plusieurs accompagnements.

Une [recette mahoraise recueillie dans le livret pédagogique *Dégustons le monde*](https://chlorofil.fr/fileadmin/user_upload/03-actions/citoyennete/degustons-recettes.pdf#page=21) associe poulet ou bœuf, riz, tomate, oignons et cumin. D'autres versions jouent davantage sur les épices: [Mayotte Tourisme cite notamment la cannelle](https://www.mayotte-tourisme.com/explorez/terre-de-traditions/la-route-aux-epices/la-cannelle-une-ecorce-vertueuse/). Il n'y a pas une seule façon de préparer ce plat familial.

La version ci-dessous privilégie le poulet désossé, un parfum doux et une cuisson dans une seule cocotte. Elle est **adaptée à partir des sources citées, et non testée en cuisine par la rédaction**: les quantités de liquide restent à ajuster selon le riz et le récipient.

## Les ingrédients pour six personnes

<!-- article-image-body:01 -->

![Grains de riz basmati cru, ingrédient de la recette de pilao](/images/articles/2026/12/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices-body-01.webp)

*Photo: [Gaurav Dhwaj Khadka](https://commons.wikimedia.org/wiki/File:Raw_Basmati_Rice.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Préparation:** environ 25 minutes. **Cuisson:** 40 à 50 minutes selon la taille des morceaux. **Repos:** 10 minutes. **Difficulté:** intermédiaire, surtout pour surveiller le riz.

- 900 g de hauts de cuisse de poulet désossés, sans peau, coupés en morceaux de 3 à 4 cm
- 450 g de riz basmati
- 2 oignons
- 2 gousses d'ail
- 1 boîte de tomates concassées de 400 g, avec leur jus
- 1 cuillère à soupe de concentré de tomates
- 1 cuillère à café de cumin moulu
- 1 petit bâton de cannelle
- 2 clous de girofle, facultatifs
- 2 cuillères à soupe d'huile neutre
- 500 à 650 ml d'eau très chaude ou de bouillon peu salé, à ajuster
- Sel et poivre
- Facultatif: un petit morceau de gingembre frais râpé et du piment à servir séparément

Prévoir une grande cocotte à fond épais avec un couvercle qui ferme bien. Un riz basmati classique, et non du riz précuit ou à cuisson rapide, permet de suivre les temps proposés. Ne versez pas toute l'eau d'un coup: les tomates et le poulet apportent déjà du jus.

## La préparation, étape par étape

### 1. Tout préparer avant d'allumer le feu

Émincez les oignons et l'ail. Coupez le poulet sur une planche réservée à la viande crue. Rincez rapidement le **riz** à l'eau froide dans une passoire jusqu'à ce que l'eau soit moins trouble, puis égouttez-le bien.

**Ne lavez pas le poulet cru**: cela risque de projeter des micro-organismes autour de l'évier. Lavez-vous les mains après l'avoir manipulé et nettoyez planche et couteau avant de passer à d'autres aliments. L'[ANSES rappelle l'importance de séparer les ustensiles utilisés pour le cru et pour le cuit](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene).

### 2. Construire la sauce parfumée

Chauffez l'huile dans la cocotte à feu moyen. Faites-y revenir le poulet pendant 6 à 8 minutes en le retournant pour colorer plusieurs faces. Réservez-le dans une assiette propre dédiée à sa poursuite de cuisson.

Dans la même cocotte, faites fondre les oignons pendant environ 5 minutes. Ajoutez l'ail, le cumin, la cannelle, les clous de girofle si vous en utilisez et éventuellement le gingembre. Mélangez brièvement, sans laisser brûler les épices. Incorporez les tomates concassées et le concentré, puis laissez réduire environ 5 minutes. Remettez le poulet et son jus dans la cocotte, puis laissez mijoter 5 minutes avant d'ajouter le riz.

Le mélange doit rester humide, mais pas ressembler à une soupe. Cette réduction donne du goût et évite de partir avec trop de liquide avant l'ajout du riz.

### 3. Cuire le riz dans la sauce

Versez le riz égoutté et mélangez doucement pendant une minute pour enrober les grains. Ajoutez **d'abord 500 ml d'eau chaude**. Le liquide, additionné à la sauce, doit arriver approximativement au niveau du riz et des morceaux de poulet, sans les noyer. Portez à léger frémissement.

Couvrez, baissez à feu doux et laissez cuire **15 à 20 minutes**, en suivant aussi le temps indiqué sur le paquet de riz. Évitez de remuer continuellement: cela casse les grains et favorise une texture pâteuse. Si le fond devient sec alors que le riz est encore ferme, ajoutez un peu d'eau chaude, par petites quantités, jusqu'à ce que les grains soient tendres.

Le riz doit être tendre et le poulet **cuit à cœur**. Pour contrôler le poulet avec fiabilité, mesurez **au moins 74 °C au centre des plus gros morceaux** avec un thermomètre de cuisine: c'est la [température recommandée pour la volaille par le gouvernement du Québec](https://www.quebec.ca/sante/alimentation/salubrite-aliments-prevention-risques/salubrite-aliments-domicile/preparation-aliments-cuisson-securitaires/cuisson-temperatures-internes). Si le riz est prêt avant le poulet, terminez la cuisson de la viande séparément à la poêle pour éviter de trop cuire les grains.

### 4. Laisser reposer avant de servir

Coupez le feu. Gardez la cocotte couverte 10 minutes, puis aérez délicatement le riz à la fourchette. Retirez le bâton de cannelle et tous les clous de girofle avant de servir, surtout aux enfants. Chacun peut ajouter du piment dans son assiette: il n'est pas nécessaire de pimenter toute la marmite.

## Cuisiner avec les enfants

Avant de sortir le poulet cru, les enfants peuvent peser le riz, mesurer les épices et disposer les ingrédients. Réservez aux adultes le découpage de la viande, la manipulation de la cocotte chaude et les contrôles de cuisson.

## Si le riz est trop sec ou trop mou

**Le riz est encore dur, mais il n'y a presque plus de liquide:** versez quelques cuillères d'eau très chaude, couvrez et prolongez la cuisson de quelques minutes à feu doux. Vérifiez de nouveau avant d'ajouter davantage d'eau.

**Le riz est tendre, mais il reste trop de sauce:** retirez le couvercle pour laisser évaporer brièvement à feu très doux, sans remuer sans cesse. Si les grains sont déjà trop cuits, prolonger la cuisson ne les rendra pas fermes: la prochaine fois, réduisez légèrement le liquide ou le temps.

**Le fond accroche:** baissez le feu immédiatement. Un récipient à fond épais, un couvercle ajusté et un feu doux font une réelle différence. N'essayez pas de gratter une couche brûlée pour la mélanger au reste.

## Garder les restes sans prendre de risque

Le pilao associe du riz cuit et du poulet: évitez de laisser la cocotte plusieurs heures sur la table. Répartissez les restes dans de petits récipients propres, laissez-les tiédir brièvement et placez-les au réfrigérateur **dans les deux heures maximum après cuisson**, entre 0 et 4 °C. Cette règle est rappelée par l'[ANSES dans ses conseils d'hygiène en cuisine](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene).

Soyez particulièrement attentif au riz: l'[ANSES explique que *Bacillus cereus* peut se multiplier dans les féculents cuits laissés à température ambiante](https://www.anses.fr/fr/article/qu-est-ce-que-bacillus-cereus-et-comment-s-en-premunir), et que certaines toxines résistent au réchauffage. Consommez les portions réfrigérées rapidement, de préférence dès le lendemain, et réchauffez-les bien à cœur. Un pilao oublié toute une nuit hors du réfrigérateur doit être jeté, même s'il sent bon.

Pour prolonger cette découverte culinaire, retrouvez notre article sur [les ateliers de cuisine mahoraise en famille à Chiconi](https://www.fam-space.fr/articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/), dont la disponibilité reste à confirmer auprès de l'organisatrice.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/jardin-d-imany-a-mayotte-demi-journee-ou-journee-complete-avec-des-enfants/ | Jardin d'Imany à Mayotte: demi-journée ou journée complète avec des enfants ? | activites | Combani, Mayotte, Mayotte
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/activites/lac-dziani-en-famille-une-balade-autour-d-un-cratere-a-mayotte/ | Lac Dziani en famille: une balade autour d’un cratère à Mayotte | activites | Dzaoudzi-Labattoir, Mayotte, Mayotte
- /articles/bons-plans/n-gouja-en-famille-profiter-de-la-plage-a-petit-budget/ | N’Gouja en famille: profiter de la plage à petit budget | bons-plans | Kani-Kéli, Mayotte, Mayotte
- /articles/maison/saison-des-pluies-a-mayotte-preparer-sa-maison-en-famille/ | Saison des pluies à Mayotte: préparer sa maison en famille | maison | Mayotte, Mayotte
- /articles/vie-pratique/a-mayotte-passer-de-petite-terre-a-grande-terre-en-famille/ | À Mayotte, passer de Petite-Terre à Grande-Terre en famille | vie-pratique | Mayotte, Mayotte
- /articles/vie-pratique/per-de-coconi-en-famille-jardin-ecomusee-et-marche-paysan/ | PER de Coconi en famille: jardin, écomusée et marché paysan | vie-pratique | Ouangani, Mayotte, Mayotte
- /articles/parentalite/a-pamandzi-decouvrir-le-laep-avec-son-jeune-enfant/ | À Pamandzi, découvrir le LAEP avec son jeune enfant | parentalite | Pamandzi, Mayotte, Mayotte
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/voyages/petite-terre-en-famille-le-lac-dziani-moya-et-dzaoudzi-en-une-journee/ | Petite-Terre en famille: le lac Dziani, Moya et Dzaoudzi en une journée | voyages | Mayotte, Mayotte
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/ | À Chiconi, découvrir la cuisine mahoraise en famille | cuisine | Chiconi, Mayotte, Mayotte
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/cuisine/confiserie-du-tech-a-cabestany-en-famille-voir-naitre-rousquilles-tourons-et-chocolats/ | Confiserie du Tech à Cabestany en famille: voir naître rousquilles, tourons et chocolats | cuisine | Cabestany, Pyrénées-Orientales, Occitanie
- /articles/cuisine/atelier-chocolat-a-arras-en-famille-deguster-ou-fabriquer-sa-tablette-aux-douceurs-de-louis/ | Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ? | cuisine | Arras, Pas-de-Calais, Hauts-de-France
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/cuisine/croustade-gasconne-aux-pommes-une-recette-familiale-sans-alcool/ | Croustade gasconne aux pommes: une recette familiale sans alcool | cuisine | Gers, Occitanie
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
