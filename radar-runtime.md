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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
title: "Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants?"
subtitle: Du 16 au 23 février, courts métrages Junior, séances Relax, pass et spectacle mêlant images et musique
summary: Travelling revient à Rennes du 16 au 23 février 2027. Découvrez la section Junior, l'accessibilité, les pass et les réservations en famille.
slug: festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants
status: published
publishedAt: 2026-12-11T20:03:59+01:00
updatedAt: null
eventEndsAt: 2027-02-23
category: evenements
readingTime: 6
location:
  city: Rennes
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: evenements|rennes|festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants|2026
  keywords:
    - festival Travelling 2027 Rennes en famille
    - Travelling Junior 2027
    - cinéma enfants Rennes février 2027
    - Habiter les nuits Antipode
image:
  src: /images/articles/2026/12/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants.webp
  alt: La scène du Club à l'Antipode de Rennes photographiée en 2025, sans représentation du festival Travelling 2027.
sources:
  - title: "Clair Obscur: 38e édition de Travelling 2027"
    url: https://www.clairobscur.info/38e-%C3%A9dition-3606-0-0-0.html
  - title: "Travelling: appel à films sur FilmFest Platform"
    url: https://www.filmfestplatform.com/fr/festival/632
  - title: "Clair Obscur: affiche Junior 2027"
    url: https://www.clairobscur.info/affiche-junior-2027-3635-0-0-0.html
  - title: "Clair Obscur: appel à jury d'enfants"
    url: https://www.clairobscur.info/appel-%C3%A0-jury-d-enfants-3633-0-0-0.html
  - title: "Antipode: Habiter les nuits, séances et billetterie"
    url: https://antipode-rennes.fr/agenda/habiter-les-nuits-2027
  - title: "Clair Obscur: billetterie de Travelling 2027"
    url: https://www.clairobscur.info/achetez-en-ligne-3638-0-0-0.html
  - title: "Clair Obscur: accessibilité du festival Travelling"
    url: https://www.clairobscur.info/accessibilit%C3%A9-2229-0-0-0.html
  - title: "Clair Obscur: séances et réservations des groupes scolaires et jeunesse"
    url: https://www.clairobscur.info/inscription-en-ligne-3628-0-0-0.html
  - title: "Ministère de l'Éducation nationale: calendrier des vacances scolaires 2026-2027"
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
affiliate:
  enabled: true
  type: travel
  destination: Rennes
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/index.md
  targetSha: a13e8e54533a10a7438f91f638f5cd00c987d4b8
  targetUrl: /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/
  decision: Choisir les séances Travelling 2027 adaptées à l'âge et aux besoins de son enfant, y compris en situation de handicap, et le billet ou pass réellement adapté à la famille
  affiliationPotential: Conserver l'hébergement Booking.com existant, Novotel SPA Rennes Centre Gare près de la gare, après revérification de la capacité familiale ; aucune offre billets partenaire à inventer, la billetterie du festival reste la voie d'achat
  gsc:
    retrievedAt: 2026-12-22T01:23:07.596Z
    dataThrough: 2026-12-20
    signal: needs_query_check
    basis: "Visibilité récente : 49 impressions sur trois jours, puis 15 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-13
    peakEnd: 2026-12-15
    recentStart: 2026-12-18
    recentEnd: 2026-12-20
    peakImpressions: 49
    recentImpressions: 15
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - festival Travelling 2027 Rennes en famille
      - Travelling Junior 2027
      - cinéma enfants Rennes février 2027
      - Habiter les nuits Antipode
---

<!-- article-image-credit -->
*Photo: [Hoolen](https://commons.wikimedia.org/wiki/File:Antipode_Rennes_-_Sc%C3%A8ne_Le_Club.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **16 au 23 février 2027**, le festival de cinéma **Travelling** revient dans les salles de Rennes et de sa métropole pour sa 38e édition. Organisé par l'association Clair Obscur, il invite chaque année le public à découvrir une ville et son cinéma. En 2027, direction **Naples**, dans le sud de l'Italie.

Ce n'est pas seulement un rendez-vous de cinéphiles adultes. Avec sa section **Junior**, ses courts métrages et certaines créations scéniques, [Travelling](https://www.clairobscur.info/38e-%C3%A9dition-3606-0-0-0.html) offre aussi aux familles l'occasion de découvrir autre chose qu'une séance de cinéma habituelle.

## Junior: par où commencer avec un enfant?

La section Junior est la porte d'entrée la plus naturelle. Elle rassemble des films destinés aux jeunes spectateurs, dont des programmes de courts métrages. Un ensemble de films courts peut être particulièrement intéressant pour une première expérience de festival: on découvre plusieurs histoires et techniques d'animation au cours d'une même séance.

Pour 2027, Clair Obscur annonce deux programmes de la compétition Junior: **l'un à partir de 4 ans, l'autre à partir de 7 ou 8 ans**, selon les indications de son [appel à films](https://www.filmfestplatform.com/fr/festival/632). Il prévoit également une sélection autour de la culture italienne pour la jeunesse, sous le nom **Viva l'Italia !**, en écho à la ville invitée. L'[affiche Junior 2027](https://www.clairobscur.info/affiche-junior-2027-3635-0-0-0.html) reprend ce voyage en Campanie, la région de Naples.

**Attention:** ces catégories d'âge décrivent les programmes annoncés, pas encore l'intégralité des séances accessibles à une famille. Avant de réserver, vérifiez la sélection définitive, la durée de chaque programme, la salle et le créneau sur le site du festival. Les séances ouvertes au grand public ne doivent pas être confondues avec les projections organisées pour des classes.

## Venir avec un enfant en situation de handicap

Clair Obscur publie une [page accessibilité dédiée](https://www.clairobscur.info/accessibilit%C3%A9-2229-0-0-0.html). Pour 2027, des **séances Relax** sont annoncées, avec une programmation encore en cours: leurs dates ne sont pas encore publiées. Ce dispositif adapte la séance pour les personnes dont le handicap peut entraîner des comportements atypiques, par exemple en cas d'autisme ou de handicap cognitif, dans un environnement bienveillant.

Des **boucles magnétiques** sont annoncées dans de nombreux lieux du festival pour les personnes malentendantes. Pour les concerts, des **gilets SubPac** seront à disposition, à réserver en amont du festival. La page indique aussi la **gratuité pour l'accompagnateur** sur présentation d'une carte mobilité inclusion « besoin d'accompagnement ».

Pour préparer la venue selon les besoins de votre enfant, une référente accessibilité répond aux questions: **Margaux Dory**, à **administration@clairobscur.info** ou au **02 23 46 47 78**. C'est aussi le bon contact pour réserver un gilet SubPac et confirmer les équipements de la salle choisie.

Côté déplacements, toutes les salles de Rennes Métropole sont desservies par le réseau STAR, qui propose le service dédié **Handistar** pour les personnes en situation de handicap, au **09 70 82 18 00**. Pour les trajets ordinaires en famille, voyez aussi comment fonctionnent les [transports gratuits avant 12 ans à Rennes](https://www.fam-space.fr/articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/).

## Habiter les nuits: une autre façon de découvrir les images

Pour les enfants **dès 7 ans**, le ciné-spectacle documentaire et musical **Habiter les nuits** propose une expérience différente du cinéma traditionnel. Sur scène, musique jouée en direct, illustrations, ombres et projections se mêlent à des récits de personnes qui vivent ou travaillent la nuit.

Deux représentations sont annoncées **le lundi 22 février 2027 à 14h30 et à 20h30**, à **l'Antipode**, 75 avenue Jules Maniez à Rennes. Les [informations de l'Antipode](https://antipode-rennes.fr/agenda/habiter-les-nuits-2027) confirment l'âge conseillé et les tarifs: **9 € en prévente, 10 € sur place**, avec des tarifs de **3 € pour le Pass Sortir ! et 6 € pour les abonnés à La Carte Curieuse**.

La séance de l'après-midi est annoncée jusqu'à 15h45, celle du soir jusqu'à 21h15. Ces créneaux correspondent à des durées différentes: confirmez la durée auprès de la salle si votre retour dépend de cet horaire. Le placement est libre, assis. L'ensemble des espaces de l'Antipode est accessible aux personnes à mobilité réduite, et des casques pour enfants y sont prêtés gratuitement au bar contre une pièce d'identité.

## Un jury de cinéma réservé aux 8-10 ans

Travelling ne propose pas seulement de regarder des films: des enfants peuvent aussi participer à leur évaluation. L'organisateur recherche des **jurés de 8 à 10 ans** pour découvrir des courts métrages internationaux et décerner le Prix Junior.

Selon l'[appel officiel à candidatures](https://www.clairobscur.info/appel-%C3%A0-jury-d-enfants-3633-0-0-0.html), l'enfant doit envoyer **avant le 17 janvier 2027** une critique d'un film de son choix, écrite sur une page maximum ou filmée en trois minutes maximum. Il doit également répondre à une question créative autour de la couleur du film. Le dossier peut être transmis par courriel à **actions.culturelles@clairobscur.info**, avec « Jury Junior » en objet, ou par courrier selon les modalités indiquées par Clair Obscur.

Il s'agit d'une candidature pour faire partie du jury, pas d'une inscription nécessaire pour assister aux séances Junior. Les familles qui veulent simplement découvrir le festival peuvent choisir leurs projections sans participer à cette sélection.

## Billets: pass, séances exceptionnelles et vente de février

La [billetterie Travelling 2027](https://www.clairobscur.info/achetez-en-ligne-3638-0-0-0.html) est déjà ouverte pour les pass et les séances exceptionnelles. Elle propose:

- Un **Pass Festival à 70 €**, donnant accès à toutes les séances de cinéma dans la limite des places disponibles, ainsi qu'aux séances exceptionnelles, dont *Habiter les nuits*, *Pasolini et Naples* et *À Santanotte* sur réservation préalable.
- Un **Pass Étudiant à 35 €**, réservé aux étudiants et aux moins de 26 ans sur justificatif, aussi disponible sur l'application Pass Culture. Il donne accès aux séances de cinéma et à **une séance exceptionnelle au choix**. Pour un grand ado ou un jeune adulte de la famille qui enchaîne les projections, c'est l'option à comparer au Pass Festival.

Les deux pass sont **en nombre limité** à la vente.

Les séances exceptionnelles déjà détaillées s'adressent plutôt aux parents et aux grands ados, leur âge conseillé n'étant pas indiqué: la soirée d'ouverture le **mardi 16 février à 18h15** avec *Misère et noblesse* de Mario Mattoli (1954, vostf), à **10 €**; *Pasolini et Naples* le **17 février à 20h30** à l'auditorium du 360, à **5, 9 ou 12 €**; et *À Santanotte* le **23 février à 20h30** au Tambour, à l'université Rennes 2, à **5, 9 ou 12 €**.

Pour une famille prévoyant une ou deux projections, il ne faut pas présumer qu'un pass sera le choix économique. Commencez par sélectionner des séances Junior réellement accessibles à l'âge des enfants, puis comparez leur prix à celui des pass.

**Les places des séances de cinéma dans les salles rennaises doivent commencer à être vendues le 10 février 2027**, selon l'organisateur. Les salles situées hors de Rennes appliquent leur propre calendrier de vente. Au 23 décembre 2026, les tarifs grand public de toutes les séances Junior ne sont pas encore confirmés dans la billetterie officielle: il serait trompeur de reprendre ceux des éditions antérieures.

À ne pas confondre non plus avec les tarifs réservés aux groupes scolaires et structures jeunesse. Ceux-ci suivent une [procédure de réservation spécifique](https://www.clairobscur.info/inscription-en-ligne-3628-0-0-0.html) et ne correspondent pas aux conditions d'une famille achetant ses billets individuellement.

## Quelle journée choisir pendant le festival?

Le festival dure huit jours, mais **Rennes est en zone B**: d'après le [calendrier du ministère de l'Éducation nationale](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les vacances d'hiver commencent **après les cours du samedi 20 février 2027**. Pour les enfants qui n'ont pas cours le samedi, le premier week-end des vacances permet donc de profiter des quatre derniers jours du festival.

Avec un jeune enfant, mieux vaut choisir un programme Junior correspondant clairement à son âge, puis éventuellement une seule activité complémentaire. Avec des enfants plus grands, le ciné-spectacle du 22 février peut constituer le temps fort de la journée. Évitez de multiplier les séances dans des salles différentes sans vérifier les temps de trajet: le festival se déroule dans **plusieurs lieux de la métropole**, pas dans un cinéma unique.

Pour chaque réservation, vérifiez le lieu exact, la version linguistique du film si nécessaire, la durée totale du programme et ses éventuelles conditions d'accès.

## Prolonger le festival par un week-end à Rennes

Si vous venez de plus loin pour plusieurs séances, le [Novotel SPA Rennes Centre Gare](https://www.booking.com/hotel/fr/novotel-rennes-centre-gare.fr.html), 22 avenue Jean-Janvier, propose notamment des chambres familiales et des suites jusqu'à 4 personnes, à proximité de la gare. Vérifiez le prix, la capacité du logement et les conditions pour vos dates et la composition de votre famille avant de réserver.

Entre deux projections, retrouvez aussi nos idées de visites dans le [guide de Rennes en famille](https://www.fam-space.fr/destinations/bretagne/ille-et-vilaine/rennes/), notamment les activités de l'Espace des sciences aux Champs Libres.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/index.md

---
title: "Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants?"
subtitle: Du 16 au 23 février, courts métrages Junior, cinéma italien et spectacle mêlant images et musique
summary: Travelling revient à Rennes du 16 au 23 février 2027. Découvrez la section Junior, les séances adaptées aux enfants, les tarifs connus et les réservations.
slug: festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants
status: published
publishedAt: 2026-12-11T20:03:59+01:00
updatedAt: null
eventEndsAt: 2027-02-23
category: evenements
readingTime: 5
location:
  city: Rennes
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: evenements|rennes|festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants|2026
  keywords:
    - festival Travelling 2027 Rennes en famille
    - Travelling Junior 2027
    - cinéma enfants Rennes février 2027
    - Habiter les nuits Antipode
image:
  src: "/images/articles/2026/12/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants.webp"
  alt: "La scène du Club à l'Antipode de Rennes photographiée en 2025, sans représentation du festival Travelling 2027."
sources:
  - title: "Clair Obscur: 38e édition de Travelling 2027"
    url: https://www.clairobscur.info/38e-%C3%A9dition-3606-0-0-0.html
  - title: "Travelling: appel à films sur FilmFest Platform"
    url: https://www.filmfestplatform.com/fr/festival/632
  - title: "Clair Obscur: affiche Junior 2027"
    url: https://www.clairobscur.info/affiche-junior-2027-3635-0-0-0.html
  - title: "Clair Obscur: appel à jury d'enfants"
    url: https://www.clairobscur.info/appel-%C3%A0-jury-d-enfants-3633-0-0-0.html
  - title: "Antipode: Habiter les nuits, séances et billetterie"
    url: https://antipode-rennes.fr/agenda/habiter-les-nuits-2027
  - title: "Clair Obscur: billetterie de Travelling 2027"
    url: https://www.clairobscur.info/achetez-en-ligne-3638-0-0-0.html
  - title: "Clair Obscur: séances et réservations des groupes scolaires et jeunesse"
    url: https://www.clairobscur.info/inscription-en-ligne-3628-0-0-0.html
  - title: "Ministère de l'Éducation nationale: calendrier des vacances scolaires 2026-2027"
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
affiliate:
  enabled: true
  type: travel
  destination: Rennes
---
<!-- article-image-credit -->
*Photo: [Hoolen](https://commons.wikimedia.org/wiki/File:Antipode_Rennes_-_Sc%C3%A8ne_Le_Club.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **16 au 23 février 2027**, le festival de cinéma **Travelling** revient dans les salles de Rennes et de sa métropole pour sa 38e édition. Organisé par l'association Clair Obscur, il invite chaque année le public à découvrir une ville et son cinéma. En 2027, direction **Naples**, dans le sud de l'Italie.

Ce n'est pas seulement un rendez-vous de cinéphiles adultes. Avec sa section **Junior**, ses courts métrages et certaines créations scéniques, [Travelling](https://www.clairobscur.info/38e-%C3%A9dition-3606-0-0-0.html) offre aussi aux familles l'occasion de découvrir autre chose qu'une séance de cinéma habituelle. 

## Junior: par où commencer avec un enfant?

La section Junior est la porte d'entrée la plus naturelle. Elle rassemble des films destinés aux jeunes spectateurs, dont des programmes de courts métrages. Un ensemble de films courts peut être particulièrement intéressant pour une première expérience de festival: on découvre plusieurs histoires et techniques d'animation au cours d'une même séance.

Pour 2027, Clair Obscur annonce deux programmes de la compétition Junior: **l'un à partir de 4 ans, l'autre à partir de 7 ou 8 ans**, selon les indications de son [appel à films](https://www.filmfestplatform.com/fr/festival/632). Il prévoit également une sélection autour de la culture italienne pour la jeunesse, sous le nom **Viva l'Italia !**, en écho à la ville invitée. L'[affiche Junior 2027](https://www.clairobscur.info/affiche-junior-2027-3635-0-0-0.html) reprend ce voyage en Campanie, la région de Naples.

**Attention:** ces catégories d'âge décrivent les programmes annoncés, pas encore l'intégralité des séances accessibles à une famille. Avant de réserver, vérifiez la sélection définitive, la durée de chaque programme, la salle et le créneau sur le site du festival. Les séances ouvertes au grand public ne doivent pas être confondues avec les projections organisées pour des classes.

## Habiter les nuits: une autre façon de découvrir les images

Pour les enfants **dès 7 ans**, le ciné-spectacle documentaire et musical **Habiter les nuits** propose une expérience différente du cinéma traditionnel. Sur scène, musique jouée en direct, illustrations, ombres et projections se mêlent à des récits de personnes qui vivent ou travaillent la nuit.

Deux représentations sont annoncées **le lundi 22 février 2027 à 14h30 et à 20h30**, à **l'Antipode**, 75 avenue Jules Maniez à Rennes. Les [informations de l'Antipode](https://antipode-rennes.fr/agenda/habiter-les-nuits-2027) confirment l'âge conseillé et les tarifs: **9 € en prévente, 10 € sur place**, avec des tarifs de **3 € pour le Pass Sortir ! et 6 € pour les abonnés à La Carte Curieuse**.

La séance de l'après-midi est annoncée jusqu'à 15h45, celle du soir jusqu'à 21h15. Ces créneaux correspondent à des durées différentes: confirmez la durée auprès de la salle si votre retour dépend de cet horaire. Le placement est libre, assis.

## Un jury de cinéma réservé aux 8-10 ans

Travelling ne propose pas seulement de regarder des films: des enfants peuvent aussi participer à leur évaluation. L'organisateur recherche des **jurés de 8 à 10 ans** pour découvrir des courts métrages internationaux et décerner le Prix Junior.

Selon l'[appel officiel à candidatures](https://www.clairobscur.info/appel-%C3%A0-jury-d-enfants-3633-0-0-0.html), l'enfant doit envoyer **avant le 17 janvier 2027** une critique d'un film de son choix, écrite sur une page maximum ou filmée en trois minutes maximum. Il doit également répondre à une question créative autour de la couleur du film. Le dossier peut être transmis par courriel à **actions.culturelles@clairobscur.info**, avec « Jury Junior » en objet, ou par courrier selon les modalités indiquées par Clair Obscur.

Il s'agit d'une candidature pour faire partie du jury, pas d'une inscription nécessaire pour assister aux séances Junior. Les familles qui veulent simplement découvrir le festival peuvent choisir leurs projections sans participer à cette sélection.

## Billets: ce qui est déjà en vente et ce qui attend février

La [billetterie Travelling 2027](https://www.clairobscur.info/achetez-en-ligne-3638-0-0-0.html) est ouverte pour des propositions déterminées, notamment les spectacles et les pass. Elle annonce:

- Un **Pass Festival à 70 €**, donnant accès aux séances de cinéma dans la limite des places disponibles et à certaines séances exceptionnelles sur réservation préalable.
- Des billets pour les créations et spectacles annoncés, dont *Habiter les nuits*.

Pour une famille prévoyant une ou deux projections, il ne faut pas présumer qu'un pass sera le choix économique. Commencez par sélectionner des séances Junior réellement accessibles à l'âge des enfants, puis comparez leur prix à celui des pass.

**Les places des séances de cinéma dans les salles rennaises doivent commencer à être vendues le 10 février 2027**, selon l'organisateur. Les salles situées hors de Rennes appliquent leur propre calendrier de vente. Au 11 décembre 2026, les tarifs grand public de toutes les séances Junior ne sont pas encore confirmés dans la billetterie officielle: il serait trompeur de reprendre ceux des éditions antérieures.

À ne pas confondre non plus avec les tarifs réservés aux groupes scolaires et structures jeunesse. Ceux-ci suivent une [procédure de réservation spécifique](https://www.clairobscur.info/inscription-en-ligne-3628-0-0-0.html) et ne correspondent pas aux conditions d'une famille achetant ses billets individuellement.

## Quelle journée choisir pendant le festival?

Le festival dure huit jours, mais **Rennes est en zone B**: d'après le [calendrier du ministère de l'Éducation nationale](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les vacances d'hiver commencent **après les cours du samedi 20 février 2027**. Pour les enfants qui n'ont pas cours le samedi, le premier week-end des vacances permet donc de profiter des quatre derniers jours du festival.

Avec un jeune enfant, mieux vaut choisir un programme Junior correspondant clairement à son âge, puis éventuellement une seule activité complémentaire. Avec des enfants plus grands, le ciné-spectacle du 22 février peut constituer le temps fort de la journée. Évitez de multiplier les séances dans des salles différentes sans vérifier les temps de trajet: le festival se déroule dans **plusieurs lieux de la métropole**, pas dans un cinéma unique.

Pour chaque réservation, vérifiez le lieu exact, la version linguistique du film si nécessaire, la durée totale du programme et ses éventuelles conditions d'accès. 

## Prolonger le festival par un week-end à Rennes

Si vous venez de plus loin pour plusieurs séances, le [Novotel SPA Rennes Centre Gare](https://www.booking.com/hotel/fr/novotel-rennes-centre-gare.fr.html), avenue Janvier, propose notamment des chambres familiales et des suites avec canapé-lit, à proximité de la gare. Vérifiez le prix et la capacité du logement pour vos dates et la composition de votre famille avant de réserver.

Entre deux projections, retrouvez aussi nos idées de visites dans le [guide de Rennes en famille](https://www.fam-space.fr/destinations/bretagne/ille-et-vilaine/rennes/), notamment les activités de l'Espace des sciences aux Champs Libres.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/maison/ecotravo-a-rennes-metropole-qui-peut-obtenir-jusqu-a-15-000-pour-renover-sa-maison/ | écoTravo à Rennes Métropole: qui peut obtenir jusqu'à 15 000 € pour rénover sa maison? | maison | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/parents-delires-rennes-2026-famille/ | Par’ents Délires 4 à Rennes: une fête gratuite pour toute la famille le 26 août 2026 | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/cuisine/ferme-marine-de-cancale-avec-des-enfants-quelle-visite-choisir-a-la-toussaint-2026/ | Ferme Marine de Cancale avec des enfants: quelle visite choisir à la Toussaint 2026? | cuisine | Cancale, Ille-et-Vilaine, Bretagne
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/manoir-de-l-automobile-a-loheac-en-famille-400-vehicules-vieux-metiers-et-visite-gratuite-avant-10-ans/ | Manoir de l'Automobile à Lohéac en famille: 400 véhicules, vieux métiers et visite gratuite avant 10 ans | activites | Lohéac, Ille-et-Vilaine, Bretagne
- /articles/sorties/grand-aquarium-de-saint-malo-en-famille-requins-bassins-tactiles-et-expedition-nautibus/ | Grand Aquarium de Saint-Malo en famille: requins, bassins tactiles et Expédition Nautibus | sorties | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel | voyages | Cherrueix, Ille-et-Vilaine, Bretagne
- /articles/bons-plans/fougeres-en-famille-a-petit-prix-chateau-coursive-et-balade-gratuite/ | Fougères en famille à petit prix: château, Coursive et balade gratuite | bons-plans | Fougères, Ille-et-Vilaine, Bretagne
- /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | Parc en Folie 2026 à Rennes: tarifs, espace 0-3 ans et infos pratiques en famille | sorties | Bruz, Ille-et-Vilaine, Bretagne
- /articles/evenements/quai-des-bulles-2026-a-saint-malo-en-famille-tarifs-programme-et-conseils/ | Quai des Bulles 2026 à Saint-Malo en famille: tarifs, programme et conseils | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/dinard-en-famille-pendant-3-jours-plages-balades-et-escapade-a-saint-malo/ | Dinard en famille pendant 3 jours: plages, balades et escapade à Saint-Malo | voyages | Dinard, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-en-famille-ou-dormir-pour-profiter-de-la-plage-et-d-intra-muros-a-pied/ | Saint-Malo en famille: où dormir pour profiter de la plage et d'Intra-Muros à pied | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie

### Historique Radar lié

- refresh | /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | 2026-12-05T14:30:52.349Z
- refresh | /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | 2026-12-22T20:23:05.303Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- opportunity | /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | 2026-10-07T09:18:46.414Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z
- refresh | /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | 2026-12-20T06:26:33.313Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
