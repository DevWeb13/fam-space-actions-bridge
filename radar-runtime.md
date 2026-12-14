# Radar Fam Space - Phase 2/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 2/3

Tu es journaliste web et responsable du parcours lecteur. Le candidat validé de phase 1 est fourni intégralement plus bas. Pour un refresh, l'article source exact est fourni intégralement plus bas.

Un refresh utilise l'ancien article comme référence interne, mais le résultat doit se lire comme un article actuel et autonome. Toute information encore vraie et utile doit rester, notamment prix décisionnels, durées, réservation, âge/taille, accessibilité, accès, contraintes, services bébé/enfants, repas et autres détails pratiques; une information fausse, périmée ou réellement redondante peut être retirée.

Suis le diagnostic éditorial du brief:
- `rank_loss`: réponds mieux aux intentions réellement en recul;
- `coverage_loss`: améliore la couverture utile sans présenter cela comme une perte de ranking;
- `uncertain`: applique uniquement la raison éditoriale indépendante vérifiée;
- `needs_query_check`: les recherches Google n'ont pas été diagnostiquées; applique uniquement la lacune éditoriale indépendante vérifiée, sans présenter la baisse d'impressions comme une perte de classement;
- opportunity: construis l'article autour de la décision choisie en phase 1. Le titre, le sous-titre et le résumé de phase 1 sont des formulations de travail: réévalue-les à partir de l'article final au lieu de reprendre mécaniquement la formulation de la décision.

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

Sélectionne l'information au lieu de l'épuiser. Une information importante doit normalement apparaître une seule fois: l'introduction, les sections et la fin ne doivent pas redire la même chose. Une conclusion n'est pas obligatoire si elle ne fait que résumer. La structure doit découler du sujet et il n'existe aucun objectif de longueur; arrête-toi lorsque le sujet est traité complètement, sans remplissage.

Applique directement les règles partenaires ci-dessous.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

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
  src: /images/articles/2026/11/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger.webp
  alt: Vue panoramique de Bergerac depuis les hauteurs de Monbazillac, en Dordogne
sources:
  - title: "Communauté d'agglomération bergeracoise: réseau parentalité"
    url: https://la-cab.fr/parentalite/
  - title: "Communauté d'agglomération bergeracoise: petite enfance"
    url: https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue

Actualiser le guide des accueils parents-enfants de Bergerac: corriger en priorité l'adresse de Pitchouns et Grands et distinguer ses deux formes d'itinérance, sans supprimer les informations encore valables des trois structures déjà présentées.

## Pourquoi cette mission

Le snapshot GSC consolidé au 11 décembre montre 25 impressions du 28 au 30 novembre puis aucune du 9 au 11 décembre, avec signal « uncertain » et aucune requête comparable diagnostiquée. Ce n'est pas une preuve de perte de classement. En revanche, une erreur pratique indépendante est documentée: l'article envoie la famille à la Petite Maison Jean Moulin, rue des Frères Prêcheurs, alors que le **site actuel de Pitchouns et Grands** indique boulevard Beausoleil en face d'Avia. Le conseil municipal de Bergerac du 2 avril 2026 mentionne explicitement des locaux de l'association boulevard Beausoleil. Deux sources de la CAB continuent à afficher l'ancienne adresse: il faut signaler cette contradiction et ne pas envoyer aveuglément une famille à l'ancien local. Par ailleurs l'article omet le « café des enfants itinérant » gratuit dans les espaces publics de Bergerac, qui est différent de l'Escargot des Pitchouns dans les communes.

## Décision du lecteur

Pouvoir choisir entre le café associatif (0–12 ans), ses animations mobiles en extérieur à Bergerac, l'Escargot des Pitchouns itinérant (0–6 ans) et le LAEP Les Petits Cailloux (0–3 ans révolus), avec des consignes fiables pour savoir où et quand venir et qui contacter.

## Faits à traiter

- **Adresse critique de Pitchouns et Grands:** ancienne adresse indiquée dans l'article et sur la CAB, Petite Maison Jean Moulin rue des Frères Prêcheurs; adresse désormais publiée sur le site propre de l'association: boulevard Beausoleil (en face d'Avia). Le compte-rendu officiel du conseil municipal du 2 avril 2026 confirme les locaux boulevard Beausoleil. Des annuaires récents précisent 27 boulevard Beausoleil, mais faire confirmer par l'association le numéro exact, le point d'entrée et les horaires avant de l'affirmer comme lieu d'accueil inconditionnellement ouvert; aucun déplacement non vérifié. Réconcilier aussi l'éventuel maintien ponctuel d'activités à Jean Moulin, non établi à ce stade.
- **Téléphone vérifié de l'association:** 06 29 86 76 80, confirmé par son site et son Linktree; adresse courriel pitchounsetgrands@hotmail.com. Une page CAB petite enfance affiche pour Pitchouns et Grands le 06 28 62 22 90, lequel correspond également aux Petits Cailloux: ne pas le recommander pour contacter Pitchouns et Grands.
- **Café principal:** conserver accueil 0–12 ans, adhésion 1 €/semaine, 2 €/mois ou 10 €/an, ateliers, horaires indicatifs lundi et mardi matin, mercredi/samedi matin et après-midi, dimanche matin; les faire confirmer auprès de l'association compte tenu du changement de lieu. Préserver la distinction entre adhésion au café et accueils mobiles gratuits.
- **Deux itinérances différentes:** (a) café des enfants itinérant gratuit et sans inscription dans les espaces publics de Bergerac, notamment parc Jean-Jaurès, Petit Clairat et secteur Restos du Cœur selon la CAB, horaires et points précis soumis à programmation; (b) « L'escargot des Pitchouns » 0–6 ans dans les communes/ALSH de La Force lundi, Sigoulès-et-Flaugeac mardi, Cours-de-Pile jeudi, Prigonrieux vendredi, 10 h–11 h en période scolaire selon la CAB, gratuit et sans inscription; certains vendredis aire d'accueil. Ne pas promettre un programme fixe non vérifié.
- **Les Petits Cailloux:** préserver 13 boulevard Jean Moulin, 0–3 ans révolus, mardi/jeudi/vendredi 9 h–12 h, participation 0,20 € et téléphone 06 28 62 22 90; ces données figurent toujours sur la page officielle de l'agglomération. Accueil anonyme avec adulte accompagnant, non garderie.
- **Conseil aux familles:** rappeler que les accompagnants restent présents et qu'aucun de ces lieux n'est un mode de garde. Conserver le lien pertinent vers le guide LAEP général et le renvoi aux crèches et au LAPS de l'agglomération; ne pas diluer l'article en un annuaire de services. Préserver les tarifs et les âges, pas de simple modification de date ni d'updatedAt sans correction substantielle.

## Sources de départ

- Association Pitchouns et Grands, page contact actuelle: https://pitchounsetgrands.wordpress.com/contact/
- Association Pitchouns et Grands, annuaire des liens et contact: https://linktr.ee/pitchounsetgrands
- Ville de Bergerac, séance du conseil municipal du 2 avril 2026, décision L20260029 (locaux boulevard Beausoleil): https://www.bergerac.fr/wp-content/uploads/2026/04/GPV-2-avril-ok.pdf
- Communauté d'agglomération bergeracoise, parentalité: https://la-cab.fr/parentalite/
- Communauté d'agglomération bergeracoise, petite enfance et Les Petits Cailloux: https://la-cab.fr/de-0-a-6-ans-creches-et-relais-assistants-maternels-ram/
- Association Pitchouns et Grands, présentation de l'Escargot: https://pitchounsetgrands.wordpress.com/espace-enfants-parents-itinerants/

## Affiliation

Aucune: trois structures et leurs permanences sont des services de proximité parentalité, gratuits ou à coût symbolique. Aucune réservation d'hébergement ni billetterie pertinente.

## Continuations internes

- Préserver le lien vers le guide Fam Space des LAEP pour expliquer leur fonctionnement, sans en refaire une description complète.
- Laisser au service petite enfance de la CAB les démarches de garde, crèches, LAPS et préinscription; ne conserver ici qu'une orientation courte.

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
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/parentalite/la-maison-des-petits-pas-a-troyes-un-lieu-pour-souffler-avec-son-jeune-enfant/ | La Maison des Petits Pas à Troyes: un lieu pour souffler avec son jeune enfant | parentalite | Troyes, Aube, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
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
- /articles/parentalite/trouver-un-mode-de-garde-dans-le-finistere-les-demarches-et-les-bons-contacts/ | Trouver un mode de garde dans le Finistère: les démarches et les bons contacts | parentalite | Finistère, Bretagne
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
