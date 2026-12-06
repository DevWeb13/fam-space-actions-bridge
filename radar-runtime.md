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
title: "Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes"
subtitle: Les quantités des deux farz, les sacs de cuisson et les horaires pour réussir ce repas du Léon
summary: Liste de courses pour 4 à 5 ou 8 à 10 personnes, cuisson du farz noir et blanc, lipig et conseils pour préparer le kig ha farz breton en famille.
slug: kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton
status: published
publishedAt: 2026-11-22T13:57:17+01:00
updatedAt: null
category: cuisine
readingTime: 5
location:
  city: ""
  department: Finistère
  region: Bretagne
topic:
  key: cuisine|finistere|kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton|2026
  keywords:
    - kig ha farz recette
    - kig ha farz en famille
    - farz noir et farz blanc
    - lipig breton
image:
  src: /images/articles/2026/11/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton.webp
  alt: Kig ha farz du Léon servi avec farz noir émietté et farz blanc tranché
sources:
  - title: Office de tourisme Baie de Morlaix - Osez le kig ha farz
    url: https://www.baiedemorlaix.bzh/sinspirer/les-100-baie-de-morlaix/gastronomie-baie-de-morlaix/kig-ha-farz/
  - title: Domaine Le Puits de Jeanne - Kig ha farz d'Alain Scarella
    url: https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/
  - title: Anses - En cuisine, le meilleur ingrédient, c'est l'hygiène
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: Anses - Qu'est-ce que la listériose et comment s'en prémunir ?
    url: https://www.anses.fr/fr/article/quest-ce-que-la-listeriose-et-comment-sen-premunir
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/index.md
  targetSha: 4a72db209a39fe9a274f4714299650065dfb97c3
  targetUrl: /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/
  decision: Réussir le kig ha farz traditionnel du Léon en choisissant les bonnes quantités, en préparant les sacs à farz avant la cuisson et en organisant le repas selon le nombre de convives.
  affiliationPotential: Aucune affiliation naturelle pour cette recette à domicile.
  gsc:
    retrievedAt: 2026-12-06T09:42:36.910Z
    dataThrough: 2026-12-04
    signal: uncertain
    basis: "Visibilité récente : 67 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-26
    peakEnd: 2026-11-28
    recentStart: 2026-12-02
    recentEnd: 2026-12-04
    peakImpressions: 67
    recentImpressions: 11
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - recette kig ha farz finistère nord
      - kick a farce
      - recette kig a farz finistere
      - recette kig ha farz finistère
---

<!-- article-image-credit -->
*Photo: [Jlandres](https://commons.wikimedia.org/wiki/File:Kig_ha_farz_du_l%C3%A9on.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Originaire du Léon, dans le nord du Finistère, le kig ha farz signifie « viande et farce » en breton. Ce repas ressemble à un pot-au-feu, accompagné de deux préparations de farine cuites dans des sacs de toile et d'une sauce au beurre et aux échalotes, le *lipig*.

Pour réussir les deux farz sans improviser, prévoyez le matériel avant les courses et environ **4 h 30 de cuisson**, hors préparation. Les recettes varient selon les familles: celle qui suit reprend la méthode de l'[office de tourisme de la baie de Morlaix](https://www.baiedemorlaix.bzh/sinspirer/les-100-baie-de-morlaix/gastronomie-baie-de-morlaix/kig-ha-farz/).

## Les ingrédients pour 8 à 10 personnes

<!-- article-image-body:01 -->

![Farine de sarrasin utilisée pour préparer le farz noir](/images/articles/2026/11/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton-body-01.webp)

*Photo: [François Nguyen](https://commons.wikimedia.org/wiki/File:Buckwheat_flour_(1).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

- **Viandes:** 1,5 kg de bœuf à pot-au-feu (gîte ou macreuse), 700 g de lard frais et un jarret de porc.
- **Légumes:** 8 carottes, 8 navets, 4 poireaux, 2 oignons, 1 chou frisé et éventuellement 2 branches de céleri.
- **Bouillon:** 4 à 5 litres d'eau, bouquet garni, poivre et sel selon les viandes.
- **Farz noir:** 400 g de farine de sarrasin, 2 œufs, beurre salé et 1 litre de bouillon prélevé dans le faitout (pas un litre supplémentaire).
- **Farz blanc:** 500 g de farine de froment, 4 œufs, 1 litre de lait, sel et sucre facultatif.
- **Lipig:** beurre, échalotes et une ou deux louches du bouillon. Prévoyez aussi du beurre pour terminer le chou.

### Adapter la recette pour 4 à 5 personnes

Voici une demi-recette proportionnelle, proposée pour une petite tablée et non comme une seconde recette traditionnelle:

- 750 g de bœuf, 350 g de lard frais et un demi-jarret ou un petit jarret selon sa taille.
- 4 carottes, 4 navets, 2 poireaux, 1 oignon, un demi-chou et éventuellement 1 branche de céleri.
- 2 à 2,5 litres d'eau comme point de départ, aromates et assaisonnement.
- Farz noir: 200 g de sarrasin, 1 œuf, beurre salé et 50 cl de bouillon prélevé dans la marmite.
- Farz blanc: 250 g de froment, 2 œufs, 50 cl de lait, sel et éventuellement sucre.
- Beurre et échalotes pour le lipig, avec du bouillon selon la consistance souhaitée; beurre pour le chou.

Adaptez le volume d'eau à votre faitout pour que les ingrédients et les sacs restent suffisamment immergés. Ne divisez pas automatiquement les durées de cuisson par deux: la taille des morceaux de viande et des sacs compte davantage que le nombre de convives.

Le froment contient du gluten; les deux farz contiennent des œufs et les préparations au lait ou au beurre contiennent des protéines de lait. Vérifiez aussi les risques de contact croisé entre les farines en cas d'allergie ou de maladie cœliaque.

## Où trouver les sacs à farz ?

L'office de tourisme indique la boucherie Chez Sylvain à Carantec et les boutiques À L'Aise Breizh comme pistes d'achat. Renseignez-vous sur leur stock avant de vous déplacer.

Prévoyez deux sacs de toile conçus pour la cuisson alimentaire, de la ficelle de cuisine, une pince solide et un faitout assez grand pour accueillir viandes, légumes et sacs. Évitez les sacs plastiques ordinaires et les tissus dont l'aptitude à la cuisson n'est pas garantie. Suivez les instructions d'entretien du fabricant avant la première utilisation.

## Préparer le kig ha farz pour un déjeuner à 13 heures

La veille, réunissez les ingrédients et vérifiez la capacité du faitout. Voici un horaire indicatif pour la méthode de Morlaix, avec une marge pour le service.

1. **Vers 7 h 30:** épluchez les légumes et mettez-les dans l'eau avec les aromates, sauf le chou. Lorsque le bouillon frémit, ajoutez le bœuf et le jarret. Prévoyez de démarrer leur cuisson vers 8 h.
2. **Pendant les 2 h 30 de cuisson:** blanchissez le chou séparément pendant 5 à 6 minutes, égouttez-le et réservez-le pour le terminer au beurre. Prélevez le bouillon nécessaire au farz noir, faites-y fondre le beurre puis laissez tiédir avant de mélanger avec le sarrasin et les œufs. Dans un autre récipient, préparez le farz blanc avec le froment, les œufs, le lait, le sel et éventuellement le sucre.
3. **Vers 10 h 30:** versez chaque pâte dans son propre sac, sans le remplir à ras bord, puis nouez-le solidement. Immergez les deux sacs et maintenez un léger bouillonnement pendant deux heures.
4. **Vers 11 h 30:** ajoutez le lard frais à la marmite.
5. **Vers 12 h 30:** préparez le lipig en faisant revenir les échalotes au beurre puis en ajoutant du bouillon. Terminez le chou au beurre, retirez les sacs avec la pince et vérifiez la cuisson des viandes et des farz avant de servir.

Si la mise en température prend plus de temps, décalez le repas plutôt que de raccourcir la cuisson. Pour déjeuner à midi, avancez le départ d'une heure.

La [recette du Puits de Jeanne](https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/) constitue une variante distincte: ses proportions de pâte diffèrent, certaines viandes cuisent séparément et son lipig comporte de la crème. Suivez une méthode complète plutôt que de mélanger leurs proportions et horaires.

## Brujuner le farz noir et servir le repas

Le farz noir se présente traditionnellement en miettes. Le Puits de Jeanne décrit le *brujunage*: une fois le sac retiré de la marmite et suffisamment refroidi pour être manipulé sans brûlure, roulez-le et malaxez-le doucement, encore fermé, pour fragmenter son contenu. Ouvrez ensuite le sac et versez les miettes dans un plat. Si nécessaire, finissez de les séparer à la fourchette. Le farz blanc, lui, se découpe en tranches.

Servez éventuellement un bol de bouillon en entrée, puis les viandes et les légumes, les deux farz et le lipig à part. Pour les jeunes enfants, choisissez des légumes tendres, de petites portions et des morceaux de viande adaptés, sans os. Goûtez avant de resaler, particulièrement avec du porc salé. Ce plat complet ne nécessite pas d'autre accompagnement.

## Faire participer les enfants en sécurité

Les enfants peuvent trier les légumes lavés, mélanger les ingrédients froids sous surveillance et mettre la table. Réservez aux adultes les viandes crues, la découpe, le faitout, les sacs chauds et la sauce.

Lavez les mains au savon et utilisez des ustensiles distincts pour le cru et le cuit, ou nettoyez-les soigneusement entre les deux. Éloignez les enfants de la vapeur et ne leur faites pas goûter les pâtes crues contenant des œufs. L'[Anses recommande](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene) notamment une cuisson complète des aliments d'origine animale pour les jeunes enfants et les autres personnes sensibles.

## Conserver et réutiliser les restes

Répartissez rapidement viandes, bouillon, légumes et farz dans de petits récipients peu profonds plutôt que de laisser refroidir toute la marmite. Placez-les au réfrigérateur entre 0 et 4 °C dès qu'ils ne sont plus chauds, au maximum deux heures après la cuisson.

Consommez-les en moins de trois jours ou congelez rapidement les portions destinées à plus tard. Pour les restes servis chauds, l'[Anses conseille une température à cœur supérieure à 70 °C](https://www.anses.fr/fr/article/quest-ce-que-la-listeriose-et-comment-sen-premunir), notamment pour prévenir la listériose.

Le lendemain, le bouillon et les légumes peuvent devenir une soupe, tandis que les viandes se réchauffent dans un peu de bouillon et que les farz se servent en petites portions.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/index.md

---
title: "Kig ha farz en famille: recette et organisation d'un repas breton"
subtitle: Deux farz, une grande marmite et un déroulé pour cuisiner sans improviser
summary: Ingrédients, cuisson des farz noir et blanc, lipig et conseils pour préparer le kig ha farz du Finistère avec les enfants.
slug: kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton
status: published
publishedAt: 2026-11-22T13:57:17+01:00
updatedAt: null
category: cuisine
readingTime: 5
location:
  city: ""
  department: Finistère
  region: Bretagne
topic:
  key: cuisine|finistere|kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton|2026
  keywords:
    - kig ha farz recette
    - kig ha farz en famille
    - farz noir et farz blanc
    - lipig breton
image:
  src: "/images/articles/2026/11/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton.webp"
  alt: "Kig ha farz du Léon servi avec farz noir émietté et farz blanc tranché"
sources:
  - title: Office de tourisme Baie de Morlaix - Osez le kig ha farz
    url: https://www.baiedemorlaix.bzh/fr/s-inspirer/osez-le-kig-ha-farz/
  - title: Domaine Le Puits de Jeanne - Kig ha farz d'Alain Scarella
    url: https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/
  - title: Anses - En cuisine, le meilleur ingrédient, c'est l'hygiène
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: Anses - Qu'est-ce que la listériose et comment s'en prémunir ?
    url: https://www.anses.fr/fr/article/quest-ce-que-la-listeriose-et-comment-sen-premunir
---
<!-- article-image-credit -->
*Photo: [Jlandres](https://commons.wikimedia.org/wiki/File:Kig_ha_farz_du_l%C3%A9on.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Originaire du Léon, dans le nord du Finistère, le kig ha farz signifie « viande et farce » en breton. Ce grand plat familial ressemble à un pot-au-feu accompagné de deux préparations de farine, cuites dans des sacs de toile, et d'une sauce au beurre et aux échalotes appelée *lipig*. Comptez plusieurs heures de cuisson: c'est un repas à préparer tranquillement pour une grande tablée.

Il existe de nombreuses variantes familiales. Pour éviter de mélanger des méthodes incompatibles, le déroulé ci-dessous suit principalement la [recette de l'office de tourisme de la baie de Morlaix](https://www.baiedemorlaix.bzh/fr/s-inspirer/osez-le-kig-ha-farz/).

## Les ingrédients pour 8 à 10 personnes

<!-- article-image-body:01 -->

![Farine de sarrasin utilisée pour préparer le farz noir](/images/articles/2026/11/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton-body-01.webp)

*Photo: [François Nguyen](https://commons.wikimedia.org/wiki/File:Buckwheat_flour_(1).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

- **Viandes:** environ 1,5 kg de bœuf à pot-au-feu (gîte ou macreuse), 700 g de lard frais et un jarret de porc.
- **Légumes:** 8 carottes, 8 navets, 4 poireaux, 2 oignons, 1 chou frisé et, éventuellement, 2 branches de céleri.
- **Bouillon:** 4 à 5 litres d'eau, bouquet garni, poivre et sel à ajuster selon les viandes.
- **Farz noir:** 400 g de farine de sarrasin, 2 œufs et un morceau de beurre salé.
- **Farz blanc:** 500 g de farine de froment, 4 œufs, 1 litre de lait, sel et éventuellement un peu de sucre.
- **Lipig:** beurre, échalotes et une ou deux louches de bouillon.

Il faut également un très grand faitout, deux sacs à farz adaptés à la cuisson alimentaire, de la ficelle de cuisson et une pince solide. N'utilisez ni sac plastique ordinaire ni toile dont la résistance à l'eau bouillante n'est pas garantie.

Le farz blanc contient du blé et du lait; les deux préparations contiennent des œufs. Le beurre apporte aussi du lait. Vérifiez ces ingrédients en cas d'allergie.

## Préparer le kig ha farz sans courir toute la matinée

**La veille:** rassemblez les ingrédients et vérifiez que les sacs peuvent être immergés dans le faitout sans manquer de place.

**En début de matinée:** épluchez les légumes. Versez 4 à 5 litres d'eau dans le faitout avec les légumes, sauf le chou, et les aromates. Ajoutez le jarret et le bœuf lorsque l'eau frémit. Laissez cuire environ **2 h 30** à petit frémissement. Faites blanchir le chou séparément pendant 5 à 6 minutes; il sera terminé au beurre avant le service.

**Pendant cette première cuisson:** préparez les deux farz dans des récipients séparés. Pour le farz noir, faites fondre le beurre dans environ un litre de bouillon prélevé dans le faitout, puis incorporez la farine de sarrasin et les œufs. Pour le farz blanc, mélangez farine de froment, œufs, lait, sel et éventuellement sucre. Gardez les préparations distinctes.

**Deux heures avant le service:** un adulte verse les pâtes dans les sacs prévus pour la cuisson et les ferme solidement, en laissant de la place pour leur expansion. Plongez-les dans le bouillon maintenu à petite ébullition pendant **2 heures**. Ajoutez le lard après la première heure de cuisson des farz, conformément à la version de Morlaix.

**Juste avant le repas:** faites revenir doucement les échalotes dans le beurre, puis ajoutez une ou deux louches de bouillon pour préparer le lipig. Terminez la cuisson du chou au beurre. Sortez les sacs avec précaution, laissez-les refroidir assez pour les manipuler sans vous brûler, puis coupez le farz blanc en tranches et émiettez le farz noir si vous le souhaitez. Assurez-vous que les viandes sont bien cuites.

Cette méthode demande environ **4 h 30 de cuisson**, hors préparation. Pour un repas à midi, commencez donc très tôt; un déjeuner en début d'après-midi est plus confortable. La [recette du Puits de Jeanne](https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/) propose une autre organisation, avec certaines viandes cuites séparément. Si vous la choisissez, suivez son déroulé complet plutôt que de combiner les deux.

## Faire participer les enfants en sécurité

Les enfants peuvent compter et trier les légumes lavés, mélanger les ingrédients froids sous surveillance et dresser la table. Un adulte doit se charger de la manipulation des viandes crues, du bouillon, des sacs brûlants, de la découpe et du lipig chaud.

Lavez-vous les mains après avoir touché la viande crue et nettoyez les ustensiles avant de les réutiliser pour des aliments cuits. L'[Anses rappelle ces précautions](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene) pour éviter les contaminations croisées. Gardez les plus jeunes éloignés du faitout et de la vapeur.

## Comment servir ce plat breton ?

Vous pouvez proposer une tasse de bouillon en entrée, puis disposer viandes et légumes sur un plat, les deux farz sur un autre et le lipig à part. Le farz noir s'émiette traditionnellement, tandis que le blanc se coupe en tranches.

Pour les jeunes enfants, servez de petites portions, des légumes tendres et de la viande coupée en morceaux adaptés. Goûtez le bouillon avant de saler, surtout si vous utilisez du porc déjà salé. Le plat étant copieux, il n'a pas besoin d'accompagnement supplémentaire.

## Conserver et réutiliser les restes

Ne laissez pas refroidir toute la marmite pendant des heures. Répartissez rapidement le bouillon, les viandes, les légumes et les farz dans des récipients peu profonds. Selon l'[Anses](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene), les plats doivent être placés au réfrigérateur dès qu'ils ne sont plus chauds, sans dépasser deux heures d'attente, à une température de 0 à 4 °C.

Consommez les restes rapidement, idéalement sous trois jours, et réchauffez soigneusement les portions servies chaudes. La [prévention de la listériose](https://www.anses.fr/fr/article/quest-ce-que-la-listeriose-et-comment-sen-premunir) est particulièrement importante pour les personnes vulnérables. Vous pouvez aussi congeler rapidement des portions.

Le lendemain, utilisez le bouillon et les légumes pour une soupe, réchauffez les viandes dans un peu de bouillon et servez le farz en petites portions.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/sorties/chateau-de-kerjean-avec-des-enfants-combien-de-temps-prevoir-et-quel-billet-choisir/ | Château de Kerjean avec des enfants: combien de temps prévoir et quel billet choisir? | sorties | Saint-Vougay, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/bons-plans/pass-domaines-et-musees-du-finistere-90-ou-pass-decouverte-lequel-choisir/ | Pass Domaines et Musées du Finistère: 90 € ou Pass Découverte, lequel choisir? | bons-plans | Quimper, Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/festival-place-aux-momes-roscoff-2026-famille/ | Festival Place aux Mômes 2026 à Roscoff: quatre spectacles gratuits en famille en août | evenements | Roscoff, Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/voyages/ile-de-batz-avec-des-enfants-dormir-sur-l-ile-ou-rester-a-roscoff/ | Île de Batz avec des enfants: dormir sur l'île ou rester à Roscoff? | voyages | Île-de-Batz, Finistère, Bretagne
- /articles/parentalite/premier-week-end-a-brest-avec-un-bebe-ou-dormir-et-quoi-faire/ | Brest avec un bébé: Océanopolis, téléphérique et séjour sans voiture | parentalite | Brest, Finistère, Bretagne
- /articles/voyages/crozon-morgat-en-famille-ou-dormir-pour-profiter-des-plages-sans-multiplier-les-trajets/ | Crozon-Morgat en famille: où dormir pour profiter des plages sans multiplier les trajets | voyages | Crozon, Finistère, Bretagne
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- refresh | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-12-01T15:27:55.115Z
- refresh | /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | 2026-11-29T01:34:26.833Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
