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
title: "SnowWorld Amnéville en famille: luge, bouées ou ski ?"
subtitle: Âges minimums, tarifs et réservations pour une sortie à la neige en Moselle
summary: "Luge dès 3 ans, bouées dès 10 ans ou initiation au ski: comparez les conditions d'accès, le coût du matériel et les réservations à SnowWorld Amnéville."
slug: snowworld-amneville-en-famille-luge-bouees-ou-ski
status: published
publishedAt: 2026-11-01T00:58:13+01:00
updatedAt: 2026-11-09T17:37:32.543Z
category: activites
readingTime: 5
location:
  city: Amnéville
  department: Moselle
  region: Grand Est
topic:
  key: activites|amneville|snowworld-amneville-en-famille-luge-bouees-ou-ski|2026
  keywords:
    - SnowWorld Amnéville en famille
    - luge Amnéville
    - tubing Amnéville
    - ski indoor Moselle
image:
  src: /images/articles/2026/11/snowworld-amneville-en-famille-luge-bouees-ou-ski.webp
  alt: Piste de ski couverte du Snowhall à Amnéville lors d'une compétition en 2007
sources:
  - title: SnowWorld Amnéville - horaires, accès et services
    url: https://www.snowworld.com/fr/amneville
  - title: SnowWorld Amnéville - luge
    url: https://www.snowworld.com/fr/amneville/luge
  - title: SnowWorld Amnéville - tubing
    url: https://www.snowworld.com/en/amneville/tubing
  - title: SnowWorld Amnéville - ski, location et accès
    url: https://www.snowworld.com/fr/amneville/ski-snowboard
  - title: ESF Amnéville - cours de ski et tarifs
    url: https://www.esf-amneville.com/cours
  - title: SnowWorld Amnéville - offres grand public
    url: https://www.snowworld.com/fr/amneville/offres-grand-public
affiliate:
  enabled: true
  type: travel
  destination: Amnéville
reviewAt: 2026-11-23
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(11)/snowworld-amneville-en-famille-luge-bouees-ou-ski/index.md
  targetSha: b5ccb6fce6441beb07b92669e350a106a3f9104d
  targetUrl: /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/
  decision: Choisir entre luge, bouées et ski selon l'âge et la taille des enfants, avec un budget et des horaires fiables pour les vacances de Noël 2026
  affiliationPotential: "Hébergement Booking.com existant à conserver et revérifier: B&B HOTEL Amneville-les-Thermes (ancien Roi Soleil, Hagondange), chambres familiales et parking gratuit; vérifier capacité et conditions pour les dates, sans affirmer de tarif non consulté"
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: search_potential
    basis: Page visible avec 111 impressions, 1 clics et une position moyenne de 7.324 sur sept jours; intention de recherche à examiner.
    peakStart: 2026-11-30
    peakEnd: 2026-12-06
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 90
    recentImpressions: 111
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - SnowWorld Amnéville en famille
      - luge Amnéville
      - tubing Amnéville
      - ski indoor Moselle
---

## Mission retenue
Refresh de l'article SnowWorld Amnéville en famille: luge dès 3 ans, bouées dès 10 ans et 1,35 m, ski et cours ESF dès 5 ans, dans le complexe couvert d'Amnéville (Moselle).

## Pourquoi cette mission
Signal search_potential du snapshot du jour, et lacune indépendante vérifiée: l'article, revérifié le 9 novembre 2026 avec reviewAt au 23 novembre, annonce encore les compétitions des 14, 15, 21 et 22 novembre 2026, déjà passées, et ne dit rien des vacances de Noël en cours. Les candidats en chute rapide ne justifiaient pas mieux: Sainte-Chapelle a été mise à jour aujourd'hui même, Moissac a été refreshé cette nuit, et le programme détaillé de la Fête de la Truffe de Sarlat 2027 n'est toujours pas publié par l'office de tourisme.

## Décision du lecteur
Savoir quelle activité convient à chaque enfant pendant les vacances de Noël, ce qu'elle coûte réellement pour la famille, et comment réserver sans se déplacer pour rien les jours de fête.

## Faits à traiter
- Retirer les compétitions de novembre 2026, passées, et vérifier sur les pages officielles s'il existe des fermetures ou horaires réduits de piste annoncés pour la suite de la saison.
- Ajouter le cadre des vacances de Noël: horaires officiels 10 h à 22 h tous les jours du 2 novembre au 2 mai, aucun horaire particulier publié pour les 24, 25, 31 décembre et 1er janvier dans les sources consultées le 24 décembre 2026; inviter à appeler le 03 56 71 99 90 avant de venir ces jours-là, sans affirmer une ouverture ou une fermeture non établie. Signaler l'affluence des vacances et l'intérêt de réserver en ligne ce qui peut l'être (tubing, ski), la luge restant vendue uniquement à la caisse.
- Revérifier tous les tarifs datés du 9 novembre sur les pages officielles: luge 9,95 € l'heure puis 7,50 €, accompagnant gratuit pour un enfant de 3 à 12 ans, tubing 9,95 €, location skis ou snowboard avec chaussures 14,95 €, combinaison 10,95 €, casiers 2 €, supplément guichet de 3 € pour les forfaits ski, cours ESF dès 56 € et stages enfants dès 135 €. Ne conserver que ce que les pages actuelles confirment et dater la revérification.
- Préserver ce qui fonctionne: conditions d'âge et de taille par activité, casque et gants obligatoires, durée du forfait comptée dès les portiques, accès TER Hagondange et bus, lien interne vers Luminescences.
- Mettre à jour reviewAt en cohérence avec la saison (fin des horaires d'hiver début mai 2027).

## Sources de départ
- SnowWorld Amnéville, page principale et horaires: https://www.snowworld.com/fr/amneville
- SnowWorld Amnéville, luge: https://www.snowworld.com/fr/amneville/luge
- SnowWorld Amnéville, tubing: https://www.snowworld.com/en/amneville/tubing
- SnowWorld Amnéville, ski et location: https://www.snowworld.com/fr/amneville/ski-snowboard
- SnowWorld Amnéville, offres grand public: https://www.snowworld.com/fr/amneville/offres-grand-public
- ESF Amnéville, cours et tarifs: https://www.esf-amneville.com/cours

## Affiliation
Conserver l'hébergement existant: B&B HOTEL Amneville-les-Thermes sur Booking.com, ancien Hôtel Roi Soleil, rue de l'Europe à Hagondange, identité corroborée le 24 décembre 2026 par des fiches tierces concordantes (parking gratuit, chambres familiales). Revérifier la fiche partenaire exacte selon la procédure du runtime, capacité et conditions pour les dates; ne pas affirmer de tarif ni de disponibilité non consultés, et ne pas retirer l'offre au seul motif d'un accès direct refusé. Aucun lien de réservation concurrent dans le corps.

## Continuations internes
- Luminescences à Amnéville, déjà lié: garder le renvoi pour combiner neige couverte et lanternes du zoo.
- Zoo d'Amnéville en hiver: renvoi possible si utile, sans redévelopper la visite du zoo dans cet article.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/snowworld-amneville-en-famille-luge-bouees-ou-ski/index.md

---
title: "SnowWorld Amnéville en famille: luge, bouées ou ski ?"
subtitle: Âges minimums, tarifs et réservations pour une sortie à la neige en Moselle
summary: "Luge dès 3 ans, bouées dès 10 ans ou initiation au ski: comparez les conditions d'accès, le coût du matériel et les réservations à SnowWorld Amnéville."
slug: snowworld-amneville-en-famille-luge-bouees-ou-ski
status: published
publishedAt: 2026-11-01T00:58:13+01:00
updatedAt: 2026-11-09T17:37:32.543Z
category: activites
readingTime: 5
location:
  city: Amnéville
  department: Moselle
  region: Grand Est
topic:
  key: activites|amneville|snowworld-amneville-en-famille-luge-bouees-ou-ski|2026
  keywords:
    - SnowWorld Amnéville en famille
    - luge Amnéville
    - tubing Amnéville
    - ski indoor Moselle
image:
  src: /images/articles/2026/11/snowworld-amneville-en-famille-luge-bouees-ou-ski.webp
  alt: Piste de ski couverte du Snowhall à Amnéville lors d'une compétition en 2007
sources:
  - title: SnowWorld Amnéville - horaires, accès et services
    url: https://www.snowworld.com/fr/amneville
  - title: SnowWorld Amnéville - luge
    url: https://www.snowworld.com/fr/amneville/luge
  - title: SnowWorld Amnéville - tubing
    url: https://www.snowworld.com/en/amneville/tubing
  - title: SnowWorld Amnéville - ski, location et accès
    url: https://www.snowworld.com/fr/amneville/ski-snowboard
  - title: ESF Amnéville - cours de ski et tarifs
    url: https://www.esf-amneville.com/cours
  - title: SnowWorld Amnéville - offres grand public
    url: https://www.snowworld.com/fr/amneville/offres-grand-public
affiliate:
  enabled: true
  type: travel
  destination: Amnéville
reviewAt: 2026-11-23
---

<!-- article-image-credit -->
*Photo: [uploaded by User:Tom2](https://commons.wikimedia.org/wiki/File:Amn%C3%A9ville_Snowhall_indoor_ski_slope.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Envie de faire découvrir la neige aux enfants sans partir à la montagne ? À Amnéville, en Moselle, **SnowWorld propose des pistes de glisse couvertes toute l'année**, autour de **−5 °C**. On peut y faire de la luge, descendre en bouée gonflable ou apprendre à skier. Le budget et la réservation varient selon l'activité.

## Luge, bouées ou ski: quelle activité choisir ?

### La luge dès 3 ans, pour une première glisse

La luge se pratique dans un espace dédié. Elle coûte **9,95 € par personne pour une heure**, puis **7,50 € pour une heure supplémentaire**. La luge, les chaussures et le casque sont fournis; il faut apporter des vêtements chauds et des gants.

**Pour un enfant de 3 à 12 ans muni d'un billet luge, un adulte accompagnant peut accéder gratuitement à la piste.** Cet accès permet de l'accompagner, pas de faire gratuitement de la luge à sa place.

Les billets sont vendus **uniquement à la caisse**, sans réservation en ligne. Pour vérifier la disponibilité avant de venir, appelez le **03 56 71 99 90**. Les luges personnelles sont interdites. Les conditions détaillées figurent dans les sources officielles en fin d'article.

### Les bouées dès 10 ans et 1,35 m, pour les plus grands

Le *tubing* consiste à dévaler une piste enneigée dans une bouée gonflable. Il faut **avoir au moins 10 ans et mesurer au moins 135 cm**: les deux conditions sont obligatoires. Aucun apprentissage du ski n'est nécessaire.

Le tarif est de **9,95 € par personne pour une heure**, enfants de 10 à 12 ans et adultes compris. Chaque participant descend seul dans sa bouée. **Casque et gants sont obligatoires**; les casques sont prêtés gratuitement.

Contrairement à la luge, le tubing se **réserve en ligne** sur le site de SnowWorld.

### Le ski dès 5 ans, avec ou sans cours

Pour apprendre à skier, l'**ESF d'Amnéville** propose des cours particuliers dès **5 ans**. Une leçon de 55 minutes coûte **à partir de 56 € pour une ou deux personnes de même niveau**. Les stages enfants commencent à **135 € pour quatre séances d'1 h 30**, soit six heures au total.

**Le prix du cours n'inclut ni le forfait d'accès aux pistes ni la location du matériel.** Réservez le cours auprès de l'ESF Amnéville, puis prévoyez séparément le forfait et l'équipement auprès de SnowWorld.

Pour les familles qui savent déjà skier, le complexe dispose d'une petite piste adaptée aux débutants et d'une grande piste de **620 mètres**, avec des passages bleus et rouges. Les tarifs des forfaits changent selon la durée et la période: vérifiez le tarif du forfait avant de réserver.

## Quel budget prévoir en famille ?

Trois repères pour une heure d'activité ou une première leçon:

- **Deux enfants de 6 et 9 ans à la luge: 19,90 €** pour une heure, avec un adulte accompagnant admis gratuitement par enfant selon les conditions de SnowWorld.
- **Un parent et un adolescent au tubing: 19,90 €** pour une heure, si tous deux respectent les conditions d'âge et de taille.
- **Un enfant en cours particulier de ski: à partir de 70,95 € hors forfait d'accès**, soit 56 € de cours et 14,95 € de location skis, chaussures et casque. Le total réel est supérieur dès qu'on ajoute le forfait d'accès.

Pour le ski sans cours, la grille de location de SnowWorld affiche actuellement **14,95 € pour les skis ou le snowboard avec chaussures**, casque prêté gratuitement. Une combinaison peut être louée **10,95 €**, les casiers coûtent **2 €** et les gants doivent être apportés ou achetés sur place.

SnowWorld propose aussi un forfait ski **Friends & Family** d'une, deux ou quatre heures, **sans matériel inclus**. Vérifiez le prix du créneau choisi avant de réserver. Pour les forfaits ski, SnowWorld annonce **un supplément de 3 € pour un paiement au guichet**: vérifiez le prix final avant l'achat. Ce supplément, indiqué sur la page ski, ne doit pas être étendu sans confirmation à la luge, vendue uniquement sur place. Ajoutez le transport, les vêtements nécessaires et le repas.

*Tarifs revérifiés sur les pages officielles le 9 novembre 2026, susceptibles d'évoluer.*

## Préparer la visite: équipement, horaires et règles

Sur les pistes, prévoyez une tenue d'hiver et **des gants obligatoires**. Le casque est également obligatoire pour le ski et les bouées; SnowWorld en prête gratuitement. Le restaurant Chalet 55° et le snack permettent aux accompagnants de patienter dans un espace plus tempéré.

**La durée du forfait commence au passage des portiques** et ne s'arrête pas pour une pause. Récupérez donc le matériel et changez-vous avant d'entrer sur les pistes. Les jeux libres dans la neige sont interdits et le complexe ne propose pas de garde d'enfants.

Les horaires officiels indiquent **10 h à 22 h tous les jours du 2 novembre au 2 mai**. Attention: SnowWorld annonce des compétitions les **14, 15, 21 et 22 novembre 2026**; la grande piste n'ouvrira qu'à **14 h** ces jours-là. Vérifiez toujours le créneau de la piste et de l'activité avant de partir.

## Où se trouve SnowWorld Amnéville ?

<!-- article-image-body:01 -->

![Bâtiment voyageurs de la gare SNCF d'Hagondange, point d'arrivée possible en TER](/images/articles/2026/11/snowworld-amneville-en-famille-luge-bouees-ou-ski-body-01.webp)

*Photo: [Alexandre Chapus (Coyote du 86)](https://commons.wikimedia.org/wiki/File:Gare_SNCF_d%27Hagondange.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le complexe se situe **chemin des Terrasses du Soleil, 57360 Amnéville**, dans le Centre thermal et touristique. **Le parking est gratuit**, avec des emplacements réservés aux personnes à mobilité réduite. SnowWorld accueille les personnes en situation de handicap; pour l'accès aux pistes, il recommande un accompagnant, qui doit disposer de son propre forfait. Le ski assis est possible avec son matériel et une pratique suffisante.

Sans voiture, SnowWorld indique un TER jusqu'à **Hagondange**, puis un trajet à pied en montée vers le centre thermal. Autres possibilités mentionnées dans ses informations d'accès: le bus **77**, ou le **48** jusqu'à la mairie d'Amnéville, suivi de la navette **TR'AMM**. Vérifiez les correspondances et le retour avant de partir.

## Prolonger la sortie à Amnéville

Pour les familles qui viennent de loin, le [B&B HOTEL Amneville-les-Thermes sur Booking.com](https://www.booking.com/hotel/fr/roi-soleil-amneville-les-thermes.fr.html) est situé dans le secteur de loisirs, avec **chambres familiales et parking gratuit**. Vérifiez la capacité de la chambre et les conditions de séjour pour vos dates.

Vous pouvez aussi compléter votre escapade avec les lanternes du zoo: notre guide de [Luminescences à Amnéville en famille](https://www.fam-space.fr/articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/) explique les différentes formules de visite.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/zoo-d-amneville-en-famille-en-hiver-preparer-sa-visite/ | Zoo d’Amnéville en famille en hiver: préparer sa visite | voyages | Amnéville, Moselle, Grand Est
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/sorties/musee-cour-or-metz-ateliers-famille-ete-2026/ | Musée de La Cour d’Or à Metz en famille: prochains ateliers en septembre 2026 | sorties | Metz, Moselle, Grand Est
- /articles/activites/avoriaz-en-famille-sans-skier-aquariaz-luge-patinoire-et-activites-hors-ski/ | Avoriaz en famille sans skier: Aquariaz, luge, patinoire et activités hors-ski | activites | Avoriaz, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/animation-estivale-metz-2026-enfants/ | Animation estivale Metz 2026: inscription et activités gratuites | activites | Metz, Moselle, Grand Est
- /articles/voyages/luchon-superbagneres-en-famille-ski-luge-et-thermes/ | Luchon-Superbagnères en famille: ski, luge et thermes | voyages | Bagnères-de-Luchon, Haute-Garonne, Occitanie
- /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/ | Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver | voyages | Les Avanchers-Valmorel, Savoie, Auvergne-Rhône-Alpes
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/voyages/dormir-au-parc-sainte-croix-avec-des-enfants-lodge-repas-et-acces-au-parc/ | Dormir au Parc Sainte-Croix avec des enfants: lodge, repas et accès au parc | voyages | Rhodes, Moselle, Grand Est
- /articles/activites/bonifacio-par-la-mer-en-hiver-la-balade-en-bateau-de-75-minutes-en-famille/ | Bonifacio par la mer en hiver: la balade en bateau de 75 minutes en famille | activites | Bonifacio, Corse-du-Sud, Corse
- /articles/activites/les-franciscaines-a-deauville-en-famille-musee-mediatheque-et-cloitre-a-l-abri/ | Les Franciscaines à Deauville en famille: musée, médiathèque et cloître à l'abri | activites | Deauville, Calvados, Normandie
- /articles/activites/manoir-de-l-automobile-a-loheac-en-famille-400-vehicules-vieux-metiers-et-visite-gratuite-avant-10-ans/ | Manoir de l'Automobile à Lohéac en famille: 400 véhicules, vieux métiers et visite gratuite avant 10 ans | activites | Lohéac, Ille-et-Vilaine, Bretagne
- /articles/activites/chateau-de-la-buzine-en-famille-sempe-le-petit-nicolas-et-le-parc-de-pagnol-a-marseille/ | Château de la Buzine en famille: Sempé, le Petit Nicolas et le parc de Pagnol à Marseille | activites | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/aquarium-de-paris-en-famille-meduses-requins-et-spectacles-compris-dans-le-billet/ | Aquarium de Paris en famille: méduses, requins et spectacles compris dans le billet | activites | Paris, Paris, Île-de-France
- /articles/activites/musee-unterlinden-en-famille-partir-a-la-rencontre-des-monstres-a-colmar/ | Musée Unterlinden en famille: partir à la rencontre des monstres à Colmar | activites | Colmar, Haut-Rhin, Grand Est

### Historique Radar lié

- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- opportunity | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-10-22T09:37:18.560Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-13T10:29:37.013Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-29T13:36:14.323Z
- refresh | /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | 2026-12-10T11:52:23.472Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
