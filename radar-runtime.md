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
title: "Langres en famille: deux musées gratuits le premier dimanche du mois"
subtitle: Diderot, archéologie et promenade dans la cité fortifiée de Haute-Marne
summary: À Langres, la Maison des Lumières Denis Diderot et le Musée d'Art et d'Histoire ouvrent gratuitement leurs collections permanentes le premier dimanche du mois. Dates, horaires et idées de visite en famille.
slug: langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois
status: published
publishedAt: 2026-11-18T01:02:48+01:00
updatedAt: null
category: bons-plans
readingTime: 4
location:
  city: Langres
  department: Haute-Marne
  region: Grand Est
topic:
  key: bons-plans|langres|langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois|2026
  keywords:
    - musées gratuits Langres
    - sortie famille Haute-Marne
    - premier dimanche du mois Langres
image:
  src: /images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois.webp
  alt: Vue extérieure du Musée d'art et d'histoire de Langres en Haute-Marne
sources:
  - title: Musées de Langres - Premier dimanche du mois
    url: https://www.musees-langres.fr/agenda/premier-dimanche-du-mois/
  - title: Musées de Langres - Agenda
    url: https://www.musees-langres.fr/agenda/
  - title: Musées de Langres - Présentation et coordonnées
    url: https://www.musees-langres.fr/
  - title: Musées de Langres - Horaires
    url: https://www.musees-langres.fr/non-classe/horaires/
  - title: Musées de Langres - Tarifs
    url: https://www.musees-langres.fr/infos-pratiques/infos-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Langres
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(11)/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/index.md
  targetSha: a006222a3d6aad7aca04831eb33825e15c3ea31f
  targetUrl: /articles/bons-plans/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/
  decision: Choisir entre dimanche gratuit, visite en semaine et ateliers de vacances selon l'âge et le budget.
  affiliationPotential: Conserver les deux appartements Booking.com existants, identifiés par recherche alternative; aucune billetterie partenaire exacte identifiée.
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: needs_query_check
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-04
    peakEnd: 2026-12-06
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 22
    recentImpressions: 5
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - musées gratuits Langres
      - sortie famille Haute-Marne
      - premier dimanche du mois Langres
reviewAt: 2027-01-04
---

<!-- article-image-credit -->
*Photo: [Ji-Elle](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%27art_et_d%27histoire_de_Langres_(1).jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Langres, cité fortifiée de Haute-Marne, deux musées permettent de passer un après-midi culturel en famille sans payer d'entrée. **Chaque premier dimanche du mois, leurs collections permanentes sont gratuites**. Entre les idées de Denis Diderot, les objets archéologiques et les œuvres d'art, chacun peut choisir sa découverte avant une promenade dans le centre historique.

## Deux musées à découvrir avec les enfants

<!-- article-image-body:01 -->

![Façade de la Maison des Lumières Denis Diderot à Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-01.webp)

*Photo: [C DIMEY 5252](https://commons.wikimedia.org/wiki/File:LANGRES_(_52_)_la_Maison_des_Lumi%C3%A8res_Denis_Diderot.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

### La Maison des Lumières Denis Diderot: livres, images et grandes idées

Né à Langres en 1713, Denis Diderot a codirigé avec Jean le Rond d'Alembert l'*Encyclopédie*, un projet destiné à rassembler et diffuser les connaissances de son époque.

À la Maison des Lumières, livres, documents, œuvres et objets racontent le siècle des Lumières. Pour intéresser les enfants, cherchez ensemble une image ou une planche illustrant un métier: que reconnaissent-ils, et comment ce travail a-t-il changé depuis? Une visite particulièrement intéressante pour les enfants plus grands, sensibles aux inventions et aux questions.

**Adresse:** 1, place Pierre Burelle, 52200 Langres.

### Le Musée d'Art et d'Histoire: des objets de la Préhistoire aux tableaux

Les collections du Musée d'Art et d'Histoire vont de la Préhistoire au XXe siècle. Elles associent archéologie et beaux-arts, ce qui permet de varier les découvertes au fil des salles.

Avec de jeunes visiteurs, choisissez trois objets et imaginez ensemble leur usage. Devant une peinture, chacun peut montrer un détail que les autres n'avaient pas remarqué. Ces petits jeux se font librement, sans animation organisée.

**Adresse:** place du Centenaire, 52200 Langres.

Les deux établissements sont présentés sur le [site des Musées de Langres](https://www.musees-langres.fr/).

## Une heure ou tout un après-midi?

<!-- article-image-body:02 -->

![Maquette de la statue de Denis Diderot exposée au Musée d'Art et d'Histoire de Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-02.webp)

*Photo: [TaupeGun](https://commons.wikimedia.org/wiki/File:Maquette_statue_Diderot_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Pour une sortie courte, choisissez un seul musée et prévoyez environ 45 minutes à une heure, à ajuster selon les enfants. Les amateurs d'objets anciens préféreront peut-être le Musée d'Art et d'Histoire; ceux qui aiment les livres et les idées pourront commencer par la Maison des Lumières.

Si vous disposez de l'après-midi, visitez quelques salles du premier musée, faites une pause dans le centre ancien, puis rejoignez le second. Vous pouvez aussi profiter des remparts et des rues historiques de Langres sans chercher à tout parcourir.

## Quel budget prévoir, même hors dimanche gratuit?

Le [billet commun aux deux musées](https://www.musees-langres.fr/infos-pratiques/infos-pratiques/) coûte 8 € au plein tarif et 4,50 € au tarif réduit, notamment pour les 12-18 ans. Les moins de 12 ans entrent gratuitement toute l'année. Deux adultes accompagnés de deux enfants de moins de 12 ans paient donc 16 € pour les collections hors dimanche gratuit.

## Dimanche gratuit du 3 janvier 2027

Les deux musées ouvrent de 13 h 30 à 17 h 30. L'[agenda officiel](https://www.musees-langres.fr/agenda/) annonce une visite guidée gratuite à 14 h 30 à la Maison des Lumières et une autre à 16 h autour de l'exposition *Faire corps* au Musée d'Art et d'Histoire. Le cours de dessin proposé séparément coûte 20 €.

## Ateliers des vacances de Noël 2026

Chaque séance coûte 3 € par enfant et nécessite une réservation.

- Mardi 22 décembre, Maison des Lumières: carte de Noël en gravure pour les 7-11 ans de 14 h à 15 h 30, puis carte au tampon pour les 4-6 ans de 16 h 15 à 17 h 15.
- Lundi 28 décembre, Musée d'Art et d'Histoire: fabrication d'un vitrail en papier pour les 7-11 ans de 14 h à 15 h 30, puis pour les 4-6 ans de 16 h 15 à 17 h 15.

Réservez auprès des musées au 03 25 86 86 86 ou à accueil.musees@langres.fr.

## Informations pratiques

Les deux musées sont situés dans le centre de Langres. En temps normal, la Maison des Lumières ferme le lundi et le Musée d'Art et d'Histoire le mardi. En hiver, les horaires habituels sont de 13 h 30 à 17 h 30. Les deux établissements ferment le 25 décembre et le 1er janvier. Vérifiez les [horaires officiels](https://www.musees-langres.fr/non-classe/horaires/) avant de partir, notamment en cas de fermeture exceptionnelle.

Pour vérifier les horaires, l'accès avec une poussette, les conditions d'accessibilité ou une visite guidée, contactez les musées au **03 25 86 86 86** ou à **accueil.musees@langres.fr**. Retrouvez également les coordonnées et horaires sur leur [site officiel](https://www.musees-langres.fr/).

L'entrée gratuite concerne les collections permanentes. Prévoyez séparément les frais de déplacement et les éventuelles activités payantes.

## Prolonger la visite à Langres

<!-- article-image-body:03 -->

![Vue d'une portion des remparts historiques de Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-03.webp)

*Photo: [Celeda](https://commons.wikimedia.org/wiki/File:Langres,_remparts.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Pour les familles venues de plus loin, une nuit sur place permet de découvrir les remparts et le centre ancien à un rythme plus tranquille. Deux hébergements avec cuisine peuvent convenir: [Le vieux Langres, dans le centre historique](https://www.booking.com/hotel/fr/appartement-au-centre-ville-historique-de-langres.fr.html), et [l'appartement proche des remparts](https://www.booking.com/hotel/fr/appartement-proche-des-remparts-langres.fr.html). Le premier, au 17 rue Cardinal Morlot, accueille quatre personnes dans deux chambres avec lits doubles, dont une en mezzanine. Un lit parapluie est annoncé; vérifiez les escaliers et la protection de la mezzanine avec de jeunes enfants. Le second, avenue de Chaumont, accueille cinq personnes dans deux chambres avec deux lits doubles et un simple; il annonce du stationnement gratuit dans la rue et des frais éventuels pour dommages pouvant atteindre 300 €. Vérifiez les équipements bébé, le prix total, les conditions de séjour et les disponibilités aux dates choisies.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(11)/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/index.md

---
title: "Langres en famille: deux musées gratuits le premier dimanche du mois"
subtitle: Diderot, archéologie et promenade dans la cité fortifiée de Haute-Marne
summary: À Langres, la Maison des Lumières Denis Diderot et le Musée d'Art et d'Histoire ouvrent gratuitement leurs collections permanentes le premier dimanche du mois. Dates, horaires et idées de visite en famille.
slug: langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois
status: published
publishedAt: 2026-11-18T01:02:48+01:00
updatedAt: null
category: bons-plans
readingTime: 4
location:
  city: Langres
  department: Haute-Marne
  region: Grand Est
topic:
  key: bons-plans|langres|langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois|2026
  keywords:
    - musées gratuits Langres
    - sortie famille Haute-Marne
    - premier dimanche du mois Langres
image:
  src: "/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois.webp"
  alt: "Vue extérieure du Musée d'art et d'histoire de Langres en Haute-Marne"
sources:
  - title: Musées de Langres - Premier dimanche du mois
    url: https://www.musees-langres.fr/agenda/premier-dimanche-du-mois/
  - title: Musées de Langres - Agenda
    url: https://www.musees-langres.fr/agenda/
  - title: Musées de Langres - Présentation et coordonnées
    url: https://www.musees-langres.fr/
  - title: Musées de Langres - Horaires
    url: https://www.musees-langres.fr/non-classe/horaires/
affiliate:
  enabled: true
  type: travel
  destination: Langres
---
<!-- article-image-credit -->
*Photo: [Ji-Elle](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%27art_et_d%27histoire_de_Langres_(1).jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Langres, cité fortifiée de Haute-Marne, deux musées permettent de passer un après-midi culturel en famille sans payer d'entrée. **Chaque premier dimanche du mois, leurs collections permanentes sont gratuites**. Entre les idées de Denis Diderot, les objets archéologiques et les œuvres d'art, chacun peut choisir sa découverte avant une promenade dans le centre historique.

## Deux musées à découvrir avec les enfants

<!-- article-image-body:01 -->

![Façade de la Maison des Lumières Denis Diderot à Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-01.webp)

*Photo: [C DIMEY 5252](https://commons.wikimedia.org/wiki/File:LANGRES_(_52_)_la_Maison_des_Lumi%C3%A8res_Denis_Diderot.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

### La Maison des Lumières Denis Diderot: livres, images et grandes idées

Né à Langres en 1713, Denis Diderot a codirigé avec Jean le Rond d'Alembert l'*Encyclopédie*, un projet destiné à rassembler et diffuser les connaissances de son époque.

À la Maison des Lumières, livres, documents, œuvres et objets racontent le siècle des Lumières. Pour intéresser les enfants, cherchez ensemble une image ou une planche illustrant un métier: que reconnaissent-ils, et comment ce travail a-t-il changé depuis? Une visite particulièrement intéressante pour les enfants plus grands, sensibles aux inventions et aux questions.

**Adresse:** 1, place Pierre Burelle, 52200 Langres.

### Le Musée d'Art et d'Histoire: des objets de la Préhistoire aux tableaux

Les collections du Musée d'Art et d'Histoire vont de la Préhistoire au XXe siècle. Elles associent archéologie et beaux-arts, ce qui permet de varier les découvertes au fil des salles.

Avec de jeunes visiteurs, choisissez trois objets et imaginez ensemble leur usage. Devant une peinture, chacun peut montrer un détail que les autres n'avaient pas remarqué. Ces petits jeux se font librement, sans animation organisée.

**Adresse:** place du Centenaire, 52200 Langres.

Les deux établissements sont présentés sur le [site des Musées de Langres](https://www.musees-langres.fr/).

## Une heure ou tout un après-midi?

<!-- article-image-body:02 -->

![Maquette de la statue de Denis Diderot exposée au Musée d'Art et d'Histoire de Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-02.webp)

*Photo: [TaupeGun](https://commons.wikimedia.org/wiki/File:Maquette_statue_Diderot_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Pour une sortie courte, choisissez un seul musée et prévoyez environ 45 minutes à une heure, à ajuster selon les enfants. Les amateurs d'objets anciens préféreront peut-être le Musée d'Art et d'Histoire; ceux qui aiment les livres et les idées pourront commencer par la Maison des Lumières.

Si vous disposez de l'après-midi, visitez quelques salles du premier musée, faites une pause dans le centre ancien, puis rejoignez le second. Vous pouvez aussi profiter des remparts et des rues historiques de Langres sans chercher à tout parcourir.

## Dates et horaires des prochains dimanches gratuits

La [gratuité annoncée par les musées](https://www.musees-langres.fr/agenda/premier-dimanche-du-mois/) concerne les **collections permanentes** des deux établissements, chaque premier dimanche du mois.

Les prochains rendez-vous inscrits à l'[agenda officiel](https://www.musees-langres.fr/agenda/) sont **dimanche 6 décembre 2026** et **dimanche 3 janvier 2027**, avec une ouverture **de 13 h 30 à 17 h 30**.

Pour ces deux dates, le programme annonce une visite guidée des collections de la Maison des Lumières à **14 h 30**, puis une visite de l'exposition *Faire corps* au Musée d'Art et d'Histoire à **16 h**, dans le cadre du dimanche gratuit. D'autres activités, comme les cours de dessin, peuvent être payantes: vérifiez toujours leurs conditions particulières.

**À noter:** une ancienne page générale mentionne également une ouverture le matin, mais les horaires d'hiver et les annonces datées de décembre et janvier indiquent uniquement l'après-midi. Fiez-vous à l'agenda de votre date de visite et confirmez les horaires avant de partir.

## Informations pratiques

Les deux musées sont situés dans le centre de Langres. En temps normal, la Maison des Lumières ferme le lundi et le Musée d'Art et d'Histoire le mardi. Des fermetures exceptionnelles peuvent intervenir.

Pour vérifier les horaires, l'accès avec une poussette, les conditions d'accessibilité ou une visite guidée, contactez les musées au **03 25 86 86 86** ou à **accueil.musees@langres.fr**. Retrouvez également les coordonnées et horaires sur leur [site officiel](https://www.musees-langres.fr/).

L'entrée gratuite concerne les collections permanentes. Prévoyez séparément les frais de déplacement et les éventuelles activités payantes.

## Prolonger la visite à Langres

<!-- article-image-body:03 -->

![Vue d'une portion des remparts historiques de Langres](/images/articles/2026/11/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois-body-03.webp)

*Photo: [Celeda](https://commons.wikimedia.org/wiki/File:Langres,_remparts.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Pour les familles venues de plus loin, une nuit sur place permet de découvrir les remparts et le centre ancien à un rythme plus tranquille. Deux hébergements avec cuisine peuvent convenir: [Le vieux Langres, dans le centre historique](https://www.booking.com/hotel/fr/appartement-au-centre-ville-historique-de-langres.fr.html), et [l'appartement proche des remparts](https://www.booking.com/hotel/fr/appartement-proche-des-remparts-langres.fr.html). Tous deux proposent deux chambres. Vérifiez la capacité d'accueil, les conditions pour les enfants, le prix et la disponibilité pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/visiter-la-divine-fromagerie-a-illoud-en-famille-prix-horaires-et-conseils/ | Visiter la Divine Fromagerie à Illoud en famille: prix, horaires et conseils | cuisine | Illoud, Haute-Marne, Grand Est
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/cote-parents-52-une-ecoute-gratuite-pour-les-parents-en-haute-marne/ | Côté Parents 52: une écoute gratuite pour les parents en Haute-Marne | parentalite | Saint-Dizier, Haute-Marne, Grand Est
- /articles/bons-plans/musees-gratuits-autour-de-rouen-lesquels-choisir-avec-des-enfants/ | Musées gratuits autour de Rouen: lesquels choisir avec des enfants ? | bons-plans | Rouen, Seine-Maritime, Normandie
- /articles/bons-plans/pass-4-musees-a-saint-etienne-est-il-interessant-pour-une-famille/ | Pass 4 musées à Saint-Étienne: est-il intéressant pour une famille? | bons-plans | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/bons-plans/musees-de-niort-en-famille-le-donjon-et-bernard-d-agesci-a-petit-budget/ | Musées de Niort en famille: le Donjon et Bernard d’Agesci à petit budget | bons-plans | Niort, Deux-Sèvres, Nouvelle-Aquitaine
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/bons-plans/langres-en-famille-deux-musees-gratuits-le-premier-dimanche-du-mois/ | Langres en famille: deux musées gratuits le premier dimanche du mois | bons-plans | Langres, Haute-Marne, Grand Est
- /articles/maison/dechets-de-cuisine-a-chaumont-s-organiser-avec-ou-sans-jardin/ | Déchets de cuisine à Chaumont: s’organiser avec ou sans jardin | maison | Chaumont, Haute-Marne, Grand Est
- /articles/maison/a-saint-dizier-ou-jeter-desormais-les-papiers-et-petits-cartons/ | À Saint-Dizier, où jeter désormais les papiers et petits cartons ? | maison | Saint-Dizier, Haute-Marne, Grand Est
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire
- /articles/bons-plans/la-roche-sur-yon-en-famille-une-journee-gratuite-ou-a-petit-prix-meme-en-hiver/ | La Roche-sur-Yon en famille: une journée gratuite ou à petit prix, même en hiver | bons-plans | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/bons-plans/chateau-d-aubenas-en-famille-gratuites-forfait-et-pass-annuel/ | Château d'Aubenas en famille: gratuités, forfait et pass annuel | bons-plans | Aubenas, Ardèche, Auvergne-Rhône-Alpes
- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/bons-plans/musee-des-beaux-arts-de-draguignan-en-famille-gratuites-et-ateliers/ | Musée des Beaux-Arts de Draguignan en famille: gratuités et ateliers | bons-plans | Draguignan, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/ | Pass châteaux du Loir-et-Cher: quelles économies en famille ? | bons-plans | Loir-et-Cher, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | 2026-12-11T14:06:49.468Z
- refresh | /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/ | 2026-12-13T14:26:39.837Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
