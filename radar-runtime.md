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
title: "Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt"
subtitle: Une escapade au départ du dégrad de la Comté, à préparer selon l’âge et l’aisance dans l’eau des enfants
summary: "Le Sourou à Roura en famille: budget avec ou sans kayak, navettes, conditions pour les enfants et conseils pour préparer la journée."
slug: le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret
status: published
publishedAt: 2026-11-24T20:10:02+01:00
updatedAt: 2026-12-07T20:52:00.820Z
category: sorties
readingTime: 5
publicationOrigin: region
location:
  city: Roura
  department: Guyane
  region: Guyane
topic:
  key: sorties|roura|le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret|2026
  keywords:
    - Le Sourou en famille
    - sortie nature à Roura
    - kayak en Guyane
image:
  src: /images/articles/2026/11/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret.webp
  alt: La rivière Comté à Roura, en Guyane, par temps de pluie
sources:
  - title: "Parc naturel régional de la Guyane: Le Sourou"
    url: https://parcnaturel-guyane.fr/producteur/le-sourou/
  - title: "Destination Parcs: Le Sourou"
    url: https://www.destination-parcs.fr/fr/fiche/hebergement-locatif/le-sourou-roura_TFO97310-HLO-20250422172340367/
  - title: "Bon Ti Koté: Journée Carbet, organisée par Le Sourou"
    url: https://bontikote.com/sorties/journee-carbet-ux2z
  - title: "Bon Ti Koté: Lodge Kunawalu à Roura, présentation par l’hébergeuse"
    url: https://bontikote.com/dormir/lodge-kunawalu-roura
  - title: "Bon Ti Koté: forfaits et navettes présentés par Le Sourou"
    url: https://bontikote.com/dormir/le-sourou-roura
affiliate:
  enabled: true
  type: travel
  destination: Roura
reviewAt: 2026-12-10
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/index.md
  targetSha: 5f59ac8c25c9d6751f2a3c317ee75aa185caa34c
  targetUrl: /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/
  decision: Savoir si une journée au Sourou convient à ses enfants et calculer son budget réel selon leur âge, le kayak, le minigolf et les repas à prévoir
  affiliationPotential: "Conserver l'offre GetYourGuide de la journée kayak et randonnée, dont l'annulation jusqu'à 24 heures avant reste annoncée sur les fiches partenaires récentes, en revérifiant son prix total sans le confondre avec la grille directe du camp. Conserver aussi le Lodge Kunawalu sur Booking.com : la recherche web corrobore le même logement de 27 m2 à Roura, lit double et clic-clac, cuisine équipée ; disponibilité, prix et annulation restent à vérifier à la réservation."
  gsc:
    retrievedAt: 2026-12-22T01:23:07.596Z
    dataThrough: 2026-12-20
    signal: uncertain
    basis: "Visibilité récente : 50 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-18
    recentEnd: 2026-12-20
    peakImpressions: 50
    recentImpressions: 3
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - le sourou guyane
      - le sourou
      - sourou guyane
      - camp sourou guyane
      - carbet le sourou guyane
---

## Mission retenue
Refresh de l'article sur Le Sourou à Roura, camp forestier accessible en pirogue depuis le dégrad de la Comté, pour une journée entre crique, kayak, baignade et sentiers.

## Pourquoi cette mission
C'est le premier candidat en baisse rapide du snapshot (50 impressions sur le pic, 3 sur la période récente, cause non établie). Surtout, une lacune indépendante est vérifiée : le site officiel du camp publie une grille applicable depuis le 1er décembre 2026 qui contredit les budgets de l'article, et l'article cite encore des créneaux des 11 et 13 décembre, désormais passés.

## Décision du lecteur
Choisir en connaissance de cause entre la journée simple, les suppléments kayak et minigolf, ou un séjour, avec le bon tarif selon l'âge des enfants et une préparation adaptée à un camp sans réseau téléphonique.

## Faits à traiter
- Remplacer l'ancienne grille (enfant 15 €, adulte avec kayak 35 €, enfant 4 à 12 ans) par celle du site officiel applicable depuis le 1er décembre 2026 : journée 10 h à 17 h 30, adulte 30 €, enfant de moins de 10 ans 20 €, supplément kayak 5 €, supplément minigolf 5 €, restauration non incluse, accès au carbet commun. Exemple de base : 100 € pour deux adultes et deux enfants de moins de 10 ans, hors suppléments, contre 90 € annoncés avant. L'unité des suppléments (par personne ou par kayak) n'est pas précisée sur la page : ne pas calculer de total avec kayak sans la confirmer, et préciser le tarif applicable dès 10 ans avec prudence.
- Supprimer les créneaux passés des 11 et 13 décembre. Le site officiel annonce une ouverture tous les jours sur réservation ; la fermeture de fin d'année signalée par Destination Parcs n'est pas confirmée par le camp, donc garder la consigne de faire confirmer sa date précise sans affirmer une ouverture pendant les fêtes.
- Ajouter les informations pratiques nouvelles du site officiel : baignade non surveillée depuis un ponton, enfants sous la responsabilité d'un adulte ; pas de réseau téléphonique au camp ; chiens non acceptés ; glacière réfrigérée à prévoir, réfrigérateur du camp réservé aux médicaments et biberons ; jeux au camp (tir à l'arc, badminton, minigolf, volley, pétanque, palets bretons, jeux de société) et ateliers de vannerie et de gravure sur calebasse sur demande lors de la réservation, le second durant environ trois heures.
- Ne pas promettre de restauration pour la journée : le dîner traditionnel et le petit déjeuner sur réservation sont présentés avec les séjours ; pour la journée, la restauration reste non incluse.
- Préserver ce qui reste vrai et utile : embarcadère au PK 35 de la RN2, navettes 10 h et 17 h 30 à faire confirmer, sentiers d'environ 1 h et 2 h, restrictions de l'offre GetYourGuide pour les personnes ne sachant pas nager et en fauteuil roulant, accès PMR seulement partiel, âge et poids des enfants et tailles de gilets à faire confirmer, déjeuner et boissons à apporter, coordonnées du camp.

## Sources de départ
- Site officiel du camp, grille depuis le 1er décembre 2026, baignade, ateliers et infos pratiques : https://lesourou.fr/
- Parc naturel régional de la Guyane, fiche du Sourou déjà en sources de l'article.
- Destination Parcs, fiche déjà en sources, pour la fermeture de fin d'année à ne pas présenter comme confirmée.

## Affiliation
Conserver le lien GetYourGuide existant pour la journée kayak et randonnée, en distinguant son prix et son annulation jusqu'à 24 heures avant de la grille directe du camp. Conserver le Lodge Kunawalu sur Booking.com pour prolonger en week-end : identité, couchages (lit double et clic-clac, 27 m2) et cuisine corroborés par la recherche web ; ne pas affirmer de prix, de disponibilité ni de conditions d'annulation non vérifiés, et ne pas le retirer sur un seul refus d'accès direct de Booking.com.

## Continuations internes
- La réserve Trésor à Roura, déjà liée en fin d'article, reste le relais pour une autre journée de forêt en accès libre ; ne pas redévelopper ses sentiers ici.
- Le dimanche à Cacao peut compléter un week-end en Guyane sans être détaillé dans cet article.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/index.md

---
title: "Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt"
subtitle: Une escapade au départ du dégrad de la Comté, à préparer selon l’âge et l’aisance dans l’eau des enfants
summary: "Le Sourou à Roura en famille: budget avec ou sans kayak, navettes, conditions pour les enfants et conseils pour préparer la journée."
slug: le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret
status: published
publishedAt: 2026-11-24T20:10:02+01:00
updatedAt: 2026-12-07T20:52:00.820Z
category: sorties
readingTime: 5
publicationOrigin: region
location:
  city: Roura
  department: Guyane
  region: Guyane
topic:
  key: sorties|roura|le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret|2026
  keywords:
    - Le Sourou en famille
    - sortie nature à Roura
    - kayak en Guyane
image:
  src: /images/articles/2026/11/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret.webp
  alt: La rivière Comté à Roura, en Guyane, par temps de pluie
sources:
  - title: "Parc naturel régional de la Guyane: Le Sourou"
    url: https://parcnaturel-guyane.fr/producteur/le-sourou/
  - title: "Destination Parcs: Le Sourou"
    url: https://www.destination-parcs.fr/fr/fiche/hebergement-locatif/le-sourou-roura_TFO97310-HLO-20250422172340367/
  - title: "Bon Ti Koté: Journée Carbet, organisée par Le Sourou"
    url: https://bontikote.com/sorties/journee-carbet-ux2z
  - title: "Bon Ti Koté: Lodge Kunawalu à Roura, présentation par l’hébergeuse"
    url: https://bontikote.com/dormir/lodge-kunawalu-roura
  - title: "Bon Ti Koté: forfaits et navettes présentés par Le Sourou"
    url: https://bontikote.com/dormir/le-sourou-roura
affiliate:
  enabled: true
  type: travel
  destination: Roura
reviewAt: 2026-12-10
---

<!-- article-image-credit -->
*Photo: [No machine-readable author provided. Arria Belli assumed (based on copyright claims).](https://commons.wikimedia.org/wiki/File:Comte_riviere_river.jpg) - [CC BY 2.5](https://creativecommons.org/licenses/by/2.5/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Roura, en Guyane, la sortie au Sourou commence par une demi-heure de pirogue. Ce camp forestier permet ensuite d’alterner kayak sur une crique, petit cours d’eau, et marche sur des sentiers botaniques. Entre deux activités, les carbets, des abris couverts ouverts sur l’extérieur, offrent un point de pause. Une façon de découvrir la forêt en famille sans consacrer toute la journée à la randonnée.

## Avant de réserver avec des enfants

**L’offre GetYourGuide est indiquée comme ne convenant pas aux personnes ne sachant pas nager ni aux personnes en fauteuil roulant.** Elle prévoit des gilets de sauvetage et des kayaks à une ou deux places, sans préciser l’âge minimal ni les tailles de gilets disponibles.

Indiquez au camp l’âge et le poids de chaque enfant, ainsi que son aisance dans l’eau. Faites confirmer son admission, le matériel adapté et la possibilité de partager un kayak avec un adulte.

Si un enfant ne sait pas nager, demandez au camp si la formule sans kayak peut accueillir votre famille. La présence d’activités à terre ne lève pas automatiquement la restriction indiquée par GetYourGuide. Faites préciser les règles de baignade et gardez les enfants sous surveillance rapprochée près de l’eau.

La fiche du camp indique un **accès PMR partiel**, sans confirmer l’accessibilité de l’excursion ni du transfert en pirogue. Demandez des précisions directement à l’équipe avant de réserver.

Une fois ces points vérifiés, vous pouvez [consulter les disponibilités de la journée au Sourou sur GetYourGuide](https://www.getyourguide.com/cayenne-l142961/carbet-le-sourou-kayaking-hiking-tour-t1005479/). La formule comprend l’aller-retour en pirogue, les kayaks et l’accès aux installations du camp.

## Rejoindre le bon embarcadère

Le départ se fait au **dégrad de la Comté**, c’est-à-dire à l’embarcadère, au point kilométrique 35 de la RN2. La fiche de réservation y signale un grand parking. Préparez votre trajet vers ce rendez-vous plutôt que vers le bourg de Roura.

Comptez ensuite environ **30 minutes de pirogue jusqu’au camp**. Le camp annonce des navettes à **10 h et 17 h 30** sur sa fiche de présentation. Les deux forfaits journée y sont indiqués de 10 h à 17 h 30. Faites confirmer l’heure de rendez-vous, le sens de chaque navette et l’heure d’arrivée au parking: ne supposez pas que 17 h 30 correspond à la fin du trajet retour. Les horaires de votre réservation priment.

## Kayak ou sentier, composer sa journée

Le Parc naturel régional décrit des parcours forestiers d’environ **une heure ou deux heures**, ponctués de panneaux sur la biodiversité. Avec des enfants qui aiment s’arrêter pour observer, le parcours court permet de garder du temps pour le reste. Les durées annoncées restent des repères auxquels ajouter vos pauses.

Destination Parcs précise que la randonnée peut se faire de manière autonome ou accompagnée. Pour bénéficier d’explications avec un accompagnateur, renseignez-vous sur sa disponibilité et le prix éventuel lors de la réservation.

Le kayak permet d’explorer à votre rythme la crique qui borde le camp. Demandez à l’équipe le parcours autorisé et les consignes du jour avant de vous engager.

La journée présentée par Le Sourou sur Bon Ti Koté prévoit aussi des jeux de société et un coin lecture dans le carbet principal.

## Apporter le déjeuner et protéger les affaires sèches

**Le déjeuner et les boissons sont à prévoir.** L’offre GetYourGuide annonce des tables, de la vaisselle, un barbecue et une plaque à gaz à disposition pour le repas. Un pique-nique prêt à manger permet de profiter de la pause sans passer du temps à cuisiner.

Dans le sac de la journée, prévoyez:

- de l’eau pour chacun, le déjeuner et une collation;
- des chaussures fermées pour les sentiers;
- un maillot, une serviette et des vêtements de rechange;
- un chapeau et une protection contre la pluie;
- une pochette ou un sac étanche pour les papiers, le téléphone et le change.

## Budget et ouverture à confirmer

La fiche de présentation du camp sur Bon Ti Koté distingue deux forfaits journée:

- **Sans kayak:** 30 € par adulte et 15 € par enfant, soit 90 € pour deux adultes et deux enfants au tarif enfant.
- **Avec kayak:** 35 € par adulte et 15 € par enfant, soit 100 € pour la même famille.

Ces budgets sont indicatifs, hors éventuels frais de service. Pour la journée avec kayak publiée séparément par Le Sourou, le tarif adulte s’applique dès 13 ans et le tarif enfant de 4 à 12 ans. Faites confirmer les tranches d’âge de la formule sans kayak et les conditions d’accueil des moins de 4 ans. Ces forfaits ne sont pas les tarifs GetYourGuide: vérifiez le total de votre réservation. Les conditions d’annulation diffèrent aussi: GetYourGuide annonce un remboursement intégral jusqu’à 24 heures avant l’activité; pour la « Journée Carbet » sur Bon Ti Koté, il est annoncé si l’annulation intervient au moins cinq jours avant. Vérifiez toujours les conditions de l’offre choisie.

Au 7 décembre 2026, la journée avec kayak publiée par le camp sur Bon Ti Koté affiche des créneaux les **11 et 13 décembre 2026**, dont l’un est indiqué complet, sans garantie de places restantes pour l’autre. Destination Parcs signale une fermeture pendant les vacances de fin d’année, sans calendrier précis, alors que le camp annonce une ouverture sur réservation. Faites confirmer les dates d’ouverture avant d’organiser votre déplacement.

Pour vérifier ces éléments et l’accueil des enfants, les coordonnées du camp publiées par le Parc sont le **06 94 38 40 20** et **carbet.sourou@gmail.com**.

## Prolonger la sortie par une nuit à Roura

Si vous prévoyez un week-end, le Lodge Kunawalu, dans le bourg de Roura, dispose d’une cuisine et accueille jusqu’à quatre personnes selon la présentation de l’hébergeuse. Vous pouvez [consulter le Lodge Kunawalu sur Booking.com](https://www.booking.com/hotel/gf/lodge-kunawalu.fr.html). Vérifiez les couchages proposés pour votre famille et le trajet jusqu’au dégrad de la Comté.

Pour consacrer une autre journée à la forêt, notre guide de la [réserve Trésor à Roura en famille](/articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/) présente ses sentiers pédagogiques en accès libre.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/activites/pripris-de-yiyi-en-famille-decouvrir-les-marais-de-sinnamary/ | Pripris de Yiyi en famille: découvrir les marais de Sinnamary | activites | Sinnamary, Guyane, Guyane
- /articles/voyages/saint-laurent-du-maroni-en-famille-deux-jours-entre-le-camp-de-la-transportation-et-le-maroni/ | Saint-Laurent-du-Maroni en famille: deux jours entre le camp de la Transportation et le Maroni | voyages | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/voyages/saul-en-famille-preparer-un-sejour-au-coeur-de-la-foret-guyanaise/ | Saül en famille: préparer un séjour au cœur de la forêt guyanaise | voyages | Saül, Guyane, Guyane
- /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage | sorties | Rémire-Montjoly, Guyane, Guyane
- /articles/voyages/azay-le-rideau-en-famille-une-journee-entre-chateau-et-troglodytes/ | Azay-le-Rideau en famille: une journée entre château et troglodytes | voyages | Azay-le-Rideau, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | Centre spatial guyanais à Kourou: 3 expériences gratuites et un musée en famille | bons-plans | Kourou, Guyane, Guyane
- /articles/parentalite/aide-a-domicile-caf-en-guyane-qui-peut-la-demander-et-combien-reste-t-il-a-payer/ | Aide à domicile Caf en Guyane: qui peut la demander et combien reste-t-il à payer? | parentalite | Cayenne, Guyane, Guyane
- /articles/cuisine/couac-ou-cassave-lequel-choisir-pour-un-repas-familial-en-guyane/ | Couac ou cassave: lequel choisir pour un repas familial en Guyane? | cuisine | Cayenne, Guyane, Guyane
- /articles/activites/vakans-o-peyi-remire-montjoly-2026/ | Vakans o péyi à Rémire-Montjoly: un accueil de loisirs pour les 3 à 12 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/activites/bouge-tes-vacances-remire-montjoly-2026/ | Bouge tes vacances 2026 à Rémire-Montjoly: le programme multisports pour les 6 à 13 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/sorties/gouffre-de-proumeyssac-avec-des-enfants-visite-classique-ou-descente-en-nacelle/ | Gouffre de Proumeyssac avec des enfants: visite classique ou descente en nacelle ? | sorties | Audrix, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/a-sainte-rose-decouvrir-le-grand-cul-de-sac-marin-en-bateau-en-famille/ | À Sainte-Rose, découvrir le Grand Cul-de-Sac Marin en bateau en famille | sorties | Sainte-Rose, Guadeloupe, Guadeloupe
- /articles/sorties/zoo-des-sables-en-famille-la-visite-d-hiver-et-de-printemps-animaux-horaires-et-budget/ | Zoo des Sables en famille: la visite d'hiver et de printemps, animaux, horaires et budget | sorties | Les Sables-d'Olonne, Vendée, Pays de la Loire
- /articles/sorties/grand-aquarium-de-saint-malo-en-famille-requins-bassins-tactiles-et-expedition-nautibus/ | Grand Aquarium de Saint-Malo en famille: requins, bassins tactiles et Expédition Nautibus | sorties | Saint-Malo, Ille-et-Vilaine, Bretagne

### Historique Radar lié

- refresh | /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | 2026-11-09T09:37:08.464Z
- refresh | /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | 2026-12-07T20:52:00.912Z
- refresh | /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | 2026-11-30T14:33:51.725Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
