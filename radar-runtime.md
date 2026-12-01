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
title: "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement"
subtitle: Une balade gratuite de vingt minutes sur l'eau, au départ du Moyen Pont
summary: Dates de circulation, horaires de 17 h à 21 h, accès au ponton et conditions à vérifier avec des enfants pour le traîneau flottant de Metz.
category: evenements
location:
  city: Metz
  department: Moselle
  region: Grand Est
image:
  src: /images/articles/2026/11/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille.webp
  alt: Temple Neuf de Metz vu depuis le Moyen Pont, avec les bras de la Moselle partiellement gelés en janvier 2009; vue illustrative hors animation de Noël 2026
sources:
  - title: Ville de Metz - Noël à Metz 2026, programme du 2 novembre
    url: https://metz.fr/actus/2026/261102_noel_a_metz_2026_magie_tradition_et_reverie.php
  - title: Ville de Metz - Le traîneau flottant du père Noël, calendrier détaillé
    url: https://metz.fr/agenda/fiche-42716.php
  - title: Compagnie des Bateaux de Metz - Les Bateaux de Noël 2026
    url: https://www.la-compagnie-des-bateaux-de-metz.com/actualites/bateaux-de-noel
  - title: Agence Inspire Metz - Traîneau flottant du Père Noël
    url: https://www.tourisme-metz.com/fr/details/838171277-animation-le-traineau-flottant-du-pere-noel
eventEndsAt: 2026-12-30
topic:
  key: evenements|metz|traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille|2026
  keywords:
    - traîneau flottant père Noël Metz 2026
    - bateau gratuit Noël Metz famille
slug: traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille
status: published
publishedAt: 2026-11-03T03:34:06.455Z
updatedAt: 2026-11-16T08:38:53.833Z
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Metz
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/index.md
  targetSha: 0a0c3be5076d4c60b8bfe1eea9b54954d37924e1
  targetUrl: /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/
  decision: Choisir une soirée adaptée aux jeunes enfants en connaissant le confort hivernal du bateau et les transports gratuits.
  affiliationPotential: Conserver le Cocon Cathédrale sur Booking.com; navigation gratuite.
  gsc:
    retrievedAt: 2026-12-01T07:36:00.000Z
    dataThrough: 2026-11-29
    signal: uncertain
    basis: "Visibilité récente : 47 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-05
    peakEnd: 2026-11-07
    recentStart: 2026-11-27
    recentEnd: 2026-11-29
    peakImpressions: 47
    recentImpressions: 12
    commonQueries: 0
    positionDelta: null
    impressionRatio: null
    focusQueries: []
---

## Mission retenue
Compléter le guide du traîneau flottant de Metz avec les conditions de confort hivernal et d'accès.

## Pourquoi cette mission
L'article ne précise pas que le nouveau bateau dispose d'une salle panoramique chauffée, confirmée par son exploitant, ni les dates de gratuité des transports. Ces lacunes sont indépendantes de la baisse GSC dont la cause reste inconnue.

## Décision du lecteur
Choisir une soirée en semaine ou un week-end avec transports gratuits et savoir si la navigation offre un espace abrité.

## Faits à traiter
- Salle panoramique vitrée de 60 m² chauffée en hiver et espaces extérieurs du Messin; ne pas garantir une place assise.
- Bus et P+R LE MET gratuits les samedis et dimanches jusqu'au 20 décembre inclus; vérifier modalités et accès au Moyen Pont.
- Préserver calendrier municipal 17 h-21 h, fermetures des 24 et 25 décembre, durée de vingt minutes, capacité de 120 places, accessibilité PMR, réserves poussette, attente et réservation. Ne pas extrapoler les modalités de 2024.
- Conserver images, crédits, hébergement et lien interne.

## Sources de départ
- https://www.la-compagnie-des-bateaux-de-metz.com/actualites/nouveau-bateau-metz
- https://metz.fr/actus/2026/261102_noel_a_metz_2026_magie_tradition_et_reverie.php
- https://metz.fr/agenda/fiche-42716.php
- https://www.la-compagnie-des-bateaux-de-metz.com/actualites/bateaux-de-noel

## Affiliation
Conserver le lien Booking.com existant; aucune billetterie à imposer pour le bateau gratuit.

## Continuations internes
Le guide général Noël à Metz reste le relais pour les marchés et le Sentier des Lanternes.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/index.md

---
title: "Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement"
subtitle: Une balade gratuite de vingt minutes sur l'eau, au départ du Moyen Pont
summary: Dates de circulation, horaires de 17 h à 21 h, accès au ponton et conditions à vérifier avec des enfants pour le traîneau flottant de Metz.
category: evenements
location:
  city: Metz
  department: Moselle
  region: Grand Est
image:
  src: /images/articles/2026/11/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille.webp
  alt: Temple Neuf de Metz vu depuis le Moyen Pont, avec les bras de la Moselle partiellement gelés en janvier 2009; vue illustrative hors animation de Noël 2026
sources:
  - title: Ville de Metz - Noël à Metz 2026, programme du 2 novembre
    url: https://metz.fr/actus/2026/261102_noel_a_metz_2026_magie_tradition_et_reverie.php
  - title: Ville de Metz - Le traîneau flottant du père Noël, calendrier détaillé
    url: https://metz.fr/agenda/fiche-42716.php
  - title: Compagnie des Bateaux de Metz - Les Bateaux de Noël 2026
    url: https://www.la-compagnie-des-bateaux-de-metz.com/actualites/bateaux-de-noel
  - title: Agence Inspire Metz - Traîneau flottant du Père Noël
    url: https://www.tourisme-metz.com/fr/details/838171277-animation-le-traineau-flottant-du-pere-noel
eventEndsAt: 2026-12-30
topic:
  key: evenements|metz|traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille|2026
  keywords:
    - traîneau flottant père Noël Metz 2026
    - bateau gratuit Noël Metz famille
slug: traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille
status: published
publishedAt: 2026-11-03T03:34:06.455Z
updatedAt: 2026-11-16T08:38:53.833Z
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Metz
---

Du **20 novembre au 30 décembre 2026**, le traîneau flottant du Père Noël revient à Metz pour une **balade gratuite d'environ 20 minutes** sur la Moselle. Mais il ne circule pas chaque soir: **les 24 et 25 décembre, l'animation est fermée**. Voici le calendrier à retenir pour éviter un déplacement inutile avec des enfants.

## Quels jours et à quelles heures embarquer ?

Selon la [fiche événement de la Ville de Metz](https://metz.fr/agenda/fiche-42716.php), le traîneau fonctionne **de 17 h à 21 h** aux dates suivantes:

- **Du 20 novembre au 13 décembre**: les vendredis, samedis et dimanches.
- **Du 16 au 30 décembre**: tous les jours, **sauf les jeudi 24 et vendredi 25 décembre**.

La fiche de l'[office de tourisme Inspire Metz](https://www.tourisme-metz.com/fr/details/838171277-animation-le-traineau-flottant-du-pere-noel) affiche encore un calendrier différent pour la seconde moitié de décembre, sans mentionner ces fermetures. Pour préparer votre soirée, privilégiez le calendrier détaillé de la Ville et vérifiez-le à nouveau avant de partir.

La plage de 17 h à 21 h correspond aux horaires de l'animation, **pas à une promesse de départ toutes les vingt minutes**. La fréquence des rotations et l'heure limite d'accès à la file ne sont pas précisées.

## Où se trouve le ponton et comment se déroule la balade ?

<!-- article-image-body:01 -->

![Moyen Pont à Metz photographié en février 2022, à proximité du lieu de départ annoncé](/images/articles/2026/11/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Moyen_Pont_-_Metz_(FR57)_-_2022-02-26_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'embarquement et le retour s'effectuent au **ponton du Moyen Pont, quai Paul-Vautrin**, en contrebas du pont. La promenade permet de voir les illuminations, le Temple Neuf, la cathédrale et le Sentier des Lanternes depuis l'eau.

La nouveauté 2026 est **Le Messin**, bateau électrique de **120 places**, annoncé par la Ville et la compagnie exploitante. La balade est gratuite, mais les sources consultées ne précisent pas les modalités éventuelles de réservation ou de distribution des places. Ne confondez pas cette animation avec les Apéro Boats et repas de Noël payants proposés par la même compagnie.

## Avec une poussette, un bébé ou un fauteuil roulant

Le bateau est annoncé **accessible aux personnes à mobilité réduite**. Les modalités précises d'embarquement en fauteuil, avec une poussette ou avec un bébé ne sont toutefois pas détaillées. L'office de tourisme indique que les animaux sont acceptés sur le pont arrière. Pour vérifier une situation particulière, contactez l'organisateur au **03 74 47 00 29**, numéro communiqué par l'office de tourisme.

Prévoyez une tenue chaude pour les enfants et une marge pour l'attente au ponton: les vingt minutes correspondent à la navigation, pas au temps total de la sortie. Aucun espace de change ni dispositif pour réchauffer les repas de bébé n'est confirmé au point d'embarquement.

## Compléter la sortie avec le Sentier des Lanternes

Le traîneau permet de **regarder les illuminations depuis l'eau**; le **Sentier des Lanternes se visite à pied au square Boufflers**. Vous pouvez envisager les deux dans la même soirée, en tenant compte du froid, de l'attente et de la fatigue des plus petits.

Pour les marchés, les transports et les autres animations, consultez notre guide [Noël à Metz 2026 en famille: marchés et Sentier des Lanternes](https://www.fam-space.fr/articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/).

## Passer la nuit à Metz

Pour profiter des illuminations sans reprendre la route tard, **Le Cocon Cathédrale**, près de la cathédrale, propose un appartement avec cuisine équipée et micro-ondes, une chambre avec lit double et un canapé-lit. Les enfants sont acceptés; un lit bébé peut être demandé avec supplément selon les conditions. [Vérifiez les couchages, les tarifs et les disponibilités du Cocon Cathédrale sur Booking.com](https://www.booking.com/hotel/fr/le-cocon-cathedrale.en-gb.html) avant de réserver.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/village-du-pere-noel-a-montbazon-2026-dates-activites-et-budget-en-famille/ | Village du Père Noël à Montbazon 2026: dates, activités et budget en famille | evenements | Montbazon, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/activites/animation-estivale-metz-2026-enfants/ | Animation estivale Metz 2026: inscription et activités gratuites | activites | Metz, Moselle, Grand Est
- /articles/sorties/musee-cour-or-metz-ateliers-famille-ete-2026/ | Musée de La Cour d’Or à Metz en famille: prochains ateliers en septembre 2026 | sorties | Metz, Moselle, Grand Est
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/voyages/dormir-au-parc-sainte-croix-avec-des-enfants-lodge-repas-et-acces-au-parc/ | Dormir au Parc Sainte-Croix avec des enfants: lodge, repas et accès au parc | voyages | Rhodes, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- opportunity | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-10-22T09:37:18.560Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-13T10:29:37.013Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-29T13:36:14.323Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
