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
title: "Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit?"
subtitle: Gratuit et sans inscription, de Chartres au Perche, vacances scolaires comprises
summary: "LAEP et temps d'éveil en Eure-et-Loir: les accueils ouverts pendant les vacances scolaires, les âges, les adresses et les horaires à Chartres, Dreux, Maintenon, Châteaudun et Nogent-le-Rotrou."
slug: lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit
status: published
publishedAt: 2026-12-05T09:03:44+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Eure-et-Loir
  region: Centre-Val de Loire
topic:
  key: parentalite|eure-et-loir|lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit|2026
  keywords:
    - LAEP Eure-et-Loir
    - lieu accueil enfants parents
    - petite enfance Chartres
    - parentalité Dreux
image:
  src: /images/articles/2026/12/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit.webp
  alt: Vue du parc des Bords de l'Eure à Chartres, dans le département d'Eure-et-Loir
sources:
  - title: "CAF Eure-et-Loir: LAEP et temps d'éveil"
    url: https://www.caf.fr/allocataires/offre-de-service/caf-d-eure-et-loir/vie-personnelle/evenements-de-vie-nous-sommes-vos-cotes/parentalite-les-lieux-et-dispositifs-connaitre/LAEP%20-et-Temps-d-%C3%A9veil
  - title: "Ville de Chartres: les lieux d'accueil enfants-parents"
    url: https://www.chartres.fr/petite-enfance/les-lieux-daccueil-enfants-parents-laep
  - title: "Ville de Dreux: futurs et jeunes parents"
    url: https://dreux.com/futurs-et-jeunes-parents/
  - title: "Ville de Maintenon: lieu d'accueil enfants-parents"
    url: https://www.maintenon.fr/lieu-d-accueil-enfants-parents-laep--_l_FR_r_29.html
  - title: "Ville de Châteaudun: LAEP La Passerelle"
    url: https://www.ville-chateaudun.fr/contacts/lieu-daccueil-enfants-parents-laep/
  - title: Liste des LAEP et temps d'éveil en Eure-et-Loir
    url: https://www.maintenon.fr/maintenon_images/0-a-3-ans/liste-des-laep--amp--temps-deveil.pdf
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/index.md
  targetSha: 471f311efc8da6540c397ec327980f8d5f392bbc
  targetUrl: /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/
  decision: Savoir, selon sa commune et la période (scolaire ou vacances), quel accueil enfants-parents d'Eure-et-Loir est réellement ouvert, pour quel âge et à quel horaire, avant de se déplacer avec un tout-petit
  affiliationPotential: "Aucune affiliation naturelle: service public gratuit de parentalité, sans déplacement ni réservation à vendre"
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-08
    peakEnd: 2026-12-10
    recentStart: 2026-12-19
    recentEnd: 2026-12-21
    peakImpressions: 32
    recentImpressions: 11
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.667
    focusQueries:
      - laep dreux
      - laep chartres
      - maison des enfants
      - lieu parent enfant
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Parc_Bords_Eure_-_Chartres_(FR28)_-_2021-03-14_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Quand on passe ses journées avec un bébé ou un jeune enfant, les occasions de rencontrer d'autres familles ne sont pas toujours nombreuses. En Eure-et-Loir, les lieux d'accueil enfants-parents (LAEP) offrent un espace où les petits découvrent de nouveaux jeux et où les adultes échangent avec d'autres parents ou des accueillants formés.

Le point à vérifier avant de partir, c'est la période: pendant les vacances scolaires, tous les accueils ne fonctionnent pas. À Dreux, les deux LAEP et deux des trois lieux d'éveil gardent les mêmes horaires. À Chartres et à Maintenon, les accueils sont fermés hors période scolaire. Pour les autres communes, un appel avant de se déplacer évite un trajet pour rien, surtout autour des fêtes.

## Comment se passe une première visite?

Selon la [CAF d'Eure-et-Loir](https://www.caf.fr/allocataires/offre-de-service/caf-d-eure-et-loir/vie-personnelle/evenements-de-vie-nous-sommes-vos-cotes/parentalite-les-lieux-et-dispositifs-connaitre/LAEP%20-et-Temps-d-%C3%A9veil), ces accueils sont gratuits, anonymes et sans inscription. Un adulte familier reste auprès de l'enfant pendant toute la visite: ce n'est pas un mode de garde.

Vous pouvez venir pour jouer ensemble, rencontrer d'autres familles ou discuter avec les accueillants des questions du quotidien. Votre enfant peut prendre le temps d'observer les autres avant de se joindre à eux. Les échanges restent confidentiels et la participation est libre.

La CAF distingue les LAEP des temps d'éveil: le principe est le même, mais les temps d'éveil peuvent proposer des animations thématiques selon les besoins des familles. Pour mieux comprendre le fonctionnement des LAEP, consultez notre [guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/).

## À Chartres: trois accueils, hors vacances scolaires

La [mairie de Chartres](https://www.chartres.fr/petite-enfance/les-lieux-daccueil-enfants-parents-laep) présente trois lieux gratuits, sans réservation, pour les enfants de deux mois et demi à quatre ans accompagnés d'un proche.

- **1, 2, 3 Petits Pas**, espace Domino, place du Général-de-Sonis: mardi de 9 h à 11 h 30, en période scolaire. Tél.: 02 37 28 88 73.
- **Graine d'Éveil**, Maison pour Tous du Pont Neuf, 9 place des Fondeurs: vendredi de 9 h à 11 h 30, sauf vacances et jours fériés. Tél.: 02 37 36 57 56.
- **La Maison des Enfants**, espace Petite Enfance, 3 rue du Puits Drouet: mardi à partir de 14 h, en période scolaire. Tél.: 02 37 88 05 30.

Pour la Maison des Enfants, l'heure de fermeture diverge selon les sources: 16 h 30 selon la mairie, 17 h selon la CAF. Confirmez l'heure de fin auprès de l'équipe avant votre visite.

## À Dreux: des accueils aussi pendant les vacances

Les deux LAEP présentés par la [ville de Dreux](https://dreux.com/futurs-et-jeunes-parents/) s'adressent aux enfants de 0 à 6 ans accompagnés et aux futurs parents, avec les mêmes horaires pendant les vacances scolaires.

- **Maison Proximum des Bâtes**, boulevard de l'Europe: lundi de 13 h 30 à 17 h 30 et mercredi de 8 h 45 à 11 h 30. Tél.: 02 37 38 55 82.
- **Maison Proximum Centre-Ville**, 2 place Evesham: mardi de 13 h 30 à 17 h 30 et jeudi de 8 h 45 à 11 h 30. Tél.: 06 49 33 99 60.

La ville propose aussi trois lieux d'éveil, gratuits et sans inscription, où l'enfant fait ses premiers pas vers la vie en groupe, toujours avec son adulte.

- **Maison de la Petite Enfance**, 11 rue des Grandes Bruyères: vendredi de 8 h 45 à 11 h 30, toute l'année. Tél.: 06 49 33 99 60.
- **Centre social Dunant-Kennedy**, 41 rue du Lièvre-d'Or: mardi de 8 h 45 à 11 h 30 et jeudi de 13 h 30 à 17 h 30, mêmes horaires pendant les vacances scolaires. Tél.: 06 49 33 99 60.
- **Centre social des Rochelles**, rue Pierre Miguet, dans les locaux périscolaires de l'école Condorcet: lundi de 8 h 45 à 11 h 30, sauf vacances scolaires. Tél.: 06 49 33 99 60.

Vérifiez les éventuelles fermetures exceptionnelles autour des fêtes avant de vous déplacer.

## À Maintenon: un accueil le vendredi, hors vacances

PARENThèse ENFANTine accueille les enfants de 0 à 4 ans avec leurs proches, ainsi que les futurs parents. Rendez-vous à la crèche familiale municipale Jean-Louis Mathieu, au 2 rue Geneviève Raindre, le vendredi de 14 h à 16 h, hors vacances scolaires. L'accueil est gratuit, anonyme et sans inscription.

Contactez le [service petite enfance de Maintenon](https://www.maintenon.fr/lieu-d-accueil-enfants-parents-laep--_l_FR_r_29.html) au 02 37 23 09 19.

## À Châteaudun: La Passerelle, à confirmer par téléphone

Le LAEP [La Passerelle](https://www.ville-chateaudun.fr/contacts/lieu-daccueil-enfants-parents-laep/) accueille les enfants de 0 à 6 ans avec leurs parents, grands-parents ou futurs parents, au 17 avenue Edgard Boutaric. L'accueil y est gratuit, anonyme et sans inscription.

La page de la ville ne publie pas les jours et horaires d'ouverture. Le répertoire départemental signale une ouverture pendant une partie des vacances scolaires: appelez le 02 37 47 32 04 pour connaître le créneau exact, et la semaine concernée pendant les vacances, avant de vous déplacer.

## À Nogent-le-Rotrou: La Luciole, hors vacances

Selon la [liste départementale des LAEP](https://www.maintenon.fr/maintenon_images/0-a-3-ans/liste-des-laep--amp--temps-deveil.pdf), La Luciole accueille les enfants de 0 à 4 ans au 1 avenue Jean-Moulin, le lundi de 8 h 45 à 11 h 30, le mardi de 13 h 30 à 16 h 30 et le vendredi de 8 h 45 à 11 h 30, hors vacances scolaires. Confirmez ces créneaux au 02 37 29 92 12 avant votre première visite.

## Trouver un accueil plus proche de chez soi

Le répertoire départemental de la CAF recense aussi des LAEP à Mainvilliers, Lucé, Épernon, Auneau, Voves, Illiers-Combray, Authon-du-Perche et La Loupe. Consultez la liste départementale liée plus haut pour retrouver les coordonnées, les créneaux et le fonctionnement pendant les vacances.

Les limites d'âge varient selon les structures. Si vous venez avec plusieurs enfants d'âges différents ou avez besoin d'un aménagement particulier pour accéder aux locaux, renseignez-vous auprès de l'équipe.

Informations pratiques vérifiées le 23 décembre 2026.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/index.md

---
title: "Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit?"
subtitle: Des rencontres gratuites pour jouer ensemble, de Chartres au Perche
summary: Découvrez les LAEP d'Eure-et-Loir, leur fonctionnement, les âges accueillis et les adresses utiles pour une première visite avec votre enfant.
slug: lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit
status: published
publishedAt: 2026-12-05T09:03:44+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Eure-et-Loir
  region: Centre-Val de Loire
topic:
  key: parentalite|eure-et-loir|lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit|2026
  keywords:
    - LAEP Eure-et-Loir
    - lieu accueil enfants parents
    - petite enfance Chartres
    - parentalité Dreux
image:
  src: "/images/articles/2026/12/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit.webp"
  alt: "Vue du parc des Bords de l'Eure à Chartres, dans le département d'Eure-et-Loir"
sources:
  - title: "CAF Eure-et-Loir: LAEP et temps d'éveil"
    url: https://www.caf.fr/allocataires/offre-de-service/caf-d-eure-et-loir/vie-personnelle/evenements-de-vie-nous-sommes-vos-cotes/parentalite-les-lieux-et-dispositifs-connaitre/LAEP%20-et-Temps-d-%C3%A9veil
  - title: "Ville de Chartres: les lieux d'accueil enfants-parents"
    url: https://www.chartres.fr/petite-enfance/les-lieux-daccueil-enfants-parents-laep
  - title: "Ville de Dreux: futurs et jeunes parents"
    url: https://dreux.com/futurs-et-jeunes-parents/
  - title: "Ville de Maintenon: lieu d'accueil enfants-parents"
    url: https://www.maintenon.fr/lieu-d-accueil-enfants-parents-laep--_l_FR_r_29.html
---
<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Parc_Bords_Eure_-_Chartres_(FR28)_-_2021-03-14_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Quand on passe ses journées avec un bébé ou un jeune enfant, les occasions de rencontrer d'autres familles ne sont pas toujours nombreuses. En Eure-et-Loir, les lieux d'accueil enfants-parents (LAEP) offrent un espace où les petits peuvent découvrir de nouveaux jeux et les adultes échanger avec d'autres parents ou des accueillants formés.

## Comment se passe une première visite?

Selon la [CAF d'Eure-et-Loir](https://www.caf.fr/allocataires/offre-de-service/caf-d-eure-et-loir/vie-personnelle/evenements-de-vie-nous-sommes-vos-cotes/parentalite-les-lieux-et-dispositifs-connaitre/LAEP%20-et-Temps-d-%C3%A9veil), ces accueils sont gratuits, anonymes et sans inscription. Un adulte familier reste auprès de l'enfant pendant toute la visite: ce n'est pas un mode de garde.

Vous pouvez venir pour jouer ensemble, rencontrer d'autres familles ou discuter avec les accueillants des questions du quotidien. Votre enfant peut prendre le temps d'observer les autres avant de se joindre à eux. Les échanges restent confidentiels et la participation est libre.

La CAF distingue également les temps d'éveil, qui peuvent proposer des animations thématiques. Pour mieux comprendre le fonctionnement des LAEP, consultez notre [guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/).

## À Chartres: trois accueils pour les jeunes enfants

La [mairie de Chartres](https://www.chartres.fr/petite-enfance/les-lieux-daccueil-enfants-parents-laep) présente trois lieux destinés aux familles chartraines avec des enfants de deux mois et demi à quatre ans.

- **1, 2, 3 Petits Pas**, espace Domino, place du Général-de-Sonis: mardi de 9 h à 11 h 30. Tél.: 02 37 28 88 73.
- **Graine d'Éveil**, Maison pour Tous du Pont Neuf, 9 place des Fondeurs: vendredi de 9 h à 11 h 30. Tél.: 02 37 36 57 56.
- **La Maison des Enfants**, 3 rue du Puits Drouet: mardi à partir de 14 h. Tél.: 02 37 88 05 30.

Ces accueils fonctionnent en période scolaire. Pour la Maison des Enfants, les horaires de fermeture divergent: 16 h 30 selon la mairie et 17 h selon la CAF. Confirmez l'heure de fin auprès de l'équipe avant votre visite.

## À Dreux: des possibilités pendant les vacances scolaires

Les deux accueils présentés par la [ville de Dreux](https://dreux.com/futurs-et-jeunes-parents/) s'adressent aux enfants de 0 à 6 ans accompagnés et aux futurs parents.

- **Maison Proximum des Bâtes**, boulevard de l'Europe: lundi de 13 h 30 à 17 h 30 et mercredi de 8 h 45 à 11 h 30. Tél.: 02 37 38 55 82.
- **Maison Proximum Centre-Ville**, 2 place Evesham: mardi de 13 h 30 à 17 h 30 et jeudi de 8 h 45 à 11 h 30. Tél.: 06 49 33 99 60.

La ville indique que les horaires restent identiques pendant les vacances scolaires. Vérifiez les éventuelles fermetures exceptionnelles autour des fêtes.

## À Maintenon: un accueil le vendredi

PARENThèse ENFANTine accueille les enfants de 0 à 4 ans avec leurs proches, ainsi que les futurs parents. Rendez-vous à la crèche familiale municipale Jean-Louis Mathieu, au 2 rue Geneviève Raindre, le vendredi de 14 h à 16 h, hors vacances scolaires.

Contactez le [service petite enfance de Maintenon](https://www.maintenon.fr/lieu-d-accueil-enfants-parents-laep--_l_FR_r_29.html) au 02 37 23 09 19.

## Trouver un accueil plus proche de chez soi

Le répertoire départemental de la CAF recense aussi des LAEP à Mainvilliers, Lucé, Épernon, Auneau, Voves, Châteaudun, Illiers-Combray, Authon-du-Perche, Nogent-le-Rotrou et La Loupe. À Châteaudun et Nogent-le-Rotrou, il indique également des ouvertures pendant les vacances scolaires.

Consultez la liste départementale liée plus haut pour retrouver les coordonnées et les créneaux. Les limites d'âge varient selon les structures. Si vous venez avec plusieurs enfants d'âges différents ou avez besoin d'un aménagement particulier pour accéder aux locaux, renseignez-vous auprès de l'équipe.

Informations pratiques vérifiées le 5 décembre 2026.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-var-ou-aller-avec-son-enfant/ | Lieux d'accueil enfants-parents dans le Var: où aller avec son enfant ? | parentalite | Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/voyages/chartres-en-famille-le-temps-d-un-week-end-cathedrale-mosaiques-et-basse-ville/ | Chartres en famille le temps d'un week-end: cathédrale, mosaïques et basse ville | voyages | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/chartres-en-famille-quelles-specialites-gourmandes-gouter-et-ou-les-trouver/ | Chartres en famille: quelles spécialités gourmandes goûter et où les trouver ? | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/ | Recycleries autour de Chartres: où donner et acheter d'occasion ? | maison | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/vie-pratique/accueil-periscolaire-a-chartres-forfait-ou-carte-occasionnelle-en-2026-2027/ | Accueil périscolaire à Chartres: forfait ou carte occasionnelle en 2026-2027 ? | vie-pratique | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/activites/chateau-de-maintenon-avec-de-jeunes-enfants-ce-qu-il-faut-prevoir/ | Château de Maintenon avec de jeunes enfants: ce qu'il faut prévoir | activites | Maintenon, Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/apres-une-cueillette-en-eure-et-loir-5-recettes-faciles-a-faire-avec-les-enfants/ | Après une cueillette en Eure-et-Loir: 5 recettes faciles à faire avec les enfants | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-en-aveyron-ou-aller-avec-son-bebe-ou-son-jeune-enfant/ | LAEP en Aveyron: où aller avec son bébé ou son jeune enfant? | parentalite | Aveyron, Occitanie
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-12-02T12:28:07.855Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
