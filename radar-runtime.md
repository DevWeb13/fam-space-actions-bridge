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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
title: "Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille"
subtitle: "Pachamama: tarifs 2026, billet soirée ou journée et parcours avec les enfants"
summary: "Du 17 octobre 2026 au 7 mars 2027, préparez Thoiry Lumières Sauvages: tarifs 2026, billets soirée ou journée, budgets et conseils pour les familles."
category: evenements
location:
  city: Thoiry
  department: Yvelines
  region: Île-de-France
image:
  src: /images/articles/2026/10/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille.webp
  alt: Façade principale du château de Thoiry, photographiée en journée hors festival des Lumières Sauvages.
sources:
  - title: Wow Safari Thoiry - Lumières Sauvages 2026-2027
    url: https://www.thoiry.net/thoiry-lumieres-sauvages/
  - title: Wow Safari Thoiry - Tarifs
    url: https://www.thoiry.net/tarifs/
  - title: Wow Safari Thoiry - Calendrier et horaires
    url: https://www.thoiry.net/calendrier-et-horaires/
  - title: Wow Safari Thoiry - Informations pratiques
    url: https://www.thoiry.net/informations-pratiques/
eventEndsAt: 2027-03-07
topic:
  key: evenements|thoiry|thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille|2026
  keywords:
    - Thoiry Lumières Sauvages 2026 2027
    - Thoiry Pachamama tarifs enfants
    - billet soirée ou journée Thoiry
slug: thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille
status: published
publishedAt: 2026-10-24T19:30:32.602Z
updatedAt: 2026-11-13T16:33:40.185Z
readingTime: 6
affiliate:
  enabled: true
  type: travel
  destination: Thoiry
reviewAt: 2026-12-15
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/index.md
  targetSha: df896ebab5294950eb0be25721ce0bdf3fb4c64f
  targetUrl: /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/
  decision: Choisir, pendant les vacances de Noël puis pour la suite de la saison, entre le billet soirée seule et le billet journée avec les animaux, au prix et aux conditions réellement en vigueur pour la date retenue
  affiliationPotential: Conserver le billet Safari Thoiry Klook existant après revérification de sa couverture des Lumières Sauvages et de son âge adulte, et l'hébergement Booking.com Thoiry Etoile Lodge existant après revérification de la fiche, sans affirmer prix ni disponibilité non consultés
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-08
    peakEnd: 2026-12-14
    recentStart: 2026-12-15
    recentEnd: 2026-12-21
    peakImpressions: 331
    recentImpressions: 217
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Thoiry Lumières Sauvages 2026 2027
      - Thoiry Pachamama tarifs enfants
      - billet soirée ou journée Thoiry
---

## Mission retenue
Refresh de l'article Thoiry Lumières Sauvages 2026-2027, centré sur la grille tarifaire de Noël désormais en vigueur et sur le choix soirée seule ou journée complète.

## Pourquoi cette mission
Le snapshot du jour signale une baisse d'impressions sans cause établie, mais l'amélioration repose sur un fait indépendant et vérifié le 23 décembre sur la page tarifs officielle du parc : le billet Futé a changé depuis la vérification du 13 novembre reprise dans l'article. Il est présenté comme une offre exclusive des vacances de Noël à 29 € par adulte dès 11 ans et 19 € par enfant de 3 à 10 ans, à réserver en ligne au moins 5 jours à l'avance, au lieu des 30 € et 21 € avec sept jours d'avance encore annoncés. Les comparaisons budgétaires de l'article sont donc fausses pour les familles qui réservent maintenant, et sa date de révision du 15 décembre est dépassée. Les articles en chute rapide examinés avant celui-ci n'ont pas montré de lacune aussi nette et immédiate.

## Décision du lecteur
Savoir quelle formule coûte réellement le moins cher pour sa composition familiale et sa date, entre soirée seule au tarif de Noël, billet Futé de Noël, billet Liberté et Pack Famille, et comprendre les délais et conditions qui peuvent faire perdre l'avantage affiché.

## Faits à traiter
- Corriger le billet Futé : offre exclusive des vacances de Noël selon la page tarifs officielle consultée le 23 décembre, 29 € adulte dès 11 ans, 19 € enfant de 3 à 10 ans, 18 € PSH, réservation en ligne au moins 5 jours à l'avance, valable le jour choisi ou le lendemain si le parc ouvre, non remboursable, non échangeable, non modifiable, accès aux Lumières Sauvages lorsqu'elles ont lieu. Vérifier dans la billetterie officielle jusqu'à quelle date cette offre est vendue et la première date achetable au moment de la rédaction, sans déduire un délai exact non affiché.
- Recalculer les budgets : pour deux adultes et deux enfants de 3 à 10 ans, le Futé de Noël donne 96 € au lieu des 102 € annoncés, contre 88 € pour la soirée seule du 19 décembre au 2 janvier et 118 € en Liberté. Pour deux adultes et trois enfants de 3 à 10 ans, cinq billets Futé donnent 115 €, donc moins que le Pack Famille à 118 € : inverser la conclusion actuelle, en gardant les conditions de chaque formule.
- Corriger les conditions du billet Liberté : la page officielle indique désormais un droit de rétractation de 14 jours calendaires pour les billets non utilisés, alors que l'article le dit non remboursable, non échangeable et non modifiable. Reprendre exactement le périmètre officiel, sans l'étendre aux autres billets.
- Conserver et dater clairement ce qui reste vrai : soirée seule 23 € adulte et 19 € enfant, 25 € adulte du 19 décembre 2026 au 2 janvier 2027, gratuité avant 3 ans sur justificatif, tarif PSH 18 €, Liberté 34 € et 25 € valable jusqu'au 31 décembre 2026, Pack Famille 118 € pour deux adultes et trois enfants de 3 à 10 ans acheté au moins la veille pour une date précise. Ne pas présenter les prix journée 2026 comme garantis pour janvier à mars 2027.
- Vérifier le calendrier officiel d'ouverture pour les jours de fêtes et la suite de saison, notamment les 24, 25 et 31 décembre et le 1er janvier, ainsi que les soirées de janvier à mars 2027 si elles sont publiées. La page calendrier consultée en phase 1 ne restituait pas les dates en texte : ne rien affirmer sans lecture effective du calendrier ou de la billetterie, et garder une formulation conditionnelle sinon.
- Préserver les informations encore utiles : parcours Pachamama d'environ 1 h 30 sur chemin forestier, poussette à grandes roues conseillée, contradiction officielle sur l'accessibilité PMR et contact du parc avant réservation, arrivée après 14 h insuffisante pour les deux circuits animaliers, restauration et pauses sur le parcours, application facultative.

## Sources de départ
- Page tarifs officielle du parc, consultée le 23 décembre 2026 : https://www.thoiry.net/tarifs/
- Page officielle du festival : https://www.thoiry.net/thoiry-lumieres-sauvages/
- Calendrier et horaires officiels : https://www.thoiry.net/calendrier-et-horaires/
- Informations pratiques officielles : https://www.thoiry.net/informations-pratiques/

## Affiliation
Le lien Klook existant pour le billet Safari Thoiry est à conserver seulement après revérification qu'il couvre bien les Lumières Sauvages à la date choisie, avec l'écart d'âge adulte déjà signalé, dès 12 ans chez le revendeur contre dès 11 ans au parc, et comparaison du total familial avec le Futé de Noël officiel. L'hébergement Booking.com existant, Thoiry Etoile Lodge, Sure Hotel Collection by Best Western, à Thoiry, est à préserver : l'identité de l'établissement, son adresse 38 rue de la Porte Saint Martin à Thoiry et l'existence d'une chambre familiale avec canapé-lit ont été corroborées par la fiche Best Western retrouvée en recherche le 23 décembre, mais la fiche Booking.com elle-même n'a pas été retrouvée par la recherche ciblée de phase 1. Revérifier la fiche partenaire exacte en phase 2 selon la procédure prévue, sans affirmer prix, disponibilité ni conditions d'annulation non consultés, et sans retirer l'hébergement au seul motif d'un accès direct refusé.

## Continuations internes
Le guide Wow Safari Thoiry en famille reste le relais pour les circuits animaliers et l'organisation d'une journée complète : ne pas redévelopper ces parties ici. L'article zoo de Thoiry en famille couvre la visite hors festival.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/index.md

---
title: "Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille"
subtitle: "Pachamama: tarifs 2026, billet soirée ou journée et parcours avec les enfants"
summary: "Du 17 octobre 2026 au 7 mars 2027, préparez Thoiry Lumières Sauvages: tarifs 2026, billets soirée ou journée, budgets et conseils pour les familles."
category: evenements
location:
  city: Thoiry
  department: Yvelines
  region: Île-de-France
image:
  src: /images/articles/2026/10/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille.webp
  alt: Façade principale du château de Thoiry, photographiée en journée hors festival des Lumières Sauvages.
sources:
  - title: Wow Safari Thoiry - Lumières Sauvages 2026-2027
    url: https://www.thoiry.net/thoiry-lumieres-sauvages/
  - title: Wow Safari Thoiry - Tarifs
    url: https://www.thoiry.net/tarifs/
  - title: Wow Safari Thoiry - Calendrier et horaires
    url: https://www.thoiry.net/calendrier-et-horaires/
  - title: Wow Safari Thoiry - Informations pratiques
    url: https://www.thoiry.net/informations-pratiques/
eventEndsAt: 2027-03-07
topic:
  key: evenements|thoiry|thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille|2026
  keywords:
    - Thoiry Lumières Sauvages 2026 2027
    - Thoiry Pachamama tarifs enfants
    - billet soirée ou journée Thoiry
slug: thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille
status: published
publishedAt: 2026-10-24T19:30:32.602Z
updatedAt: 2026-11-13T16:33:40.185Z
readingTime: 6
affiliate:
  enabled: true
  type: travel
  destination: Thoiry
reviewAt: 2026-12-15
---

<!-- article-image-credit -->
*Photo: [Harmonia Amanda](https://commons.wikimedia.org/wiki/File:PA00087655-Thoiry088.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **17 octobre 2026 au 7 mars 2027**, **Thoiry Lumières Sauvages** revient dans les Yvelines avec sa neuvième édition, *Sur les traces de Pachamama*. Le parcours nocturne rassemble plus de **3 000 sculptures lumineuses sur près de 3 km**. Les familles peuvent venir uniquement pour les illuminations ou visiter le safari et le zoo en journée avant de poursuivre le soir. **Le festival n'est pas ouvert tous les jours** de cette période.

## Billet soirée ou journée: tarifs et conditions

<!-- article-image-body:01 -->

![Girafes et zèbres sur le circuit safari en voiture de Thoiry, photographiés en avril 2022, hors festival.](/images/articles/2026/10/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille-body-01.webp)

<!-- /article-image-body:01 -->

Pour les **illuminations seules**, le billet coûte **23 € à partir de 11 ans** et **19 € de 3 à 10 ans**. Du **19 décembre 2026 au 2 janvier 2027**, le prix adulte passe à **25 €**, sans changement pour les enfants. L'entrée est gratuite avant 3 ans sur justificatif. Le tarif spécifique pour une personne en situation de handicap est affiché à **18 € sur justificatif**; les contraintes du parcours sont à vérifier avant l'achat. Le billet soirée n'inclut ni le safari ni le zoo en journée. Le parc indique qu'il est possible de l'acheter en ligne ou sur place.

Les **billets journée** comprennent le safari en voiture, le zoo à pied et les illuminations **si le festival est ouvert le soir de la visite**. Les offres affichées pour 2026, vérifiées le **13 novembre 2026**, sont:

- **Liberté: 34 € à partir de 11 ans, 25 € de 3 à 10 ans.** Utilisable les jours d'ouverture jusqu'au **31 décembre 2026**, sans réservation de date. Non remboursable, non échangeable et non modifiable; l'accès n'est pas garanti en cas de forte affluence.
- **Futé: 30 € à partir de 11 ans, 21 € de 3 à 10 ans.** Cette formule figure toujours parmi les tarifs publiés, avec achat en ligne **au moins sept jours avant** et une visite possible le jour choisi ou le lendemain si le parc est ouvert. Non remboursable, non échangeable et non modifiable. Vérifiez sa disponibilité pour votre date avant de compter sur ce prix.
- **Pack Famille: 118 € pour exactement deux adultes et trois enfants de 3 à 10 ans.** Achat en ligne au moins la veille, billet daté valable uniquement le jour choisi. Ce n'est pas un forfait pour deux adultes et deux enfants.

Une ancienne promotion Futé « Prolongez l'été » à **25 €** concernait uniquement les achats du 7 septembre au 12 octobre 2026 et les visites jusqu'au 15 octobre. **Elle est expirée** et ne remplace pas le Futé classique à 30/21 €.

Le **Pass Annuel** comprend également les illuminations les soirs où elles ont lieu. Les prix des billets journée et du Pack Famille indiqués ici sont ceux affichés pour **2026**: ne les considérez pas comme garantis pour janvier, février ou mars **2027**.

Pour une journée avec les animaux, [le billet Safari Thoiry sur Klook](https://tp.media/r?campaign_id=137&marker=728434&p=4110&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.klook.com%2Ffr%2Factivity%2F139228-safari-thoiry-ticket-in-france%2F) mentionne l'accès aux Lumières Sauvages en hiver. **Vérifiez que la date choisie et l'édition 2026-2027 sont bien couvertes avant de payer.** Le revendeur applique le tarif adulte **dès 12 ans**, alors que le parc l'applique **dès 11 ans**: comparez le prix final selon l'âge de vos enfants. Cette offre ne doit pas être confondue avec un billet pour les seules illuminations.

## Combien coûte la sortie pour quatre personnes ?

Pour **deux adultes et deux enfants de 3 à 10 ans**, hors trajet et repas, selon les tarifs publiés au 13 novembre 2026:

- **Soirée seule: 84 €**, ou **88 €** du 19 décembre au 2 janvier.
- **Journée avec billets Futé et illuminations: 102 €**, sous réserve que la formule soit achetable pour la date retenue, que le délai de sept jours soit respecté et que le festival ouvre ce soir-là.
- **Journée avec billets Liberté et illuminations: 118 €**, pour une visite avant fin 2026 lorsque le festival ouvre.

Ces budgets sont des **calculs à partir des tarifs publiés**, pas une garantie de disponibilité. Pour une visite en **2027**, refaites le calcul avec les prix proposés à votre date.

Si les enfants souhaitent surtout voir les lumières, la soirée suffit. Si vous souhaitez aussi observer les animaux, le billet journée évite de payer une seconde entrée, mais implique une visite beaucoup plus longue. Pour **deux adultes et trois enfants de 3 à 10 ans**, le Pack Famille à **118 €** est moins cher que cinq billets Futé à **123 €**, si ces formules sont proposées à votre date.

Les circuits animaliers, les aires de jeux, le camion brousse et l'organisation d'une journée entière sont détaillés dans notre [guide Wow Safari Thoiry en famille](/articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/).

## Quels jours et à quelle heure venir ?

Le festival est programmé **du 17 octobre 2026 au 7 mars 2027**, mais **pas chaque soir**. Il ouvre généralement de **17 h à 21 h**, avec une **dernière entrée à 20 h**. Certaines soirées se terminent à **20 h** (dernière entrée à **19 h**) et d'autres commencent à **18 h**. Comptez **environ 1 h 30** pour la promenade.

Vérifiez le calendrier et les éventuelles annonces de fermeture du parc avant de partir, même si vous détenez un billet journée: les horaires et ouvertures peuvent changer, notamment avec la météo. Pour voir les animaux avant les lumières, arrivez suffisamment tôt. Le parc avertit qu'une arrivée **après 14 h** ne permet pas de parcourir intégralement ses deux circuits animaliers.

## Le parcours Pachamama avec des enfants

L'histoire suit un aventurier à travers les océans, le Groenland, la Mongolie, l'Inde et le Pérou, à la recherche d'un secret lié à **Pachamama**, figure de la Terre-Mère dans les cultures andines. Sculptures, lumières et ambiance sonore accompagnent la promenade.

Le circuit se déroule **dehors, sur un chemin forestier non aménagé**. Des chaussures adaptées à un sol humide et une **poussette à grandes roues** sont préférables avec de jeunes enfants. **Attention à l'accessibilité:** la page officielle du festival évoque l'accès des fauteuils adaptés, mais la page des tarifs indique que le parcours forestier n'est **pas adapté aux personnes à mobilité réduite**. Ces deux indications ne permettent pas de garantir l'accessibilité dans toutes les situations. **Contactez le parc au 01 34 87 40 67 avant de réserver** si un membre de votre famille utilise un fauteuil ou rencontre des difficultés de déplacement.

L'application gratuite **WOW Animal Explorer** déclenche des contenus sonores géolocalisés. Elle est **facultative**; pour l'utiliser sans connexion pendant la visite, téléchargez le parcours à l'avance et activez la localisation.

Pour les pauses, le parc annonce des **boissons chaudes, crêpes, gaufres et snacks**, notamment dans un chalet, ainsi qu'une offre de restauration au **Café Delicio**. Des **toilettes, tables de pique-nique et espaces abrités** sont également indiqués sur le parcours.

## Dormir à proximité après les illuminations

Pour un séjour dans les Yvelines, [Thoiry Etoile Lodge, Sure Hotel Collection by Best Western, sur Booking.com](https://www.booking.com/hotel/fr/auberge-du-chac-teau.fr.html) se trouve à Thoiry et propose notamment des chambres familiales. Renseignez **le nombre et l'âge des enfants** pour vérifier la capacité réelle, les disponibilités et le prix aux dates de votre visite. L'hébergement ne comprend pas automatiquement les billets du festival.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/ | Wow Safari Thoiry en famille: tarifs 2026, billets et durée | activites | Thoiry, Yvelines, Île-de-France
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/coeur-de-ville-en-lumieres-2026-avec-des-enfants-comment-preparer-la-soiree-sans-voiture/ | Cœur de Ville en Lumières 2026 avec des enfants: comment préparer la soirée sans voiture? | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/nausicaa-a-la-toussaint-2026-ateliers-en-journee-ou-nocturne-d-halloween/ | Toussaint 2026 à Nausicaá: ateliers en journée et nocturne d’Halloween | evenements | Boulogne-sur-Mer, Pas-de-Calais, Hauts-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/activites/petits-architectes-a-la-villa-savoye-de-poissy-une-visite-en-famille/ | Petits architectes à la villa Savoye de Poissy: une visite en famille | activites | Poissy, Yvelines, Île-de-France
- /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | Musée Maurice Denis en famille: jeux gratuits, ateliers et tarifs | evenements | Saint-Germain-en-Laye, Yvelines, Île-de-France
- /articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/ | Musée du Jouet de Poissy en famille: visite, tarifs et exposition sur le précinéma | voyages | Poissy, Yvelines, Île-de-France
- /articles/voyages/chateau-de-versailles-depuis-paris-avec-des-enfants-rer-c-train-n-ou-l/ | Château de Versailles depuis Paris avec des enfants: RER C, train N ou L ? | voyages | Versailles, Yvelines, Île-de-France
- /articles/voyages/rambouillet-en-famille-sans-voiture-un-week-end-entre-ferme-chateau-et-trains-miniatures/ | Rambouillet en famille sans voiture: un week-end entre ferme, château et trains miniatures | voyages | Rambouillet, Yvelines, Île-de-France
- /articles/sorties/chateau-de-breteuil-en-famille-contes-de-perrault-jardins-et-visite-du-chateau/ | Château de Breteuil en famille: contes de Perrault, jardins et visite du château | sorties | Choisel, Yvelines, Île-de-France
- /articles/evenements/vacances-royales-2026-a-versailles-animations-napoleon-dates-et-billets-en-famille/ | Vacances royales 2026 à Versailles: animations Napoléon, dates et billets | evenements | Versailles, Yvelines, Île-de-France
- /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | Halloween 2026 à France Miniature avec des enfants: billets et visite | sorties | Élancourt, Yvelines, Île-de-France
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie

### Historique Radar lié

- opportunity | /articles/voyages/chateau-de-versailles-depuis-paris-avec-des-enfants-rer-c-train-n-ou-l/ | 2026-10-31T07:32:47.278Z
- opportunity | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-10-19T19:48:02.164Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- opportunity | /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | 2026-10-08T18:25:52.752Z
- opportunity | /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | 2026-10-13T05:01:12.150Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | 2026-12-06T08:29:37.280Z
- opportunity | /articles/evenements/nausicaa-a-la-toussaint-2026-ateliers-en-journee-ou-nocturne-d-halloween/ | 2026-10-18T08:44:05.495Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
