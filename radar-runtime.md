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
title: "Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ?"
subtitle: Les trajets gratuits du collège et du lycée et les déplacements en dehors des cours
summary: "Carte restreinte ou Pass Ado: comparez la gratuité scolaire, les tarifs avant et après le 1er janvier 2027 et les démarches pour obtenir votre carte Optymo."
slug: transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir
status: published
publishedAt: 2026-11-27T14:01:23+01:00
updatedAt: null
category: vie-pratique
readingTime: 3
location:
  city: ""
  department: Territoire de Belfort
  region: Bourgogne-Franche-Comté
topic:
  key: vie-pratique|territoire-de-belfort|transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir|2026
  keywords:
    - transports scolaires Optymo
    - Pass Ado Belfort
    - carte scolaire Optymo
    - bus scolaires Territoire de Belfort
image:
  src: /images/articles/2026/11/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir.webp
  alt: Bus hybride de la ligne 1 du réseau Optymo près de la gare de Belfort
sources:
  - title: Optymo - Transports scolaires
    url: https://www.optymo.fr/bus/transports-scolaires/
  - title: Optymo - Tarifs
    url: https://www.optymo.fr/pass-tickets/pass-optymo/tarifs/
  - title: Optymo - Demande de pass
    url: https://www.optymo.fr/pass-tickets/pass-optymo/demande-de-pass/
  - title: Optymo - Règlement du transport scolaire
    url: https://www.optymo.fr/wp-content/uploads/2023/07/2023_SMTC-reglement_scolaire.pdf
  - title: Optymo - Nouveaux tarifs au 1er janvier 2027
    url: https://www.optymo.fr/nouveaux-tarifs-a-partir-01-01-2027/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/index.md
  targetSha: 2f71b714a6f6e9be93b2d7695d0b1321c397da7c
  targetUrl: /articles/vie-pratique/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/
  decision: Choisir entre carte restreinte et Pass Ado pour un collégien ou lycéen du Territoire de Belfort, calculer le coût des trajets hors temps scolaire avant et après le 1er janvier 2027, puis demander le bon titre.
  affiliationPotential: "Aucune affiliation naturelle: service public de transports scolaires, sans réservation commerciale pertinente."
  gsc:
    retrievedAt: 2026-12-13T07:27:52.740Z
    dataThrough: 2026-12-10
    signal: uncertain
    basis: "Visibilité récente : 44 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-01
    peakEnd: 2026-12-03
    recentStart: 2026-12-08
    recentEnd: 2026-12-10
    peakImpressions: 44
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - optymo
      - pass optymo
      - transport en commun belfort
      - carte optymo
      - faire une carte optymo
reviewAt: 2027-01-02
---

Dans le Territoire de Belfort, le réseau de bus Optymo permet aux collégiens et lycéens de rejoindre leur établissement avec une carte de transport scolaire. Deux formules permettent de bénéficier de trajets gratuits les jours de cours. Le choix dépend surtout des déplacements que votre enfant effectue en dehors de l'école.

## Carte restreinte ou Pass Ado ?

Le dispositif scolaire prévoit deux déplacements gratuits par jour de cours, du lundi au vendredi ainsi que le samedi matin jusqu'à 13 h. Cette gratuité ne s'applique pas le dimanche ni pendant les vacances scolaires.

- La carte restreinte convient aux élèves qui utilisent uniquement les deux déplacements quotidiens autorisés. Elle ne permet pas de voyager au-delà de ces conditions.
- Le Pass Ado conserve cette gratuité et permet aussi de prendre les bus urbains et suburbains en dehors de ces conditions, avec une facturation plafonnée chaque mois.

Le Pass Ado est destiné aux collégiens et lycéens qui habitent et étudient dans le département. Retrouvez les conditions sur la [page des tarifs Optymo](https://www.optymo.fr/pass-tickets/pass-optymo/tarifs/).

Pour les allers-retours entre le domicile et le collège ou le lycée, la carte restreinte peut suffire. Le Pass Ado est plus adapté aux activités sportives, aux sorties du samedi après-midi et aux vacances. Pour trouver des idées de loisirs en dehors des cours, consultez aussi nos [sorties en famille à Belfort](https://www.fam-space.fr/destinations/bourgogne-franche-comte/territoire-de-belfort/belfort/).

## Combien coûte le Pass Ado en 2026 et en 2027 ?

Les [nouveaux tarifs annoncés par Optymo](https://www.optymo.fr/nouveaux-tarifs-a-partir-01-01-2027/) entrent en vigueur le 1er janvier 2027. La gratuité des deux trajets scolaires quotidiens est maintenue.

- Jusqu'au 31 décembre 2026: 1 € par déplacement supplémentaire, avec un plafond de 13 € par mois.
- À partir du 1er janvier 2027: 1,40 € par déplacement supplémentaire, avec un plafond de 15 € par mois.

Par exemple, huit déplacements payants dans un même mois (quatre allers-retours) reviennent à 8 € en décembre 2026, puis à 11,20 € en janvier 2027. Pour vingt déplacements payants dans un mois, le plafond limite la facture à 13 €, puis à 15 €. Les trajets supplémentaires au-delà du plafond ne sont pas facturés.

## Comment demander sa carte ?

Optymo propose une [demande de pass en ligne](https://www.optymo.fr/pass-tickets/pass-optymo/demande-de-pass/), ainsi qu'un formulaire à télécharger et à remettre en agence. Si vous souhaitez uniquement la carte scolaire restreinte, précisez votre besoin auprès du réseau afin de choisir le titre adapté.

À Belfort, les familles peuvent se rendre à l'Espace Optymo, au 13 rue de Madrid, ou à l'agence du 1 boulevard Carnot. Les horaires des deux accueils figurent sur la page de demande.

Même lorsque le déplacement est gratuit, l'élève doit valider sa carte en montant dans le véhicule. En cas d'oubli ou de perte, il doit disposer d'un autre titre valable. Le [règlement scolaire](https://www.optymo.fr/wp-content/uploads/2023/07/2023_SMTC-reglement_scolaire.pdf) prévoit également la délivrance d'un duplicata payant en cas de perte. Pour connaître le prix actuel du duplicata, contactez Optymo au 0 800 304 863 (appel gratuit).

## Trouver le bon bus pour son collège ou son lycée

Les dessertes scolaires sont organisées en fonction de la commune de départ et de l'établissement desservi. La [rubrique des transports scolaires Optymo](https://www.optymo.fr/bus/transports-scolaires/) rassemble les fiches applicables depuis le 1er septembre 2026.

Cherchez d'abord l'établissement de votre enfant, puis repérez les arrêts et les horaires correspondant à son emploi du temps. Certains déplacements sont assurés par les lignes ordinaires plutôt que par un service scolaire dédié. Consultez donc aussi les horaires réguliers et le calculateur d'itinéraires accessibles depuis cette rubrique, notamment pour un retour anticipé le mercredi.

Si le trajet nécessite un abonnement SNCF ou évolitY, les demandes de prise en charge doivent être adressées directement au Syndicat mixte des transports en commun (SMTC), au 03 84 90 99 25.

## Et pour les enfants qui ne sont pas encore au collège ?

Les bus scolaires sont également accessibles aux autres voyageurs munis d'un titre valable. Pour les moins de 18 ans domiciliés dans le département, le Pass Optymo à tarif réduit offre un plafond mensuel pour les bus de 13 € jusqu'à fin décembre 2026, puis de 15 € dès le 1er janvier 2027.

Ce tarif réduit ne doit pas être confondu avec le Pass Ado et ses déplacements scolaires gratuits. Pour un enfant en primaire, renseignez-vous auprès du réseau sur le titre correspondant à son âge et à son trajet avant de demander une carte.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/index.md

---
title: "Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ?"
subtitle: Les trajets gratuits du collège et du lycée et les déplacements en dehors des cours
summary: "Carte restreinte ou Pass Ado: découvrez les tarifs Optymo, les conditions de gratuité et les démarches pour organiser les trajets scolaires de votre enfant."
slug: transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir
status: published
publishedAt: 2026-11-27T14:01:23+01:00
updatedAt: null
category: vie-pratique
readingTime: 3
location:
  city: ""
  department: Territoire de Belfort
  region: Bourgogne-Franche-Comté
topic:
  key: vie-pratique|territoire-de-belfort|transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir|2026
  keywords:
    - transports scolaires Optymo
    - Pass Ado Belfort
    - carte scolaire Optymo
    - bus scolaires Territoire de Belfort
image:
  src: "/images/articles/2026/11/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir.webp"
  alt: "Bus hybride de la ligne 1 du réseau Optymo près de la gare de Belfort"
sources:
  - title: Optymo - Transports scolaires
    url: https://www.optymo.fr/bus/transports-scolaires/
  - title: Optymo - Tarifs
    url: https://www.optymo.fr/pass-tickets/pass-optymo/tarifs/
  - title: Optymo - Demande de pass
    url: https://www.optymo.fr/pass-tickets/pass-optymo/demande-de-pass/
  - title: Optymo - Règlement du transport scolaire
    url: https://www.optymo.fr/wp-content/uploads/2023/07/2023_SMTC-reglement_scolaire.pdf
---

Dans le Territoire de Belfort, le réseau de bus Optymo permet aux collégiens et lycéens de rejoindre leur établissement avec une carte de transport scolaire. Deux formules permettent de bénéficier de trajets gratuits les jours de cours. Le choix dépend surtout des déplacements que votre enfant effectue en dehors de l'école.

## Carte restreinte ou Pass Ado ?

Le dispositif scolaire prévoit deux déplacements gratuits par jour de cours, du lundi au vendredi ainsi que le samedi matin jusqu'à 13 h. Cette gratuité ne s'applique pas le dimanche ni pendant les vacances scolaires.

- La carte restreinte convient aux élèves qui utilisent uniquement les deux déplacements quotidiens autorisés. Elle ne permet pas de voyager au-delà de ces conditions.
- Le Pass Ado conserve cette gratuité et permet aussi de prendre les bus urbains et suburbains pour 1 € par déplacement supplémentaire. Les déplacements payants en bus sont plafonnés à 13 € par mois; au-delà, ils sont gratuits.

Le Pass Ado est destiné aux jeunes qui habitent et étudient dans le département. Retrouvez les conditions sur la [page des tarifs Optymo](https://www.optymo.fr/pass-tickets/pass-optymo/tarifs/).

Pour les allers-retours entre le domicile et le collège ou le lycée, la carte restreinte peut suffire. Le Pass Ado est plus adapté aux activités sportives, aux sorties du samedi après-midi et aux vacances. Pour trouver des idées de loisirs en dehors des cours, consultez aussi nos [sorties en famille à Belfort](https://www.fam-space.fr/destinations/bourgogne-franche-comte/territoire-de-belfort/belfort/).

## Comment demander sa carte ?

Optymo propose une [demande de pass en ligne](https://www.optymo.fr/pass-tickets/pass-optymo/demande-de-pass/), ainsi qu'un formulaire à télécharger et à remettre en agence. Si vous souhaitez uniquement la carte scolaire restreinte, précisez votre besoin auprès du réseau afin de choisir le titre adapté.

À Belfort, les familles peuvent se rendre à l'Espace Optymo, au 13 rue de Madrid, ou à l'agence du 1 boulevard Carnot. Les horaires des deux accueils figurent sur la page de demande.

Même lorsque le déplacement est gratuit, l'élève doit valider sa carte en montant dans le véhicule. En cas d'oubli ou de perte, il doit disposer d'un autre titre valable. Le [règlement scolaire](https://www.optymo.fr/wp-content/uploads/2023/07/2023_SMTC-reglement_scolaire.pdf) prévoit également la délivrance d'un duplicata payant en cas de perte. Pour connaître le prix actuel du duplicata, contactez Optymo au 0 800 304 863 (appel gratuit).

## Trouver le bon bus pour son collège ou son lycée

Les dessertes scolaires sont organisées en fonction de la commune de départ et de l'établissement desservi. La [rubrique des transports scolaires Optymo](https://www.optymo.fr/bus/transports-scolaires/) rassemble les fiches applicables depuis le 1er septembre 2026.

Cherchez d'abord l'établissement de votre enfant, puis repérez les arrêts et les horaires correspondant à son emploi du temps. Certains déplacements sont assurés par les lignes ordinaires plutôt que par un service scolaire dédié. Consultez donc aussi les horaires réguliers et le calculateur d'itinéraires accessibles depuis cette rubrique, notamment pour un retour anticipé le mercredi.

Si le trajet nécessite un abonnement SNCF ou évolitY, les demandes de prise en charge doivent être adressées directement au Syndicat mixte des transports en commun (SMTC), au 03 84 90 99 25.

## Et pour les enfants qui ne sont pas encore au collège ?

Les bus scolaires sont également accessibles aux autres voyageurs munis d'un titre valable. Pour les moins de 18 ans domiciliés dans le département, le Pass Optymo à tarif réduit offre un plafond mensuel de 13 € pour les bus.

Ce tarif réduit ne doit pas être confondu avec le Pass Ado et ses déplacements scolaires gratuits. Pour un enfant en primaire, renseignez-vous auprès du réseau sur le titre correspondant à son âge et à son trajet avant de demander une carte.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/citadelle-de-belfort-en-famille-tarifs-lion-et-conseils-de-visite/ | Citadelle de Belfort en famille: tarifs, Lion et conseils de visite | sorties | Belfort, Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/vie-pratique/transports-scolaires-dans-le-val-d-oise-imagine-r-csb-ou-scol-r-en-2026-2027/ | Transports scolaires dans le Val-d’Oise: Imagine R, CSB ou Scol’R en 2026-2027 ? | vie-pratique | Cergy, Val-d'Oise, Île-de-France
- /articles/activites/planetarium-de-belfort-en-famille-etoiles-meteorites-et-infos-pratiques/ | Planétarium de Belfort en famille: étoiles, météorites et infos pratiques | activites | Belfort, Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/vie-pratique/chateauroux-sans-voiture-avec-des-enfants-bus-gratuits-et-transports-scolaires/ | Châteauroux sans voiture avec des enfants: bus gratuits et transports scolaires | vie-pratique | Châteauroux, Indre, Centre-Val de Loire
- /articles/vie-pratique/transports-gratuits-a-lille-comment-obtenir-le-titre-moins-de-18-ans/ | Transports gratuits à Lille: comment obtenir le titre moins de 18 ans ? | vie-pratique | Nord, Hauts-de-France
- /articles/evenements/mois-givre-2026-a-belfort-en-famille-ce-qui-est-deja-annonce/ | Mois Givré 2026 à Belfort en famille: ce qui est déjà annoncé | evenements | Belfort, Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/voyages/week-end-a-belfort-sans-voiture-avec-des-enfants-ou-dormir-et-comment-s-organiser/ | Week-end à Belfort sans voiture avec des enfants: où dormir et comment s'organiser | voyages | Belfort, Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/activites/peche-en-famille-a-l-automne-2026-quelle-carte-choisir-pour-debuter/ | Pêche en famille à l'automne 2026: quelle carte choisir pour débuter? | activites
- /articles/vie-pratique/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/ | Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ? | vie-pratique | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/arriver-a-ajaccio-en-famille-sans-voiture-navette-taxi-et-bagages/ | Arriver à Ajaccio en famille sans voiture: navette, taxi et bagages | vie-pratique | Ajaccio, Corse-du-Sud, Corse
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/gare-de-perpignan-en-famille-correspondances-bagages-et-trajets-tardifs/ | Gare de Perpignan en famille: correspondances, bagages et trajets tardifs | vie-pratique | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/location-de-velos-familiaux-a-bourg-en-bresse-tester-le-cargo-au-quotidien/ | Location de vélos familiaux à Bourg-en-Bresse: tester le cargo au quotidien | vie-pratique | Bourg-en-Bresse, Ain, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/vie-pratique/se-deplacer-en-famille-en-haute-saone-sans-voiture-au-quotidien/ | Se déplacer en famille en Haute-Saône sans voiture au quotidien | vie-pratique | Haute-Saône, Bourgogne-Franche-Comté

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
