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

## Candidat validé de la phase précédente

---
title: "Nevers en fête 2026 : illuminations et fête foraine en famille jusqu'au 6 janvier"
subtitle: Le marché de Noël est terminé, mais des sorties restent possibles du 26 décembre au 6 janvier
summary: À Nevers, le marché de Noël du 4 au 6 décembre 2026 est terminé. Illuminations, fête foraine au parc Roger-Salengro et rendez-vous Micro-Folie se poursuivent jusqu'au 6 janvier 2027, avec des dates à choisir selon l'âge des enfants.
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
  - title: Ville de Nevers - Micro-Folie au palais ducal jusqu'au 7 mars 2027
    url: https://www.nevers.fr/actualites/micro-folie-decouvrez-lart-autrement
  - title: Culture Nevers - Micro-Folie au Palais, dates de décembre 2026
    url: https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/
  - title: Culture Nevers - Micro-Folie au Palais, dates de janvier 2027
    url: https://culture.nevers.fr/agenda/ateliers/micro-folie-au-palais-2/
  - title: Culture Nevers - Le château a de grandes oreilles
    url: https://culture.nevers.fr/agenda/evenement/le-chateau-a-de-grandes-oreilles/
  - title: Culture Nevers - Ma forêt animée
    url: https://culture.nevers.fr/agenda/evenement/ma-foret-animee/
  - title: Culture Nevers - Micro-Ciné, Yéti & Compagnie
    url: https://culture.nevers.fr/agenda/cinema/micro-cine/
  - title: Culture Nevers - Les mille feux du nouvel an
    url: https://culture.nevers.fr/agenda/evenement/les-mille-feux-du-nouvel-an/
  - title: Culture Nevers - Le cycle des saisons, les arbres se déploient
    url: https://culture.nevers.fr/agenda/ateliers/le-cycle-des-saisons-les-arbres-se-deploient-2/
  - title: Fête foraine d'hiver - données de l'office de tourisme Cap Grand Nevers
    url: https://commune-mairie.fr/animation-locale/fete-foraine-dhiver-dcfb45cef7
affiliate:
  enabled: true
  type: travel
  destination: Nevers
radar:
  schemaVersion: 1
  phase: 2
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

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Kiosque_Henri_Wimeux_-_Nevers_(FR58)_-_2023-09-21_-_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nevers, dans la Nièvre, **Nevers en fête se poursuit jusqu'au 6 janvier 2027**. Le marché de Noël du parc Roger-Salengro, organisé du 4 au 6 décembre 2026, est terminé, tout comme les rendez-vous culturels des 11, 12, 16, 19 et 23 décembre. Il reste en revanche les rues illuminées, la fête foraine et plusieurs rendez-vous pour les enfants entre le 26 décembre et le 6 janvier : le bon jour dépend surtout de leur âge.

## Que reste-t-il après le marché de Noël ?

Les illuminations ont été inaugurées le 28 novembre à 18 h place Carnot. La [Ville de Nevers publie le programme des festivités](https://www.nevers.fr/actualites/nevers-en-fete-1), dont la fin au 6 janvier est confirmée par [Nièvre Attractive](https://www.lanievrenaturellement.com/agenda/nevers-en-fete).

La fête foraine d'hiver reste annoncée au **parc Roger-Salengro, 10 avenue du Général-de-Gaulle, jusqu'au 6 janvier**, avec des manèges pour petits et grands. La fiche alimentée par l'office de tourisme indique une plage de 14 h à 23 h 30. Vérifiez les horaires effectifs et les tarifs de chaque attraction avant de vous déplacer, notamment les jours fériés.

## Les rendez-vous du 26 décembre au 6 janvier

Micro-Folie, espace numérique et de découverte artistique en accès libre et gratuit, est installé au palais ducal, salle Chalandre, 1 rue Sabatier, jusqu'au 7 mars 2027 selon la Ville. Pendant les fêtes, choisissez parmi ces dates encore à venir :

- **Samedi 26 décembre :** ouverture de 14 h à 17 h 30. Le matin, de 10 h à 11 h, le conte en famille *Le château a de grandes oreilles* accueille les enfants accompagnés d'un adulte, gratuitement sur inscription. L'après-midi, les 6-12 ans peuvent suivre l'atelier *Ma forêt animée* de 14 h 30 à 16 h, gratuit sur inscription, puis la projection familiale de *Yéti & Compagnie* de 16 h à 17 h 45, gratuite sur inscription pour les enfants dès 6 ans accompagnés d'un adulte. Consultez les fiches officielles du [conte](https://culture.nevers.fr/agenda/evenement/le-chateau-a-de-grandes-oreilles/), de l'[atelier](https://culture.nevers.fr/agenda/evenement/ma-foret-animee/) et de la [projection](https://culture.nevers.fr/agenda/cinema/micro-cine/) pour vous inscrire.
- **Mardi 29 décembre, de 14 h 30 à 16 h :** atelier *Les mille feux du nouvel an* pour les 6-12 ans, gratuit sur inscription, avec fabrication de décorations en métal repoussé. Voir la [fiche officielle](https://culture.nevers.fr/agenda/evenement/les-mille-feux-du-nouvel-an/).
- **Mercredi 30 décembre :** ouverture de 14 h à 17 h 30, avec l'atelier 6-12 ans *Le cycle des saisons, les arbres se déploient* de 14 h 30 à 16 h, gratuit sur inscription.
- **Samedi 2 janvier :** ouverture de 14 h à 17 h 30 et même atelier *Le cycle des saisons* pour les 6-12 ans, de 14 h 30 à 16 h, gratuit sur inscription.
- **Mardi 5 janvier :** ouverture de 14 h à 17 h 30.
- **Mercredi 6 janvier, de 14 h 30 à 16 h :** dernier atelier *Le cycle des saisons* de la période des fêtes pour les 6-12 ans, gratuit sur inscription. Voir la [fiche de l'atelier](https://culture.nevers.fr/agenda/ateliers/le-cycle-des-saisons-les-arbres-se-deploient-2/).

La Ville annonce une ouverture de Micro-Folie les mercredis et samedis, mais les dates de janvier publiées par Culture Nevers comprennent aussi le mardi 5 janvier : fiez-vous aux [dates de décembre](https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/) et aux [dates de janvier](https://culture.nevers.fr/agenda/ateliers/micro-folie-au-palais-2/) plutôt qu'à un jour de semaine habituel. Ces rendez-vous sont ponctuels et les places sur inscription ne sont pas garanties.

## Que voir pendant une promenade avec les enfants ?

<!-- article-image-body:01 -->

![La place Carnot à Nevers photographiée en juin 2024, avant les illuminations de Noël 2026.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-01.webp)

*Photo: [CVB](https://commons.wikimedia.org/wiki/File:Place_Carnot_Nevers.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Commencez par le [parc Roger-Salengro](https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro), qui possède une aire de jeux et des allées de promenade. Vous pouvez ensuite rejoindre la place Carnot et les rues commerçantes du centre.

La Ville avait annoncé un sapin de **13 mètres** place Carnot, avec environ deux kilomètres de guirlandes pour ce seul sapin, ainsi que des décorations réparties sur **58 sites**. Avec de jeunes enfants, quelques rues éclairées suffisent pour composer une balade agréable. Pour une sortie combinant activité intérieure et lumières, prévoyez le rendez-vous culturel en journée puis la promenade à la tombée de la nuit.

## Budget, horaires et accès

La promenade dans les rues est gratuite, comme l'entrée de Micro-Folie et les rendez-vous cités ci-dessus, sur inscription lorsqu'elle est demandée. Prévoyez un budget distinct pour les manèges, les consommations et les éventuelles prestations payantes. La plage générale de 10 h à 22 h publiée par Nièvre Attractive ne constitue pas un horaire garanti d'allumage des décorations ni d'ouverture de chaque animation.

Consultez le programme municipal et [l'agenda de l'office de tourisme](https://www.nevers-tourisme.com/preparer/agenda/) pour les changements de dernière minute, les conditions d'accès et le stationnement.

## Où dormir si vous prolongez la sortie à Nevers ?

<!-- article-image-body:02 -->

![La gare ferroviaire de Nevers photographiée en septembre 2023, point d'arrivée pour un séjour en train.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Gare_Nevers_-_Nevers_(FR58)_-_2023-09-21_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Une nuit sur place permet de profiter des lumières sans reprendre la route tardivement. Deux hébergements répondent à des besoins différents :

- **Si vous venez en train :** le [BRIT HOTEL CONFORT NEVERS Centre Gare](https://www.booking.com/hotel/fr/comfort-nevers-centre.fr.html), face à la gare, propose des chambres triples.
- **Avec un coin cuisine et un parking :** [Au Noeud Vert Chambres d'hôtes](https://www.booking.com/hotel/fr/au-noeud-vert-chambres-d-hotes.fr.html), près du centre historique, propose des chambres avec coin cuisine et parking.

Vérifiez les prix, les disponibilités, les conditions d'annulation et la capacité adaptée à l'âge de vos enfants pour vos dates avant de réserver.

Pour compléter le séjour, découvrez nos [six idées pour visiter Nevers en famille à petit budget](/articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/).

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
- /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | Saint-Nicolas et marché de Noël 2026 à Épinal: horaires jusqu'au 3 janvier en famille | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/ | Nevers en famille à petit budget: 6 idées gratuites ou presque | bons-plans | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | Noël à Bayeux 2026 en famille: marché et Galopades | evenements | Bayeux, Calvados, Normandie
- /articles/evenements/noel-a-fontevraud-2026-quel-jour-choisir-avec-les-enfants/ | Noël à Fontevraud 2026: patinoire, marché, dates et tarifs en famille | evenements | Fontevraud-l'Abbaye, Maine-et-Loire, Pays de la Loire
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: illuminations, marché de Noël et animations en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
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
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | 2026-12-21T01:21:52.968Z
- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-10T15:31:02.072Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-29T10:31:17.436Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-14T12:29:40.480Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | 2026-11-01T21:31:28.158Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
