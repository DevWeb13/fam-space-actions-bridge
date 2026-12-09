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
title: "Spectacles pour enfants à Nantes: vacances de février et mars 2027"
subtitle: Marionnettes dès 2 ans, théâtre et contes musicaux pendant les vacances d’hiver
summary: "Six spectacles jeune public à Nantes autour des vacances d’hiver 2027: âges, séances et tarifs pour choisir en famille jusqu’au 7 mars."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: null
eventEndsAt: 2027-03-07
category: evenements
readingTime: 3
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: /images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp
  alt: La Compagnie du Café-Théâtre à Nantes
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
  - title: Théâtre de Jeanne - Tambouille et Cocotte
    url: https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/
  - title: Théâtre de Jeanne - Gabilolo à la ferme
    url: https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/
  - title: Théâtre de Jeanne - Un animal, des amis mots
    url: https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/
  - title: Théâtre de Jeanne - Agenda jeune public
    url: https://www.theatre-jeanne.com/spectacles/categorie/enfants/page/4/
  - title: Nantes Spectacles - L’Enfant Psy
    url: https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md
  targetSha: f590ba5eba1fe81074ca6b2379b3dc47e25f8b9b
  targetUrl: /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/
  decision: Choisir un spectacle réellement programmé pendant les deux semaines des vacances d'hiver 2027 à Nantes, selon l'âge de chaque enfant, les dates, les horaires et le prix total des billets.
  affiliationPotential: "Conserver l'hébergement Booking Aparthotel Adagio Nantes Centre (studios familiaux pour quatre vérifiés, disponibilité aux dates non contrôlée). Pour les billets, aucune offre exacte vérifiée chez Tiqets, GetYourGuide ou Klook: consulter les billetteries responsables; l'offre Eventim existante pour Un animal, des amis mots est annoncée dès 14 €, à comparer aux tarifs directs du théâtre de 10/12 € hors frais sans supposer le prix final."
  gsc:
    retrievedAt: 2026-12-09T08:49:49.706Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Visibilité récente : 63 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-05
    recentEnd: 2026-12-07
    peakImpressions: 63
    recentImpressions: 20
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.286
    focusQueries:
      - spectacle enfant nantes 2027
      - autres spectacles
      - janvier ou février 2027
      - nantes
      - spectacle enfants nantes 2027
---

<!-- article-image-credit -->
*Photo: [Lacompagnie44](https://commons.wikimedia.org/wiki/File:La_Compagnie_du_Caf%C3%A9-Th%C3%A9%C3%A2tre.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nantes, les vacances d'hiver 2027 permettent de choisir entre marionnettes dès 2 ans, théâtre et spectacles musicaux. Voici une sélection pour les deux semaines de congés, avec un concert supplémentaire avant les vacances.

L'académie de Nantes appartient à la zone B: selon le [calendrier scolaire officiel](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les cours se terminent le samedi 20 février et reprennent le lundi 8 mars 2027. Les enfants qui n'ont pas classe le samedi sont en vacances dès le vendredi soir.

## Dès 2 ans: deux spectacles pendant les vacances

Au Théâtre de Jeanne, [Tambouille & Cocotte](https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/) associe magie, mime et marionnettes sans paroles pendant environ 45 minutes. Les séances ont lieu du lundi 22 au vendredi 26 février à 11 h.

Pour la deuxième semaine, [Gabilolo à la ferme](https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/) propose une comédie musicale interactive de 50 minutes environ, conseillée de 2 à 8 ans:

- Dimanches 28 février et 7 mars à 15 h.
- Lundi 1er et vendredi 5 mars à 14 h 30.
- Du mardi 2 au jeudi 4 mars à 14 h 30 ou 16 h.
- Samedi 6 mars à 16 h.

Pour ces deux spectacles, comptez 10 € de 18 mois à 11 ans et 12 € dès 12 ans, hors frais de réservation, soit 44 € pour deux adultes et deux enfants.

## Dès 5 ans: Le Petit Prince au Théâtre de Jeanne

Cette adaptation du récit de Saint-Exupéry associe comédiens et grandes marionnettes. Le format d'environ 50 minutes permet de découvrir les personnages et les rencontres du héros sans devoir connaître le livre.

Le théâtre annonce les séances suivantes:

- Vendredi 19 février à 14h (avant les vacances).
- Samedis 20 et 27 février à 16h.
- Dimanche 21 février à 15h.
- Lundi 22 et vendredi 26 février à 14h30.
- Du mardi 23 au jeudi 25 février à 14h30 ou 16h.

Les places coûtent 10 € de 18 mois à 11 ans et 12 € à partir de 12 ans, hors frais de réservation. Comptez donc 44 € pour deux adultes et deux enfants de 5 à 11 ans. Attention: l'âge auquel une place devient payante ne correspond pas à l'âge conseillé pour apprécier le spectacle.

La salle se trouve au 5 rue des Salorges. Les horaires, les tarifs et la réservation sont accessibles sur la [fiche du Petit Prince au Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/). Pour venir avec un enfant de moins de 18 mois, contactez préalablement le théâtre au 06 99 10 76 05.

## Une sortie musicale en matinée: Les émotions de la planète

Roberdam propose un spectacle chanté à deux voix autour des relations entre les humains et leur environnement. C'est une autre façon d'aborder l'écologie avec les enfants, en passant par les émotions plutôt que par une leçon.

Les représentations ont lieu les vendredi 26 et samedi 27 février à 11h, à La Compagnie du Café-Théâtre, au 6 rue des Carmélites. Cette salle de 95 places se situe dans le centre de Nantes, près des arrêts de tramway Bouffay et Duchesse Anne.

Les billets sont annoncés à 10 € pour les enfants et 15 € pour les adultes, soit 50 € hors frais pour deux adultes et deux enfants. Avec les 2 € de frais de billet électronique par place, le total en ligne est de 58 €. L'âge conseillé et la durée restent à confirmer auprès de la salle, notamment pour un enfant de maternelle. La [fiche du spectacle de Roberdam](https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/) donne accès à la billetterie.

Autre proposition de Roberdam dans la même salle: [L’Enfant Psy](https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/), du 23 au 25 février à 11 h, aborde les émotions et les conflits du quotidien à travers une histoire située dans une école. Les tarifs affichés sont également de 10 € enfant et 15 € adulte, hors éventuels frais. Demandez à la salle l’âge conseillé et la durée avant de réserver.

## Dès 3 ans: un concert avant les vacances nantaises

Si votre enfant préfère les chansons aux histoires parlées, Un animal, des amis mots, de Laurent Deschamps, mêle différents styles musicaux à une aventure dans une ferme. Les personnages sont fabriqués avec des matériaux récupérés.

Ce rendez-vous destiné aux 3-10 ans dure 50 minutes. Il est annoncé au Théâtre de Jeanne les mercredis 10 et 17 février à 14h30 ainsi que le dimanche 14 février à 15h. Ces trois dates précèdent les vacances de la zone B, mais peuvent convenir aux familles disponibles le mercredi ou le dimanche.

L'[agenda de Nantes Métropole](https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots) indique les séances et renvoie vers la réservation du théâtre. Le [Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/) affiche 10 € de 18 mois à 11 ans et 12 € dès 12 ans, hors frais. Les billets sont également proposés à partir de 14 € sur [Eventim](https://www.eventim.fr/artist/un-animal-des-amis-mots/). Comparez les montants finaux avant de payer.

## Prolonger la sortie par un week-end à Nantes

Si vous venez de loin, l'[Aparthotel Adagio Nantes Centre](https://www.booking.com/hotel/fr/adagio-city-aparthotel-nantes-centre.fr.html), près de la gare, propose des studios équipés pouvant accueillir quatre personnes. Vérifiez le prix et les disponibilités pour vos dates après avoir choisi votre spectacle.

Pour compléter le programme avec une visite adaptée à l'âge des enfants, découvrez aussi notre [guide du musée Dobrée en famille](https://www.fam-space.fr/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md

---
title: "Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ?"
subtitle: Marionnettes, contes musicaux et rendez-vous avant les congés
summary: "Trois spectacles jeune public à Nantes en février 2027: comparez les âges conseillés, les horaires et les budgets pour préparer votre sortie."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 3
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: "/images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp"
  alt: "La Compagnie du Café-Théâtre à Nantes"
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
---
<!-- article-image-credit -->
*Photo: [Lacompagnie44](https://commons.wikimedia.org/wiki/File:La_Compagnie_du_Caf%C3%A9-Th%C3%A9%C3%A2tre.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nantes, les vacances d'hiver 2027 offrent notamment l'occasion de découvrir Le Petit Prince sur scène ou un conte musical consacré à notre relation avec la Terre. Pour les plus petits, un concert autour des animaux est également prévu avant les congés.

L'académie de Nantes appartient à la zone B: selon le [calendrier scolaire officiel](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les cours se terminent le samedi 20 février et reprennent le lundi 8 mars 2027. Les enfants qui n'ont pas classe le samedi sont en vacances dès le vendredi soir.

## Dès 5 ans: Le Petit Prince au Théâtre de Jeanne

Cette adaptation du récit de Saint-Exupéry associe comédiens et grandes marionnettes. Le format d'environ 50 minutes permet de découvrir les personnages et les rencontres du héros sans devoir connaître le livre.

Le théâtre annonce les séances suivantes:

- Vendredi 19 février à 14h (avant les vacances).
- Samedis 20 et 27 février à 16h.
- Dimanche 21 février à 15h.
- Lundi 22 et vendredi 26 février à 14h30.
- Du mardi 23 au jeudi 25 février à 14h30 ou 16h.

Les places coûtent 10 € de 18 mois à 11 ans et 12 € à partir de 12 ans, hors frais de réservation. Comptez donc 44 € pour deux adultes et deux enfants de 5 à 11 ans. Attention: l'âge auquel une place devient payante ne correspond pas à l'âge conseillé pour apprécier le spectacle.

La salle se trouve au 5 rue des Salorges. Les horaires, les tarifs et la réservation sont accessibles sur la [fiche du Petit Prince au Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/). Pour venir avec un enfant de moins de 18 mois, contactez préalablement le théâtre au 06 99 10 76 05.

## Une sortie musicale en matinée: Les émotions de la planète

Roberdam propose un spectacle chanté à deux voix autour des relations entre les humains et leur environnement. C'est une autre façon d'aborder l'écologie avec les enfants, en passant par les émotions plutôt que par une leçon.

Les représentations ont lieu les vendredi 26 et samedi 27 février à 11h, à La Compagnie du Café-Théâtre, au 6 rue des Carmélites. Cette salle de 95 places se situe dans le centre de Nantes, près des arrêts de tramway Bouffay et Duchesse Anne.

Les billets sont annoncés à 10 € pour les enfants et 15 € pour les adultes, soit 50 € pour une famille de quatre personnes (deux adultes et deux enfants). L'âge conseillé et la durée restent à confirmer auprès de la salle, notamment pour un enfant de maternelle. La [fiche du spectacle de Roberdam](https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/) donne accès à la billetterie.

## Dès 3 ans: un concert avant les vacances nantaises

Si votre enfant préfère les chansons aux histoires parlées, Un animal, des amis mots, de Laurent Deschamps, mêle différents styles musicaux à une aventure dans une ferme. Les personnages sont fabriqués avec des matériaux récupérés.

Ce rendez-vous destiné aux 3-10 ans dure 50 minutes. Il est annoncé au Théâtre de Jeanne les mercredis 10 et 17 février à 14h30 ainsi que le dimanche 14 février à 15h. Ces trois dates précèdent les vacances de la zone B, mais peuvent convenir aux familles disponibles le mercredi ou le dimanche.

L'[agenda de Nantes Métropole](https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots) indique les séances et renvoie vers la réservation du théâtre. Les billets sont proposés à partir de 14 € sur [Eventim](https://www.eventim.fr/artist/un-animal-des-amis-mots/); vérifiez le tarif applicable à votre enfant auprès du théâtre.

## Prolonger la sortie par un week-end à Nantes

Si vous venez de loin, l'[Aparthotel Adagio Nantes Centre](https://www.booking.com/hotel/fr/adagio-city-aparthotel-nantes-centre.fr.html), près de la gare, propose des studios équipés pouvant accueillir quatre personnes. Vérifiez le prix et les disponibilités pour vos dates après avoir choisi votre spectacle.

Pour compléter le programme avec une visite adaptée à l'âge des enfants, découvrez aussi notre [guide du musée Dobrée en famille](https://www.fam-space.fr/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | Festi'Mômes 2026 à Nantes: séances, spectacles et tarifs en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/broyeur-de-vegetaux-a-nantes-metropole-acheter-a-plusieurs-ou-profiter-des-operations-gratuites/ | Broyeur de végétaux à Nantes Métropole: acheter à plusieurs ou profiter des opérations gratuites ? | maison | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/tarification-solidaire-naolib-a-nantes-combien-paie-une-famille-et-comment-faire-la-demande/ | Tarification solidaire Naolib à Nantes: combien paie une famille et comment faire la demande? | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/folie-plantes-nantes-2026-famille/ | Folie des plantes 2026 à Nantes: un week-end gratuit à découvrir en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/voyage-a-nantes-2026-en-famille/ | Voyage à Nantes 2026 en famille: parcours court et plan | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/chateau-de-chateaubriant-en-famille-une-sortie-a-petit-budget/ | Château de Châteaubriant en famille, une sortie à petit budget | bons-plans | Châteaubriant, Loire-Atlantique, Pays de la Loire
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- opportunity | /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | 2026-10-17T11:48:00.184Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z
- refresh | /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | 2026-11-11T11:27:51.931Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
