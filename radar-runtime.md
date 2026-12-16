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
title: "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?"
subtitle: "Du 13 au 27 février 2027, des contes dans les villages lozériens: choisissez votre séance selon l’âge des enfants, les horaires et le budget."
summary: Le festival Contes et Rencontres revient en Lozère du 13 au 27 février 2027. Spectacles annoncés dès 7, 9, 10 et 12 ans, tarifs de Marvejols et de la clôture, réservations et conseils de séjour.
slug: festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille
status: published
publishedAt: 2026-11-21T05:58:01+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 4
location:
  city: ""
  department: Lozère
  region: Occitanie
topic:
  key: evenements|lozere|festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille|2026
  keywords:
    - festival Contes et Rencontres 2027
    - spectacles famille Lozère
    - conte Lozère février 2027
image:
  src: /images/articles/2026/11/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille.webp
  alt: Panorama des paysages cévenols depuis le mont Lozère, illustration du territoire du festival
sources:
  - title: Fédération des Foyers ruraux de Lozère - Présentation du festival
    url: https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/
    accessedAt: 2026-12-16
  - title: RNCAP - Annonce de la 36e édition par la Fédération
    url: https://rncap.org/evenement/?oa_event=53376279
    accessedAt: 2026-12-16
  - title: Scènes Croisées de Lozère - L’Oiseau de feu
    url: https://www.scenescroisees.fr/evenement/loiseau-de-feu-26-27/
    accessedAt: 2026-12-16
  - title: Conseil départemental de Lozère - L’Oiseau de feu
    url: https://culture.lozere.fr/spectacle/theatre/loiseau-de-feu.html
    accessedAt: 2026-12-16
  - title: Mende Cœur de Lozère - La Soupe à l’Oignon à Chastel-Nouvel
    url: https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-la-soupe-a-loignon-chastel-nouvel-fr-6963024/
    accessedAt: 2026-12-16
  - title: Lozère Tourisme - La Soupe à l’Oignon à Sainte-Croix-Vallée-Française
    url: https://www.lozere-tourisme.com/fete-manifestation/contes-rencontres-2027-la-soupe-a-loignon/
    accessedAt: 2026-12-16
  - title: Mende Cœur de Lozère - Les Oiseaux conteurs
    url: https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-les-oiseaux-conteurs-grezes-grezes-fr-6963037/
    accessedAt: 2026-12-16
  - title: Mende Cœur de Lozère - Je n’ai pas lu Foucault
    url: https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-je-nai-pas-lu-foucault-chefs-doeuvre-en-prison-allenc-fr-6963025/
    accessedAt: 2026-12-16
  - title: HelloAsso - Soirée de clôture du festival 2027
    url: https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027
    accessedAt: 2026-12-16
affiliate:
  enabled: true
  type: travel
  destination: Lozère
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/index.md
  targetSha: af9f74bf9f6baa10664402038d2fff109c6e9d7c
  targetUrl: /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/
  decision: Choisir une séance du festival de février 2027 selon l'âge des enfants, le lieu, l'horaire, la durée et le prix réellement annoncé, puis savoir où réserver.
  affiliationPotential: Aucune billetterie partenaire pertinente retrouvée pour les spectacles du festival; conserver les liens utiles des organisateurs. Conserver les deux hébergements Booking.com à Mende, dont les fiches exactes ont été retrouvées et les caractéristiques familiales recoupées; préciser le quatrième étage sans ascenseur du second, et ne pas annoncer de tarif ni de disponibilité pour février.
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-24
    peakEnd: 2026-11-26
    recentStart: 2026-12-12
    recentEnd: 2026-12-14
    peakImpressions: 23
    recentImpressions: 1
    commonQueries: 0
    positionDelta: null
    impressionRatio: null
    focusQueries: []
---

<!-- article-image-credit -->
*Photo: [Didier Azéma](https://commons.wikimedia.org/wiki/File:Mont_Loz%C3%A8re_panorama.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **13 au 27 février 2027**, le festival **Contes et Rencontres** revient en Lozère pour sa 36e édition, consacrée aux métamorphoses. Créé en 1992 et coordonné par la [Fédération départementale des Foyers ruraux](https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/), ce rendez-vous itinérant fait découvrir les arts de la parole jusque dans les salles des petites communes.

Des séances sont déjà annoncées pour des enfants dès 7 ans, des préadolescents et des adolescents. Les histoires, parfois drôles, parfois plus graves, ne s'adressent pas toutes au même public.

## Quels spectacles choisir selon l'âge des enfants?

Voici une sélection de séances de l'édition 2027, et non le programme complet. Les fiches de l'office de tourisme de Mende présentent une mention de fin d'événement incohérente avec les dates futures affichées: confirmez notamment leurs horaires et leur maintien auprès des organisateurs avant de vous déplacer.

### Dès 7 ans: La Soupe à l'Oignon

Arnaud Cance mêle récits, musique, humour et cuisine dans un spectacle en français et en occitan. Deux représentations d'une heure sont annoncées:

- Mercredi 17 février, de 20h30 à 21h30, à la salle du Foyer rural de [Chastel-Nouvel](https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-la-soupe-a-loignon-chastel-nouvel-fr-6963024/). Des boissons chaudes et des gâteaux sont annoncés après le spectacle.
- Jeudi 18 février, de 18h30 à 19h30, au Piboulio à [Sainte-Croix-Vallée-Française](https://www.lozere-tourisme.com/fete-manifestation/contes-rencontres-2027-la-soupe-a-loignon/). Un repas partagé est prévu ensuite.

La deuxième séance se termine plus tôt, ce qui peut mieux convenir aux enfants, à condition de tenir compte du trajet. Demandez les tarifs et les modalités du repas au foyer rural concerné.

### Dès 9 ans: L'Oiseau de feu à Marvejols

Le samedi 13 février à 18h, Frédéric Naud raconte comment un collégien invente un jeu vidéo pour se faire accepter par ses camarades. Une proposition qui parle d'imagination et du regard des autres.

La séance dure **60 minutes**, à la salle polyvalente, rue du Stade. Le [coorganisateur Scènes Croisées de Lozère](https://www.scenescroisees.fr/evenement/loiseau-de-feu-26-27/) affiche les tarifs suivants:

- 12 € en plein tarif.
- 10 € en tarif réduit, notamment pour les 12-18 ans, les étudiants, les demandeurs d'emploi et les plus de 65 ans.
- 6 € pour les moins de 12 ans.

Deux adultes au plein tarif et deux enfants de 9 à 11 ans paieraient donc 36 €, hors éventuels frais de réservation. Vérifiez les places auprès de Scènes Croisées au 04 66 65 75 75.

### Dès 10 ans et avec les adolescents

- [Les Oiseaux conteurs](https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-les-oiseaux-conteurs-grezes-grezes-fr-6963037/), conseillé dès 10 ans: le mercredi 17 février de 17h à 17h50, à la salle du moulin du vent de Grèzes. Ces récits abordent la mort avec humour et poésie; choisissez-les en fonction de la sensibilité de votre enfant.
- [Je n'ai pas lu Foucault, chefs-d'œuvre en prison](https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-je-nai-pas-lu-foucault-chefs-doeuvre-en-prison-allenc-fr-6963025/), dès 12 ans: le vendredi 19 février de 19h à 20h, au local du Foyer rural d'Allenc. Céline Caussimon évoque son expérience d'ateliers d'écriture en détention, autour de tableaux célèbres.

Les tarifs de ces deux séances restent à confirmer.

Avec un enfant de moins de 7 ans, contactez la Fédération pour identifier une représentation adaptée. Son [annonce générale du festival](https://rncap.org/evenement/?oa_event=53376279) indique un public de 4 à 99 ans, mais cela ne signifie pas que chaque spectacle est accessible dès 4 ans.

## La clôture du 27 février: spectacle et tarifs

La soirée de clôture est annoncée à la **salle polyvalente de Saint-Étienne-du-Valdonnez**, près de Mende. Au programme: un tour de contes, puis *La dernière danse de l'ours* d'Olivier de Robert.

La [billetterie de la Fédération sur HelloAsso](https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027) indique, pour cette soirée uniquement:

- 15 € en plein tarif.
- 12 € en tarif réduit, pour les moins de 26 ans, adhérents des foyers ruraux, demandeurs d'emploi et bénéficiaires du RSA.
- 8 € pour les moins de 14 ans.

L'âge recommandé, l'horaire précis et la durée de la soirée ne sont pas détaillés dans la billetterie consultée. Le tarif enfant ne suffit pas à garantir que le spectacle conviendra aux plus jeunes.

## Programme, réservation et déplacements

Vérifiez les dates auprès de la Fédération, qui annonce le [programme de l'édition 2027](https://lozere.foyersruraux.org/contes-rencontres-en-lozere-2027/) et peut renseigner les familles au **04 66 49 23 93** ou à **foyersruraux48@gmail.com**. La liste exhaustive n'a pas pu être confirmée à ce stade. Les modalités de réservation et tarifs varient d'une commune à l'autre; la billetterie HelloAsso de clôture ne couvre pas tout le festival.

En février, prévoyez du temps pour les trajets hivernaux et vérifiez la météo et l'état des routes, surtout après une séance du soir. Demandez directement à la salle les conditions d'accès avec une poussette ou en cas de mobilité réduite.

## Dormir près de Mende après la clôture

Pour éviter un long trajet après le spectacle, deux appartements avec cuisine peuvent convenir aux familles:

- [Appartement calme, lumineux, 4 personnes, parking](https://www.booking.com/hotel/fr/appartement-calme-lumineux-4-personnes-parking.fr.html), rue du Pré Claux: logement de plain-pied pour quatre personnes, avec un lit double, un canapé-lit et du stationnement privé. Un lit bébé est annoncé sur demande, sous réserve de disponibilité.
- [Appartement Mende 2 Chambres Canapé lit WIFI Gratuit](https://www.booking.com/hotel/fr/appartement-mende.fr.html), allée Piencourt: deux chambres avec lits doubles, canapé-lit, cuisine et stationnement. Attention au quatrième étage, accessible uniquement par escalier: le premier logement sera généralement plus pratique avec une poussette.

Ces deux logements se trouvent à Mende, et non à la salle de Saint-Étienne-du-Valdonnez. Renseignez les âges des enfants et confirmez le prix, les disponibilités, les conditions d'annulation et l'heure d'arrivée avant de réserver, notamment pour une arrivée tardive après le spectacle.

Si vous souhaitez prolonger le séjour, notre [guide de la Lozère en famille](/destinations/occitanie/lozere/) vous aide à choisir une base selon les autres sorties envisagées.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/index.md

---
title: "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?"
subtitle: Du 13 au 27 février, le conte s'invite dans les villages lozériens. Nos repères pour choisir une séance adaptée aux enfants.
summary: Le festival Contes et Rencontres revient en Lozère du 13 au 27 février 2027. Spectacles, âges conseillés, tarifs de clôture et conseils pour préparer une sortie en famille.
slug: festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille
status: published
publishedAt: 2026-11-21T05:58:01+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 4
location:
  city: ""
  department: Lozère
  region: Occitanie
topic:
  key: evenements|lozere|festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille|2026
  keywords:
    - festival Contes et Rencontres 2027
    - spectacles famille Lozère
    - conte Lozère février 2027
image:
  src: "/images/articles/2026/11/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille.webp"
  alt: "Panorama des paysages cévenols depuis le mont Lozère, illustration du territoire du festival"
sources:
  - title: Fédération des Foyers ruraux de Lozère - Présentation du festival
    url: https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/
  - title: Fédération des Foyers ruraux - Programme 2026, à titre de comparaison
    url: https://lozere.foyersruraux.org/contes-et-rencontres-en-lozere-2026/
  - title: HelloAsso - Soirée de clôture du festival 2027
    url: https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027
affiliate:
  enabled: true
  type: travel
  destination: Lozère
---
<!-- article-image-credit -->
*Photo: [Didier Azéma](https://commons.wikimedia.org/wiki/File:Mont_Loz%C3%A8re_panorama.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **13 au 27 février 2027**, le festival **Contes et Rencontres** revient en Lozère pour sa 36e édition. Pendant deux semaines, des conteuses et conteurs font vivre leurs histoires dans les villages du département. Une occasion de découvrir le spectacle vivant en famille, à condition de choisir une représentation adaptée à l'âge des enfants.

La [billetterie officielle de la soirée de clôture](https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027) confirme les dates du festival. Elle ne constitue toutefois pas le programme complet des séances.

## Des histoires racontées au plus près des habitants

Créé en 1992 et coordonné par la Fédération départementale des Foyers ruraux, Contes et Rencontres a la particularité de faire étape dans de petites communes. La scène peut prendre place dans une salle de village, loin des grands équipements culturels. Les récits jouent sur les voix, les personnages et l'imagination, avec des univers qui vont de l'humour aux sujets plus graves.

La [Fédération présente l'histoire et l'esprit itinérant du festival](https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/).

## Quels spectacles choisir avec des enfants ?

Un spectacle de contes n'est pas nécessairement destiné aux plus jeunes. Certains récits abordent des thèmes sensibles ou s'adressent avant tout aux adolescents et aux adultes.

À titre d'exemple, le [programme 2026](https://lozere.foyersruraux.org/contes-et-rencontres-en-lozere-2026/) présentait *Le Cœur-squelette*, conseillé dès 14 ans et d'une durée d'une heure. **Ce spectacle n'est pas annoncé ici comme faisant partie de l'édition 2027.**

Avant de réserver, regardez surtout l'âge recommandé, le sujet du récit et sa durée. Pour les plus petits, privilégiez une séance explicitement présentée comme familiale. Avec des adolescents, les récits plus contemporains peuvent aussi offrir une belle matière à discussion après la représentation.

Vérifiez également la commune et l'heure de la séance: le festival se déplace dans tout le département et certaines représentations peuvent se terminer tard.

## La clôture du 27 février: spectacle et tarifs annoncés

La soirée de clôture est annoncée à la **salle polyvalente de Saint-Étienne-du-Valdonnez**, près de Mende. Au programme: un tour de contes suivi de *La dernière danse de l'ours*, par **Olivier de Robert**.

La [réservation sur HelloAsso](https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027) affiche les tarifs suivants pour **cette soirée seulement**:

- **15 €** en plein tarif.
- **12 €** en tarif réduit, notamment pour les moins de 26 ans, les adhérents des foyers ruraux, les demandeurs d'emploi et les bénéficiaires du RSA.
- **8 €** pour les moins de 14 ans.

La billetterie ne précise pas d'âge minimum recommandé pour ce spectacle. **Le tarif enfant ne signifie donc pas qu'il convient à tous les âges.** Pour un jeune enfant, mieux vaut interroger l'organisateur avant l'achat.

## Où consulter le programme complet ?

Pour connaître les autres dates, lieux, horaires et éventuelles recommandations d'âge, consultez les annonces de la [Fédération des Foyers ruraux de Lozère](https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/). Au moment de cette vérification, les informations officielles accessibles ne permettent pas encore d'établir une liste complète et fiable des représentations 2027.

La billetterie peut varier selon la salle ou la commune. Ne considérez donc pas la page HelloAsso de clôture comme un guichet unique pour l'ensemble du festival.

Pour une question sur l'accueil des enfants ou l'accessibilité d'une salle, la Fédération indique le **04 66 49 23 93** et **foyersruraux48@gmail.com**.

## Préparer sa sortie en février

La Lozère est un département de relief. En hiver, prévoyez une marge pour les trajets, notamment si vous devez reprendre la route après un spectacle en soirée. Vérifiez la météo et l'état des routes avant de partir.

Pour une famille avec poussette ou une personne à mobilité réduite, demandez directement au lieu d'accueil les conditions d'accès. Les équipements varient d'une salle à l'autre.

## Dormir près de Mende après la clôture

Si vous venez de loin pour la soirée à Saint-Étienne-du-Valdonnez, une nuit dans le secteur de Mende peut rendre le déplacement plus confortable. Deux logements avec cuisine et couchages familiaux sont proposés:

- [Appartement calme, lumineux, 4 personnes, parking à Mende](https://www.booking.com/hotel/fr/appartement-calme-lumineux-4-personnes-parking.fr.html): une chambre, un canapé-lit et un parking privé.
- [Appartement Mende 2 Chambres Canapé lit WIFI Gratuit](https://www.booking.com/hotel/fr/appartement-mende.fr.html): deux chambres, un salon avec canapé-lit et une cuisine équipée.

**Ces hébergements sont situés à Mende, pas à la salle de spectacle.** Vérifiez le trajet, les tarifs et les disponibilités pour la date souhaitée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-plein-sens-a-charleville-mezieres-quels-spectacles-voir-en-famille-en-fevrier-2027/ | Festival Plein sens à Charleville-Mézières: quels spectacles voir en famille en février 2027 ? | evenements | Charleville-Mézières, Ardennes, Grand Est
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | Au Creux de l'Oreille 2026 à Noirlac: spectacles et ateliers en famille du 17 au 22 octobre | evenements | Bruère-Allichamps, Cher, Centre-Val de Loire
- /articles/evenements/cerfs-volants-de-berck-2027-organiser-sa-visite-en-famille/ | Cerfs-volants de Berck 2027: organiser sa visite en famille | evenements | Berck-sur-Mer, Pas-de-Calais, Hauts-de-France
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | Festival MARMOE 2026 à Montreuil: spectacles, ateliers et sorties jusqu'au 29 novembre | evenements | Montreuil, Seine-Saint-Denis, Île-de-France
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/voyages/aubrac-lozerien-en-famille-deux-jours-entre-nasbinals-lacs-et-cascade-du-deroc/ | Aubrac lozérien en famille: deux jours entre Nasbinals, lacs et cascade du Déroc | voyages | Nasbinals, Lozère, Occitanie
- /articles/sorties/vallon-du-villaret-en-famille-poussette-duree-et-budget-2026/ | Vallon du Villaret en famille: ce qui vous attend et comment préparer la visite | sorties | Bagnols-les-Bains, Lozère, Occitanie
- /articles/parentalite/premier-week-end-a-langogne-avec-un-bebe-ou-dormir-et-quoi-faire/ | Langogne avec un bébé: lac de Naussac, Filature et hébergement pratique | parentalite | Langogne, Lozère, Occitanie
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie
- /articles/evenements/carnaval-venitien-d-annecy-2027-en-famille-quel-jour-choisir/ | Carnaval vénitien d’Annecy 2027 en famille: quel jour choisir ? | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/ti-bwa-au-coeur-a-basse-terre-un-conte-musical-a-decouvrir-en-famille/ | Ti Bwa au cœur à Basse-Terre: un conte musical à découvrir en famille | evenements | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/evenements/les-petits-as-2027-a-tarbes-en-famille-onze-jours-de-tennis-en-acces-gratuit/ | Les Petits As 2027 à Tarbes en famille: onze jours de tennis en accès gratuit | evenements | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne

### Historique Radar lié

- opportunity | /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | 2026-10-14T13:49:08.708Z
- opportunity | /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | 2026-10-23T12:33:36.649Z
- opportunity | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-10-25T23:35:17.860Z
- refresh | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-11-14T05:32:38.580Z
- refresh | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-11-14T22:34:11.752Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
