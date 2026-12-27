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
title: "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool"
subtitle: Des biscuits fins à la vergeoise à préparer la veille et à partager pendant les fêtes
summary: Découvrez la tradition des gaufres dunkerquoises et préparez une fournée familiale sans rhum, avec les bons conseils de cuisson et de conservation.
slug: gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool
status: published
publishedAt: 2026-12-02T18:01:03+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Dunkerque
  department: Nord
  region: Hauts-de-France
topic:
  key: cuisine|dunkerque|gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool|2026
  keywords:
    - gaufres sèches de Dunkerque
    - recette gaufres dunkerquoises sans alcool
    - gaufres d'étrennes du Nord
image:
  src: /images/articles/2026/12/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool.webp
  alt: Gaufres dunkerquoises fines et rondes, dorées et disposées sur une table
sources:
  - title: Dunkerque Tourisme - La recette de la gaufre dunkerquoise
    url: https://www.dunkerque-tourisme.fr/decouvrir/saveurs-dici/gouter-aux-specialites-locales/la-recette-de-la-gaufre-dunkerquoise/
  - title: Anses - Infections alimentaires à E. coli et prévention
    url: https://www.anses.fr/fr/article/que-sont-ehec-et-comment-se-premunir
  - title: Ville de Dunkerque - Les enfants de Jean Bart, numéro 9, page 8
    url: https://www.ville-dunkerque.fr/fileadmin/user_upload/Les_Mags_de_la_ville/Les-enfants-de-Jean-Bart/9-fev-avr2021/Les-enfants-de-Jean-Bart-9-fev-avr2021.pdf#page=8
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(12)/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/index.md
  targetSha: 2fdfe67ce2f9bde2006a64c30fb03e38609851a6
  targetUrl: /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/
  decision: Choisir en connaissance de cause entre la recette traditionnelle des gaufres dunkerquoises et sa version sans alcool, avec les bonnes proportions et le bon façonnage pour les étrennes
  affiliationPotential: Absence d'affiliation naturelle pour une recette maison; conserver le lien interne existant vers le week-end à Dunkerque
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-11
    peakEnd: 2026-12-17
    recentStart: 2026-12-19
    recentEnd: 2026-12-25
    peakImpressions: 950
    recentImpressions: 738
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - gaufres sèches de Dunkerque
      - recette gaufres dunkerquoises sans alcool
      - gaufres d'étrennes du Nord
---

## Mission retenue
Refresh de l'article des gaufres sèches de Dunkerque, recette des étrennes sans alcool, pour aligner la recette publiée sur les proportions et le geste traditionnels tout en gardant une version sans alcool clairement identifiée.

## Pourquoi cette mission
Les articles en chute rapide ont été examinés d'abord: Strasbourg déjà rafraîchi le 11 décembre et complet, Pass'Alsace mis à jour le 26 décembre, LAEP de l'Yonne, de Limoges et des Landes récents avec des créneaux de janvier 2027, composteur en Charente récent sans grille tarifaire plus nouvelle retrouvée, festival de l'illusion à Deauville sans durée ni programmation nouvelle sur la page officielle de Barrière. L'article gaufres porte le signal le plus fort du snapshot, en pleine saison des étrennes, et présente une lacune vérifiée: sa version sans alcool est dite inspirée des proportions officielles alors que la vergeoise y est réduite de moitié par rapport à la recette traditionnelle de l'office de tourisme, et le façonnage en boules remplace le rouleau découpé en tranches. L'adaptation est en outre présentée comme non testée.

## Décision du lecteur
Savoir quelle pâte préparer la veille, traditionnelle ou sans alcool, en quelle quantité, et comment la façonner et la cuire pour obtenir des gaufrettes fines et croquantes à offrir.

## Faits à traiter
- Proportions traditionnelles officielles de Dunkerque Tourisme: 1 kg de farine blanche, 1 kg de vergeoise blonde, 500 g de beurre fondu, 4 œufs, 1 cuillère à soupe de cannelle, 3/4 de verre d'eau et 3/4 de verre de rhum ambré. Donner l'équivalent réduit au quart pour une fournée familiale.
- Geste traditionnel: repos d'au moins 12 heures au réfrigérateur, pâte roulée en cylindre légèrement fariné, 1 heure de plus au froid, tranches de 1,5 cm, gaufrier préchauffé 10 minutes, cuisson d'environ 1 minute.
- Version sans alcool: dire explicitement ce qui remplace le rhum et en quelle quantité, sans présenter une adaptation non testée comme la recette traditionnelle; si la quantité de liquide de remplacement ne peut pas être établie proprement, l'indiquer comme un ajustement à faire progressivement.
- Corriger l'écart actuel: 125 g de vergeoise pour 250 g de farine, contre un ratio traditionnel d'un pour un.
- Préserver: tradition des étrennes et du Blootland, variante au beurre demi-sel du magazine de la ville, réglages de croquant, cuisson avec les enfants, avertissement Anses sur la pâte crue, conservation en boîte hermétique et lien interne vers le week-end à Dunkerque.
- Ne pas inventer de rendement précis si le nombre de gaufrettes dépend de la taille des tranches; donner une fourchette cohérente avec le façonnage retenu.

## Sources de départ
- Dunkerque Tourisme, la recette de la gaufre dunkerquoise: https://www.dunkerque-tourisme.fr/decouvrir/saveurs-dici/gouter-aux-specialites-locales/la-recette-de-la-gaufre-dunkerquoise/
- Ville de Dunkerque, Les enfants de Jean Bart numéro 9, page 8, déjà en source de l'article.
- Anses, prévention des infections alimentaires, déjà en source de l'article.

## Affiliation
Absence d'affiliation naturelle: recette maison sans réservation ni achat précis à recommander. Aucun hébergement à ajouter. Conserver uniquement le lien interne existant.

## Continuations internes
- Le week-end à Dunkerque en famille prend déjà le relais sur la visite du territoire; ne pas redévelopper ce sujet dans la recette.
- Le carnaval de Dunkerque 2027 couvre l'autre temps fort dunkerquois; aucun renvoi supplémentaire nécessaire sauf s'il sert réellement le lecteur des étrennes.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(12)/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/index.md

---
title: "Gaufres sèches de Dunkerque: la recette des étrennes sans alcool"
subtitle: Des biscuits fins à la vergeoise à préparer la veille et à partager pendant les fêtes
summary: Découvrez la tradition des gaufres dunkerquoises et préparez une fournée familiale sans rhum, avec les bons conseils de cuisson et de conservation.
slug: gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool
status: published
publishedAt: 2026-12-02T18:01:03+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: Dunkerque
  department: Nord
  region: Hauts-de-France
topic:
  key: cuisine|dunkerque|gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool|2026
  keywords:
    - gaufres sèches de Dunkerque
    - recette gaufres dunkerquoises sans alcool
    - gaufres d'étrennes du Nord
image:
  src: "/images/articles/2026/12/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool.webp"
  alt: "Gaufres dunkerquoises fines et rondes, dorées et disposées sur une table"
sources:
  - title: Dunkerque Tourisme - La recette de la gaufre dunkerquoise
    url: https://www.dunkerque-tourisme.fr/decouvrir/saveurs-dici/gouter-aux-specialites-locales/la-recette-de-la-gaufre-dunkerquoise/
  - title: Anses - Infections alimentaires à E. coli et prévention
    url: https://www.anses.fr/fr/article/que-sont-ehec-et-comment-se-premunir
  - title: Ville de Dunkerque - Les enfants de Jean Bart, numéro 9, page 8
    url: https://www.ville-dunkerque.fr/fileadmin/user_upload/Les_Mags_de_la_ville/Les-enfants-de-Jean-Bart/9-fev-avr2021/Les-enfants-de-Jean-Bart-9-fev-avr2021.pdf#page=8
---
<!-- article-image-credit -->
*Photo: [Jiel Beaumadier](https://commons.wikimedia.org/wiki/File:Jielbeaumadier_gaufre_dunkerquoise_2010.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Dunkerque, dans le Nord, les gaufres des fêtes ressemblent davantage à des biscuits qu'aux grandes gaufres moelleuses des goûters. Fines, dorées et croquantes, elles se préparent à l'avance pour être offertes ou partagées avec les proches. C'est une jolie tradition à faire découvrir aux enfants, avec une pâte à préparer la veille et une séance de cuisson le lendemain.

## Une gourmandise de la Flandre maritime

La gaufre dunkerquoise vient du Blootland, la plaine maritime flamande qui entoure notamment Dunkerque. L'[office de tourisme](https://www.dunkerque-tourisme.fr/decouvrir/saveurs-dici/gouter-aux-specialites-locales/la-recette-de-la-gaufre-dunkerquoise/) rappelle la coutume de partager ces biscuits à Noël. On peut aussi les offrir en guise d'étrennes pour la nouvelle année.

Contrairement aux gaufres fourrées, elles ne contiennent pas de garniture. Leur pâte ferme se façonne en petites portions avant cuisson, plutôt que de se verser dans le gaufrier comme une pâte liquide. La vergeoise blonde, un sucre moelleux au goût caramélisé, leur apporte une saveur caractéristique.

Il existe plusieurs recettes familiales. Le [magazine de la ville de Dunkerque](https://www.ville-dunkerque.fr/fileadmin/user_upload/Les_Mags_de_la_ville/Les-enfants-de-Jean-Bart/9-fev-avr2021/Les-enfants-de-Jean-Bart-9-fev-avr2021.pdf#page=8) a notamment publié une variante au beurre demi-sel, moins sucrée que celle de l'office de tourisme. Toutes deux contiennent du rhum. La recette proposée ici s'inspire de ces proportions, mais remplace le rhum par de l'eau et parfume la pâte à la cannelle. Cette adaptation sans alcool n'a pas été testée par notre rédaction. Les quantités et les temps de cuisson sont donc des repères à ajuster selon la pâte et le gaufrier.

## La recette familiale sans alcool

<!-- article-image-body:01 -->

![Assortiment de sucre de betterave, vergeoise blonde et vergeoise brune](/images/articles/2026/12/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool-body-01.webp)

*Photo: [Jiel Beaumadier](https://commons.wikimedia.org/wiki/File:Jielbeaumadier_sucre_vergeoise_2008.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Pour environ 38 à 48 petites gaufrettes**, selon la taille des portions. Comptez une vingtaine de minutes de préparation, une nuit au réfrigérateur et environ 30 à 60 minutes de cuisson par fournées, selon votre appareil.

### Les ingrédients

- 250 g de farine de blé.
- 125 g de vergeoise blonde.
- 125 g de beurre demi-sel.
- 1 œuf.
- 2 cuillères à soupe d'eau (30 ml), à incorporer progressivement.
- 1/2 cuillère à café de cannelle moulue.
- Un peu de farine supplémentaire pour le façonnage.

Vous pouvez remplacer la cannelle par un peu de zeste d'orange finement râpé. Si vous choisissez un arôme du commerce, vérifiez qu'il ne contient pas d'alcool.

### Quel gaufrier utiliser ?

Choisissez un fer à gaufrettes ou un gaufrier équipé de plaques à empreintes fines. Les plaques profondes destinées aux gaufres épaisses ne donnent pas le même résultat. Préparez également une grille de refroidissement et une spatule adaptée au revêtement de votre appareil.

### La veille: préparer la pâte

1. Faites fondre doucement le beurre, puis laissez-le tiédir.
2. Mélangez la farine, la vergeoise et la cannelle dans un saladier. Ajoutez l'œuf battu et le beurre, puis travaillez la pâte à la spatule.
3. Incorporez l'eau petit à petit, seulement jusqu'à obtenir une pâte homogène, souple et légèrement collante. Elle ne doit pas devenir liquide.
4. Couvrez le saladier et placez-le au réfrigérateur pendant environ 12 heures, puis faites cuire les gaufrettes le lendemain.

### Le lendemain: façonner et cuire

1. Prélevez des portions d'environ 12 à 15 g et formez de petites boules. Si la pâte est trop ferme, laissez la portion à travailler s'assouplir quelques minutes. Gardez le reste au frais.
2. Préchauffez le gaufrier selon sa notice. Graissez légèrement les plaques si le fabricant le recommande.
3. Faites cuire une première portion pour régler la taille et la durée. Fermez le fer sans forcer et vérifiez la coloration après environ une minute, si votre appareil le permet. Prolongez par courtes périodes si nécessaire.
4. Retirez les biscuits lorsqu'ils sont uniformément dorés, puis déposez-les séparément sur la grille. Continuez avec le reste de la pâte.

Les gaufrettes peuvent être encore un peu souples à la sortie du fer. Attendez qu'elles aient refroidi avant de juger leur texture et d'ajuster la cuisson suivante.

## Trois petits réglages pour réussir le croquant

- **Les gaufres sont trop épaisses:** réduisez la taille des portions et vérifiez que les plaques sont adaptées aux gaufrettes.
- **La pâte colle:** laissez-la raffermir au frais, farinez très légèrement vos mains et vérifiez que le fer est suffisamment chaud.
- **Les biscuits restent mous après refroidissement:** essayez une cuisson légèrement plus longue pour la prochaine fournée, sans laisser brunir excessivement le sucre.

## Cuisiner avec les enfants et conserver les gaufres

Les enfants peuvent peser les ingrédients, mélanger la pâte refroidie et façonner les petites boules. Une balance permet même de transformer cette dernière étape en jeu: chacun essaie de préparer des portions de taille régulière. Ne laissez pas les enfants goûter la pâte crue: l'[Anses recommande de bien cuire les préparations à base de farine](https://www.anses.fr/fr/article/que-sont-ehec-et-comment-se-premunir). Lavez les mains après le façonnage.

Un adulte se charge du beurre chaud, du gaufrier et du retrait des biscuits. Installez l'atelier de façonnage à distance de l'appareil pour éviter les brûlures.

Lorsque les gaufres sont entièrement froides, rangez-les dans une boîte hermétique, au sec et à température ambiante. Évitez de les mélanger à des biscuits moelleux, qui peuvent leur transmettre de l'humidité. Préparez de petits sachets le jour où vous souhaitez les offrir: une façon de prolonger à la maison la tradition des étrennes dunkerquoises.

Si cette tradition vous donne envie de découvrir son territoire, retrouvez notre [week-end à Dunkerque en famille](https://www.fam-space.fr/articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/), entre patrimoine maritime et plage de Malo-les-Bains.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/week-end-a-dunkerque-en-famille-port-bateaux-et-plage-sans-courir/ | Week-end à Dunkerque en famille: port, bateaux et plage sans courir | voyages | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/bons-plans/musverre-en-famille-gratuites-et-contes-a-sars-poteries/ | MusVerre en famille: gratuités et contes à Sars-Poteries | bons-plans | Sars-Poteries, Nord, Hauts-de-France
- /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | Forum des Sciences à Villeneuve-d'Ascq en famille: que choisir selon l'âge ? | activites | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/ | Musée de l’Illusion à Lille: une visite à partager en famille | voyages | Lille, Nord, Hauts-de-France
- /articles/vie-pratique/aeroport-de-lille-avec-des-enfants-preparer-le-depart-jusqu-a-l-embarquement/ | Aéroport de Lille avec des enfants: préparer le départ jusqu’à l’embarquement | vie-pratique | Lesquin, Nord, Hauts-de-France
- /articles/vie-pratique/transports-gratuits-a-lille-comment-obtenir-le-titre-moins-de-18-ans/ | Transports gratuits à Lille: comment obtenir le titre moins de 18 ans ? | vie-pratique | Nord, Hauts-de-France
- /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | Noël d’autrefois 2026 à Villeneuve-d’Ascq: dates, ateliers et accès en famille | evenements | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/cuisine/confiserie-du-tech-a-cabestany-en-famille-voir-naitre-rousquilles-tourons-et-chocolats/ | Confiserie du Tech à Cabestany en famille: voir naître rousquilles, tourons et chocolats | cuisine | Cabestany, Pyrénées-Orientales, Occitanie
- /articles/cuisine/atelier-chocolat-a-arras-en-famille-deguster-ou-fabriquer-sa-tablette-aux-douceurs-de-louis/ | Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ? | cuisine | Arras, Pas-de-Calais, Hauts-de-France
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-12-25T16:22:11.008Z
- refresh | /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | 2026-12-22T13:23:09.407Z
- refresh | /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | 2026-12-22T07:26:22.126Z
- refresh | /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/ | 2026-12-18T14:53:36.242Z
- refresh | /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | 2026-12-12T14:33:58.421Z
- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-26T12:36:41.860Z
- refresh | /articles/activites/forum-des-sciences-a-villeneuve-d-ascq-en-famille-que-choisir-selon-l-age/ | 2026-11-11T17:34:51.991Z
- opportunity | /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | 2026-10-29T17:29:29.382Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
