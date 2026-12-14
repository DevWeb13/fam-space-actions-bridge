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
title: "Parents et jeunes enfants à Bergerac: où jouer et échanger ensemble?"
subtitle: "Café des enfants, accueil itinérant ou lieu d'écoute: comment choisir dans le Bergeracois"
summary: "Café des enfants, accueils itinérants et LAEP à Bergerac et aux alentours: adresses, âges, tarifs et contacts pour préparer une première visite."
slug: parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger
status: published
publishedAt: 2026-11-23T10:04:54+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: Bergerac
  department: Dordogne
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|bergerac|parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger|2026
  keywords:
    - lieu accueil parents enfants Bergerac
    - Pitchouns et Grands Bergerac
    - Les Petits Cailloux Bergerac
    - Escargot des Pitchouns
image:
  src: /images/articles/2026/11/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger.webp
  alt: Vue panoramique de Bergerac depuis les hauteurs de Monbazillac, en Dordogne
sources:
  - title: "Communauté d'agglomération bergeracoise: réseau parentalité"
    url: https://la-cab.fr/parentalite/
  - title: "Communauté d'agglomération bergeracoise: petite enfance"
    url: https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/
  - title: "Pitchouns et Grands: coordonnées de l'association"
    url: https://pitchounsetgrands.wordpress.com/contact/
  - title: "Pitchouns et Grands: accueil itinérant"
    url: https://pitchounsetgrands.wordpress.com/espace-enfants-parents-itinerants/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(11)/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/index.md
  targetSha: d1d76ff55230e895cbc299845286979fb65719db
  targetUrl: /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/
  decision: Choisir un accueil réellement adapté à l'âge de l'enfant et au lieu de résidence, distinguer café associatif, accueil itinérant et LAEP, connaître le coût et joindre le bon organisateur à la bonne adresse avant de se déplacer.
  affiliationPotential: "Aucune affiliation naturelle: accueil parentalité, espaces gratuits ou à participation symbolique; ne pas ajouter d'hôtel ni de réservation commerciale."
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: uncertain
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-28
    peakEnd: 2026-11-30
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 25
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - en famille à bergerac
      - centre social jean moulin bergerac
      - creche bergerac
---

À Bergerac et dans les communes voisines, plusieurs accueils permettent de jouer avec son enfant et de rencontrer d'autres familles. Le café associatif convient aussi aux enfants scolarisés, tandis que les accueils itinérants et Les Petits Cailloux proposent des rencontres de proximité. Dans chaque cas, l'adulte reste avec l'enfant.

## Pitchouns et Grands: le café des enfants à Bergerac

Le café accueille les enfants de **0 à 12 ans** avec leur accompagnant. Selon le programme, on y trouve des activités musicales, de motricité, de lecture et de création.

**Adresse à vérifier avant de partir:** le [site de l'association](https://pitchounsetgrands.wordpress.com/contact/) indique boulevard Beausoleil, face à la station Avia, à Bergerac. L'agglomération mentionne encore la Petite Maison Jean Moulin, rue des Frères Prêcheurs. Demandez à l'association de confirmer le lieu exact de votre séance.

La [page petite enfance de l'agglomération](https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/) indique une adhésion de **1 € par semaine, 2 € par mois ou 10 € par an** et les horaires suivants, à confirmer compte tenu de la différence d'adresse:

- Lundi, mardi et dimanche: 9 h à 12 h.
- Mercredi et samedi: 9 h à 12 h et 15 h 30 à 18 h.

Contact de l'association: **06 29 86 76 80**, pitchounsetgrands@hotmail.com. Ce numéro figure sur son propre site.

## Le café itinérant: jouer dehors dans Bergerac

La même association propose également des animations gratuites et sans inscription dans les espaces publics de la ville. Le [réseau parentalité du Bergeracois](https://la-cab.fr/parentalite/) cite notamment le parc Jean-Jaurès, le Petit Clairat et le secteur des Restos du Cœur. Demandez le programme, le lieu précis et les âges accueillis pour la prochaine séance avant de vous déplacer.

## L'Escargot des Pitchouns: des rencontres près de chez soi

Cet [accueil enfants-parents itinérant](https://pitchounsetgrands.wordpress.com/espace-enfants-parents-itinerants/) s'adresse aux enfants de **0 à 6 ans** accompagnés d'un adulte. Il permet de rencontrer d'autres familles sans rejoindre le centre de Bergerac.

L'agglomération annonce des séances gratuites et sans inscription, de 10 h à 11 h pendant les périodes scolaires:

- Lundi à La Force.
- Mardi à Sigoulès-et-Flaugeac.
- Jeudi à Cours-de-Pile.
- Vendredi à Prigonrieux.
- Certains vendredis sur l'aire d'accueil des gens du voyage.

Confirmez auprès de Pitchouns et Grands le calendrier et l'adresse de la séance, notamment autour des vacances scolaires.

## Les Petits Cailloux: un espace de jeu et d'écoute pour les tout-petits

Ce lieu d'accueil enfants-parents (LAEP) reçoit anonymement les enfants de **0 à 3 ans révolus**, accompagnés d'un parent, d'un grand-parent ou d'une assistante maternelle. Les enfants peuvent jouer, notamment avec des jeux de construction ou des livres, tandis que les adultes échangent avec les accueillants.

L'agglomération indique les renseignements suivants:

- Adresse: 13 boulevard Jean Moulin, 24100 Bergerac.
- Horaires: mardi, jeudi et vendredi de 9 h à 12 h.
- Participation: 0,20 € par accueil.
- Contact: 06 28 62 22 90, lespetitscailloux.bergerac@gmail.com.

Vérifiez les éventuelles fermetures avant votre première visite. Notre [guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/) explique le fonctionnement de ces espaces.

## Et si vous avez besoin d'un mode de garde?

Ces accueils ne remplacent pas une garderie. Pour confier votre enfant à des professionnels, consultez plutôt les crèches et le lieu d'accueil ponctuel et solidaire (LAPS) présentés par le [service petite enfance de l'agglomération](https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(11)/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/index.md

---
title: "Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger"
subtitle: "Café des enfants, accueil itinérant ou lieu d'écoute: comment choisir dans le Bergeracois"
summary: À Bergerac et dans les communes voisines, découvrez trois lieux parents-enfants, leurs âges d'accueil, tarifs et horaires indicatifs pour choisir une première visite.
slug: parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger
status: published
publishedAt: 2026-11-23T10:04:54+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: Bergerac
  department: Dordogne
  region: Nouvelle-Aquitaine
topic:
  key: parentalite|bergerac|parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger|2026
  keywords:
    - lieu accueil parents enfants Bergerac
    - Pitchouns et Grands Bergerac
    - Les Petits Cailloux Bergerac
    - Escargot des Pitchouns
image:
  src: "/images/articles/2026/11/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger.webp"
  alt: "Vue panoramique de Bergerac depuis les hauteurs de Monbazillac, en Dordogne"
sources:
  - title: "Communauté d'agglomération bergeracoise: réseau parentalité"
    url: https://la-cab.fr/parentalite/
  - title: "Communauté d'agglomération bergeracoise: petite enfance"
    url: https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/
---

À Bergerac et dans les communes voisines, des lieux accueillent les enfants pour jouer et les adultes pour échanger avec d'autres familles. **L'enfant vient avec un accompagnant qui reste sur place**: ce ne sont pas des garderies. Voici trois possibilités, selon son âge et l'ambiance recherchée.

## Pitchouns et Grands: un café des enfants à Bergerac

Le café des enfants et des parents **Pitchouns et Grands** accueille les **0 à 12 ans** avec un adulte. On peut venir pour jouer, rencontrer d'autres parents ou participer, selon le programme, à des ateliers de musique, de motricité, de lecture ou d'activités manuelles.

**Adresse:** Petite Maison de Jean Moulin, rue des Frères Prêcheurs, 24100 Bergerac.

La [page petite enfance de l'agglomération](https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/) annonce une adhésion de **1 € par semaine, 2 € par mois ou 10 € par an** et les créneaux suivants:

- Lundi et mardi: 9 h à 12 h.
- Mercredi et samedi: 9 h à 12 h et 15 h 30 à 18 h.
- Dimanche: 9 h à 12 h.

Le [réseau parentalité du Bergeracois](https://la-cab.fr/parentalite/) indique le **06 29 86 76 80** pour contacter l'association. Une autre page de l'agglomération affiche un numéro différent: privilégiez ce contact du réseau parentalité et confirmez les horaires avant de venir.

**Pour qui ?** Les familles qui souhaitent un lieu convivial, avec des activités variées, y compris pour un enfant déjà scolarisé.

## L'escargot des Pitchouns: des rencontres dans les communes voisines

Cette formule itinérante de Pitchouns et Grands s'adresse aux **0 à 6 ans accompagnés d'un adulte**. Elle propose un espace de jeux et de rencontres sans déplacement jusqu'au centre de Bergerac.

Le [réseau parentalité de l'agglomération](https://la-cab.fr/parentalite/) annonce des accueils **en période scolaire, de 10 h à 11 h**:

- Lundi à La Force.
- Mardi à Sigoulès-et-Flaugeac.
- Jeudi à Cours-de-Pile.
- Vendredi à Prigonrieux.
- Certains vendredis sur l'aire d'accueil des gens du voyage, selon le programme.

**L'accueil est gratuit et sans inscription.** Les adresses précises des rendez-vous ne figurent pas dans ce calendrier. Contactez l'association avant de vous déplacer, surtout pendant les vacances scolaires.

**Pour qui ?** Les familles qui préfèrent un accueil de proximité, court et sans adhésion.

## Les Petits Cailloux: un lieu de jeu et de parole pour les tout-petits

Le lieu d'accueil enfants-parents (LAEP) **Les Petits Cailloux** reçoit les **enfants de 0 à 3 ans révolus**, accompagnés d'un parent, d'un grand-parent ou d'une assistante maternelle. L'accueil est anonyme. Les enfants disposent de jeux adaptés à leur âge et les adultes peuvent échanger avec des accueillants sensibilisés à la petite enfance.

**Adresse:** 13 boulevard Jean Moulin, 24100 Bergerac.

La [présentation officielle de l'agglomération](https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/) indique:

- **Horaires:** mardi, jeudi et vendredi, de 9 h à 12 h.
- **Participation:** 0,20 € par accueil.
- **Contact:** 06 28 62 22 90, lespetitscailloux.bergerac@gmail.com.

Ces informations sont celles publiées par l'agglomération, et non une confirmation d'ouverture en temps réel. Vérifiez les éventuelles fermetures avant une première visite.

**Pour qui ?** Les familles avec un tout-petit qui recherchent du jeu libre et un espace d'écoute.

Pour préparer cette première rencontre, notre [guide des lieux d'accueil enfants-parents (LAEP)](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/) explique leur fonctionnement.

## Et si vous avez besoin d'un mode de garde ?

Dans ces trois lieux, **l'adulte reste avec l'enfant**. Si vous cherchez à le confier temporairement à des professionnels, consultez plutôt les solutions présentées par le [service petite enfance de la Communauté d'agglomération bergeracoise](https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/), notamment les crèches et le LAPS (lieu d'accueil ponctuel et solidaire).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/parentalite/la-maison-des-petits-pas-a-troyes-un-lieu-pour-souffler-avec-son-jeune-enfant/ | La Maison des Petits Pas à Troyes: un lieu pour souffler avec son jeune enfant | parentalite | Troyes, Aube, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/maison/fissures-et-secheresse-en-dordogne-proteger-sa-maison-et-demander-l-aide-argile/ | Fissures et sécheresse en Dordogne: protéger sa maison et demander l’aide argile | maison | Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/vie-pratique/perigueux-en-famille-ou-se-garer-pour-visiter-le-centre/ | Périgueux en famille: où se garer pour visiter le centre ? | vie-pratique | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/activites/chateau-de-biron-avec-des-enfants-tarifs-et-conseils-pour-la-visite/ | Château de Biron avec des enfants: tarifs et conseils pour la visite | activites | Biron, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-castelnaud-avec-des-enfants-est-ce-une-bonne-sortie-selon-leur-age/ | Château de Castelnaud avec des enfants: est-ce une bonne sortie selon leur âge? | sorties | Castelnaud-la-Chapelle, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/trouver-un-mode-de-garde-dans-le-finistere-les-demarches-et-les-bons-contacts/ | Trouver un mode de garde dans le Finistère: les démarches et les bons contacts | parentalite | Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
