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
title: "Nevers en fête 2026: illuminations, marché de Noël et animations en famille"
subtitle: Après le marché des 4 au 6 décembre, les festivités continuent jusqu'au 6 janvier
summary: Le marché de Noël de Nevers est terminé, mais les illuminations et la fête foraine se poursuivent jusqu'au 6 janvier 2027. Découvrez aussi les rendez-vous culturels pour les enfants.
slug: nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-10-20T08:47:24+02:00
updatedAt: 2026-12-10T15:31:01.999Z
eventEndsAt: 2027-01-06
category: evenements
readingTime: 4
location:
  city: Nevers
  department: Nièvre
  region: Bourgogne-Franche-Comté
topic:
  key: evenements|nevers|nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille|2026
  keywords:
    - Nevers en fête 2026
    - marché de Noël Nevers 2026
    - illuminations Nevers
image:
  src: /images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille.webp
  alt: Le kiosque Henri-Wimeux dans le parc Roger-Salengro à Nevers, photographié en septembre 2023, hors période des fêtes de Noël.
sources:
  - title: Ville de Nevers - Programme de Nevers en fête
    url: https://www.nevers.fr/actualites/nevers-en-fete-1
  - title: Ville de Nevers - Nevers met ses habits de lumière
    url: https://www.nevers.fr/actualites/nevers-met-ses-habits-de-lumiere
  - title: Nièvre Attractive - Nevers en fête
    url: https://www.lanievrenaturellement.com/agenda/nevers-en-fete
  - title: Ville de Nevers - Le parc Roger-Salengro
    url: https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro
  - title: Office de tourisme de Nevers - Agenda des sorties
    url: https://www.nevers-tourisme.com/preparer/agenda/
  - title: Culture Nevers - Spectacle Toc toc toc
    url: https://culture.nevers.fr/agenda/spectacles/spectacle-de-noel-toc-toc-toc-cie-chamboule-toutheatre/
  - title: Culture Nevers - Micro-Folie au Palais
    url: https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/
  - title: Fête foraine d'hiver - données de l'office de tourisme Cap Grand Nevers
    url: https://commune-mairie.fr/animation-locale/fete-foraine-dhiver-dcfb45cef7
  - title: Culture Nevers - Micro-Ciné
    url: https://culture.nevers.fr/agenda/cinema/micro-cine/
affiliate:
  enabled: true
  type: travel
  destination: Nevers
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/index.md
  targetSha: 7c000f849199d78b5291f81892a66d8bef99c096
  targetUrl: /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/
  decision: Savoir ce qu'une famille peut encore faire à Nevers entre le 26 décembre 2026 et le 6 janvier 2027, après la fin du marché de Noël, et choisir le bon jour selon l'âge des enfants
  affiliationPotential: Conserver les deux hébergements Booking.com existants via Stay22, BRIT HOTEL CONFORT NEVERS Centre Gare et Au Noeud Vert Chambres d'hôtes, après revérification de leur identité, de leur capacité familiale et de leurs équipements; prix et disponibilités seulement en formulation conditionnelle à vérifier à la réservation
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-27
    peakEnd: 2026-12-03
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 1688
    recentImpressions: 169
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Nevers en fête 2026
      - marché de Noël Nevers 2026
      - illuminations Nevers
---

## Mission retenue
Refresh de l'article Nevers en fête 2026, recentré sur la fin des festivités : illuminations, fête foraine d'hiver au parc Roger-Salengro jusqu'au 6 janvier 2027 et rendez-vous culturels encore à venir. Le marché de Noël du 4 au 6 décembre 2026 est terminé et doit rester présenté comme tel, sans redevenir le centre de la page.

## Pourquoi cette mission
C'est le signal le plus fort du snapshot après les baisses rapides examinées en premier : les impressions chutent fortement depuis le pic de fin novembre, ce qui correspond à la fin du marché, mais la page garde une utilité réelle jusqu'au 6 janvier. Les articles en baisse rapide plus récents (Moriani, Fécamp, LAEP Yonne, Avignon, Deauville) sont déjà complets et vérifiés mi-décembre, sans lacune indépendante justifiant une réécriture, et Samoëns vient d'être rafraîchi ce matin même. En revanche, l'article de Nevers liste encore comme à venir des rendez-vous passés des 11, 12, 16, 19 et 23 décembre : c'est une amélioration précise, factuelle et utile, pas un simple changement de date.

## Décision du lecteur
Choisir un jour et un programme réalistes entre le 26 décembre et le 6 janvier : balade illuminée gratuite, fête foraine, ou rendez-vous Micro-Folie adapté à l'âge des enfants, en sachant ce qui est terminé et ce qui reste ouvert.

## Faits à traiter
- Retirer ou passer au passé les rendez-vous des 11, 12, 16, 19 et 23 décembre 2026, y compris le spectacle Toc toc toc ! du 11 décembre.
- Garder et revérifier ce qui reste : projection Yéti & Compagnie le samedi 26 décembre de 16 h à 17 h 45 à Micro-Folie, gratuit sur inscription dès 6 ans accompagné ; ouvertures Micro-Folie des 26 et 30 décembre de 14 h à 17 h 30 ; ajouter les ouvertures de janvier dans la fenêtre des fêtes, notamment le samedi 2 janvier et le mardi 5 janvier de 14 h à 17 h 30, et l'atelier 6-12 ans Le cycle des saisons les 2 et 6 janvier de 14 h 30 à 16 h, après revérification sur la fiche officielle Culture Nevers.
- Corriger la fin d'installation de Micro-Folie au palais ducal : la Ville annonce désormais jusqu'au 7 mars 2027, et non le 6 mars comme l'écrit l'article ; préciser l'ouverture les mercredis et samedis selon la Ville, en distinguant les dates exceptionnelles de janvier.
- Revérifier la fête foraine d'hiver au parc Roger-Salengro jusqu'au 6 janvier 2027 et sa plage 14 h à 23 h 30, en gardant l'avertissement sur les horaires effectifs et les tarifs par attraction, notamment les jours fériés.
- Préserver ce qui fonctionne : illuminations inaugurées le 28 novembre place Carnot, sapin de 13 mètres, parcours parc Roger-Salengro puis place Carnot et rues commerçantes, promenade gratuite, budget manèges séparé, et la distinction entre la plage générale 10 h à 22 h et les horaires réels d'allumage ou d'ouverture.
- Ne pas promettre de disponibilité pour les rendez-vous sur inscription ; renvoyer aux fiches officielles.

## Sources de départ
- Ville de Nevers, page Nevers en fête : https://www.nevers.fr/actualites/nevers-en-fete-1
- Culture Nevers, fiche Micro-Folie au Palais : https://culture.nevers.fr/agenda/ateliers/micro-folie-au-palais-2/
- Ville de Nevers, Micro-Folie au palais ducal du 9 décembre 2026 au 7 mars 2027 : https://www.nevers.fr/actualites/micro-folie-decouvrez-lart-autrement
- Les sources déjà citées dans l'article pour la fin au 6 janvier, la fête foraine et l'agenda de l'office de tourisme, à revérifier avant de les conserver.

## Affiliation
Conserver les deux hébergements existants, BRIT HOTEL CONFORT NEVERS Centre Gare pour l'arrivée en train et Au Noeud Vert Chambres d'hôtes pour quatre personnes avec cuisine, après revérification de chaque fiche partenaire retrouvée par recherche web si l'accès direct est bloqué : identité, capacité, couchages, cuisine et parking selon l'offre. Ne pas les remplacer au seul motif d'un refus d'accès direct. Prix, disponibilités et annulation en formulation conditionnelle. Aucun lien de réservation officiel concurrent dans le corps.

## Continuations internes
- Garder le renvoi existant vers les idées de visite de Nevers en famille à petit budget pour prolonger le séjour hors période de fêtes.
- Ne pas redévelopper un guide général de Nevers : la page reste centrée sur ce qui reste des fêtes jusqu'au 6 janvier.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/index.md

---
title: "Nevers en fête 2026: illuminations, marché de Noël et animations en famille"
subtitle: Après le marché des 4 au 6 décembre, les festivités continuent jusqu'au 6 janvier
summary: Le marché de Noël de Nevers est terminé, mais les illuminations et la fête foraine se poursuivent jusqu'au 6 janvier 2027. Découvrez aussi les rendez-vous culturels pour les enfants.
slug: nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-10-20T08:47:24+02:00
updatedAt: 2026-12-10T15:31:01.999Z
eventEndsAt: 2027-01-06
category: evenements
readingTime: 4
location:
  city: Nevers
  department: Nièvre
  region: Bourgogne-Franche-Comté
topic:
  key: evenements|nevers|nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille|2026
  keywords:
    - Nevers en fête 2026
    - marché de Noël Nevers 2026
    - illuminations Nevers
image:
  src: /images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille.webp
  alt: Le kiosque Henri-Wimeux dans le parc Roger-Salengro à Nevers, photographié en septembre 2023, hors période des fêtes de Noël.
sources:
  - title: Ville de Nevers - Programme de Nevers en fête
    url: https://www.nevers.fr/actualites/nevers-en-fete-1
  - title: Ville de Nevers - Nevers met ses habits de lumière
    url: https://www.nevers.fr/actualites/nevers-met-ses-habits-de-lumiere
  - title: Nièvre Attractive - Nevers en fête
    url: https://www.lanievrenaturellement.com/agenda/nevers-en-fete
  - title: Ville de Nevers - Le parc Roger-Salengro
    url: https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro
  - title: Office de tourisme de Nevers - Agenda des sorties
    url: https://www.nevers-tourisme.com/preparer/agenda/
  - title: Culture Nevers - Spectacle Toc toc toc
    url: https://culture.nevers.fr/agenda/spectacles/spectacle-de-noel-toc-toc-toc-cie-chamboule-toutheatre/
  - title: Culture Nevers - Micro-Folie au Palais
    url: https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/
  - title: Fête foraine d'hiver - données de l'office de tourisme Cap Grand Nevers
    url: https://commune-mairie.fr/animation-locale/fete-foraine-dhiver-dcfb45cef7
  - title: Culture Nevers - Micro-Ciné
    url: https://culture.nevers.fr/agenda/cinema/micro-cine/
affiliate:
  enabled: true
  type: travel
  destination: Nevers
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Kiosque_Henri_Wimeux_-_Nevers_(FR58)_-_2023-09-21_-_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nevers, dans la Nièvre, **Nevers en fête se poursuit jusqu'au 6 janvier 2027**. Le marché de Noël du parc Roger-Salengro, organisé du 4 au 6 décembre 2026, est terminé. Vous pouvez néanmoins profiter des rues illuminées, des manèges et de plusieurs rendez-vous culturels avec les enfants.

## Que reste-t-il après le marché de Noël ?

Les illuminations ont été inaugurées le 28 novembre à 18 h place Carnot. La [Ville de Nevers publie le programme des festivités](https://www.nevers.fr/actualites/nevers-en-fete-1), dont la fin au 6 janvier est confirmée par [Nièvre Attractive](https://www.lanievrenaturellement.com/agenda/nevers-en-fete).

La fête foraine d'hiver reste annoncée au **parc Roger-Salengro, 10 avenue du Général-de-Gaulle, jusqu'au 6 janvier**, avec des manèges pour petits et grands. La fiche alimentée par l'office de tourisme indique une plage de 14 h à 23 h 30. Vérifiez les horaires effectifs et les tarifs de chaque attraction avant de vous déplacer, notamment les jours fériés.

## Quelques rendez-vous pour les enfants en décembre

- **Vendredi 11 décembre, de 18 h à 18 h 45:** le spectacle de papier et de musique *Toc toc toc !*, à l'auditorium Jean-Jaurès, allée des Ursulines. Tout public, gratuit sur inscription, limité à 50 participants. Consultez la [fiche officielle et les inscriptions](https://culture.nevers.fr/agenda/spectacles/spectacle-de-noel-toc-toc-toc-cie-chamboule-toutheatre/) ou renseignez-vous au 03 86 68 48 50.
- **Les 12, 16, 19, 23, 26 et 30 décembre, de 14 h à 17 h 30:** ouverture de Micro-Folie au palais ducal, salle Chalandre, 1 rue Sabatier. L'espace numérique et de découverte artistique est en accès libre et gratuit. Il est temporairement installé au palais ducal jusqu'au 6 mars 2027. Des ateliers pour les 6-12 ans sont également programmés: consultez les [créneaux et inscriptions de Micro-Folie](https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/) avant de choisir.
- **Samedi 26 décembre, de 16 h à 17 h 45:** projection familiale de *Yéti & Compagnie* à Micro-Folie. Gratuit sur inscription, pour les enfants dès 6 ans accompagnés d'un adulte. Consultez la [fiche de la projection](https://culture.nevers.fr/agenda/cinema/micro-cine/).

Ces rendez-vous sont ponctuels. Les disponibilités ne sont pas garanties.

## Que voir pendant une promenade avec les enfants ?

<!-- article-image-body:01 -->

![La place Carnot à Nevers photographiée en juin 2024, avant les illuminations de Noël 2026.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-01.webp)

*Photo: [CVB](https://commons.wikimedia.org/wiki/File:Place_Carnot_Nevers.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Commencez par le [parc Roger-Salengro](https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro), qui possède une aire de jeux et des allées de promenade. Vous pouvez ensuite rejoindre la place Carnot et les rues commerçantes du centre.

La Ville avait annoncé un sapin de **13 mètres** place Carnot, avec environ deux kilomètres de guirlandes, ainsi que des décorations réparties sur **58 sites**. Avec de jeunes enfants, quelques rues éclairées suffisent pour composer une balade agréable. Pour une sortie combinant activité intérieure et lumières, prévoyez la visite culturelle en journée puis la promenade à la tombée de la nuit.

## Budget, horaires et accès

La promenade dans les rues est gratuite. Prévoyez un budget distinct pour les manèges, les consommations et les éventuelles prestations payantes. La plage générale de 10 h à 22 h publiée par Nièvre Attractive ne constitue pas un horaire garanti d'allumage des décorations ni d'ouverture de chaque animation.

Consultez le programme municipal et [l'agenda de l'office de tourisme](https://www.nevers-tourisme.com/preparer/agenda/) pour les changements de dernière minute, les conditions d'accès et le stationnement.

## Où dormir si vous prolongez la sortie à Nevers ?

<!-- article-image-body:02 -->

![La gare ferroviaire de Nevers photographiée en septembre 2023, point d'arrivée pour un séjour en train.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Gare_Nevers_-_Nevers_(FR58)_-_2023-09-21_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Une nuit sur place permet de profiter des lumières sans reprendre la route tardivement. Deux hébergements répondent à des besoins différents:

- **Si vous venez en train:** le [BRIT HOTEL CONFORT NEVERS Centre Gare](https://www.booking.com/hotel/fr/comfort-nevers-centre.fr.html), face à la gare, propose des chambres triples.
- **Pour quatre personnes et une cuisine:** [Au Noeud Vert Chambres d'hôtes](https://www.booking.com/hotel/fr/au-noeud-vert-chambres-d-hotes.fr.html), près du centre historique, propose un hébergement avec cuisine et parking privé.

Vérifiez les prix, les disponibilités et la capacité adaptée à l'âge de vos enfants pour vos dates.

Pour compléter le séjour, découvrez nos [six idées pour visiter Nevers en famille à petit budget](/articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/noel-a-limoges-2026-en-famille-marche-animations-et-idees-pour-un-week-end/ | Noël à Limoges 2026 en famille: marché, animations et idées pour un week-end | evenements | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: illuminations, marché de Noël et animations en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/ | Nevers en famille à petit budget: 6 idées gratuites ou presque | bons-plans | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/activites/les-z-accroches-pres-de-nevers-quel-accrobranche-choisir-avec-des-enfants/ | Les Z'Accrochés près de Nevers: quel accrobranche choisir avec des enfants? | activites | Sauvigny-les-Bois, Nièvre, Bourgogne-Franche-Comté
- /articles/voyages/week-end-au-lac-des-settons-ou-dormir-et-que-faire-avec-des-enfants/ | Week-end au lac des Settons: où dormir et que faire avec des enfants | voyages | Montsauche-les-Settons, Nièvre, Bourgogne-Franche-Comté
- /articles/sorties/musee-de-la-mine-de-la-machine-en-2026-ce-qui-reste-visitable-avec-des-enfants/ | Musée de la Mine de La Machine en 2026: ce qui reste visitable avec des enfants | sorties | La Machine, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-10T15:31:02.072Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
