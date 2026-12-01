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
title: "Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations"
subtitle: "Du 25 novembre au 27 décembre: Père Noël, petit train gratuit, horaires et accès."
summary: "Marché de Noël de Reims 2026: horaires des chalets et du Père Noël, petit train gratuit, grande roue, Regalia, foire et parkings-relais."
category: evenements
location:
  city: Reims
  department: Marne
  region: Grand Est
image:
  src: /images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces.webp
  alt: Chalets du marché de Noël de Reims sur la place Drouet-d'Erlon en 2013, avec l'église Saint-Jacques en arrière-plan.
sources:
  - title: Ville de Reims - Marché de Noël
    url: https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims
  - title: Ville de Reims - Foire de Noël et des Rois
    url: https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims/la-foire-de-noel-et-des-rois
  - title: Département de la Marne - Marché de Noël 2026
    url: https://www.marne.fr/agenda/marche-de-noel-de-reims/
  - title: Explore Grand Est - Marché de Noël de Reims
    url: https://www.explore-grandest.com/visitez-reims-et-son-marche-de-noel/
  - title: Département de la Marne - Foire de Noël et des Rois
    url: https://www.marne.fr/agenda/la-foire-de-noel-et-des-rois/
  - title: Grand Reims Mobilités - Parkings relais
    url: https://grandreims-mobilites.fr/fr/zo2-Parkings-Relais.html
  - title: Grand Reims Mobilités - Gratuité des parkings pendant Noël
    url: https://grandreims-mobilites.fr/fr/a/LOM9
  - title: Novotel Suites Reims Centre - Suites
    url: https://novotel-suites-reims.com/fr/suites.html
eventEndsAt: 2026-12-27
topic:
  key: evenements|reims|marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces|2026
  keywords:
    - marché de Noël Reims 2026 famille
    - marché de Noël Reims enfants horaires
    - marché de Noël Reims grande roue
slug: marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces
status: published
publishedAt: 2026-10-20T00:30:38.892Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Reims
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/index.md
  targetSha: b145e2bb72addad7f3dc0103f00a02832c057817
  targetUrl: /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/
  decision: Choisir à Reims un jour et des horaires réellement adaptés aux enfants pour profiter du marché, du Père Noël, du petit train gratuit et éventuellement de Regalia ou de la foire, en distinguant accès gratuit et attractions payantes.
  affiliationPotential: Conserver l'hébergement familial Novotel Suites Reims Centre déjà cité avec son lien Booking.com, sous réserve de confirmer la catégorie de suite et la disponibilité; ne pas forcer de billets payants pour les animations gratuites.
  gsc:
    retrievedAt: 2026-12-01T07:36:00.000Z
    dataThrough: 2026-11-29
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-13
    peakEnd: 2026-11-19
    recentStart: 2026-11-23
    recentEnd: 2026-11-29
    peakImpressions: 153
    recentImpressions: 93
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.667
    focusQueries:
      - marché de noël reims itinéraire
      - marché de noel reims 2026
      - les horaires
      - a reims
      - celui de reims
---

Le **marché de Noël de Reims 2026** se déroule du **25 novembre au 27 décembre** sur les **hautes Promenades Jean-Louis Schneiter** et l'**esplanade de la porte de Mars**, près de la gare Reims Centre. L'entrée est libre. Le marché compte environ **150 chalets**, des espaces d'artisanat et des animations pour enfants. La grande roue et la foire sont des attractions distinctes, payantes.

## Horaires des chalets en 2026

<!-- article-image-body:01 -->

![Stand de vin chaud installé au marché de Noël de Reims, photographié en décembre 2024.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-01.webp)

*Photo: [Lucas Tabary-Maujean](https://commons.wikimedia.org/wiki/File:Stand_de_vin_chaud_au_march%C3%A9_de_No%C3%ABl_de_Reims_(PTX1199).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Selon le [programme du Département de la Marne](https://www.marne.fr/agenda/marche-de-noel-de-reims/), publié le 1er décembre, **du 25 novembre au 20 décembre**:

- **Lundi:** 14h-20h.
- **Mardi et mercredi:** 11h30-21h.
- **Jeudi et vendredi:** 11h30-22h.
- **Samedi:** 10h-22h.
- **Dimanche:** 10h-20h.

**Du 21 au 27 décembre**, les horaires changent:

- **Lundi 21:** 11h-20h.
- **Mardi 22 et mercredi 23:** 11h-21h.
- **Jeudi 24:** 11h-18h.
- **Vendredi 25:** **fermé**.
- **Samedi 26:** 10h-22h.
- **Dimanche 27:** 10h-18h, dernier jour.

Une matinée de week-end convient aux familles avec de jeunes enfants; pour profiter des lumières, privilégiez la fin d'après-midi. Avant le 21 décembre, **le marché n'ouvre pas avant 14h le lundi**.

## Petit train et animations pour les enfants

<!-- article-image-body:02 -->

![La porte de Mars, arc antique de Reims près de l'esplanade accueillant une partie du marché de Noël.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-02.webp)

*Photo: [Ad Meskens You are free to use this picture for any purpose as long as you credit its author, Ad Meskens . Example: © Ad Meskens / Wikimedia Commons If you use this work outside of the Wikimedia projects, a message or a copy is very much appreciated. This image is not in the public domain. A statement such as "From Wikimedia Commons" or similar is not by itself sufficient. If you do not provide clear attribution to the author you do not comply with the terms of the file's license and you may not use this file. If you are unable or unwilling to provide attribution you should contact Ad Meskens to negotiate a different license.](https://commons.wikimedia.org/wiki/File:Reims_Porte_de_Mars_03.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Au Village des Oursons, le **petit train est gratuit**. Le chalet du Père Noël et le train suivent les créneaux suivants jusqu'au 24 décembre:

- Lundi, mardi, jeudi et vendredi: 15h-19h.
- Mercredi: 11h30-19h.
- Samedi, dimanche et du 21 au 23 décembre: 11h-19h.
- Jeudi 24 décembre: 11h-18h.

Le Père Noël ne sera plus présent après le 24 décembre. Le tarif éventuel des photos et les conditions d'âge du train ne sont pas précisés.

Le dôme d'animations accueille les visiteurs en semaine de 14h à 16h30 puis de 17h à 19h30, avec un créneau supplémentaire de 10h à 12h le week-end. Une chorale chante à 17h30 les samedis 5, 12 et 19 décembre; des groupes musicaux animent aussi les mercredis et vendredis après-midi. Vérifiez les horaires particuliers du dôme pendant les fêtes.

Avec des petits, arrivez vers 11h un samedi ou un dimanche pour commencer par le train et le Père Noël, puis déjeuner près des chalets. Le village des artisans et la Boutique #rémoise complètent la promenade.

## Grande roue et Regalia: tarifs et dates

<!-- article-image-body:03 -->

![Projection lumineuse du spectacle Regalia sur la façade de la cathédrale de Reims en 2022.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-03.webp)

*Photo: [Schokifaktor](https://commons.wikimedia.org/wiki/File:Regalia_Reims.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

La **grande roue** se trouve **place Drouet-d'Erlon**. Elle est annoncée du **14 novembre 2026 au 10 janvier 2027**, de **10h à 22h**, à **8 € par adulte** et **6 € par enfant**, soit **28 € pour deux adultes et deux enfants** aux tarifs annoncés. Vérifiez les conditions d'âge et les prix définitifs avant de partir.

Le spectacle son et lumière **Regalia**, projeté sur la **cathédrale**, est **gratuit**. Le [programme touristique régional](https://www.explore-grandest.com/visitez-reims-et-son-marche-de-noel/) annonce des projections à 20h les vendredis et samedis jusqu'au **2 janvier 2027**, avec une exception le vendredi 11 décembre. Comptez environ dix minutes de spectacle. Une information municipale antérieure indiquait plutôt le 12 décembre comme exception: vérifiez la séance avant de prévoir une soirée spécialement les 11 ou 12 décembre.

Depuis le marché, poursuivez à pied vers la place Drouet-d'Erlon pour la grande roue, puis vers le parvis de la cathédrale si vous souhaitez assister à Regalia. Prévoyez une pause repas et des vêtements chauds si vous restez jusqu'à 20h.

## Et la foire de Noël et des Rois?

La [foire de Noël et des Rois](https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims/la-foire-de-noel-et-des-rois) est une **fête foraine distincte**, située **chaussée Bocquaine**, près du stade Delaune. Le [Département de la Marne](https://www.marne.fr/agenda/la-foire-de-noel-et-des-rois/) annonce une ouverture du **5 décembre 2026 au 3 janvier 2027**, un feu d'artifice le 5 décembre à 21h et des parades les 13 et 23 décembre. Une ancienne indication municipale mentionnait le 4 janvier comme date de fin: vérifiez avant de prévoir une visite à cette date. Les prix et horaires des manèges restent à contrôler.

## Budget et accès depuis la gare

<!-- article-image-body:04 -->

![Façade de la gare Reims Centre, point d'arrivée à pied pour rejoindre les hautes Promenades.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-04.webp)

*Photo: [Dguendel](https://commons.wikimedia.org/wiki/File:Reims,_the_main_railway_station.JPG) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

**La promenade dans le marché est gratuite**; les achats aux chalets et les manèges sont facultatifs et payants. Regalia est gratuit. Depuis la **gare Reims Centre**, les hautes Promenades sont accessibles à pied, ce qui facilite une visite sans voiture.

Pour les automobilistes, les parkings-relais **Thillois, Neufchâtel, Hôpital Debré et Belges** sont ouverts **24h/24**. Le réseau annonce le [stationnement gratuit du 25 novembre au 27 décembre 2026](https://grandreims-mobilites.fr/fr/a/LOM9), à condition de voyager avec un titre de transport validé. Le trajet en bus ou tram reste payant selon le titre utilisé. La hauteur maximale des parkings est de 2,10 m. Pour en sortir, le [réseau Grand Reims Mobilités](https://grandreims-mobilites.fr/fr/zo2-Parkings-Relais.html) demande un **titre de transport compatible et validé** à présenter à la barrière. **Les tickets SMS et les abonnements Presto n'ouvrent pas la barrière**. Vérifiez le titre choisi et les horaires des transports pour le retour.

## Où dormir à Reims avec des enfants?

Pour une nuit près de la gare, le [**Novotel Suites Reims Centre sur Booking.com**](https://www.booking.com/hotel/fr/suitenovotel-reims-centre.fr.html), **1 rue Édouard Mignot**, propose des suites de **30 m²** avec kitchenette. Les catégories **Supérieure** et **Exécutive** sont annoncées pour **deux adultes et deux enfants**, contrairement à la catégorie « Suite » classique, prévue pour trois personnes. Un lit bébé est proposé sur demande. Vérifiez les couchages, les âges acceptés, le prix, la disponibilité et les conditions d'annulation avant réservation.

Pour prolonger le séjour avec une visite à l'intérieur, découvrez notre guide du [**Musée Automobile Reims-Champagne en famille**](/articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/index.md

---
title: "Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations"
subtitle: "Du 25 novembre au 27 décembre: les chalets, les activités pour enfants et les accès."
summary: "Marché de Noël de Reims 2026: horaires, petit train, grande roue, Regalia, foire et conseils pour venir en famille."
category: evenements
location:
  city: Reims
  department: Marne
  region: Grand Est
image:
  src: "/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces.webp"
  alt: "Chalets du marché de Noël de Reims sur la place Drouet-d'Erlon en 2013, avec l'église Saint-Jacques en arrière-plan."
sources:
  - title: Ville de Reims - Marché de Noël
    url: https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims
  - title: Ville de Reims - Foire de Noël et des Rois
    url: https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims/la-foire-de-noel-et-des-rois
  - title: Grand Reims Mobilités - Parkings relais
    url: https://grandreims-mobilites.fr/fr/zo2-Parkings-Relais.html
  - title: Novotel Suites Reims Centre - Suites
    url: https://novotel-suites-reims.com/fr/suites.html
eventEndsAt: 2026-12-27
topic:
  key: evenements|reims|marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces|2026
  keywords:
    - marché de Noël Reims 2026 famille
    - marché de Noël Reims enfants horaires
    - marché de Noël Reims grande roue
slug: marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces
status: published
publishedAt: 2026-10-20T00:30:38.892Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Reims
---

Le **marché de Noël de Reims 2026** se déroule du **25 novembre au 27 décembre** sur les **hautes Promenades Jean-Louis Schneiter** et l'**esplanade de la porte de Mars**, près de la gare Reims Centre. L'entrée est libre. Le marché compte environ **150 chalets**, des espaces d'artisanat et des animations pour enfants. La grande roue et la foire sont des attractions distinctes, payantes.

## Horaires des chalets en 2026

<!-- article-image-body:01 -->

![Stand de vin chaud installé au marché de Noël de Reims, photographié en décembre 2024.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-01.webp)

*Photo: [Lucas Tabary-Maujean](https://commons.wikimedia.org/wiki/File:Stand_de_vin_chaud_au_march%C3%A9_de_No%C3%ABl_de_Reims_(PTX1199).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Selon la [Ville de Reims](https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims), **du 25 novembre au 20 décembre**:

- **Lundi:** 14h-20h.
- **Mardi à jeudi:** 11h30-21h.
- **Vendredi:** 11h30-22h.
- **Samedi:** 10h-22h.
- **Dimanche:** 10h-20h.

**Du 21 au 27 décembre**, les horaires changent:

- **Lundi 21:** 11h-20h.
- **Mardi 22 et mercredi 23:** 11h-21h.
- **Jeudi 24:** 11h-18h.
- **Vendredi 25:** **fermé**.
- **Samedi 26:** 10h-22h.
- **Dimanche 27:** 10h-18h, dernier jour.

Une matinée de week-end convient aux familles avec de jeunes enfants; pour profiter des lumières, privilégiez la fin d'après-midi. Avant le 21 décembre, **le marché n'ouvre pas avant 14h le lundi**.

## Petit train et animations pour les enfants

<!-- article-image-body:02 -->

![La porte de Mars, arc antique de Reims près de l'esplanade accueillant une partie du marché de Noël.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-02.webp)

*Photo: [Ad Meskens You are free to use this picture for any purpose as long as you credit its author, Ad Meskens . Example: © Ad Meskens / Wikimedia Commons If you use this work outside of the Wikimedia projects, a message or a copy is very much appreciated. This image is not in the public domain. A statement such as "From Wikimedia Commons" or similar is not by itself sufficient. If you do not provide clear attribution to the author you do not comply with the terms of the file's license and you may not use this file. If you are unable or unwilling to provide attribution you should contact Ad Meskens to negotiate a different license.](https://commons.wikimedia.org/wiki/File:Reims_Porte_de_Mars_03.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La Ville annonce un **petit train**, un **Village des Oursons**, un village des artisans et une Boutique #rémoise. Leurs horaires particuliers, les éventuels tarifs et les conditions d'accès ne sont pas tous confirmés pour 2026: ne reprenez pas les horaires du Père Noël publiés pour une ancienne édition. Pour une promenade courte, les chalets et la porte de Mars peuvent suffire.

## Grande roue et Regalia: tarifs et dates

<!-- article-image-body:03 -->

![Projection lumineuse du spectacle Regalia sur la façade de la cathédrale de Reims en 2022.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-03.webp)

*Photo: [Schokifaktor](https://commons.wikimedia.org/wiki/File:Regalia_Reims.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

La **grande roue** se trouve **place Drouet-d'Erlon**. Elle est annoncée du **14 novembre 2026 au 10 janvier 2027**, de **10h à 22h**, à **8 € par adulte** et **6 € par enfant**, soit **28 € pour deux adultes et deux enfants** aux tarifs annoncés. Vérifiez les conditions d'âge et les prix définitifs avant de partir.

Le spectacle son et lumière **Regalia**, projeté sur la **cathédrale**, est **gratuit**. Les séances sont annoncées les **vendredis et samedis à 20h**, pour environ dix minutes, **sauf le samedi 12 décembre**. La page municipale indique « jusqu'au 3 janvier 2027 », un dimanche, alors que les séances annoncées sont les vendredis et samedis. La dernière séance devrait donc être **le samedi 2 janvier**, sous réserve de confirmation officielle.

## Et la foire de Noël et des Rois?

La [foire de Noël et des Rois](https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims/la-foire-de-noel-et-des-rois) est une **fête foraine distincte**, située **chaussée Bocquaine**, près du stade Delaune. Elle commence **le 5 décembre 2026** et se termine **début janvier 2027**. Deux pages municipales indiquent des fins différentes (3 ou 4 janvier): vérifiez la date définitive, les horaires et les prix des manèges avant de vous y rendre.

## Budget et accès depuis la gare

<!-- article-image-body:04 -->

![Façade de la gare Reims Centre, point d'arrivée à pied pour rejoindre les hautes Promenades.](/images/articles/2026/10/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces-body-04.webp)

*Photo: [Dguendel](https://commons.wikimedia.org/wiki/File:Reims,_the_main_railway_station.JPG) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

**La promenade dans le marché est gratuite**; les achats aux chalets et les manèges sont facultatifs et payants. Regalia est gratuit. Depuis la **gare Reims Centre**, les hautes Promenades sont accessibles à pied, ce qui facilite une visite sans voiture.

Pour les automobilistes, les parkings-relais **Thillois, Neufchâtel, Hôpital Debré et Belges** sont ouverts **24h/24**. Pour en sortir, le [réseau Grand Reims Mobilités](https://grandreims-mobilites.fr/fr/zo2-Parkings-Relais.html) demande un **titre de transport compatible et validé** à présenter à la barrière. **Les tickets SMS et les abonnements Presto n'ouvrent pas la barrière**. Vérifiez le titre choisi et les horaires des transports pour le retour.

## Où dormir à Reims avec des enfants?

Pour une nuit près de la gare, le [**Novotel Suites Reims Centre sur Booking.com**](https://www.booking.com/hotel/fr/suitenovotel-reims-centre.fr.html), **1 rue Édouard Mignot**, propose des suites de **30 m²**. Les catégories **Supérieure** et **Exécutive** sont annoncées pour **deux adultes et deux enfants**, contrairement à la catégorie « Suite » classique, prévue pour trois personnes. Un lit bébé est proposé sur demande. Vérifiez les couchages, les âges acceptés, le prix, la disponibilité et les conditions d'annulation avant réservation.

Pour prolonger le séjour avec une visite à l'intérieur, découvrez notre guide du [**Musée Automobile Reims-Champagne en famille**](/articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | Marché de Noël de Mulhouse 2026 en famille: horaires, étoffe et animations | evenements | Mulhouse, Haut-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/activites/musee-automobile-reims-champagne-en-famille-que-voir-et-comment-preparer-sa-visite/ | Musée Automobile Reims-Champagne en famille: que voir et comment préparer sa visite? | activites | Reims, Marne, Grand Est
- /articles/vie-pratique/bibliotheques-de-la-marne-en-famille-livres-jeux-et-services-numeriques/ | Bibliothèques de la Marne en famille: livres, jeux et services numériques | vie-pratique | Marne, Grand Est
- /articles/evenements/habits-de-lumiere-a-epernay-avec-des-enfants-quel-jour-choisir-en-2026/ | Habits de Lumière à Épernay avec des enfants: quel jour choisir en 2026? | evenements | Épernay, Marne, Grand Est
- /articles/voyages/hautvillers-avec-des-enfants-village-ou-foret-quel-parcours-choisir/ | Hautvillers avec des enfants: village ou forêt, quel parcours choisir? | voyages | Hautvillers, Marne, Grand Est
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | 2026-10-19T09:37:22.517Z
- opportunity | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-10-20T00:30:38.975Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
