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
title: "Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens"
subtitle: Jambon, champignons et crème fraîche, avec une préparation facile à répartir sur deux temps
summary: "Préparez huit ficelles picardes pour quatre personnes: ingrédients, duxelles sans eau, gratinage et astuces pour cuisiner avec les enfants."
slug: ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens
status: published
publishedAt: 2026-11-23T02:02:17+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Amiens
  department: Somme
  region: Hauts-de-France
topic:
  key: cuisine|amiens|ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens|2026
  keywords:
    - ficelle picarde recette
    - ficelle picarde familiale
    - crêpes jambon champignons gratinées
image:
  src: /images/articles/2026/11/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens.webp
  alt: Ficelles picardes, crêpes garnies de jambon et de champignons, servies dans un plat
sources:
  - title: Conseil départemental de l'Aisne - La ficelle picarde
    url: https://aisne.com/territoire/terre-gourmande/ficelle-picarde
  - title: Office de tourisme du Pays du Coquelicot - Ficelle picarde
    url: https://www.coquelicot-tourisme.com/mon-sejour/se-regaler/nos-specialites/ficelle-picarde
  - title: Anses - En cuisine, le meilleur ingrédient, c'est l'hygiène
    url: https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene
  - title: Anses - Bonnes pratiques de conservation et de réchauffage
    url: https://www.anses.fr/fr/actualite/eviter-toxi-infections-alimentaires-confinement-bonnes-pratiques
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/index.md
  targetSha: 76124ae3320b18ccc18915bfb8db68ad161c70f7
  targetUrl: /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/
  decision: Préparer huit ficelles picardes pour un repas familial, éventuellement en avance, sans détremper les crêpes ni conserver dangereusement les portions au jambon et à la crème.
  affiliationPotential: Aucune affiliation naturelle pour cette recette familiale.
  gsc:
    retrievedAt: 2026-12-12T07:29:17.554Z
    dataThrough: 2026-12-09
    signal: coverage_loss
    basis: "Visibilité récente : 91 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.123), sans recul de classement comparable établi."
    peakStart: 2026-11-27
    peakEnd: 2026-11-29
    recentStart: 2026-12-07
    recentEnd: 2026-12-09
    peakImpressions: 91
    recentImpressions: 11
    commonQueries: 1
    positionDelta: 0.702
    impressionRatio: 0.123
    focusQueries:
      - ficelle picarde amiens
      - ficelle picarde
      - crepe ficelle picarde
      - ficelle picarde en plat principal
      - meilleure ficelle picarde amiens
---

<!-- article-image-credit -->
*Photo: [Bycro](https://commons.wikimedia.org/wiki/File:Ficelle_picarde_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

La ficelle picarde est une spécialité d'Amiens, dans la Somme: une crêpe fine garnie de jambon, de champignons et d'échalotes, roulée puis gratinée avec de la crème fraîche et du fromage. Elle se sert en entrée ou, accompagnée d'une salade, en plat familial. Pour obtenir une garniture savoureuse sans détremper les crêpes, le plus important est de bien faire évaporer l'eau des champignons.

## Une spécialité picarde à la crème fraîche

La garniture caractéristique est une **duxelles**: des champignons et des échalotes finement hachés, puis cuits jusqu'à réduction de leur humidité. Le [Conseil départemental de l'Aisne](https://aisne.com/territoire/terre-gourmande/ficelle-picarde) attribue sa création au chef amiénois Marcel Lefèvre dans les années 1950.

La recette traditionnelle présentée par le Département utilise de la crème fraîche et non de la béchamel, ainsi qu'un peu de vin blanc. Nous retenons ici une variante familiale sans vin.

## Ingrédients pour quatre personnes

Cette recette donne **huit ficelles**, soit deux par personne en plat principal. Pour une entrée, une ficelle peut suffire.

**Pour huit crêpes fines:**
- 150 g de farine
- 3 œufs
- 50 cl de lait
- Une pincée de sel
- Un peu de beurre pour la poêle

**Pour la garniture et le gratin:**
- 4 grandes tranches de jambon blanc, coupées en deux
- 500 g de champignons de Paris
- 2 à 3 échalotes
- 25 g de beurre, plus un peu pour le plat
- 25 cl de crème fraîche épaisse
- 75 à 100 g d'emmental râpé
- Poivre et un peu de sel

Prévoyez **environ 1 h 15 à 1 h 30**, repos de la pâte et gratinage compris. Les crêpes et la duxelles peuvent être préparées à l'avance.

## Préparation en cinq étapes

<!-- article-image-body:01 -->

![Duxelles de champignons hachés et revenus, avant la garniture des crêpes](/images/articles/2026/11/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens-body-01.webp)

*Photo: [Jerry Pank](https://commons.wikimedia.org/wiki/File:Duxelles.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

### 1. Préparer la pâte à crêpes

Mélangez la farine et le sel. Ajoutez les œufs, puis versez progressivement le lait en fouettant pour éviter les grumeaux. Laissez reposer environ 20 minutes. Si la pâte semble trop épaisse, détendez-la avec un peu de lait.

### 2. Faire réduire les champignons

Hachez finement les échalotes et les champignons. Faites fondre le beurre dans une grande poêle et laissez les échalotes s'attendrir à feu doux. Ajoutez les champignons et poursuivez la cuisson en remuant.

Les champignons vont d'abord rendre de l'eau. Continuez la cuisson jusqu'à ce que **le liquide visible ait disparu**. Selon la poêle et la quantité, comptez environ 15 à 25 minutes. Poivrez, salez légèrement, puis incorporez deux cuillères à soupe de crème hors du feu. Laissez tiédir.

Une duxelles trop humide ramollirait les crêpes et laisserait du jus au fond du plat.

### 3. Cuire les crêpes

Chauffez une poêle légèrement beurrée. Versez une petite louche de pâte, étalez-la finement et faites cuire chaque crêpe des deux côtés. Empilez-les sur une assiette. Elles n'ont pas besoin d'être très dorées puisqu'elles passeront ensuite au four.

### 4. Garnir et rouler

Préchauffez le four à **200 °C**. Placez une demi-tranche de jambon sur chaque crêpe, répartissez la duxelles en huit portions et roulez sans trop serrer. Disposez les ficelles dans un plat beurré, fermeture vers le bas.

Répartissez le reste de crème sur les rouleaux et saupoudrez de fromage râpé.

### 5. Gratiner

Enfournez **10 à 15 minutes environ**, jusqu'à ce que la crème frémisse et que le dessus soit légèrement doré. Vérifiez que les ficelles sont bien chaudes à cœur, surtout si le plat sort du réfrigérateur. Servez avec une salade verte.

L'[office de tourisme du Pays du Coquelicot](https://www.coquelicot-tourisme.com/mon-sejour/se-regaler/nos-specialites/ficelle-picarde) présente une variante à la béchamel et rappelle l'importance de faire évaporer l'eau des champignons.

## Cuisiner avec les enfants

Un adulte garde la main sur les couteaux, la poêle et le four. Une fois les crêpes et la duxelles tiédies, les enfants peuvent poser le jambon, répartir la garniture à la cuillère, rouler les ficelles et ajouter le fromage.

## Préparer les ficelles à l'avance et conserver les restes

Pour le dîner, préparez les crêpes et la duxelles plus tôt dans la journée. Faites-les refroidir séparément, en répartissant la garniture dans de petits récipients si nécessaire. Rangez-les couverts au réfrigérateur dès qu'ils ne sont plus chauds, sans dépasser deux heures après cuisson. L'[Anses recommande une température de 0 à 4 °C](https://www.anses.fr/fr/content/en-cuisine-le-meilleur-ingredient-c-est-l-hygiene).

Vous pouvez également monter le plat avec les ingrédients refroidis, le couvrir et le garder au frais jusqu'au gratinage. Un plat sortant du réfrigérateur peut demander davantage de temps au four.

Après le repas, réfrigérez les portions restantes dans les mêmes conditions. Selon les [recommandations de l'Anses sur les plats maison](https://www.anses.fr/fr/actualite/eviter-toxi-infections-alimentaires-confinement-bonnes-pratiques), consommez-les dans les trois jours suivant leur préparation, en respectant aussi les dates limites des ingrédients. Pour les jeunes enfants, privilégiez une consommation rapide. Réchauffez uniquement les portions nécessaires dans un plat couvert pour limiter le dessèchement, jusqu'à ce qu'elles soient bien chaudes au centre (70 °C à cœur est un repère utile).

## Adapter la recette

**Les champignons rendent encore de l'eau ?** Prolongez leur cuisson quelques minutes avant de garnir les crêpes. Inutile d'ajouter de la farine pour absorber le liquide.

**Les enfants ont un petit appétit ?** Servez une ficelle avec quelques crudités et réfrigérez rapidement les portions restantes.

**Vous manquez de temps ?** Des crêpes nature non sucrées peuvent dépanner. Choisissez-les assez souples pour être roulées, sans arôme sucré ni vanille.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/index.md

---
title: "Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens"
subtitle: Jambon, champignons et crème fraîche, avec une préparation facile à répartir sur deux temps
summary: "Préparez huit ficelles picardes pour quatre personnes: ingrédients, duxelles sans eau, gratinage et astuces pour cuisiner avec les enfants."
slug: ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens
status: published
publishedAt: 2026-11-23T02:02:17+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Amiens
  department: Somme
  region: Hauts-de-France
topic:
  key: cuisine|amiens|ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens|2026
  keywords:
    - ficelle picarde recette
    - ficelle picarde familiale
    - crêpes jambon champignons gratinées
image:
  src: "/images/articles/2026/11/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens.webp"
  alt: "Ficelles picardes, crêpes garnies de jambon et de champignons, servies dans un plat"
sources:
  - title: "Office de tourisme Baie de Somme Ponthieu Marquenterre: la ficelle picarde"
    url: https://www.baiedesomme-ponthieumarquenterre.fr/specialite-culinaire-picardie.php?data_id=15&dbox_id=76&language=fr&page=1
  - title: "Cuisine à la française: histoire et variantes de la ficelle picarde"
    url: https://cuisinealafrancaise.com/fr/dgal/produits/148-ficelle-picarde.html
  - title: "Office de tourisme du Pays du Coquelicot: recette de ficelle picarde"
    url: https://www.coquelicot-tourisme.com/mon-sejour/se-regaler/nos-specialites/ficelle-picarde
---
<!-- article-image-credit -->
*Photo: [Bycro](https://commons.wikimedia.org/wiki/File:Ficelle_picarde_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

La ficelle picarde est une spécialité d'Amiens, dans la Somme: une crêpe fine garnie de jambon, de champignons et d'échalotes, roulée puis gratinée avec de la crème fraîche et du fromage. Elle se sert en entrée ou, accompagnée d'une salade, en plat familial. Pour obtenir une garniture savoureuse sans détremper les crêpes, le plus important est de bien faire évaporer l'eau des champignons.

## Une spécialité picarde à la crème fraîche

La garniture caractéristique est une **duxelles**: des champignons et des échalotes finement hachés, puis cuits jusqu'à réduction de leur humidité. La recette est née dans les années 1950 à Amiens et attribuée au cuisinier Marcel Lefèvre, selon l'[office de tourisme Baie de Somme Ponthieu Marquenterre](https://www.baiedesomme-ponthieumarquenterre.fr/specialite-culinaire-picardie.php?data_id=15&dbox_id=76&language=fr&page=1).

La crème fraîche fait partie de la recette d'origine. Certaines versions utilisent de la béchamel, mais celle-ci n'était pas présente dans la préparation initiale, comme l'explique [Cuisine à la française](https://cuisinealafrancaise.com/fr/dgal/produits/148-ficelle-picarde.html). Nous retenons ici une version familiale à la crème, sans vin blanc.

## Ingrédients pour quatre personnes

Cette recette donne **huit ficelles**, soit deux par personne en plat principal. Pour une entrée, une ficelle peut suffire.

**Pour huit crêpes fines:**
- 150 g de farine
- 3 œufs
- 50 cl de lait
- Une pincée de sel
- Un peu de beurre pour la poêle

**Pour la garniture et le gratin:**
- 4 grandes tranches de jambon blanc, coupées en deux
- 500 g de champignons de Paris
- 2 à 3 échalotes
- 25 g de beurre, plus un peu pour le plat
- 25 cl de crème fraîche épaisse
- 75 à 100 g d'emmental râpé
- Poivre et un peu de sel

Prévoyez **environ 1 h 15 à 1 h 30**, repos de la pâte et gratinage compris. Les crêpes et la duxelles peuvent être préparées à l'avance.

## Préparation en cinq étapes

<!-- article-image-body:01 -->

![Duxelles de champignons hachés et revenus, avant la garniture des crêpes](/images/articles/2026/11/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens-body-01.webp)

*Photo: [Jerry Pank](https://commons.wikimedia.org/wiki/File:Duxelles.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

### 1. Préparer la pâte à crêpes

Mélangez la farine et le sel. Ajoutez les œufs, puis versez progressivement le lait en fouettant pour éviter les grumeaux. Laissez reposer environ 20 minutes. Si la pâte semble trop épaisse, détendez-la avec un peu de lait.

### 2. Faire réduire les champignons

Hachez finement les échalotes et les champignons. Faites fondre le beurre dans une grande poêle et laissez les échalotes s'attendrir à feu doux. Ajoutez les champignons et poursuivez la cuisson en remuant.

Les champignons vont d'abord rendre de l'eau. Continuez la cuisson jusqu'à ce que **le liquide visible ait disparu**. Selon la poêle et la quantité, comptez environ 15 à 25 minutes. Poivrez, salez légèrement, puis incorporez deux cuillères à soupe de crème hors du feu. Laissez tiédir.

Une duxelles trop humide ramollirait les crêpes et laisserait du jus au fond du plat.

### 3. Cuire les crêpes

Chauffez une poêle légèrement beurrée. Versez une petite louche de pâte, étalez-la finement et faites cuire chaque crêpe des deux côtés. Empilez-les sur une assiette. Elles n'ont pas besoin d'être très dorées puisqu'elles passeront ensuite au four.

### 4. Garnir et rouler

Préchauffez le four à **200 °C**. Placez une demi-tranche de jambon sur chaque crêpe, répartissez la duxelles en huit portions et roulez sans trop serrer. Disposez les ficelles dans un plat beurré, fermeture vers le bas.

Répartissez le reste de crème sur les rouleaux et saupoudrez de fromage râpé.

### 5. Gratiner

Enfournez **10 à 15 minutes environ**, jusqu'à ce que la crème frémisse et que le dessus soit légèrement doré. Vérifiez que les ficelles sont bien chaudes à cœur, surtout si le plat sort du réfrigérateur. Servez avec une salade verte.

L'[office de tourisme du Pays du Coquelicot](https://www.coquelicot-tourisme.com/mon-sejour/se-regaler/nos-specialites/ficelle-picarde) présente une variante à la béchamel et rappelle l'importance de faire évaporer l'eau des champignons.

## Cuisiner avec les enfants

Un adulte garde la main sur les couteaux, la poêle et le four. Une fois les crêpes et la duxelles tiédies, les enfants peuvent poser le jambon, répartir la garniture à la cuillère, rouler les ficelles et ajouter le fromage.

Pour gagner du temps au dîner, préparez les crêpes et les champignons plus tôt, faites-les refroidir rapidement puis placez-les au réfrigérateur dans des récipients fermés. Vous pouvez aussi monter le plat à l'avance et le garder au frais jusqu'à la cuisson. Évitez de laisser les préparations au jambon et à la crème plusieurs heures à température ambiante.

## Adapter la recette

**Les champignons rendent encore de l'eau ?** Prolongez leur cuisson quelques minutes avant de garnir les crêpes. Inutile d'ajouter de la farine pour absorber le liquide.

**Les enfants ont un petit appétit ?** Servez une ficelle avec quelques crudités et réfrigérez rapidement les portions restantes.

**Vous manquez de temps ?** Des crêpes nature non sucrées peuvent dépanner. Choisissez-les assez souples pour être roulées, sans arôme sucré ni vanille.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/sorties/ete-amiens-parc-saint-pierre-2026-famille/ | Un été à Amiens 2026 au parc Saint-Pierre: activités gratuites en famille | sorties | Amiens, Somme, Hauts-de-France
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/evenements/sortie-champignons-a-versigny-faut-il-reserver-avec-des-enfants/ | Sortie champignons à Versigny: faut-il réserver avec des enfants? | evenements | Versigny, Aisne, Hauts-de-France
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes | cuisine | Finistère, Bretagne
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/evenements/festi-momes-2027-a-longueau-et-glisy-les-spectacles-en-famille/ | Festi’Mômes 2027 à Longueau et Glisy: les spectacles en famille | evenements | Somme, Hauts-de-France
- /articles/maison/recuperer-l-eau-de-pluie-dans-la-somme-choisir-sa-cuve-et-obtenir-l-aide-2026/ | Récupérer l’eau de pluie dans la Somme: choisir sa cuve et obtenir l’aide 2026 | maison | Somme, Hauts-de-France
- /articles/sorties/parc-du-marquenterre-en-famille-en-automne-et-hiver-2026-bien-preparer-la-visite/ | Parc du Marquenterre en famille en automne et hiver 2026: bien préparer la visite | sorties | Saint-Quentin-en-Tourmont, Somme, Hauts-de-France
- /articles/activites/samara-avec-des-enfants-faut-il-prevoir-la-journee-complete/ | Samara avec des enfants: faut-il prévoir la journée complète? | activites | La Chaussée-Tirancourt, Somme, Hauts-de-France
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-en-meurthe-et-moselle-producteurs-paniers-et-idees-de-repas/ | Cuisiner local en Meurthe-et-Moselle: producteurs, paniers et idées de repas | cuisine | Meurthe-et-Moselle, Grand Est

### Historique Radar lié

- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- refresh | /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | 2026-12-07T16:30:41.322Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
