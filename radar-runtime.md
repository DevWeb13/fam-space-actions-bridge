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
title: "Noël 2026 à Quimper en famille: village, concert et animations gratuites"
subtitle: Horaires du marché, Père Noël, projections et ateliers pour enfants
summary: À Quimper, le village de Noël ouvre du 4 au 31 décembre 2026, sauf le 25. Découvrez les horaires, les animations gratuites, les projections et les rendez-vous en médiathèque pour préparer votre sortie.
category: evenements
location:
  city: Quimper
  department: Finistère
  region: Bretagne
image:
  src: /images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits.webp
  alt: Place Terre-au-Duc à Quimper et ses maisons anciennes, photographiées hors période de Noël.
sources:
  - title: Ville de Quimper - Quimper & Merveilles, programme actualisé le 1er décembre 2026
    url: https://www.quimper.bzh/actualite/52599/151-quimper-merveilles-du-4-decembre-2026-au-3-janvier-2027.htm
  - title: Ville de Quimper - Concert de Noël des cuivres
    url: https://www.quimper.bzh/evenement/52921/151-concert-de-noel-des-cuivres.htm
  - title: Conservatoire de Quimper - Concert de Noël des cuivres du 4 décembre
    url: https://conservatoire.quimper.bzh/actualite/51652/857-4-dec.-concert-de-noel-des-cuivres.htm
  - title: Ville de Quimper - Atelier cré'actif spécial Noël du 16 décembre
    url: https://www.quimper.bzh/evenement/52619/151-atelier-cre-actif-special-noel.htm
  - title: Ville de Quimper - Heure du conte du 16 décembre
    url: https://www.quimper.bzh/evenement/52183/151-heure-du-conte.htm
  - title: Acceslibre - Médiathèque Alain-Gérard
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-alain-gerard/
  - title: Acceslibre - Médiathèque d'Ergué-Armel
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-dergue-armel/
eventEndsAt: 2027-01-03
topic:
  key: evenements|quimper|noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits|2026
  keywords:
    - Noël Quimper 2026 famille
    - village de Noël Quimper 2026
    - animations gratuites Noël Quimper enfants
slug: noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits
status: published
publishedAt: 2026-11-01T18:35:45.768Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Quimper
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/index.md
  targetSha: b8a835f545806fa9de574236baf50262e8615be3
  targetUrl: /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/
  decision: Choisir les dates et animations de Noël adaptées aux enfants à Quimper, connaître les horaires réels des lieux et éviter un déplacement le jour de fermeture.
  affiliationPotential: Conserver l'offre d'hébergement Hôtel de la Gare sur Expedia.fr déjà présente, dont la fiche et la chambre familiale ont été vérifiées; aucune réservation payante indispensable pour les animations municipales gratuites.
  gsc:
    retrievedAt: 2026-12-01T07:36:00.000Z
    dataThrough: 2026-11-29
    signal: uncertain
    basis: "Visibilité récente : 49 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-12
    peakEnd: 2026-11-14
    recentStart: 2026-11-27
    recentEnd: 2026-11-29
    peakImpressions: 49
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.143
    focusQueries:
      - quimper noel 2026
      - quimper noël 2026
---

<!-- article-image-credit -->
*Photo: [Moreau.henri](https://commons.wikimedia.org/wiki/File:Quimper_104_La_place_Terre-au-Duc.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Quimper, les festivités Quimper & Merveilles se déroulent du **4 décembre 2026 au 3 janvier 2027**. Pour une sortie avec de jeunes enfants, privilégiez le marché en journée, les illuminations en début de soirée ou les lectures en médiathèque. Pendant les vacances, un village hivernal complète les animations du centre.

## Le village de Noël: dates et horaires

Place Terre-au-Duc, le marché accueille quinze exposants du **4 au 31 décembre, sauf le 25**. L'entrée est libre; cadeaux, crêpes et autres consommations sont payants.

Selon le [programme municipal actualisé le 1er décembre](https://www.quimper.bzh/actualite/52599/151-quimper-merveilles-du-4-decembre-2026-au-3-janvier-2027.htm), voici les horaires:

- Du 4 au 18 décembre: 11 h 30-19 h du lundi au jeudi, 11 h 30-21 h du vendredi au dimanche. Exceptions: le 4, 16 h-22 h; les 11 et 18, 11 h 30-22 h.
- Du 19 au 31 décembre: 11 h 30-20 h du lundi au jeudi, 11 h 30-21 h du vendredi au dimanche. Les 24 et 31, fermeture à 17 h ou 21 h selon les chalets; le 27, fermeture à 22 h.

## Où rencontrer le Père Noël et jouer gratuitement?

Le Père Noël circule entre Terre-au-Duc, Saint-Corentin, l'esplanade François-Mitterrand et les rues piétonnes les après-midi des **4, 5, 12, 13, 16, 19, 20, 21, 23 et 24 décembre**. La rencontre est gratuite; la photo en cabine à Terre-au-Duc coûte 4 €.

Place Saint-Corentin, un jeu de l'oie géant consacré à l'art propose des défis avec des animateurs de 14 h à 17 h les 12 et 13 décembre, puis du 19 au 31, hors 25. La météo peut modifier ces créneaux.

À partir du 19 décembre, La Station, esplanade François-Mitterrand, propose notamment curling, jeux d'arcade et espaces de détente. L'entrée est gratuite; restauration et boissons sont disponibles sur place. Ouverture de midi à 21 h du 19 au 23 et du 26 au 30, de 11 h à 18 h 30 les 24 et 31. Fermeture le 25. Les conditions propres à chaque activité, notamment les âges, restent à vérifier.

## Illuminations et projections: quelle soirée choisir?

Les décorations lumineuses sont allumées du 27 novembre au 3 janvier, de 16 h à 23 h (jusqu'à 1 h les 24 et 31 décembre).

Pour voir les portraits animés du spectacle gratuit Le Grand Mix, rendez-vous place Saint-Corentin les 11, 12, 13, 18 à 23 et 26 à 31 décembre. Les projections se succèdent toutes les quinze minutes entre 19 h et 21 h, sauf le 27 où deux séances sont prévues à 21 h 30 et 21 h 45. Avec un enfant qui se couche tôt, choisissez plutôt un autre soir.

## Vendredi 4 décembre: lancement et concert de cuivres

Le programme général annonce le lancement officiel à 17 h 30 place Terre-au-Duc, puis le concert gratuit du Conservatoire de 18 h 30 à 19 h place Saint-Corentin. La [fiche individuelle du concert](https://www.quimper.bzh/evenement/52921/151-concert-de-noel-des-cuivres.htm), mise à jour le 30 novembre, indique cependant 18 h-19 h et mentionne Terre-au-Duc et l'esplanade François-Mitterrand. Privilégiez le programme général, plus récent, et confirmez le rendez-vous auprès du Conservatoire au 02 98 95 46 54 avant de vous déplacer. L'entrée est libre, dans la limite des places disponibles.

## Mercredi 16 décembre: conte le matin, atelier l'après-midi

<!-- article-image-body:01 -->

![Bâtiment de la médiathèque Alain-Gérard à Quimper, photographié en 2022, où se tient le conte annoncé.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-01.webp)

<!-- /article-image-body:01 -->

**À 11 h 15, l'Heure du conte** se tient à la **médiathèque Alain-Gérard**, esplanade Julien-Gracq. La séance est **gratuite**. Son descriptif vise les **3 à 8 ans**, alors que les champs d'âge de la même fiche indiquent **4 à 10 ans**. Pour un enfant de 3 ans ou de 9-10 ans, faites confirmer l'admission au **02 98 98 86 60**. Aucune réservation obligatoire n'est mentionnée sur la fiche; la capacité d'accueil reste à vérifier.

**À 15 h, l'atelier créatif spécial Noël** a lieu à la **médiathèque d'Ergué-Armel, 18 rue Roger-Salengro**. Les enfants réalisent une décoration de lutin en papier cartonné. L'activité est **gratuite, mais sur inscription préalable**. Le texte annonce **à partir de 6 ans**, tandis que le champ d'âge indique **4 ans minimum**: pour un enfant de 4 ou 5 ans, confirmez les conditions et l'inscription au **02 98 98 40 81**.

Les deux animations ne se déroulent **pas dans la même médiathèque**. Si vous prévoyez les deux, il faut rejoindre Ergué-Armel après la séance du matin à Alain-Gérard.

Pour les plus petits, le programme municipal annonce aussi des lectures et comptines gratuites à Penhars le 16 décembre à 10 h 30, ainsi que deux séances Bébés lecteurs à Alain-Gérard le 18 décembre à 9 h 30 et 10 h 30.

## Poussettes, accès et sanitaires

Les animations du centre sont réparties sur trois sites. Les deux médiathèques sont situées à des adresses différentes. Les sanitaires et espaces de change des installations temporaires ne sont pas confirmés.

D'après la fiche collaborative Acceslibre, **Alain-Gérard** dispose d'une entrée de plain-pied, d'un ascenseur et de **toilettes adaptées**. Aucun espace de change bébé n'y est confirmé. À **Ergué-Armel**, Acceslibre indique une entrée de plain-pied, mais sa fiche est peu renseignée: elle ne permet pas de confirmer les sanitaires ou les équipements pour bébés. Ces données d'accessibilité peuvent évoluer; renseignez-vous auprès des établissements si elles conditionnent votre venue.

Pour une autre sortie de Noël dans le Finistère, le [parcours illuminé de Trévarez](https://www.fam-space.fr/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/) fait l'objet d'un guide distinct avec horaires, tarifs et réservation.

## Dormir à Quimper près de la gare

<!-- article-image-body:02 -->

![Façade et entrée de la gare ferroviaire de Quimper, photographiées en 2009.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-02.webp)

<!-- /article-image-body:02 -->

Pour un séjour avec arrivée en train, l'[Hôtel de la Gare sur Expedia.fr](https://www.expedia.fr/Quimper-Hotel-Hotel-De-La-Gare.h13415908.Description-Hotel) présente une **chambre familiale pour quatre personnes** (17 m²): selon la configuration, un lit double et un canapé-lit double, ou deux lits simples et un canapé-lit double. Indiquez les dates du séjour et l'âge des enfants pour vérifier le prix, la disponibilité et la configuration effectivement proposée.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/index.md

---
title: "Noël 2026 à Quimper en famille: village, concert et animations gratuites"
subtitle: Dates, lieux, âges et inscriptions pour quatre rendez-vous de décembre
summary: À Quimper, le village de Noël est annoncé du 3 au 31 décembre 2026, un concert gratuit a lieu le 4 décembre et deux animations jeunesse sont prévues le 16 décembre. Horaires, lieux et âges à vérifier avant de venir en famille.
category: evenements
location:
  city: Quimper
  department: Finistère
  region: Bretagne
image:
  src: "/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits.webp"
  alt: "Place Terre-au-Duc à Quimper et ses maisons anciennes, photographiées hors période de Noël."
sources:
  - title: Ville de Quimper - Appel à candidature pour le Village de Noël 2026
    url: https://www.quimper.bzh/1591-autorisation-d-occupation-du-domaine-public.htm
  - title: Conservatoire de Quimper - Concert de Noël des cuivres du 4 décembre
    url: https://conservatoire.quimper.bzh/actualite/51652/857-4-dec.-concert-de-noel-des-cuivres.htm
  - title: Ville de Quimper - Atelier cré'actif spécial Noël du 16 décembre
    url: https://www.quimper.bzh/evenement/52619/151-atelier-cre-actif-special-noel.htm
  - title: Ville de Quimper - Heure du conte du 16 décembre
    url: https://www.quimper.bzh/evenement/52183/151-heure-du-conte.htm
  - title: Acceslibre - Médiathèque Alain-Gérard
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-alain-gerard/
  - title: Acceslibre - Médiathèque d'Ergué-Armel
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-dergue-armel/
eventEndsAt: 2026-12-31
topic:
  key: evenements|quimper|noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits|2026
  keywords:
    - Noël Quimper 2026 famille
    - village de Noël Quimper 2026
    - animations gratuites Noël Quimper enfants
slug: noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits
status: published
publishedAt: 2026-11-01T18:35:45.768Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Quimper
---
<!-- article-image-credit -->
*Photo: [Moreau.henri](https://commons.wikimedia.org/wiki/File:Quimper_104_La_place_Terre-au-Duc.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Quimper, quatre rendez-vous sont annoncés pour Noël 2026: le village de Noël tout au long de décembre, un concert de cuivres le 4 décembre, puis un conte et un atelier créatif le mercredi 16 décembre. Le concert et les deux animations en médiathèque sont gratuits. Pour les activités jeunesse, les fiches municipales donnent toutefois des indications d'âge contradictoires.

## Le village de Noël, du 3 au 31 décembre

La Ville prévoit la huitième édition du **village de Noël du jeudi 3 au jeudi 31 décembre 2026**, **place Terre-au-Duc**. L'appel à candidature municipal concerne **15 chalets** destinés à l'exploitation commerciale. Il confirme les dates et le lieu envisagés, mais pas encore le programme définitif destiné aux visiteurs.

Les horaires d'ouverture, les commerçants, les animations pour enfants et les services sur place ne sont pas précisés dans cet avis. En particulier, ni la venue du Père Noël ni la présence d'un espace de change bébé ou de sanitaires ne sont confirmées. Ces points restent à vérifier lorsque la Ville publiera son programme complet.

## Vendredi 4 décembre: concert de Noël gratuit

L'ensemble de cuivres du Conservatoire de Quimper donne un **concert le vendredi 4 décembre à 18 h, place Terre-au-Duc**, à l'occasion des festivités et des illuminations. L'entrée est **libre, dans la limite des places disponibles**.

La durée et un éventuel âge minimum ne sont pas annoncés. Pour une famille avec un tout-petit, il s'agit donc d'un rendez-vous musical à durée non précisée, en extérieur sur la place.

## Mercredi 16 décembre: conte le matin, atelier l'après-midi

<!-- article-image-body:01 -->

![Bâtiment de la médiathèque Alain-Gérard à Quimper, photographié en 2022, où se tient le conte annoncé.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-01.webp)

<!-- /article-image-body:01 -->

**À 11 h 15, l'Heure du conte** se tient à la **médiathèque Alain-Gérard**, esplanade Julien-Gracq. La séance est **gratuite**. Son descriptif vise les **3 à 8 ans**, alors que les champs d'âge de la même fiche indiquent **4 à 10 ans**. Pour un enfant de 3 ans ou de 9-10 ans, faites confirmer l'admission au **02 98 98 86 60**. Aucune réservation obligatoire n'est mentionnée sur la fiche; la capacité d'accueil reste à vérifier.

**À 15 h, l'atelier créatif spécial Noël** a lieu à la **médiathèque d'Ergué-Armel, 18 rue Roger-Salengro**. Les enfants réalisent une décoration de lutin en papier cartonné. L'activité est **gratuite, mais sur inscription préalable**. Le texte annonce **à partir de 6 ans**, tandis que le champ d'âge indique **4 ans minimum**: pour un enfant de 4 ou 5 ans, confirmez les conditions et l'inscription au **02 98 98 40 81**.

Les deux animations ne se déroulent **pas dans la même médiathèque**. Si vous prévoyez les deux, il faut rejoindre Ergué-Armel après la séance du matin à Alain-Gérard.

## Poussettes, accès et sanitaires

Le village et le concert se tiennent place Terre-au-Duc, dans le centre-ville. Les deux médiathèques sont situées à des adresses différentes.

D'après la fiche collaborative Acceslibre, **Alain-Gérard** dispose d'une entrée de plain-pied, d'un ascenseur et de **toilettes adaptées**. Aucun espace de change bébé n'y est confirmé. À **Ergué-Armel**, Acceslibre indique une entrée de plain-pied, mais sa fiche est peu renseignée: elle ne permet pas de confirmer les sanitaires ou les équipements pour bébés. Ces données d'accessibilité peuvent évoluer; renseignez-vous auprès des établissements si elles conditionnent votre venue.

Pour une autre sortie de Noël dans le Finistère, le [parcours illuminé de Trévarez](https://www.fam-space.fr/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/) fait l'objet d'un guide distinct avec horaires, tarifs et réservation.

## Dormir à Quimper près de la gare

<!-- article-image-body:02 -->

![Façade et entrée de la gare ferroviaire de Quimper, photographiées en 2009.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-02.webp)

<!-- /article-image-body:02 -->

Pour un séjour avec arrivée en train, l'[Hôtel de la Gare sur Expedia.fr](https://www.expedia.fr/Quimper-Hotel-Hotel-De-La-Gare.h13415908.Description-Hotel) présente une **chambre familiale pour quatre personnes** (17 m²): selon la configuration, un lit double et un canapé-lit double, ou deux lits simples et un canapé-lit double. Indiquez les dates du séjour et l'âge des enfants pour vérifier le prix, la disponibilité et la configuration effectivement proposée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/bons-plans/pass-domaines-et-musees-du-finistere-90-ou-pass-decouverte-lequel-choisir/ | Pass Domaines et Musées du Finistère: 90 € ou Pass Découverte, lequel choisir? | bons-plans | Quimper, Finistère, Bretagne
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
