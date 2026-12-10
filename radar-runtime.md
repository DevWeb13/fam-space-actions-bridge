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
title: "Nevers en fête 2026: illuminations, marché de Noël et animations en famille"
subtitle: Après le marché des 4 au 6 décembre, les festivités continuent jusqu'au 6 janvier
summary: Le marché de Noël de Nevers est terminé, mais les illuminations et la fête foraine se poursuivent jusqu'au 6 janvier 2027. Découvrez aussi les rendez-vous culturels pour les enfants.
slug: nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-10-20T08:47:24+02:00
updatedAt: null
eventEndsAt: 2027-01-06
category: evenements
readingTime: 3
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
affiliate:
  enabled: true
  type: travel
  destination: Nevers
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/index.md
  targetSha: 3a1f6db422c9d2fd4c257575b769495bd2a6d39e
  targetUrl: /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/
  decision: Savoir ce qui reste réellement accessible à Nevers en fête après le marché de Noël des 4-6 décembre, jusqu'à la clôture du 6 janvier 2027, et choisir une sortie familiale en évitant les animations déjà terminées ou les horaires non garantis.
  affiliationPotential: La promenade et les animations gratuites n'appellent pas de billetterie partenaire. Conserver, si elles restent pertinentes, les deux pistes Booking déjà présentes pour une famille venant de loin (Brit Hotel Confort Nevers Centre Gare et Au Noeud Vert), sans promettre capacité, prix ni disponibilité.
  gsc:
    retrievedAt: 2026-12-10T06:11:22.881Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 5 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-24
    peakEnd: 2026-11-30
    recentStart: 2026-12-01
    recentEnd: 2026-12-07
    peakImpressions: 1457
    recentImpressions: 1174
    commonQueries: 5
    positionDelta: 0.635
    impressionRatio: 0.914
    focusQueries:
      - illumination nevers 2026
      - marche de noel nevers
      - marché de noël nevers 2026
      - marché de noel nevers
      - marché noel nevers 2026
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Kiosque_Henri_Wimeux_-_Nevers_(FR58)_-_2023-09-21_-_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nevers, dans la Nièvre, **Nevers en fête se poursuit jusqu'au 6 janvier 2027**. Le marché de Noël du parc Roger-Salengro, organisé du 4 au 6 décembre 2026, est terminé. Vous pouvez néanmoins profiter des rues illuminées, des manèges et de plusieurs rendez-vous culturels avec les enfants.

## Que reste-t-il après le marché de Noël ?

Les illuminations ont été inaugurées le 28 novembre à 18 h place Carnot. Le marché et son feu d'artifice du 6 décembre sont passés. La [Ville de Nevers publie le programme des festivités](https://www.nevers.fr/actualites/nevers-en-fete-1), dont la fin au 6 janvier est confirmée par [Nièvre Attractive](https://www.lanievrenaturellement.com/agenda/nevers-en-fete).

La fête foraine d'hiver reste annoncée au **parc Roger-Salengro jusqu'au 6 janvier**, avec des manèges pour petits et grands. La fiche alimentée par l'office de tourisme indique une plage de 14 h à 23 h 30. Vérifiez les horaires effectifs et les tarifs de chaque attraction avant de vous déplacer, notamment les jours fériés.

## Quelques rendez-vous pour les enfants en décembre

- **Vendredi 11 décembre, de 18 h à 18 h 45:** le spectacle de papier et de musique *Toc toc toc !*, à l'auditorium Jean-Jaurès, allée des Ursulines. Tout public, gratuit sur inscription, limité à 50 participants. Consultez la [fiche officielle et les inscriptions](https://culture.nevers.fr/agenda/spectacles/spectacle-de-noel-toc-toc-toc-cie-chamboule-toutheatre/) ou renseignez-vous au 03 86 68 48 50.
- **Les 12, 16, 19, 23, 26 et 30 décembre, de 14 h à 17 h 30:** ouverture de Micro-Folie au palais ducal, salle Chalandre, 1 rue Sabatier. L'espace numérique et de découverte artistique est en accès libre et gratuit. Des ateliers pour les 6-12 ans sont également programmés: consultez les [créneaux et inscriptions de Micro-Folie](https://culture.nevers.fr/agenda/evenement/micro-folie-au-palais/) avant de choisir.
- **Samedi 26 décembre, de 16 h à 17 h 45:** projection familiale de *Yéti & Compagnie* à Micro-Folie. Vérifiez les modalités d'inscription sur le programme culturel.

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
- **Pour quatre personnes et une cuisine:** [Au Noeud Vert Chambres d'hôtes](https://www.booking.com/hotel/fr/au-noeud-vert-chambres-d-hotes.fr.html), près du centre historique, propose une chambre quadruple en duplex, une cuisine et un parking privé.

Vérifiez les prix, les disponibilités et la capacité adaptée à l'âge de vos enfants pour vos dates.

Pour compléter le séjour, découvrez nos [six idées pour visiter Nevers en famille à petit budget](/articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/index.md

---
title: "Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille"
subtitle: Les dates confirmées et les repères utiles pour une balade dans le centre-ville avec les enfants
summary: À Nevers, les illuminations commencent le 28 novembre et le marché de Noël a lieu du 4 au 6 décembre 2026. Voici comment préparer la sortie en famille.
slug: nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-10-20T08:47:24+02:00
updatedAt: null
eventEndsAt: 2027-01-01
category: evenements
readingTime: 3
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
  src: "/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille.webp"
  alt: "Le kiosque Henri-Wimeux dans le parc Roger-Salengro à Nevers, photographié en septembre 2023, hors période des fêtes de Noël."
sources:
  - title: Ville de Nevers - Nevers met ses habits de lumière (30 septembre 2026)
    url: https://www.nevers.fr/actualites/nevers-met-ses-habits-de-lumiere
  - title: Nevers en fête 2026 - annonce renseignée par l'office de tourisme Cap Grand Nevers (16 octobre 2026)
    url: https://www.jds.fr/nevers/manifestations/nevers-en-fete-1804856_A
  - title: Ville de Nevers - Le parc Roger-Salengro
    url: https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro
  - title: Office de tourisme de Nevers - Agenda des sorties
    url: https://www.nevers-tourisme.com/preparer/agenda/
affiliate:
  enabled: true
  type: travel
  destination: Nevers
---
<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Kiosque_Henri_Wimeux_-_Nevers_(FR58)_-_2023-09-21_-_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nevers, dans la Nièvre, les fêtes de fin d'année se découvrent en famille au fil des rues illuminées et d'un marché de Noël installé au parc Roger-Salengro. **Nevers en fête 2026** se déroule du 28 novembre au 1er janvier, mais le marché ne dure que trois jours. Voici les rendez-vous à distinguer pour organiser votre visite.

## Quand venir pour les illuminations et le marché de Noël?

La [Ville de Nevers a annoncé deux dates clés](https://www.nevers.fr/actualites/nevers-met-ses-habits-de-lumiere):

- **Samedi 28 novembre 2026:** lancement des illuminations. C'est le bon moment pour découvrir les premières décorations allumées dans la ville.
- **Du vendredi 4 au dimanche 6 décembre 2026:** marché de Noël au **parc Roger-Salengro**, dans le centre-ville. Choisissez ce week-end si vous souhaitez découvrir les stands et profiter des lumières lors de la même sortie.

Les festivités sont annoncées jusqu'au **vendredi 1er janvier 2027**, selon la [fiche de l'événement renseignée par l'office de tourisme Cap Grand Nevers](https://www.jds.fr/nevers/manifestations/nevers-en-fete-1804856_A). Attention: cette période générale ne correspond pas aux jours d'ouverture du marché. Le programme détaillé des animations 2026 est encore en préparation; il serait prématuré d'annoncer une parade, un spectacle ou une rencontre avec le Père Noël à une heure précise.

## Que voir pendant une promenade avec les enfants?

<!-- article-image-body:01 -->

![La place Carnot à Nevers photographiée en juin 2024, avant les illuminations de Noël 2026.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-01.webp)

*Photo: [CVB](https://commons.wikimedia.org/wiki/File:Place_Carnot_Nevers.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Lors du week-end du marché, commencez par le **parc Roger-Salengro**. Ce [grand parc du centre de Nevers](https://www.nevers.fr/vivre-a-nevers/environnement/les-parcs-et-jardins/le-parc-roger-salengro) possède notamment une aire de jeux et des allées de promenade. Après les stands, vous pouvez prolonger la balade vers les décorations du centre-ville.

La **place Carnot** est un autre point de repère: la Ville y prévoit un sapin de **13 mètres**, orné de quelque deux kilomètres de guirlandes. Elle annonce également des décors sur **58 sites**, des rues aux bâtiments publics, dans plusieurs quartiers. Avec de jeunes enfants, nul besoin de parcourir ces 58 lieux: le marché et quelques rues éclairées composent déjà une sortie agréable.

Vous pouvez aussi venir après le 6 décembre principalement pour les illuminations, sans attendre de retrouver les stands du marché.

## Est-ce gratuit? Quels horaires vérifier?

**L'accès à Nevers en fête est annoncé gratuit.** Les achats sur les stands et les éventuelles prestations payantes restent à la charge des visiteurs.

La fiche de l'événement indique une plage générale de **9h à 23h**, mais **ne confirme pas les horaires propres aux stands du marché**. Ne la considérez donc pas comme une heure d'ouverture garantie des exposants. Si vous venez de loin, vérifiez le programme et les horaires précis à l'approche de votre visite.

Les informations les plus utiles à consulter sont les [annonces de la Ville](https://www.nevers.fr/actualites/nevers-met-ses-habits-de-lumiere) et l'[agenda de l'office de tourisme](https://www.nevers-tourisme.com/preparer/agenda/). Ils permettront également de préparer l'accès et le stationnement selon les animations effectivement annoncées.

## Où dormir si vous prolongez la sortie à Nevers?

<!-- article-image-body:02 -->

![La gare ferroviaire de Nevers photographiée en septembre 2023, point d'arrivée pour un séjour en train.](/images/articles/2026/10/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Gare_Nevers_-_Nevers_(FR58)_-_2023-09-21_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Une nuit sur place peut être intéressante pour profiter des illuminations en soirée ou transformer le week-end du marché en séjour dans la Nièvre. Deux hébergements répondent à des besoins différents:

- **Si vous venez en train:** le [BRIT HOTEL CONFORT NEVERS Centre Gare](https://www.booking.com/hotel/fr/comfort-nevers-centre.fr.html), situé face à la gare, propose notamment des chambres triples. Vérifiez la capacité exacte correspondant au nombre et à l'âge de vos enfants.
- **Pour disposer d'une cuisine:** [Au Noeud Vert Chambres d'hôtes](https://www.booking.com/hotel/fr/au-noeud-vert-chambres-d-hotes.fr.html), près du centre historique, propose un hébergement avec cuisine et parking privé. Vérifiez la capacité d'accueil pour votre famille.

Les prix et disponibilités pour le 28 novembre ou le week-end du **4 au 6 décembre** doivent être confirmés au moment de réserver.

Pour compléter le séjour hors des animations de Noël, découvrez aussi nos [six idées pour visiter Nevers en famille à petit budget](https://www.fam-space.fr/articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/).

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
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/bons-plans/nevers-en-famille-a-petit-budget-6-idees-gratuites-ou-presque/ | Nevers en famille à petit budget: 6 idées gratuites ou presque | bons-plans | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/activites/les-z-accroches-pres-de-nevers-quel-accrobranche-choisir-avec-des-enfants/ | Les Z'Accrochés près de Nevers: quel accrobranche choisir avec des enfants? | activites | Sauvigny-les-Bois, Nièvre, Bourgogne-Franche-Comté
- /articles/voyages/week-end-au-lac-des-settons-ou-dormir-et-que-faire-avec-des-enfants/ | Week-end au lac des Settons: où dormir et que faire avec des enfants | voyages | Montsauche-les-Settons, Nièvre, Bourgogne-Franche-Comté
- /articles/sorties/musee-de-la-mine-de-la-machine-en-2026-ce-qui-reste-visitable-avec-des-enfants/ | Musée de la Mine de La Machine en 2026: ce qui reste visitable avec des enfants | sorties | La Machine, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-10-20T00:30:38.975Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
