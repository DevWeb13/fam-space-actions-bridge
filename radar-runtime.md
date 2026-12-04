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
title: "Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations"
subtitle: Horaires de la patinoire, du Père Noël et des fêtes du 26 novembre au 3 janvier
summary: "Noël des Alpes à Annecy: marché gratuit, horaires de la patinoire et du manège, rencontres avec le Père Noël, ouvertures des fêtes et illuminations en famille."
category: evenements
location:
  city: Annecy
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
image:
  src: /images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations.webp
  alt: Palais de l'Isle et canal du Thiou dans la vieille ville d'Annecy
sources:
  - title: Office de tourisme du lac d’Annecy - Noël des Alpes, informations mises à jour par la Ville
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/
  - title: Office de tourisme du lac d’Annecy - Illuminations des bâtiments historiques
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/
  - title: Sibra - Espace d'information voyageurs près de la gare
    url: https://www.sibra.fr/espace-sibra/
eventEndsAt: 2027-01-03
reviewAt: 2026-11-19
topic:
  key: evenements|annecy|noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations|2026
  keywords:
    - Noël des Alpes Annecy 2026
    - marché de Noël Annecy 2026
    - patinoire jardins de l'Europe Annecy
    - Père Noël Annecy ancienne Grenette
slug: noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations
status: published
publishedAt: 2026-10-29T05:28:53.367Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Annecy
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/index.md
  targetSha: 6cb02e88b45c492baf6594db45a83404a2fa3580
  targetUrl: /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/
  decision: Choisir à Annecy le jour et les horaires adaptés pour le marché, la patinoire et la rencontre avec le Père Noël, notamment les jours fériés, sans confondre les animations gratuites avec les activités payantes.
  affiliationPotential: Conserver l'appartement familial Le Pâquier - MyCosyApart sur Booking.com déjà présent; vérifier les conditions, capacité et disponibilité pour les dates du séjour. Aucune billetterie partenaire précise de la patinoire ou du marché confirmée; ne pas en inventer.
  gsc:
    retrievedAt: 2026-12-04T07:47:24.250Z
    dataThrough: 2026-12-01
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-18
    peakEnd: 2026-11-24
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 27
    recentImpressions: 23
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël des Alpes Annecy 2026
      - marché de Noël Annecy 2026
      - patinoire jardins de l'Europe Annecy
      - Père Noël Annecy ancienne Grenette
---

À Annecy, **Noël des Alpes se déroule du 26 novembre 2026 au 3 janvier 2027 inclus**. Le marché de Noël s'installe près du lac, la patinoire aux Jardins de l'Europe et le Père Noël place de l'Ancienne Grenette. Trois bâtiments du centre historique doivent également s'illuminer. Voici comment organiser la visite avec les enfants selon les horaires publiés pour cette édition.

## Le marché de Noël: une balade gratuite au bord du lac

Les chalets sont annoncés sur les **quais de Vicenza, de Bayreuth et Napoléon III, jusqu'aux Jardins de l'Europe**. L'accès au marché est gratuit; prévoyez un budget pour les achats, la restauration et les attractions dont le prix n'est pas confirmé.

C'est une sortie facile à adapter à la fatigue des plus petits: la promenade peut être écourtée sans avoir réservé une activité. En revanche, les horaires précis des différents secteurs, notamment les **24, 25 et 31 décembre ainsi que le 1er janvier**, ne sont pas encore détaillés sur la fiche 2026 de l'office de tourisme. Consultez le [programme de Noël des Alpes](https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/) avant de partir: les horaires de la patinoire ci-dessous ne s'appliquent pas nécessairement aux chalets.

## La patinoire: aux Jardins de l'Europe

<!-- article-image-body:01 -->

![Panorama des Jardins de l'Europe à Annecy en été, hors installation de patinoire](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-01.webp)

*Photo: [Tiia Monto](https://commons.wikimedia.org/wiki/File:Annecy_-_Jardins_de_l%27Europe.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Aux Jardins de l'Europe, la patinoire et le manège sapin suivent les horaires annoncés par la Ville via l'office de tourisme:

- Du dimanche au mercredi: **11 h à 21 h**.
- Du jeudi au samedi: **11 h à 22 h**.
- Les 24 et 31 décembre: **11 h à 20 h**.
- Les 25 décembre et 1er janvier: **15 h à 22 h**.

La zone festive accueille aussi des animations. Pour une première sortie avec de jeunes enfants, privilégiez la journée si vous souhaitez éviter l'ambiance sonore des soirées.

**Tarif d'entrée, location des patins, âge minimal et aides aux débutants** ne sont pas détaillés dans la fiche officielle consultée le 4 décembre. Demandez ces renseignements à l'exploitant avant de prévoir une séance. L'accès libre au marché ne garantit pas la gratuité de la patinoire: ne reprenez pas les tarifs d'une autre année pour calculer votre budget.

## Le Père Noël: place de l'Ancienne Grenette

Le **Père Noël** est annoncé place de l'Ancienne Grenette, dans la vieille ville. Les rencontres sont annoncées le **mercredi et le dimanche de 14 h à 19 h**, ainsi que le **samedi de 14 h à 19 h 30**. La fiche ne précise pas la dernière date de présence ni de séance spéciale le 24 ou le 25 décembre: vérifiez avant de vous déplacer spécialement.

Des spectacles, concerts, ateliers et déambulations complètent les festivités. Pour associer rencontre et illuminations, un mercredi ou un week-end en fin d'après-midi permet de viser les deux activités, sous réserve de confirmation du programme.

## Les illuminations: trois lieux du centre historique

<!-- article-image-body:03 -->

![Façade de l'église Notre-Dame-de-Liesse à Annecy, hors illuminations de Noël](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-03.webp)

*Photo: [Nukri Komin](https://commons.wikimedia.org/wiki/File:%C3%89glise_Notre-Dame-de-Liesse_d%27Annecy.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

<!-- article-image-body:02 -->

![Porte Sainte-Claire et son horloge dans la vieille ville d'Annecy, hors illuminations](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Porte_Ste_Claire_Annecy_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Trois installations sont annoncées au **Conservatoire**, à la **tour de l'horloge de la porte Sainte-Claire** et à l'**église Notre-Dame-de-Liesse**. Leur accès est libre.

La [fiche des illuminations](https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/) annonce désormais du **27 novembre au 3 janvier, de 17 h à minuit**, mais indique toujours que les dates restent à confirmer. Ces créneaux restent donc provisoires: ils ne garantissent pas que les trois sites fonctionneront chaque soir. Avec de jeunes enfants, vous pouvez limiter la promenade à un ou deux bâtiments plutôt que de prévoir toute la boucle.

## Accès, poussette et besoins des bébés

<!-- article-image-body:04 -->

![Bâtiment voyageurs de la gare ferroviaire d'Annecy photographié en 2020](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-04.webp)

*Photo: [Remontees](https://commons.wikimedia.org/wiki/File:Bv-gare-annecy.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

Depuis la **gare d'Annecy**, le centre-ville se rejoint à pied avant de poursuivre vers les quais et les Jardins de l'Europe. Certaines rues de la vieille ville sont pavées: une poussette maniable ou un porte-bébé peut faciliter le trajet. Prévoyez des vêtements chauds pour une visite au bord du lac.

Pour choisir les titres de transport et les parkings relais, consultez notre guide [Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères](/articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/). L'Espace Sibra, au **21 rue de la Gare**, se situe près des gares routière et SNCF.

Les informations disponibles pour 2026 ne précisent pas les **tables à langer, toilettes adaptées, espaces pour nourrir un bébé ni les possibilités de réchauffer un repas** sur le marché. Ne comptez pas sur ces équipements sans confirmation; pour une pause au chaud, vérifiez les services du café ou restaurant choisi.

## Dormir à Annecy pour prolonger la sortie

Pour un week-end en famille, [Le Pâquier - MyCosyApart sur Booking.com](https://www.booking.com/hotel/fr/apartment-6-people-in-the-heart-of-annecy.fr.html) est un appartement de **trois chambres avec cuisine équipée**, dans la vieille ville, près du lac. Un **lit bébé gratuit peut être demandé**, sous réserve de disponibilité. Point important avec une poussette et des bagages: le logement se trouve au **deuxième étage sans ascenseur**. Vérifiez la capacité adaptée à votre famille, les tarifs et les conditions de réservation pour vos dates.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/index.md

---
title: "Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations"
subtitle: Du 26 novembre au 3 janvier, les lieux à connaître et les informations pratiques à vérifier
summary: "Marché de Noël gratuit au bord du lac, patinoire aux Jardins de l'Europe, Père Noël et illuminations: préparer Noël des Alpes 2026-2027 à Annecy avec des enfants."
category: evenements
location:
  city: Annecy
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
image:
  src: "/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations.webp"
  alt: "Palais de l'Isle et canal du Thiou dans la vieille ville d'Annecy"
sources:
  - title: Office de tourisme du lac d’Annecy - Noël des Alpes, informations mises à jour par la Ville
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/
  - title: Office de tourisme du lac d’Annecy - Illuminations des bâtiments historiques
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/
  - title: Sibra - Espace d'information voyageurs près de la gare
    url: https://www.sibra.fr/espace-sibra/
eventEndsAt: 2027-01-03
reviewAt: 2026-11-19
topic:
  key: evenements|annecy|noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations|2026
  keywords:
    - Noël des Alpes Annecy 2026
    - marché de Noël Annecy 2026
    - patinoire jardins de l'Europe Annecy
    - Père Noël Annecy ancienne Grenette
slug: noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations
status: published
publishedAt: 2026-10-29T05:28:53.367Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Annecy
---

À Annecy, **Noël des Alpes se déroule du 26 novembre 2026 au 3 janvier 2027 inclus**. Le marché de Noël s'installe près du lac, la patinoire aux Jardins de l'Europe et le Père Noël place de l'Ancienne Grenette. Trois bâtiments du centre historique doivent également s'illuminer. Voici où aller avec les enfants, et ce qui reste à confirmer avant l'ouverture.

## Le marché de Noël: une balade gratuite au bord du lac

Les chalets sont annoncés sur les **quais de Vicenza, de Bayreuth et Napoléon III, jusqu'aux Jardins de l'Europe**. L'accès au marché est gratuit; seuls les achats et la restauration sont à prévoir dans le budget.

C'est une sortie facile à adapter à la fatigue des plus petits: la promenade peut être écourtée sans avoir réservé une activité. En revanche, les horaires précis des différents secteurs, notamment les **24, 25 et 31 décembre ainsi que le 1er janvier**, ne sont pas encore détaillés sur la fiche 2026 de l'office de tourisme. Ils devront être vérifiés avant une visite un jour férié ou en soirée.

## La patinoire: aux Jardins de l'Europe

<!-- article-image-body:01 -->

![Panorama des Jardins de l'Europe à Annecy en été, hors installation de patinoire](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-01.webp)

*Photo: [Tiia Monto](https://commons.wikimedia.org/wiki/File:Annecy_-_Jardins_de_l%27Europe.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La **patinoire et la zone festive** sont annoncées aux Jardins de l'Europe. La Ville évoque aussi des soirées quotidiennes pour la partie festive, sans publier pour l'instant les horaires des séances de patinage.

**Tarif d'entrée, location des patins, âge minimal et aides aux débutants** ne sont pas encore précisés pour cette édition. L'accès libre au marché ne garantit pas la gratuité de la patinoire: ne reprenez pas les tarifs d'une autre année pour calculer votre budget.

## Le Père Noël: place de l'Ancienne Grenette

Le **Père Noël** est annoncé place de l'Ancienne Grenette, dans la vieille ville. Ses jours et heures de présence ne sont pas encore indiqués. Si la rencontre est la raison principale de votre déplacement, attendez le calendrier détaillé avant de choisir votre date.

Des spectacles, concerts et déambulations sont aussi prévus à l'approche du 25 décembre, mais leur programmation précise reste à publier.

## Les illuminations: trois lieux du centre historique

<!-- article-image-body:03 -->

![Façade de l'église Notre-Dame-de-Liesse à Annecy, hors illuminations de Noël](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-03.webp)

*Photo: [Nukri Komin](https://commons.wikimedia.org/wiki/File:%C3%89glise_Notre-Dame-de-Liesse_d%27Annecy.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

<!-- article-image-body:02 -->

![Porte Sainte-Claire et son horloge dans la vieille ville d'Annecy, hors illuminations](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Porte_Ste_Claire_Annecy_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Trois installations sont annoncées au **Conservatoire**, à la **tour de l'horloge de la porte Sainte-Claire** et à l'**église Notre-Dame-de-Liesse**. Leur accès est libre.

La fiche 2026 affiche une période du **26 novembre au 3 janvier, de 17 h à 23 h 45**, mais précise **« dates à confirmer »**. Ces créneaux restent donc provisoires: ils ne garantissent pas que les trois sites fonctionneront chaque soir. Avec de jeunes enfants, vous pouvez limiter la promenade à un ou deux bâtiments plutôt que de prévoir toute la boucle.

## Accès, poussette et besoins des bébés

<!-- article-image-body:04 -->

![Bâtiment voyageurs de la gare ferroviaire d'Annecy photographié en 2020](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-04.webp)

*Photo: [Remontees](https://commons.wikimedia.org/wiki/File:Bv-gare-annecy.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

Depuis la **gare d'Annecy**, le centre-ville se rejoint à pied avant de poursuivre vers les quais et les Jardins de l'Europe. Certaines rues de la vieille ville sont pavées: une poussette maniable ou un porte-bébé peut faciliter le trajet. Prévoyez des vêtements chauds pour une visite au bord du lac.

Pour choisir les titres de transport et les parkings relais, consultez notre guide [Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères](/articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/). L'Espace Sibra, au **21 rue de la Gare**, se situe près des gares routière et SNCF.

Les informations disponibles pour 2026 ne précisent pas les **tables à langer, toilettes adaptées, espaces pour nourrir un bébé ni les possibilités de réchauffer un repas** sur le marché. Ne comptez pas sur ces équipements sans confirmation; pour une pause au chaud, vérifiez les services du café ou restaurant choisi.

## Dormir à Annecy pour prolonger la sortie

Pour un week-end en famille, [Le Pâquier - MyCosyApart sur Booking.com](https://www.booking.com/hotel/fr/apartment-6-people-in-the-heart-of-annecy.fr.html) est un appartement de **trois chambres avec cuisine équipée**, dans la vieille ville, près du lac. Un **lit bébé gratuit peut être demandé**, sous réserve de disponibilité. Point important avec une poussette et des bagages: le logement se trouve au **deuxième étage sans ascenseur**. Vérifiez la capacité adaptée à votre famille, les tarifs et les conditions de réservation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/court-circuit-2026-a-annecy-en-famille-spectacles-tarifs-et-conseils/ | Court Circuit 2026 à Annecy en famille: spectacles, tarifs et conseils | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | ALFest 2026 à Annecy en famille: horaires, jeux et braderie | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/chamonix-en-famille-sans-voiture-train-gratuit-et-bus-a-prix-reduit-avec-la-carte-d-hote/ | Chamonix en famille sans voiture: train gratuit et bus à prix réduit avec la carte d’hôte | bons-plans | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | Les Petits Asticots 2026: spectacles, âges et réservations en famille | evenements | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/ferme-du-petit-mont-a-bellevaux-en-famille-quelle-formule-choisir/ | Ferme du Petit Mont à Bellevaux en famille: quelle formule choisir ? | cuisine | Bellevaux, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/mer-de-glace-avec-des-enfants-faut-il-descendre-jusqu-a-la-grotte/ | Mer de Glace avec des enfants: faut-il descendre jusqu'à la grotte? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/evian-les-bains-en-famille-pendant-3-jours-lac-balades-et-activites-faciles/ | Évian-les-Bains en famille pendant 3 jours: lac, balades et activités faciles | voyages | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté

### Historique Radar lié

- opportunity | /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | 2026-10-20T15:29:27.541Z
- opportunity | /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | 2026-10-13T18:36:59.570Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-12T09:30:09.378Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-27T15:29:43.804Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z
- opportunity | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-10-29T05:28:53.475Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
