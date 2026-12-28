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
title: "Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles?"
subtitle: Des accueils gratuits aux ludothèques, les bonnes adresses selon vos besoins
summary: Découvrez les lieux d'accueil enfants-parents et les ludothèques des Landes, de Dax et Saint-Paul-lès-Dax à Mont-de-Marsan, leurs conditions d'accès et les rendez-vous adaptés aux tout-petits.
slug: parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles
status: published
publishedAt: 2026-12-09T15:57:41+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|landes|parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles|2026
  keywords:
    - LAEP Landes
    - ludothèque Dax
    - activités parents enfants Landes
    - petite enfance Mont-de-Marsan
image:
  src: /images/articles/2026/12/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles.webp
  alt: Plage des Chênes-Lièges sur le lac d'Hossegor, dans les Landes
sources:
  - title: "Caf des Landes : les LAEP"
    url: https://www.caf.fr/allocataires/caf-des-landes/offre-de-service/vie-personnelle/je-suis-parent/le-laep-lieu-d-accueil-enfants-parents
  - title: "Caf des Landes : carte des LAEP"
    url: https://www.caf.fr/professionnels/offres-et-services/caf-des-landes/partenaires-locaux/carte-interactive-de-referencement-des-laep-landais
  - title: "Grand Dax : guide petite enfance, édition de novembre 2026"
    url: https://www.grand-dax.fr/wp-content/uploads/2026/11/guide-petite-enfance-novembre-2026-2.pdf
  - title: "Mont-de-Marsan : Les Petits Pas"
    url: https://www.montdemarsan.fr/wp-content/uploads/2024/11/Laep.pdf
  - title: "Ville de Dax : petite enfance"
    url: https://www.dax.fr/vivre-a-dax/education/petite-enfance/
  - title: "Ville de Dax : accompagner les jeunes et les familles"
    url: https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/
  - title: "MACS : lieux d'accueil enfants-parents"
    url: https://www.cc-macs.org/au-quotidien/enfance/0-3-ans/je-cherche-un-lieu-dechange-parent-enfant/
  - title: "MACS : conditions du LAEP itinérant"
    url: https://www.cc-macs.org/entreprendre-travailler/actualites-economiques/lieu-daccueil-enfants-parents-laep-itinerant/
  - title: "Pays d'Orthe et Arrigans : Tribulle"
    url: https://www.pays-orthe-arrigans.fr/grandir-bien-vieillir/famille-et-parentalite/lieu-accueil-enfants-parents-tribulle
  - title: "Grand Dax : ludothèque"
    url: https://www.grand-dax.fr/point-d-interet/ludotheque/
  - title: "Ville de Dax : ludothèque"
    url: https://www.dax.fr/point-d-interet/ludotheque/
  - title: "Département des Landes : accompagnement des parents"
    url: https://www.landes.fr/maccompagne/famille/enfance/les-landes-accompagnent-les-parents
  - title: "MACS : relais petite enfance"
    url: https://www.cc-macs.org/au-quotidien/enfance/coin-des-parents/le-relais-petite-enfance-rpe-vous-accompagne/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/index.md
  targetSha: c13b1fd7368f1d7459f3db920ec78d952bd26bc0
  targetUrl: /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/
  decision: Trouver près de Dax un accueil enfants-parents adapté à l'âge de son enfant et au jour disponible, y compris pour un enfant de 4 ou 5 ans
  affiliationPotential: "Absence d'affiliation naturelle : accueils publics gratuits pour tout-petits, aucun partenaire pertinent"
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: needs_query_check
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-14
    peakEnd: 2026-12-16
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 23
    recentImpressions: 4
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - LAEP Landes
      - ludothèque Dax
      - activités parents enfants Landes
      - petite enfance Mont-de-Marsan
---

Avec un bébé ou un jeune enfant, les occasions de rencontrer d'autres parents ne sont pas toujours faciles à trouver. Dans les Landes, les lieux d'accueil enfants-parents (LAEP) permettent de sortir de chez soi sans organiser une activité à l'avance. Les petits découvrent des jeux et d'autres enfants pendant que les adultes peuvent discuter. Les ludothèques et les ateliers familiaux répondent à des besoins complémentaires.

## Un accueil enfants-parents, comment ça se passe ?

Imaginez une salle aménagée pour les tout-petits, avec des jouets et des accueillants disponibles pour échanger. Votre enfant peut commencer par jouer près de vous avant de découvrir les autres, à son rythme.

La [Caf des Landes](https://www.caf.fr/allocataires/caf-des-landes/offre-de-service/vie-personnelle/je-suis-parent/le-laep-lieu-d-accueil-enfants-parents) recense 24 LAEP dans le département. Ces espaces accueillent généralement les moins de six ans avec un parent ou un adulte de confiance, gratuitement et sans inscription. Les échanges restent confidentiels. L'accompagnant demeure responsable de l'enfant et reste avec lui : ce n'est pas un mode de garde.

## Où trouver un LAEP dans les Landes ?

Voici plusieurs adresses réparties sur le territoire. Les horaires indiqués ont été vérifiés le 29 décembre 2026. Avant une première visite, consultez les éventuelles modifications de calendrier, notamment pendant les vacances scolaires.

### Mont-de-Marsan : Les Petits Pas

Le CCAS reçoit les familles à la crèche familiale du Manot, au 4 rue Caoussehourg. Les futurs parents peuvent également venir.

La [plaquette municipale](https://www.montdemarsan.fr/wp-content/uploads/2024/11/Laep.pdf) indique trois permanences hebdomadaires : lundi, mardi et jeudi, de 14h30 à 17h30. Renseignements au 07 68 76 29 31.

### Dax : la Maison de l'Enfance

Au 149 avenue Georges-Clémenceau, la Maison de l'Enfance propose un espace de rencontre distinct de sa halte-garderie. La [Ville de Dax](https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/) précise que cet accueil est destiné aux familles d'enfants de moins de quatre ans et aux futurs parents.

Les séances sont gratuites et anonymes, le lundi de 14h à 18h, sans réservation. Le [service petite enfance](https://www.dax.fr/vivre-a-dax/education/petite-enfance/) indique le 05 58 74 68 10 pour les renseignements.

### Saint-Paul-lès-Dax : le mercredi matin pour les moins de 6 ans

Si votre enfant a 4 ou 5 ans, ou si le lundi après-midi ne vous convient pas, le Grand Dax compte un second LAEP, à Saint-Paul-lès-Dax. Le [guide petite enfance du Grand Dax, édition de novembre 2026](https://www.grand-dax.fr/wp-content/uploads/2026/11/guide-petite-enfance-novembre-2026-2.pdf), l'annonce le mercredi matin de 9h30 à 11h30 pour les enfants de moins de 6 ans accompagnés, en accès libre et sans inscription, au 6 rue Gustave Eiffel, 40990 Saint-Paul-lès-Dax.

Pour confirmer le maintien de la séance pendant les vacances scolaires, contactez le lieu avant de vous déplacer : laep@st-paul-les-dax.fr ou 05 58 91 64 88.

### Magescq, Saubion et Saint-Martin-de-Hinx : un accueil itinérant

La communauté de communes Maremne Adour Côte-Sud (MACS) propose un [accueil itinérant](https://www.cc-macs.org/entreprendre-travailler/actualites-economiques/lieu-daccueil-enfants-parents-laep-itinerant/) aux familles de son territoire avec des enfants de moins de six ans, ainsi qu'aux futurs parents. Les rencontres se déroulent de 9h30 à 11h30 :

- Lundi à Magescq, groupe scolaire, 15 avenue du Marensin.
- Mardi à Saubion, rue de l'École.
- Mercredi à Saint-Martin-de-Hinx, salle Pierre Devert, rue de l'Europe.

Pas de séance pendant les vacances scolaires. Le [répertoire de MACS](https://www.cc-macs.org/au-quotidien/enfance/0-3-ans/je-cherche-un-lieu-dechange-parent-enfant/) indique également les accueils de Capbreton, Labenne, Soustons, Saint-Vincent-de-Tyrosse et Soorts-Hossegor. Contact du service itinérant : 07 86 72 52 74.

### Pouillon et Peyrehorade : Tribulle

Ce service du Pays d'Orthe et Arrigans reçoit les jeunes enfants accompagnés et les futurs parents. Deux lieux accueillent les familles :

- Pouillon, Maison du Temps Libre, le lundi de 15h30 à 18h.
- Peyrehorade, Maison de la petite enfance, 387 avenue du colonel Paul-Lartigue, le mercredi de 9h30 à 11h30.

Tribulle ferme pendant les vacances scolaires. Le [calendrier officiel](https://www.pays-orthe-arrigans.fr/grandir-bien-vieillir/famille-et-parentalite/lieu-accueil-enfants-parents-tribulle) annonce la reprise les 4 et 6 janvier 2027, respectivement à Pouillon et Peyrehorade. Renseignements au 06 69 23 48 21.

Vous habitez ailleurs dans le département ? La [carte interactive de la Caf](https://www.caf.fr/professionnels/offres-et-services/caf-des-landes/partenaires-locaux/carte-interactive-de-referencement-des-laep-landais) permet de repérer d'autres accueils proches de votre commune.

## Pour découvrir de nouveaux jeux : les ludothèques

Si vous souhaitez renouveler les jeux de votre enfant sans multiplier les achats, une ludothèque peut être particulièrement intéressante. Certaines proposent aussi des séances réservées aux tout-petits.

À Dax, la [ludothèque municipale](https://www.dax.fr/point-d-interet/ludotheque/) est référencée au 3 rue du Palais, avec des jeux à découvrir sur place, des prêts à domicile et des moments parents-enfants. Le [Grand Dax](https://www.grand-dax.fr/point-d-interet/ludotheque/) indique aussi un accueil et des inscriptions au Pôle Enfance Famille Nelson Mandela, 6 rue de l'Hôpital. Les deux fiches donnent le même numéro, 05 24 62 70 39. Confirmez auprès du service le lieu de votre séance, les inscriptions et le tarif applicable avant votre déplacement.

## Pour partager une activité ou trouver un accompagnement

Un atelier parent-enfant convient davantage si vous souhaitez découvrir une activité précise avec votre tout-petit. À Dax, la [programmation familiale municipale](https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/) propose notamment des rendez-vous à l'Espace Nelson Mandela et dans différents quartiers. Les dates sont diffusées dans le programme mensuel « Du temps pour vous ».

Le [Département des Landes](https://www.landes.fr/maccompagne/famille/enfance/les-landes-accompagnent-les-parents) organise également, par l'intermédiaire de la Protection maternelle et infantile (PMI), des ateliers collectifs autour du portage et de l'éveil sensoriel. La PMI peut orienter les familles qui souhaitent un accompagnement plus individualisé.

Si vous cherchez plutôt une assistante maternelle ou des renseignements sur les modes de garde, adressez-vous au relais petite enfance (RPE) de votre secteur. Le [RPE de MACS](https://www.cc-macs.org/au-quotidien/enfance/coin-des-parents/le-relais-petite-enfance-rpe-vous-accompagne/), par exemple, informe les parents et propose aussi des temps collectifs aux enfants accompagnés de leur assistante maternelle. Ces séances professionnelles ne sont pas à confondre avec les accueils libres des LAEP.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/index.md

---
title: "Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles?"
subtitle: Des accueils gratuits aux ludothèques, les bonnes adresses selon vos besoins
summary: Découvrez les lieux d'accueil enfants-parents et les ludothèques des Landes, leurs conditions d'accès et les rendez-vous adaptés aux tout-petits.
slug: parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles
status: published
publishedAt: 2026-12-09T15:57:41+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|landes|parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles|2026
  keywords:
    - LAEP Landes
    - ludothèque Dax
    - activités parents enfants Landes
    - petite enfance Mont-de-Marsan
image:
  src: "/images/articles/2026/12/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles.webp"
  alt: "Plage des Chênes-Lièges sur le lac d'Hossegor, dans les Landes"
sources:
  - title: "Caf des Landes: les LAEP"
    url: https://www.caf.fr/allocataires/caf-des-landes/offre-de-service/vie-personnelle/je-suis-parent/le-laep-lieu-d-accueil-enfants-parents
  - title: "Caf des Landes: carte des LAEP"
    url: https://www.caf.fr/professionnels/offres-et-services/caf-des-landes/partenaires-locaux/carte-interactive-de-referencement-des-laep-landais
  - title: "Mont-de-Marsan: Les Petits Pas"
    url: https://www.montdemarsan.fr/wp-content/uploads/2024/11/Laep.pdf
  - title: "Ville de Dax: petite enfance"
    url: https://www.dax.fr/vivre-a-dax/education/petite-enfance/
  - title: "Ville de Dax: accompagner les jeunes et les familles"
    url: https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/
  - title: "MACS: lieux d'accueil enfants-parents"
    url: https://www.cc-macs.org/au-quotidien/enfance/0-3-ans/je-cherche-un-lieu-dechange-parent-enfant/
  - title: "MACS: conditions du LAEP itinérant"
    url: https://www.cc-macs.org/entreprendre-travailler/actualites-economiques/lieu-daccueil-enfants-parents-laep-itinerant/
  - title: "Pays d'Orthe et Arrigans: Tribulle"
    url: https://www.pays-orthe-arrigans.fr/grandir-bien-vieillir/famille-et-parentalite/lieu-accueil-enfants-parents-tribulle
  - title: "Grand Dax: ludothèque pour les 0-3 ans"
    url: https://www.grand-dax.fr/point-d-interet/ludotheque/
  - title: "Ville de Dax: ludothèque"
    url: https://www.dax.fr/point-d-interet/ludotheque/
  - title: "Département des Landes: accompagnement des parents"
    url: https://www.landes.fr/maccompagne/famille/enfance/les-landes-accompagnent-les-parents
  - title: "MACS: relais petite enfance"
    url: https://www.cc-macs.org/au-quotidien/enfance/coin-des-parents/le-relais-petite-enfance-rpe-vous-accompagne/
---

Avec un bébé ou un jeune enfant, les occasions de rencontrer d'autres parents ne sont pas toujours faciles à trouver. Dans les Landes, les lieux d'accueil enfants-parents (LAEP) permettent de sortir de chez soi sans organiser une activité à l'avance. Les petits découvrent des jeux et d'autres enfants pendant que les adultes peuvent discuter. Les ludothèques et les ateliers familiaux répondent à des besoins complémentaires.

## Un accueil enfants-parents, comment ça se passe?

Imaginez une salle aménagée pour les tout-petits, avec des jouets et des accueillants disponibles pour échanger. Votre enfant peut commencer par jouer près de vous avant de découvrir les autres, à son rythme.

La [Caf des Landes](https://www.caf.fr/allocataires/caf-des-landes/offre-de-service/vie-personnelle/je-suis-parent/le-laep-lieu-d-accueil-enfants-parents) recense 24 LAEP dans le département. Ces espaces accueillent généralement les moins de six ans avec un parent ou un adulte de confiance, gratuitement et sans inscription. Les échanges restent confidentiels. L'accompagnant demeure responsable de l'enfant et reste avec lui: ce n'est pas un mode de garde.

## Où trouver un LAEP dans les Landes?

Voici plusieurs adresses réparties sur le territoire. Les horaires indiqués ont été vérifiés le 9 décembre 2026. Avant une première visite, consultez les éventuelles modifications de calendrier, notamment pendant les vacances scolaires.

### Mont-de-Marsan: Les Petits Pas

Le CCAS reçoit les familles à la crèche familiale du Manot, au 4 rue Caoussehourg. Les futurs parents peuvent également venir.

La [plaquette municipale](https://www.montdemarsan.fr/wp-content/uploads/2024/11/Laep.pdf) indique trois permanences hebdomadaires: lundi, mardi et jeudi, de 14h30 à 17h30. Renseignements au 07 68 76 29 31.

### Dax: la Maison de l'Enfance

Au 149 avenue Georges-Clémenceau, la Maison de l'Enfance propose un espace de rencontre distinct de sa halte-garderie. La [Ville de Dax](https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/) précise que cet accueil est destiné aux familles d'enfants de moins de quatre ans et aux futurs parents.

Les séances sont gratuites et anonymes, le lundi de 14h à 18h, sans réservation. Le [service petite enfance](https://www.dax.fr/vivre-a-dax/education/petite-enfance/) indique le 05 58 74 68 10 pour les renseignements.

### Magescq, Saubion et Saint-Martin-de-Hinx: un accueil itinérant

La communauté de communes Maremne Adour Côte-Sud (MACS) propose un [accueil itinérant](https://www.cc-macs.org/entreprendre-travailler/actualites-economiques/lieu-daccueil-enfants-parents-laep-itinerant/) aux familles de son territoire avec des enfants de moins de six ans, ainsi qu'aux futurs parents. Les rencontres se déroulent de 9h30 à 11h30:

- Lundi à Magescq, groupe scolaire, 15 avenue du Marensin.
- Mardi à Saubion, rue de l'École.
- Mercredi à Saint-Martin-de-Hinx, salle Pierre Devert, rue de l'Europe.

Pas de séance pendant les vacances scolaires. Le [répertoire de MACS](https://www.cc-macs.org/au-quotidien/enfance/0-3-ans/je-cherche-un-lieu-dechange-parent-enfant/) indique également les accueils de Capbreton, Labenne, Soustons, Saint-Vincent-de-Tyrosse et Soorts-Hossegor. Contact du service itinérant: 07 86 72 52 74.

### Pouillon et Peyrehorade: Tribulle

Ce service du Pays d'Orthe et Arrigans reçoit les jeunes enfants accompagnés et les futurs parents. Deux lieux accueillent les familles:

- Pouillon, Maison du Temps Libre, le lundi de 15h30 à 18h.
- Peyrehorade, Maison de la petite enfance, 387 avenue du colonel Paul-Lartigue, le mercredi de 9h30 à 11h30.

Tribulle ferme pendant les vacances scolaires. Le [calendrier officiel](https://www.pays-orthe-arrigans.fr/grandir-bien-vieillir/famille-et-parentalite/lieu-accueil-enfants-parents-tribulle) annonce la reprise les 4 et 6 janvier 2027, respectivement à Pouillon et Peyrehorade. Renseignements au 06 69 23 48 21.

Vous habitez ailleurs dans le département? La [carte interactive de la Caf](https://www.caf.fr/professionnels/offres-et-services/caf-des-landes/partenaires-locaux/carte-interactive-de-referencement-des-laep-landais) permet de repérer d'autres accueils proches de votre commune.

## Pour découvrir de nouveaux jeux: les ludothèques

Si vous souhaitez renouveler les jeux de votre enfant sans multiplier les achats, une ludothèque peut être particulièrement intéressante. Certaines proposent aussi des séances réservées aux tout-petits.

À Dax, le Grand Dax annonce un [accueil pour les 0-3 ans](https://www.grand-dax.fr/point-d-interet/ludotheque/) avec un parent, le jeudi de 9h30 à 11h30, au Pôle Enfance Famille Nelson Mandela, 6 rue de l'Hôpital. Le tarif affiché pour cet accueil est de 2 € par personne et par an.

La [ludothèque municipale](https://www.dax.fr/point-d-interet/ludotheque/) est référencée au 3 rue du Palais, avec des jeux à découvrir sur place, des prêts à domicile et des moments parents-enfants. Les deux fiches donnent le même numéro, 05 24 62 70 39. Confirmez auprès du service le lieu de votre séance, les inscriptions et le tarif applicable avant votre déplacement.

## Pour partager une activité ou trouver un accompagnement

Un atelier parent-enfant convient davantage si vous souhaitez découvrir une activité précise avec votre tout-petit. À Dax, la [programmation familiale municipale](https://www.dax.fr/vivre-a-dax/jeunesse-et-famille/accompagner-les-jeunes-et-les-familles/) propose notamment des rendez-vous à l'Espace Nelson Mandela et dans différents quartiers. Les dates sont diffusées dans le programme mensuel « Du temps pour vous ».

Le [Département des Landes](https://www.landes.fr/maccompagne/famille/enfance/les-landes-accompagnent-les-parents) organise également, par l'intermédiaire de la Protection maternelle et infantile (PMI), des ateliers collectifs autour du portage et de l'éveil sensoriel. La PMI peut orienter les familles qui souhaitent un accompagnement plus individualisé.

Si vous cherchez plutôt une assistante maternelle ou des renseignements sur les modes de garde, adressez-vous au relais petite enfance (RPE) de votre secteur. Le [RPE de MACS](https://www.cc-macs.org/au-quotidien/enfance/coin-des-parents/le-relais-petite-enfance-rpe-vous-accompagne/), par exemple, informe les parents et propose aussi des temps collectifs aux enfants accompagnés de leur assistante maternelle. Ces séances professionnelles ne sont pas à confondre avec les accueils libres des LAEP.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/evenements/basket-landes-avec-des-enfants-quel-match-choisir-a-mont-de-marsan/ | Basket Landes avec des enfants: quel match choisir à Mont-de-Marsan ? | evenements | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/maison/louer-une-maison-dans-les-landes-en-famille-ocean-lac-ou-foret/ | Louer une maison dans les Landes en famille: océan, lac ou forêt? | maison | Landes, Nouvelle-Aquitaine
- /articles/vie-pratique/sud-des-landes-sans-voiture-en-famille-quel-train-et-quel-bus-prendre/ | Sud des Landes sans voiture en famille: quel train et quel bus prendre ? | vie-pratique | Landes, Nouvelle-Aquitaine
- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/voyages/biscarrosse-avec-des-enfants-ou-dormir-et-comment-organiser-une-journee-autour-du-lac/ | Biscarrosse avec des enfants: où dormir et comment organiser une journée autour du lac | voyages | Biscarrosse, Landes, Nouvelle-Aquitaine
- /articles/sorties/zoo-de-labenne-avec-des-enfants-quelle-duree-prevoir-et-quel-billet-choisir/ | Zoo de Labenne avec des enfants: quelle durée prévoir et quel billet choisir ? | sorties | Labenne, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/vira-vasa-a-hossegor-quelle-chasse-au-tresor-gratuite-choisir/ | Vira & Vasa à Hossegor: quelle chasse au trésor gratuite choisir? | bons-plans | Soorts-Hossegor, Landes, Nouvelle-Aquitaine
- /articles/parentalite/premier-week-end-a-hossegor-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Hossegor avec un bébé: lac ou océan, quelles plages choisir ? | parentalite | Hossegor, Landes, Nouvelle-Aquitaine
- /articles/parentalite/relais-petite-enfance-en-indre-et-loire-a-quoi-il-sert-quand-on-cherche-un-mode-d-accueil/ | Relais petite enfance en Indre-et-Loire: à quoi il sert quand on cherche un mode d'accueil | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/creche-ou-assistante-maternelle-en-seine-maritime-par-ou-commencer-pour-trouver-une-place/ | Crèche ou assistante maternelle en Seine-Maritime: par où commencer pour trouver une place ? | parentalite | Seine-Maritime, Normandie
- /articles/parentalite/relais-petite-enfance-dans-les-pyrenees-atlantiques-le-service-gratuit-a-contacter-avant-de-choisir-un-mode-d-accueil/ | Relais Petite Enfance dans les Pyrénées-Atlantiques: le service gratuit à contacter avant de choisir un mode d'accueil | parentalite | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pmi-dans-le-nord-consultations-gratuites-ateliers-et-visites-a-domicile/ | PMI dans le Nord: consultations gratuites, ateliers et visites à domicile | parentalite | Nord, Hauts-de-France

### Historique Radar lié

- refresh | /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | 2026-12-28T19:22:20.290Z
- refresh | /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | 2026-12-27T03:22:12.862Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
