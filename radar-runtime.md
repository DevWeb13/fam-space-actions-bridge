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
title: "Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations"
subtitle: "Du 25 novembre au 27 décembre: les chalets, les activités pour enfants et les accès."
summary: "Marché de Noël de Reims 2026: horaires, petit train, grande roue, Regalia, foire et conseils pour venir en famille."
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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Corriger et compléter le guide existant du marché de Noël 2026 de Reims à partir des horaires et animations publiés pour l'édition actuelle.

## Pourquoi cette mission
L'article sur master annonce les horaires du Père Noël et le prix du petit train comme inconnus, alors que le Département de la Marne publie les horaires du chalet du Père Noël et du train et confirme la gratuité de ce dernier. Explore Grand Est confirme aussi des horaires de marché divergents de l'article: **jeudi 11 h 30-22 h** (et non 21 h), ainsi qu'une exception **vendredi 11 décembre** pour Regalia (au lieu du samedi 12). Ces lacunes peuvent faire manquer une animation ou arriver après sa fermeture. La baisse d'impressions GSC reste de cause inconnue; l'amélioration est justifiée indépendamment. Le sujet est déjà traité dans cette page: aucun doublon à créer.

## Décision du lecteur
Savoir à quelle heure partir selon le jour et l'âge des enfants, quelles animations sont gratuites, lesquelles sont payantes et comment combiner à pied le Village des Oursons, la grande roue et éventuellement Regalia sans confusion de lieux ni de dates.

## Faits à traiter
- Compléter la section enfants avec le **petit train gratuit**, le Village des Oursons et le Père Noël présent jusqu'au 24 décembre inclus. Horaires annoncés pour Père Noël et train: lundi, mardi, jeudi, vendredi 15 h-19 h; mercredi 11 h 30-19 h; samedi, dimanche et 21-23 décembre 11 h-19 h; 24 décembre 11 h-18 h. Ne pas garantir l'absence de file ni la gratuité d'une photo.
- Corriger et harmoniser les horaires du marché: du 25 novembre au 20 décembre, jeudi et vendredi 11 h 30-22 h; conserver les autres horaires et les exceptions du 21 au 27 décembre, dont fermeture le 25. Vérifier les différences entre les sources avant toute formulation définitive.
- Ajouter seulement les animations qui aident vraiment à choisir: dôme (semaine 14 h-16 h 30 puis 17 h-19 h 30; week-end 10 h-12 h également), chorale des 5, 12 et 19 décembre à 17 h 30 et animations musicales certains mercredis et vendredis; ne pas produire un catalogue exhaustif.
- Corriger Regalia: séances gratuites les vendredis et samedis à 20 h jusqu'au 2 janvier 2027, **sauf le vendredi 11 décembre** selon Explore Grand Est. Vérifier cette exception et ne pas recopier l'ancienne réserve du samedi 12 décembre.
- Pour la foire distincte, la page officielle du Département annonce du 5 décembre 2026 au 3 janvier 2027, avec parades les 13 et 23 décembre; son indication de tarif réduit le 3 décembre précède la date d'ouverture: ne pas la présenter sans résolution de cette contradiction. Préserver la distinction entre foire, marché, grande roue et Regalia.
- Préserver les tarifs grande roue 8 € adulte / 6 € enfant et le budget type (sous réserve de confirmation), l'accès libre aux chalets, les cinq visuels/crédits existants, les conseils P+R et l'obligation d'un titre valide pour sortir (à revérifier), ainsi que la suite familiale Novotel sur Booking.com et le lien vers le musée automobile. Vérifier la liste des P+R, différente selon les opérateurs; ne pas supprimer un site encore valide sans preuve.

## Sources de départ
- Département de la Marne, programme Marché de Noël 2026, horaires du chalet, du train et animations: https://www.marne.fr/agenda/marche-de-noel-de-reims/
- Explore Grand Est, horaires détaillés, Regalia, train gratuit et animations: https://www.explore-grandest.com/visitez-reims-et-son-marche-de-noel/
- Département de la Marne, Foire de Noël et des Rois 2026-2027: https://www.marne.fr/agenda/la-foire-de-noel-et-des-rois/
- Ville de Reims, Marché de Noël: https://www.reims.fr/la-ville-de-reims/festivals-et-evenements/le-marche-de-noel-de-reims

## Affiliation
L'entrée du marché, le petit train et Regalia sont gratuits; ne pas chercher à les monétiser. Conserver le Novotel Suites Reims Centre pour les familles qui choisissent un séjour, sans promettre de prix ni de chambres disponibles.

## Continuations internes
Conserver le lien vers le guide du Musée Automobile Reims-Champagne pour prolonger le séjour; ne pas développer ce musée dans l'article. Pas de nouvelle page Noël à Reims.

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
