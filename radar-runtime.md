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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Dans le frontmatter de l'article, `sources` est **une liste d'objets** avec `title` et `url` (et éventuellement `accessedAt` au format YYYY-MM-DD), jamais une liste d'URL seules. Ne pas confondre avec `radarReview.sources` de la phase 3, qui contient uniquement des URL. Aucun H1, tableau Markdown ou section Sources.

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
title: "Métro à Paris avec des enfants: prix des tickets et forfaits en famille"
subtitle: "Tarifs selon l'âge, correspondances, Navigo et Paris Visite: choisissez le bon titre pour chaque voyageur"
summary: "Métro gratuit avant 4 ans, ticket enfant à 1,30 € de 4 à 9 ans en 2026: comparez les tickets, Navigo et Paris Visite selon votre séjour en famille."
slug: transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste
status: published
publishedAt: 2026-08-29T00:00:45+02:00
updatedAt: 2026-11-28T17:27:47.890Z
category: voyages
readingTime: 7
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: voyages|paris|transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste|2026
  keywords:
    - transport Paris avec enfants
    - Paris Visite ou Navigo famille
image:
  src: /images/articles/2026/08/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste.webp
  alt: Quai de la station Stalingrad sur la ligne 2 du métro de Paris
reviewAt: 2027-01-02
sources:
  - title: "Île-de-France Mobilités: Tarifs 2026"
    url: https://www.iledefrance-mobilites.fr/tarifs-titre-de-transport-en-commun-2026
  - title: "Île-de-France Mobilités: Réductions enfants"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/tarifs-reduits/enfants-4-10-ans
  - title: "Île-de-France Mobilités: Voyager en règle"
    url: https://www.iledefrance-mobilites.fr/comment-voyager-en-regle
  - title: "Île-de-France Mobilités: Gratuité avant 4 ans"
    url: https://tzen4.iledefrance-mobilites.fr/gratuite-pour-les-enfants-de-moins-de-4-ans
  - title: "Île-de-France Mobilités: Ticket Métro-Train-RER"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-metro-train-rer
  - title: "Île-de-France Mobilités: Ticket Bus-Tram"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-bus-tram
  - title: "Île-de-France Mobilités: Correspondances"
    url: https://www.iledefrance-mobilites.fr/correspondance-voie-publique
  - title: "Île-de-France Mobilités: Navigo Easy"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-easy
  - title: "Île-de-France Mobilités: Titres sur téléphone et compatibilité"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/chargement-des-titres-sur-mon-telephone/quels-titres-de-transport-charges-sur-telephone
  - title: "Île-de-France Mobilités: Cartes virtuelles"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/valider-avec-son-telephone/choisir-cartes-navigo-iphone-android-montre-connectee
  - title: "Île-de-France Mobilités: Fin des tickets carton"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/titres-unitaires-tarifs-reduits/avenir-tickets-t-et-od-en-carton
  - title: "Île-de-France Mobilités: Navigo Jour"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-jour
  - title: "Île-de-France Mobilités: Navigo Liberté+"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/liberte-plus
  - title: "Île-de-France Mobilités: Éligibilité Liberté+"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/navigo-liberte-plus-sur-telephone/quelles-conditions-navigo-liberte
  - title: "Île-de-France Mobilités: Souscription Liberté+"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/navigo-liberte-plus/comment-souscrire-un-contrat-navigo-liberte-plus
  - title: "Île-de-France Mobilités: Navigo Semaine"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-semaine
  - title: "Île-de-France Mobilités: CGVU Navigo Semaine"
    url: https://www.iledefrance-mobilites.fr/cgvu-forfaits-navigo-mois-navigo-semaine
  - title: "Île-de-France Mobilités: Navigo Découverte"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-decouverte
  - title: "Île-de-France Mobilités: Paris Visite"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-paris-visite
  - title: "Île-de-France Mobilités: Ticket Paris Région Aéroports"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-paris-region-aeroports
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(08)/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/index.md
  targetSha: a135bacb9c5887697a301053946a290f1c9305d4
  targetUrl: /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/
  decision: Choisir les tickets et forfaits réellement les moins coûteux pour chaque membre de la famille selon l'âge, les trajets, les aéroports et les dates du séjour, sans confondre les tarifs 2026 et 2027.
  affiliationPotential: "Conserver l'Hôtel Terminus Lyon via sa fiche Booking.com existante : même établissement et chambres pour quatre personnes corroborés par recherche web et site de l'hôtel ; prix, disponibilité et annulation à vérifier à la réservation. Aucune affiliation naturelle pour les titres de transport."
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: search_potential
    basis: Page visible avec 2517 impressions, 7 clics et une position moyenne de 7.649 sur sept jours; intention de recherche à examiner. Les requêtes visibles ne démontrent pas une perte de classement.
    peakStart: 2026-11-30
    peakEnd: 2026-12-06
    recentStart: 2026-12-08
    recentEnd: 2026-12-14
    peakImpressions: 1760
    recentImpressions: 2517
    commonQueries: 0
    positionDelta: null
    impressionRatio: 1.824
    focusQueries:
      - tarif metro paris enfant
      - tarif ratp enfant 3 ans
      - metro paris enfant
      - tarif enfant
      - metro gratuit enfant
---

## Mission retenue

Actualiser substantiellement le guide « Métro à Paris avec des enfants » : tarifs officiels 2027, budgets comparés et choix du titre adapté à chaque voyageur, sans perdre les conseils pratiques de 2026 encore utiles.

## Pourquoi cette mission

Les deux candidats en `rapidDrop` (Fontfroide et Contes et Rencontres) ont déjà reçu un refresh le 16 décembre ; leurs faibles volumes et leurs signaux `uncertain` ne prouvent pas une perte de classement. Le guide Paris présente 2 517 impressions, 7 clics et une position moyenne de 7,649 sur les sept derniers jours consolidés : c'est un potentiel de recherche, pas une baisse de classement démontrée. Surtout, Île-de-France Mobilités a publié le 9 décembre des tarifs applicables dès le 1er janvier 2027. L'article expose actuellement seulement les montants 2026 et des simulations qui deviendront fausses ; la date limite d'utilisation des anciens tickets carton est déjà passée.

## Décision du lecteur

Permettre aux parents de chiffrer précisément leurs déplacements en 2026 ou 2027, de savoir à quel âge un enfant paie, puis de choisir entre tickets unitaires, Navigo Jour, Navigo Semaine, Navigo Liberté+ lorsqu'il est accessible et Paris Visite, notamment avec un aéroport.

## Faits à traiter

- Distinguer clairement les deux périodes. Dès le 1er janvier 2027 : métro-train-RER 2,60 € / 1,30 € réduit ; bus-tram 2,10 € / 1,05 € ; aéroport 14,90 € / 7,45 € ; Navigo Jour 12,60 € ; Navigo Semaine toutes zones 33,40 €. Paris Visite 1/2/3/5 jours : adulte 31,50/46,70/65,60/80,20 € et enfant 15,80/23,40/32,80/40,10 €. Liberté+ métro 2,10 € / 1,05 € réduit, bus 1,70 € / 0,85 € ; conserver ses critères d'éligibilité.
- Recalculer les seuils de rentabilité, l'exemple deux adultes-deux enfants, les trajets aéroportuaires et la comparaison Paris Visite/Navigo Jour ; ne pas mélanger tarifs d'années différentes. Répondre immédiatement aux recherches « tarif métro enfant » et « enfant 3 ans ».
- Les anciens tickets t+ carton et Origine-Destination ne sont plus utilisables depuis le 15 décembre 2026 ; échange possible jusqu'au 14 janvier 2027 sous conditions, sans remboursement. Le t+ dématérialisé reste valable. Ne pas présenter comme déjà active la future acceptation progressive du ticket métro-train-RER dans les bus à partir de septembre 2027, ni créer une fausse correspondance métro-bus.
- Préserver les détails justes : gratuité avant 4 ans, réduction de 4 à moins de 10 ans, règles de correspondance, validation et supports individuels, contraintes Navigo Liberté+, semaine du lundi au dimanche, Orly/CDG, conseils poussette et liens internes. Ne modifier `updatedAt` que pour la révision réellement substantielle.

## Sources de départ

- Île-de-France Mobilités, grille officielle 2027 publiée le 09/12/2026 : https://www.iledefrance-mobilites.fr/tarifs-titres-de-transport-en-commun
- Île-de-France Mobilités, tarifs 2026 : https://www.iledefrance-mobilites.fr/tarifs-titre-de-transport-en-commun-2026
- Île-de-France Mobilités, fin des tickets carton et échange : https://www.iledefrance-mobilites.fr/aide-et-contacts/revolution-billettiques-titres-modifies/avenir-tickets-t-et-od-en-carton
- Île-de-France Mobilités, évolution des validations annoncée le 10/12/2026 : https://presse.iledefrance-mobilites.fr/ile-de-france-mobilites-facilite-la-vie-des-usagers-avec-des-nouvelles-mesures-billettiques/?lang=fr

## Affiliation

Conserver le lien Booking.com existant de l'Hôtel Terminus Lyon (https://www.booking.com/hotel/fr/hotelterminuslyon.fr.html) : sa fiche indexée est retrouvée malgré le contrôle robot de la consultation directe, à la même adresse (19 boulevard Diderot, Paris 12e). Le site de l'établissement confirme des chambres pour quatre personnes, notamment avec un lit double et deux lits simples : https://hotelterminuslyon.com/fr/room/quadruple-confort-terminus-gare-lyon-hotel-paris. Ne garantir ni disponibilité, ni tarif, ni annulation à une date donnée ; ne pas ajouter de lien de réservation officiel concurrent.

## Continuations internes

- Laisser le détail des conditions et démarches Navigo Liberté+ au guide déjà lié, sans dupliquer sa matière.
- Laisser les comparatifs d'itinéraires avec bagages et poussettes aux guides Orly et CDG déjà liés ; maintenir les autres liens internes utiles sans les développer.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(08)/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/index.md

---
title: "Métro à Paris avec des enfants: prix des tickets et forfaits en famille"
subtitle: "Tarifs selon l'âge, correspondances, Navigo et Paris Visite: choisissez le bon titre pour chaque voyageur"
summary: "Métro gratuit avant 4 ans, ticket enfant à 1,30 € de 4 à 9 ans en 2026: comparez les tickets, Navigo et Paris Visite selon votre séjour en famille."
slug: transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste
status: published
publishedAt: 2026-08-29T00:00:45+02:00
updatedAt: 2026-11-28T17:27:47.890Z
category: voyages
readingTime: 7
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: voyages|paris|transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste|2026
  keywords:
    - transport Paris avec enfants
    - Paris Visite ou Navigo famille
image:
  src: /images/articles/2026/08/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste.webp
  alt: Quai de la station Stalingrad sur la ligne 2 du métro de Paris
reviewAt: 2027-01-02
sources:
  - title: "Île-de-France Mobilités: Tarifs 2026"
    url: https://www.iledefrance-mobilites.fr/tarifs-titre-de-transport-en-commun-2026
  - title: "Île-de-France Mobilités: Réductions enfants"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/tarifs-reduits/enfants-4-10-ans
  - title: "Île-de-France Mobilités: Voyager en règle"
    url: https://www.iledefrance-mobilites.fr/comment-voyager-en-regle
  - title: "Île-de-France Mobilités: Gratuité avant 4 ans"
    url: https://tzen4.iledefrance-mobilites.fr/gratuite-pour-les-enfants-de-moins-de-4-ans
  - title: "Île-de-France Mobilités: Ticket Métro-Train-RER"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-metro-train-rer
  - title: "Île-de-France Mobilités: Ticket Bus-Tram"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-bus-tram
  - title: "Île-de-France Mobilités: Correspondances"
    url: https://www.iledefrance-mobilites.fr/correspondance-voie-publique
  - title: "Île-de-France Mobilités: Navigo Easy"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-easy
  - title: "Île-de-France Mobilités: Titres sur téléphone et compatibilité"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/chargement-des-titres-sur-mon-telephone/quels-titres-de-transport-charges-sur-telephone
  - title: "Île-de-France Mobilités: Cartes virtuelles"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/valider-avec-son-telephone/choisir-cartes-navigo-iphone-android-montre-connectee
  - title: "Île-de-France Mobilités: Fin des tickets carton"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/titres-unitaires-tarifs-reduits/avenir-tickets-t-et-od-en-carton
  - title: "Île-de-France Mobilités: Navigo Jour"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-jour
  - title: "Île-de-France Mobilités: Navigo Liberté+"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/liberte-plus
  - title: "Île-de-France Mobilités: Éligibilité Liberté+"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/navigo-liberte-plus-sur-telephone/quelles-conditions-navigo-liberte
  - title: "Île-de-France Mobilités: Souscription Liberté+"
    url: https://www.iledefrance-mobilites.fr/aide-et-contacts/navigo-liberte-plus/comment-souscrire-un-contrat-navigo-liberte-plus
  - title: "Île-de-France Mobilités: Navigo Semaine"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-semaine
  - title: "Île-de-France Mobilités: CGVU Navigo Semaine"
    url: https://www.iledefrance-mobilites.fr/cgvu-forfaits-navigo-mois-navigo-semaine
  - title: "Île-de-France Mobilités: Navigo Découverte"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-decouverte
  - title: "Île-de-France Mobilités: Paris Visite"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-paris-visite
  - title: "Île-de-France Mobilités: Ticket Paris Région Aéroports"
    url: https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-paris-region-aeroports
affiliate:
  enabled: true
  type: travel
  destination: Paris
---

<!-- article-image-credit -->
*Photo: [최광모](https://commons.wikimedia.org/wiki/File:Paris_Metro_-_Ligne_2_-_station_Stalingrad_platform.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En 2026, **le métro parisien est gratuit pour les moins de 4 ans et coûte 1,30 € par trajet pour les enfants de 4 à 9 ans inclus**. Dès 10 ans, le prix ordinaire est de 2,55 €, sauf si l'enfant bénéficie d'un autre droit à réduction. Pour un séjour en famille, comparez les titres séparément pour chaque voyageur.

## Combien coûte chaque déplacement selon l'âge ?

Voici les [tarifs officiels 2026 d'Île-de-France Mobilités](https://www.iledefrance-mobilites.fr/tarifs-titre-de-transport-en-commun-2026), pour les trajets ordinaires et les principales liaisons ferroviaires aéroportuaires:

- Moins de 4 ans: gratuit, sans titre de transport, sauf sur Filéo.
- De 4 à moins de 10 ans: 1,30 € en métro, train ou RER; 1,05 € en bus ou tram; 7 € avec le ticket Paris Région Aéroports.
- À partir de 10 ans: respectivement 2,55 €, 2,05 € et 14 €, en l'absence d'un autre droit à réduction.

Gardez de quoi justifier l'âge des enfants bénéficiant du tarif réduit. Avec un bébé dans les bras, vous pouvez franchir les portiques avec lui; avec une poussette, demandez à un agent d'ouvrir le passage adapté. Les règles de gratuité et de contrôle sont précisées sur la page [Comment voyager en règle ?](https://www.iledefrance-mobilites.fr/comment-voyager-en-regle).

## Quand faut-il utiliser un deuxième ticket ?

Le [Ticket Métro-Train-RER](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-metro-train-rer) couvre les trajets franciliens hors gares aéroportuaires, y compris les TER et Intercités sur les parcours autorisés, mais pas les TGV. Il permet de changer de métro ou de passer au RER et au train pendant les deux heures suivant la première validation, sans quitter le réseau. Certaines correspondances à pied, signalées par l'opérateur, font exception à la règle de sortie. Consultez la [liste des cheminements autorisés](https://www.iledefrance-mobilites.fr/correspondance-voie-publique) avant de ressortir d'une gare.

Le [Ticket Bus-Tram](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-bus-tram) est distinct: les correspondances entre bus, tram et câble C1 sont possibles pendant 90 minutes, mais pas un aller-retour ou une interruption sur une même ligne. Avec des tickets unitaires, passer du métro au bus nécessite donc normalement deux titres. Le funiculaire de Montmartre utilise un Ticket Métro-Train-RER sans correspondance.

## Acheter les tickets pour plusieurs enfants

Le [passe Navigo Easy](https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-easy) coûte 2 €. Il est rechargeable au guichet, sur automate ou depuis un smartphone compatible. Chaque voyageur payant doit avoir son propre titre et, avec les passes physiques, sa propre carte.

Les tickets au tarif normal et ceux au tarif réduit ne peuvent pas être stockés ensemble sur une même carte. Il en va également des tickets Métro-Train-RER et Paris Région Aéroports. Prévoyez des supports distincts si vous devez conserver ces deux derniers types de tickets simultanément.

Sur iPhone et sur Android avec les services Google, il est possible de créer une carte virtuelle distincte pour chaque voyageur et de la sélectionner avant chaque validation. Il faut pouvoir présenter tous les titres au contrôle et effectuer correctement chaque validation, y compris les correspondances et les sorties qui l'exigent. Pour une famille qui préfère éviter ces manipulations aux portiques, des passes Easy séparés restent pratiques. Consultez les [instructions officielles pour les cartes virtuelles](https://www.iledefrance-mobilites.fr/aide-et-contacts/valider-avec-son-telephone/choisir-cartes-navigo-iphone-android-montre-connectee).

Il vous reste des tickets en carton ? Ils ne sont déjà plus acceptés dans les bus et les trams. Les anciens t+ restent utilisables dans le métro jusqu'au 14 décembre 2026 inclus, et les anciens billets Origine-Destination sur leur parcours autorisé jusqu'à cette même date. Jusqu'au 14 janvier 2027, vous pouvez les échanger en guichet RATP ou SNCF, à raison de cinq par jour au maximum, sur un passe Easy acheté au préalable. Pas de remboursement. Les t+ dématérialisés, eux, n'expirent pas à cette date. Voir les [modalités d'échange](https://www.iledefrance-mobilites.fr/aide-et-contacts/titres-unitaires-tarifs-reduits/avenir-tickets-t-et-od-en-carton).

## Tickets à l'unité ou Navigo Jour: calculez pour chaque personne

Le [Navigo Jour](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-jour) coûte 12,30 € par personne, sans tarif enfant spécifique. Il permet de se déplacer librement sur les réseaux ordinaires des zones 1 à 5 pendant une journée, hors dessertes aéroportuaires concernées. Pour une journée uniquement en métro:

- Adulte: quatre trajets distincts coûtent 10,20 €. À cinq trajets (12,75 €), le forfait devient moins cher.
- Enfant de 4 à 9 ans: quatre trajets coûtent 5,20 €. Il faut atteindre dix trajets distincts (13 €) pour que le forfait soit moins cher.

Une famille de deux adultes et deux enfants de 6 et 9 ans faisant quatre trajets chacun dépense ainsi 30,80 € en tickets, hors achat des supports. Quatre Navigo Jour reviendraient à 49,20 €. Avec un programme très mobile, vous pouvez aussi prendre un forfait uniquement pour les adultes et conserver les tickets réduits pour les enfants.

## Navigo Liberté+: surtout pour les Franciliens

Le service [Navigo Liberté+](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/liberte-plus) facture les déplacements réellement effectués le mois suivant: 2,04 € en métro, train ou RER et 1,64 € en bus ou tram. Pour les bénéficiaires du tarif réduit sur passe, comptez 1,02 € et 0,82 €. Le tarif réduit Liberté+ n'est pas proposé sur téléphone. Les déplacements ordinaires sont plafonnés à 12,30 € par jour, les trajets aéroportuaires étant facturés séparément.

Quatre trajets ordinaires en métro coûtent ainsi 8,16 € au lieu de 10,20 € en tickets classiques; six coûtent 12,24 €, sans devoir acheter d'avance un forfait illimité.

Cette formule nécessite un contrat, un RIB et une souscription avant le voyage. Elle est réservée aux personnes qui habitent ou travaillent en Île-de-France. Si vous résidez hors de la région mais y travaillez, la souscription sur passe en agence est possible avec un justificatif de l'employeur; la formule sur téléphone n'est pas accessible aux non-résidents. Un touriste non éligible doit choisir un autre titre.

Pour la souscription, les tarifs enfants et le choix du support, consultez notre guide [Navigo Liberté+ en famille](/articles/bons-plans/navigo-liberte-en-famille-en-2026-tarif-enfant-passe-ou-telephone/).

## Navigo Semaine ou Paris Visite pour plusieurs jours ?

Le [Navigo Semaine](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-navigo-semaine) toutes zones coûte 32,40 €. Sa validité va du lundi au dimanche: ce ne sont pas sept jours glissants. Vous pouvez l'acheter à partir du vendredi précédent jusqu'au jeudi de la semaine choisie inclus. Dès le vendredi, l'achat concerne la semaine suivante. Un séjour du lundi au vendredi convient donc bien à ce forfait; un séjour du vendredi au mardi couvre deux semaines.

En toutes zones, il inclut Orly par la ligne 14 et CDG par le RER B, mais pas Orlyval. Les visiteurs peuvent le charger sur téléphone compatible ou sur un [passe Navigo Découverte](https://www.iledefrance-mobilites.fr/titres-et-tarifs/supports/passe-navigo-decouverte), à 5 €, nominatif et accompagné d'une photo.

Le [forfait Paris Visite](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/forfait-paris-visite) couvre les zones 1 à 5, aéroports et Orlyval compris, pendant 1, 2, 3 ou 5 jours consécutifs. En 2026, les tarifs adultes sont de 30,60 €, 45,40 €, 63,80 € et 78 € respectivement. Les enfants de 4 à 9 ans paient la moitié, soit 15,30 €, 22,70 €, 31,90 € ou 39 €. Le forfait n'est pas valable sur Filéo. Il couvre les jours calendaires choisis, de minuit le premier jour à minuit à la fin du dernier jour, et non des périodes de 24 heures à partir de la première validation. Il se charge sur smartphone ou Navigo Easy avec le nom du titulaire et n'est ni échangeable ni remboursable. Il donne également accès à certains avantages culturels et commerciaux.

Paris Visite peut être pertinent si vous combinez aéroports, Versailles ou Disneyland Paris, et que votre séjour chevauche deux semaines. Sans aéroport, quelques trajets ordinaires reviennent souvent moins cher avec des tickets. Pour le budget des activités elles-mêmes, consultez nos guides [Disneyland Paris en famille](/articles/voyages/disneyland-paris-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/) et [Cité des sciences en famille](/articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/).

## Arrivée à Orly ou Charles-de-Gaulle: comptez les liaisons séparément

Le [Ticket Paris Région Aéroports](https://www.iledefrance-mobilites.fr/titres-et-tarifs/detail/ticket-paris-region-aeroports) dessert Orly via la ligne 14 ou Orlyval, et CDG via le RER B. Pour un adulte, l'aller-retour représente 28 €. Les trajets aéroportuaires concernés avec Liberté+ restent facturés à part, en dehors du plafond quotidien.

Exemple pour deux jours avec un aller-retour aéroport en métro ou RER: deux Navigo Jour et les deux tickets aéroport coûtent 52,60 € par adulte, contre 45,40 € pour Paris Visite deux jours. Dans ce scénario, Paris Visite économise 7,20 € par adulte, à condition de faire suffisamment de trajets urbains pour justifier les deux Navigo Jour dans la comparaison.

Pour comparer les itinéraires et les alternatives avec poussette et valises, retrouvez nos guides [rejoindre Orly en famille](/articles/voyages/aeroport-d-orly-avec-des-enfants-metro-14-orlyval-ou-taxi/) et [rejoindre Roissy-CDG en famille](/articles/voyages/rejoindre-l-aeroport-paris-cdg-en-famille-rer-b-bus-9517-ou-taxi/).

## Où dormir pour limiter les déplacements ?

Si vous arrivez en train à Gare de Lyon, dormir près de la gare facilite les déplacements en métro et RER et évite un premier trajet chargé de bagages. L'[Hôtel Terminus Lyon](https://www.booking.com/hotel/fr/hotelterminuslyon.fr.html), en face de la gare, propose notamment une chambre familiale avec un grand lit double et deux lits simples. Vérifiez le prix et la disponibilité pour les dates et la composition de votre famille.

Si l'heure d'arrivée ou de départ ne coïncide pas avec celle de votre hébergement, consultez notre guide des [consignes à bagages à Paris](/articles/vie-pratique/consigne-a-bagages-a-paris-en-famille-gare-ou-depot-en-ville/) pour éviter de transporter toutes vos affaires pendant les visites.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/activites/atelier-couture-gratuit-a-paris-le-28-novembre-2026-creer-en-famille-des-8-ans/ | Atelier couture gratuit à Paris le 28 novembre 2026: dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/activites/atelier-laine-cardee-de-noel-a-paris-le-2-decembre-2026-creer-ses-decorations-des-7-ans/ | Atelier laine cardée de Noël à Paris le 2 décembre 2026: décorations dès 7 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | Soirée jeux gratuite à Paris le 21 novembre 2026: jeux vidéo et jeux de société en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | Atelier Calder à Paris le 14 novembre 2026: fabriquer un mobile dès 5 ans | activites | Paris, Paris, Île-de-France
- /articles/voyages/bar-sur-aube-en-famille-un-week-end-entre-patrimoine-riviere-et-piscine/ | Bar-sur-Aube en famille: un week-end entre patrimoine, rivière et piscine | voyages | Bar-sur-Aube, Aube, Grand Est
- /articles/voyages/tours-de-la-rochelle-en-famille-de-la-chaine-a-la-lanterne/ | Tours de La Rochelle en famille: de la Chaîne à la Lanterne | voyages | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/voyages/zoo-de-thoiry-en-famille-safari-parc-a-pied-et-conseils-de-visite/ | Zoo de Thoiry en famille: safari, parc à pied et conseils de visite | voyages | Thoiry, Yvelines, Île-de-France
- /articles/voyages/zoo-d-amneville-en-famille-en-hiver-preparer-sa-visite/ | Zoo d’Amnéville en famille en hiver: préparer sa visite | voyages | Amnéville, Moselle, Grand Est

### Historique Radar lié

- opportunity | /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | 2026-11-05T16:36:05.180Z
- opportunity | /articles/activites/atelier-couture-gratuit-a-paris-le-28-novembre-2026-creer-en-famille-des-8-ans/ | 2026-11-05T04:36:26.347Z
- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-laine-cardee-de-noel-a-paris-le-2-decembre-2026-creer-ses-decorations-des-7-ans/ | 2026-11-04T18:34:22.540Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- refresh | /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | 2026-12-12T10:31:03.961Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
