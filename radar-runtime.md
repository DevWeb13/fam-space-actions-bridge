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
  src: /images/articles/2026/11/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton.webp
  alt: Kig ha farz du Léon servi avec farz noir émietté et farz blanc tranché
sources:
  - title: Office de tourisme Baie de Morlaix - Osez le kig ha farz
    url: https://www.baiedemorlaix.bzh/fr/s-inspirer/osez-le-kig-ha-farz/
  - title: Domaine Le Puits de Jeanne - Kig ha farz d'Alain Scarella
    url: https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/
  - title: Anses - En cuisine, le meilleur ingrédient, c'est l'hygiène
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: Anses - Qu'est-ce que la listériose et comment s'en prémunir ?
    url: https://www.anses.fr/fr/article/quest-ce-que-la-listeriose-et-comment-sen-premunir
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Améliorer la recette existante du kig ha farz du nord Finistère, sans changer de méthode principale.

## Pourquoi cette mission
Premier candidat rapidDrop du snapshot. Les recherches portent sur la recette du Finistère nord. La cause de la baisse reste inconnue. Lacunes indépendantes vérifiées: la liste des ingrédients omet le litre de bouillon nécessaire au farz noir, et le texte ne donne pas les adresses de vente des sacs à farz pourtant indiquées par l'office de tourisme. La technique traditionnelle de brujunage est également documentée par le restaurateur mais peu expliquée dans l'article.

## Décision du lecteur
Préparer une liste de courses complète, adapter les quantités à sa tablée et réussir les deux farz sans improviser le matériel ni les horaires.

## Faits à traiter
Préciser que le litre de bouillon du farz noir est prélevé dans les 4 à 5 litres initiaux; proposer des quantités proportionnelles pour une demi-recette en les identifiant comme adaptation, sans diviser automatiquement les temps de cuisson. Ajouter un repère horaire cohérent pour un déjeuner, expliquer le brujunage après refroidissement suffisant, et signaler les pistes locales d'achat de sacs alimentaires (disponibilité à vérifier). Préserver les ingrédients et la méthode Morlaix, les variantes distinctes, le lipig, la sécurité des enfants, les allergènes, la conservation et les crédits photographiques. Ne pas inventer de quantité traditionnelle de beurre ou d'échalotes non précisée par la source.

## Sources de départ
- https://www.baiedemorlaix.bzh/sinspirer/les-100-baie-de-morlaix/gastronomie-baie-de-morlaix/kig-ha-farz/
- https://lepuitsdejeanne.bzh/recettes/kig-ha-farz/
- Sources Anses déjà présentes, à revérifier pour la conservation et l'hygiène.

## Affiliation
Aucune offre naturelle parmi les partenaires autorisés; ne pas transformer une recette domestique en séjour touristique.

## Continuations internes
Éventuellement une autre recette familiale régionale du catalogue si le lien apporte une idée de repas, sans développer son contenu.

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

- /articles/voyages/nigloween-2026-en-famille-billets-hotel-et-organisation-du-sejour/ | Nigloween 2026 en famille: billets, hôtel et organisation du séjour | voyages | Dolancourt, Aube, Grand Est
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/galette-aux-pommes-de-terre-du-berry-une-recette-a-faire-en-famille/ | Galette aux pommes de terre du Berry: une recette à faire en famille | cuisine | Bourges, Cher, Centre-Val de Loire
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/ | Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir? | cuisine | Vannes, Morbihan, Bretagne
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-en-meurthe-et-moselle-producteurs-paniers-et-idees-de-repas/ | Cuisiner local en Meurthe-et-Moselle: producteurs, paniers et idées de repas | cuisine | Meurthe-et-Moselle, Grand Est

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
