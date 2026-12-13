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
title: "Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille"
subtitle: Une pâte levée à la fleur d’oranger, avec une croûte beurrée et sucrée
summary: "Préparez une fougasse d’Aigues-Mortes en famille: ingrédients, deux levées, cuisson et astuces pour obtenir une mie tendre et une croûte dorée."
slug: fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille
status: published
publishedAt: 2026-11-23T13:58:41+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Aigues-Mortes
  department: Gard
  region: Occitanie
topic:
  key: cuisine|aigues-mortes|fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille|2026
  keywords:
    - fougasse d’Aigues-Mortes recette
    - fougasse sucrée fleur d’oranger
    - recette famille Gard
image:
  src: /images/articles/2026/11/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille.webp
  alt: Remparts médiévaux d'Aigues-Mortes, ville d'origine de la fougasse sucrée
sources:
  - title: Hervé Cuisine, fougasse d’Aigues-Mortes
    url: https://www.hervecuisine.com/recette/recette-la-fougasse-aigues-mortes-brioche-moelleuse/
  - title: Le Petit Camarguais, fougasse d’Aigues-Mortes
    url: https://www.lepetitcamarguais.fr/fougasse-aigues-mortes/
  - title: Un déjeuner de soleil, fougasse d’Aigues-Mortes
    url: https://www.undejeunerdesoleil.com/2019/09/fougasse-aigues-mortes-vraie-recette.html
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/index.md
  targetSha: 78b916632eef59afe518a80c028733033a3b4613
  targetUrl: /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/
  decision: Pouvoir préparer la fougasse pour un goûter ou Noël en choisissant une préparation le jour même ou la veille, avec des repères fiables de pétrissage, de levée et de cuisson.
  affiliationPotential: Aucune affiliation naturelle pour une recette à réaliser chez soi.
  gsc:
    retrievedAt: 2026-12-13T07:27:52.740Z
    dataThrough: 2026-12-10
    signal: uncertain
    basis: "Visibilité récente : 84 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-03
    peakEnd: 2026-12-05
    recentStart: 2026-12-08
    recentEnd: 2026-12-10
    peakImpressions: 84
    recentImpressions: 1
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - recette fougasse d'aigues mortes
      - recette fougasse d'aigues-mortes
      - fougasse d'aigues mortes recette
      - fougasse aigues mortes
      - recettes fougasse d'aigues mortes
---

## Mission retenue
Fiabiliser la recette briochée de fougasse sucrée d'Aigues-Mortes, sans changer son sujet.

## Pourquoi cette mission
La recette est prioritaire dans le snapshot GSC, mais la cause de la baisse de visibilité n'est pas établie. Lacune indépendante : le repos nocturne est évoqué sans mode opératoire, et le temps de pétrissage ne distingue pas le travail avant et après incorporation du beurre, contrairement à la recette de référence. À l'approche de Noël, une préparation anticipée réellement utilisable est pertinente.

## Décision du lecteur
Organiser la préparation selon l'heure du goûter ou du repas, et reconnaître une pâte prête à passer à l'étape suivante.

## Faits à traiter
- Conserver les quantités de la variante maison, les portions, la plaque, les deux levées, la finition, les tâches des enfants et les conseils de conservation.
- Clarifier le pétrissage avant puis après ajout progressif du beurre : Hervé Cuisine indique environ 10 puis 5 minutes au robot, avec absorption du beurre et pâte élastique comme repères. À la main, prévoir davantage de temps sans garantir une durée exacte.
- Donner une alternative concrète : remplacer la première levée ambiante par une nuit au réfrigérateur (jusqu'à 12 heures selon Hervé Cuisine), puis étaler et laisser gonfler à température ambiante avant cuisson; prévoir un délai variable pour la pâte froide. Ne pas cumuler mécaniquement toutes les levées des différentes recettes.
- Afficher le temps total indicatif le jour même, calculé à partir des durées réellement retenues, sans prétendre avoir testé la recette.
- Ajouter brièvement le lien avec les treize desserts de Noël, confirmé par l'office de tourisme, sans transformer la recette en guide touristique.
- Vérifier la distinction entre eau de fleur d'oranger alimentaire et arôme concentré, dont le dosage dépend du fabricant.

## Sources de départ
- https://ot-aiguesmortes.com/la-fougasse-d-aigues-mortes
- https://www.hervecuisine.com/recette/recette-la-fougasse-aigues-mortes-brioche-moelleuse/
- https://www.lepetitcamarguais.fr/fougasse-aigues-mortes/
- https://www.undejeunerdesoleil.com/2019/09/fougasse-aigues-mortes-vraie-recette.html

## Affiliation
Aucune offre naturelle pour cette recette domestique; ne pas ajouter de séjour ou de visite artificielle.

## Continuations internes
Conserver le lien vers la destination Aigues-Mortes pour les lecteurs souhaitant découvrir la ville; ne pas développer l'hébergement dans la recette.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/index.md

---
title: "Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille"
subtitle: Une pâte levée à la fleur d’oranger, avec une croûte beurrée et sucrée
summary: "Préparez une fougasse d’Aigues-Mortes en famille: ingrédients, deux levées, cuisson et astuces pour obtenir une mie tendre et une croûte dorée."
slug: fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille
status: published
publishedAt: 2026-11-23T13:58:41+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Aigues-Mortes
  department: Gard
  region: Occitanie
topic:
  key: cuisine|aigues-mortes|fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille|2026
  keywords:
    - fougasse d’Aigues-Mortes recette
    - fougasse sucrée fleur d’oranger
    - recette famille Gard
image:
  src: "/images/articles/2026/11/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille.webp"
  alt: "Remparts médiévaux d'Aigues-Mortes, ville d'origine de la fougasse sucrée"
sources:
  - title: Hervé Cuisine, fougasse d’Aigues-Mortes
    url: https://www.hervecuisine.com/recette/recette-la-fougasse-aigues-mortes-brioche-moelleuse/
  - title: Le Petit Camarguais, fougasse d’Aigues-Mortes
    url: https://www.lepetitcamarguais.fr/fougasse-aigues-mortes/
  - title: Un déjeuner de soleil, fougasse d’Aigues-Mortes
    url: https://www.undejeunerdesoleil.com/2019/09/fougasse-aigues-mortes-vraie-recette.html
---

À Aigues-Mortes, dans le Gard, la fougasse ne ressemble pas à celle que l’on sert à l’apéritif. Cette spécialité sucrée de Camargue se présente comme une brioche plate, parfumée à la fleur d’oranger, avec une surface dorée de beurre et de sucre. Elle se partage en carrés au goûter ou lors des fêtes.

Les enfants peuvent participer à la pesée, au mélange et à la finition. Prévoyez surtout du temps pour les deux levées. Voici une version maison parmi plusieurs variantes de cette spécialité.

## Les ingrédients pour 8 à 10 parts

Pour une grande plaque d’environ 30 × 35 cm:

**Pour la pâte**
- 500 g de farine de blé T45 ou T55
- 7 g de levure sèche de boulanger (ou 20 g de levure fraîche)
- 100 ml de lait légèrement tiède
- 3 œufs
- 80 g de sucre
- 100 g de beurre doux mou
- 50 ml de crème liquide entière
- 2 cuillères à soupe d’eau de fleur d’oranger
- 1/2 cuillère à café de sel

**Pour la finition**
- 40 g de beurre froid, coupé en petits morceaux
- 40 g de sucre
- 2 à 3 cuillères à soupe d’eau de fleur d’oranger, à doser selon son parfum

Comptez environ 30 minutes de préparation active, 2 h 15 à 3 h de levée (parfois davantage selon la température), puis 15 à 20 minutes de cuisson. Un saladier, une spatule, une plaque et du papier cuisson suffisent; un robot pétrisseur facilite le travail, sans être indispensable.

Les recettes varient: certaines utilisent davantage de crème ou remplacent une partie du lait. Cette version reprend des proportions proches de celles proposées par Hervé Cuisine. Pour comparer, les recettes de [Hervé Cuisine](https://www.hervecuisine.com/recette/recette-la-fougasse-aigues-mortes-brioche-moelleuse/) et du [Petit Camarguais](https://www.lepetitcamarguais.fr/fougasse-aigues-mortes/) montrent cette diversité.

## Préparer la pâte et réussir la première levée

1. Mélangez la levure avec le lait juste tiède, jamais brûlant. Laissez reposer 5 à 10 minutes. Si votre levure sèche porte une instruction différente, suivez celle du sachet.
2. Dans un saladier, réunissez la farine, le sucre et le sel. Ajoutez les œufs, la crème, la fleur d’oranger et le lait avec la levure. Mélangez jusqu’à obtenir une pâte.
3. Pétrissez environ 10 minutes au robot ou 15 minutes à la main. Incorporez progressivement le beurre mou, puis continuez jusqu’à ce que la pâte soit souple et élastique. Elle peut rester légèrement collante: évitez de la durcir avec beaucoup de farine.
4. Couvrez et laissez lever dans une pièce tempérée pendant environ 1 h 30 à 2 h, jusqu’à ce que le volume ait nettement augmenté, idéalement doublé.

Les plus jeunes peuvent verser les ingrédients pesés et mélanger au début. Un enfant plus grand peut participer au pétrissage. L’adulte supervise l’utilisation du robot et la manipulation des œufs crus; chacun se lave les mains après les avoir touchés.

## Étaler, laisser lever et cuire

5. Déposez la pâte sur une plaque recouverte de papier cuisson. Avec les mains légèrement huilées, étalez-la doucement en un rectangle épais d’environ 1,5 à 2 cm. Ne cherchez pas à écraser toutes les bulles.
6. Couvrez sans serrer et laissez lever encore 45 à 60 minutes. La pâte doit être visiblement gonflée.
7. Préchauffez le four à 180 °C, chaleur traditionnelle. Faites de petits creux du bout des doigts, répartissez les morceaux de beurre et saupoudrez de sucre.
8. Enfournez 15 à 20 minutes, en surveillant dès 15 minutes. La surface doit être légèrement dorée, pas brun foncé. Dès la sortie du four, appliquez délicatement la fleur d’oranger au pinceau et laissez tiédir avant de découper en carrés.

Les enfants peuvent former les petits creux et répartir le sucre avant cuisson. L’enfournement, la sortie du four et la manipulation de la plaque chaude restent réservés à l’adulte.

## Trois détails qui changent le résultat

**Utilisez de la levure de boulanger pour cette version briochée.** La levure chimique ne permet pas les deux levées prévues dans cette recette. Il existe aussi des variantes plus proches du gâteau, mais leur méthode est différente.

**Le volume compte plus que la montre.** Dans une cuisine fraîche, les temps de levée s’allongent. Si la pâte a peu gonflé, attendez avant de l’étaler ou de l’enfourner. Un lait trop chaud peut également compromettre l’action de la levure.

**Une cuisson trop longue dessèche la mie.** La fougasse est assez plate: surveillez sa coloration et ne prolongez pas inutilement la cuisson. La finition au beurre et au sucre apporte la croûte caractéristique. La méthode de repos prolongé au froid, décrite notamment par [Un déjeuner de soleil](https://www.undejeunerdesoleil.com/2019/09/fougasse-aigues-mortes-vraie-recette.html), constitue une autre possibilité si vous préparez la pâte la veille.

## Comment la servir et la conserver ?

La fougasse est particulièrement agréable tiède, quand la mie reste tendre et que la fleur d’oranger se sent bien. Pour le goûter, découpez de petits carrés à partager, avec un fruit ou une boisson.

Gardez les restes dans une boîte hermétique à température ambiante pendant 1 à 2 jours. Pour une conservation plus longue, congelez des parts une fois refroidies et réchauffez-les doucement après décongélation. Évitez de laisser la fougasse découverte: comme les autres pâtes levées, elle sèche rapidement.

Pour découvrir la ville d'où vient cette spécialité, consultez notre [guide d’Aigues-Mortes en famille](https://www.fam-space.fr/destinations/occitanie/gard/aigues-mortes/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/ou-dormir-a-aigues-mortes-pour-visiter-a-pied-avec-des-enfants/ | Où dormir à Aigues-Mortes pour visiter à pied avec des enfants? | voyages | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/galette-aux-pommes-de-terre-du-berry-une-recette-a-faire-en-famille/ | Galette aux pommes de terre du Berry: une recette à faire en famille | cuisine | Bourges, Cher, Centre-Val de Loire
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/fete-d-ete-de-chaudes-aigues-2026-programme-du-week-end-en-famille/ | Fête d'été de Chaudes-Aigues 2026: programme des 31 juillet au 2 août | evenements | Chaudes-Aigues, Cantal, Auvergne-Rhône-Alpes
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/ | Musée de la Romanité en famille: que découvrir avec les enfants à Nîmes? | voyages | Nîmes, Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/activites/seaquarium-du-grau-du-roi-en-famille-decouvrir-la-vie-marine-hors-saison/ | Seaquarium du Grau-du-Roi en famille: découvrir la vie marine hors saison | activites | Le Grau-du-Roi, Gard, Occitanie
- /articles/maison/maison-trop-chaude-dans-le-gard-garder-les-chambres-des-enfants-plus-fraiches/ | Maison trop chaude dans le Gard: garder les chambres des enfants plus fraîches | maison | Gard, Occitanie
- /articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/ | Visiter le Gard sans voiture avec des enfants: les trajets qui fonctionnent | vie-pratique | Gard, Occitanie
- /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | Toussaint 2026 au Seaquarium: dates des jeux, âges et billets en famille | evenements | Le Grau-du-Roi, Gard, Occitanie
- /articles/activites/grotte-de-trabuc-en-famille-les-100-000-soldats-tarifs-et-visites/ | Grotte de Trabuc en famille: les 100 000 soldats, tarifs et visites | activites | Mialet, Gard, Occitanie
- /articles/evenements/foire-d-automne-de-saint-jean-du-gard-2026-en-famille-animations-et-conseils/ | Foire d'Automne de Saint-Jean-du-Gard 2026 en famille: animations et conseils | evenements | Saint-Jean-du-Gard, Gard, Occitanie
- /articles/sorties/bambouseraie-avec-de-jeunes-enfants-poussette-ou-balade-aerienne/ | Bambouseraie avec de jeunes enfants: poussette ou balade aérienne? | sorties | Générargues, Gard, Occitanie
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | 2026-12-12T14:33:58.421Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | 2026-10-10T17:38:43.806Z
- opportunity | /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | 2026-10-15T12:38:21.556Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
