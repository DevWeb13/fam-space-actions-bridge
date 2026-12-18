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
title: "Musée de l’Illusion à Lille: une visite à partager en famille"
subtitle: Perspectives, reflets et sensations, le temps d’une étape près des gares
summary: Trois expériences à partager, les tarifs familiaux et les repères pratiques pour intégrer le Musée de l’Illusion dans une journée à Lille.
slug: musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille
status: published
publishedAt: 2026-11-25T04:18:30+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Lille
  department: Nord
  region: Hauts-de-France
topic:
  key: voyages|lille|musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille|2026
  keywords:
    - Musée de l’Illusion Lille en famille
    - visiter Lille avec des enfants
image:
  src: /images/articles/2026/11/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille.webp
  alt: La Grand-Place de Lille, dans le centre historique
sources:
  - title: "Musée de l’Illusion Lille: les installations"
    url: https://www.museumofillusions.com/fr/lille/exhibits/
  - title: "Museum of Illusions Madrid: comprendre la Chaise Beuchet"
    url: https://museumofillusions.es/en/b-beuchet-chair-optical-illusion/
  - title: "Musée de l’Illusion Lille: FAQ"
    url: https://www.museumofillusions.com/fr/lille/faq/
  - title: "Musée de l’Illusion Lille: adresse, horaires et tarifs"
    url: https://museedelillusion.fr/contact/lille/
  - title: "Musée de l’Illusion Lille: offre temporaire pour les enfants"
    url: https://museedelillusion.fr/current-event/1-billet-adulte-achete-1-billet-enfant-offert-lille/
  - title: "Office de tourisme de Lille: musées et sites touristiques"
    url: https://www.lilletourism.com/explorer/lille-et-ses-environs/musees-et-sites-touristiques/
  - title: "Accor: suites et équipements du Novotel Suites Gare Lille Europe"
    url: https://all.accor.com/hotel/5240/index.fr.shtml
affiliate:
  enabled: true
  type: travel
  destination: Lille
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/index.md
  targetSha: bc166d5ba4a99122a5f96d06918e652d68035e30
  targetUrl: /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/
  decision: Choisir un jour et un créneau pour visiter le Musée de l'Illusion de Lille avec ses enfants, comparer le coût réellement applicable et préparer la visite pendant les fêtes sans se tromper d'horaires, d'offre ou de réservation.
  affiliationPotential: "Billet du Musée de l'Illusion de Lille disponible et vérifié sur GetYourGuide (offre partenaire existante à conserver, sans prétendre qu'elle reprend KIDSFREE ou le pack famille). Novotel Suites Gare Lille Europe identifié sur Booking.com au même établissement, à conserver : Accor confirme des suites de 30 m² dont certaines pour quatre avec micro-ondes ; choisir la configuration et vérifier tarifs, disponibilité et annulation selon les dates. Suivi d'affiliation non testé."
  gsc:
    retrievedAt: 2026-12-18T09:05:00.000Z
    dataThrough: 2026-12-16
    signal: uncertain
    basis: "Visibilité récente : 98 impressions sur trois jours, puis 34 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-26
    peakEnd: 2026-11-28
    recentStart: 2026-12-14
    recentEnd: 2026-12-16
    peakImpressions: 98
    recentImpressions: 34
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.125
    focusQueries:
      - musee de l'illusion lille horaire
      - musée de l illusion lille tarifs
      - musee de l'illusion lille
      - museum illusies lille
      - musée de l illusion lille
---

## Mission retenue
Actualiser utilement l'article existant sur le Musée de l'Illusion à Lille, visite interactive près des gares, pour préparer une sortie en famille avec les horaires et activités spéciales de Noël 2026-2027. Conserver l'approche concrète des trois illusions (Chaise Beuchet, Salle de l'Infini, Tunnel Vortex).

## Pourquoi cette mission
Le snapshot signale 98 impressions lors du pic puis 34 sur la période récente, mais aucune requête comparable ne permet d'établir la cause : ne pas attribuer la baisse à une perte de classement. Lacune indépendante confirmée : l'article présente les horaires habituels comme référence malgré les horaires modifiés des fêtes et ne mentionne pas la « Saison des Surprises » en cours jusqu'au 3 janvier 2027. Son code KIDSFREE arrive à échéance : le visuel de l'événement indique le 18 décembre, bien que ses conditions évoquent le 19 décembre (un samedi non éligible puisque l'offre s'applique du lundi au vendredi).

## Décision du lecteur
Déterminer si la visite convient à ses enfants, calculer le coût et sélectionner le créneau réellement ouvert, avec ou sans activité de Noël, puis réserver sans confondre prix permanents et offres limitées.

## Faits à traiter
- Préserver les tarifs stables constatés : adulte dès 16 ans 19 €, enfant 4-15 ans 13 €, moins de 4 ans gratuit, pack 2 adultes + 2 enfants 49 € ; enfants de moins de 12 ans accompagnés ; durée indicative 45 à 90 min, réservation prioritaire, accès PMR et contraintes de nourriture.
- Mettre en avant les horaires spéciaux vérifiés : 18 décembre 10 h-21 h ; samedis 19 et 26 décembre et 2 janvier 10 h-21 h ; 24 et 31 décembre 10 h-18 h ; 25 décembre et 1er janvier 11 h-20 h. Reprendre les horaires ordinaires en dehors des exceptions, inviter à confirmer le créneau avant achat.
- Présenter brièvement « Saison des Surprises » du 1er décembre au 3 janvier : décors/illusions de Noël, lutin les après-midis de week-end, courrier au lutin jusqu'au 24 décembre, pull de Noël du 19 décembre au 3 janvier, photo numérique offerte ; avantage spécifique le 25 décembre réservé aux visiteurs prénommés Noël/Noëlle sous conditions. Éviter la liste promotionnelle exhaustive et les affirmations sans vérification.
- Corriger/retirer dès expiration la promotion KIDSFREE : du lundi au vendredi, 1 enfant de 4 à 12 ans gratuit par adulte, code web, non cumulable ; page d'événement datée jusqu'au 18 décembre 2026 (conditions mentionnant le 19 sans samedi admissible). Ne pas la présenter comme valable pendant les vacances scolaires.
- Préserver le repérage 101 avenue Le Corbusier, gares Lille-Flandres et Lille-Europe, parking Euralille Gare A, proposition de promenade Grand'Place et maillage existant. Ne pas supprimer les photos/crédits existants.

## Sources de départ
- Musée de l'Illusion Lille, horaires, tarifs, accessibilité : https://www.museumofillusions.com/fr/lille/contact/
- Musée de l'Illusion Lille, Noël 2026-2027 : https://museedelillusion.fr/current-event/du-1er-decembre-au-3-janvier-cest-la-saison-des-surprises-5/
- Musée de l'Illusion Lille, promotion enfants et conditions : https://www.museumofillusions.com/fr/lille/events/buy-1-adult-ticket-get-1-kids-ticket-free/
- Musée de l'Illusion Lille, FAQ : https://www.museumofillusions.com/fr/lille/faq/
- Accor, Novotel Suites Gare Lille Europe : https://all.accor.com/hotel/5240/index.fr.shtml

## Affiliation
- Billetterie principale : conserver et revérifier le lien GetYourGuide vers la fiche exacte de l'entrée au Musée de l'Illusion Lille (https://www.getyourguide.com/fr-fr/lille-l643/lille-admission-ticket-to-the-museum-of-illusion-t957830/). La fiche était accessible et proposait le billet d'entrée ; les tarifs et conditions se vérifient au choix des participants/dates. Ne pas renvoyer en parallèle vers une billetterie officielle concurrente.
- Week-end : conserver la fiche existante du Novotel Suites Gare Lille Europe sur Booking.com (https://www.booking.com/hotel/fr/suitehotel-lille-europe.fr.html). Repli web obtenu après l'accès direct partiel : identité, boulevard de Turin, hôtel proche de Lille-Europe, suites 30 m², configurations 3 ou 4 voyageurs, micro-ondes confirmés par Accor. Capacité exacte, équipements enfants, tarif, caution éventuelle, disponibilité et annulation à vérifier pour la formule retenue ; aucun test de tracking réalisé.

## Continuations internes
- Préserver le lien vers le guide Fam Space « week-end gourmand à Lille » pour les pauses et la restauration sans le redévelopper.
- Prévoir un `reviewAt` après le 3 janvier 2027 pour retirer l'offre saisonnière tout en conservant la page evergreen, plutôt qu'une actualisation cosmétique.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/index.md

---
title: "Musée de l’Illusion à Lille: une visite à partager en famille"
subtitle: Perspectives, reflets et sensations, le temps d’une étape près des gares
summary: Trois expériences à partager, les tarifs familiaux et les repères pratiques pour intégrer le Musée de l’Illusion dans une journée à Lille.
slug: musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille
status: published
publishedAt: 2026-11-25T04:18:30+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Lille
  department: Nord
  region: Hauts-de-France
topic:
  key: voyages|lille|musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille|2026
  keywords:
    - Musée de l’Illusion Lille en famille
    - visiter Lille avec des enfants
image:
  src: "/images/articles/2026/11/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille.webp"
  alt: "La Grand-Place de Lille, dans le centre historique"
sources:
  - title: "Musée de l’Illusion Lille: les installations"
    url: https://www.museumofillusions.com/fr/lille/exhibits/
  - title: "Museum of Illusions Madrid: comprendre la Chaise Beuchet"
    url: https://museumofillusions.es/en/b-beuchet-chair-optical-illusion/
  - title: "Musée de l’Illusion Lille: FAQ"
    url: https://www.museumofillusions.com/fr/lille/faq/
  - title: "Musée de l’Illusion Lille: adresse, horaires et tarifs"
    url: https://museedelillusion.fr/contact/lille/
  - title: "Musée de l’Illusion Lille: offre temporaire pour les enfants"
    url: https://museedelillusion.fr/current-event/1-billet-adulte-achete-1-billet-enfant-offert-lille/
  - title: "Office de tourisme de Lille: musées et sites touristiques"
    url: https://www.lilletourism.com/explorer/lille-et-ses-environs/musees-et-sites-touristiques/
  - title: "Accor: suites et équipements du Novotel Suites Gare Lille Europe"
    url: https://all.accor.com/hotel/5240/index.fr.shtml
affiliate:
  enabled: true
  type: travel
  destination: Lille
---

À Lille, près des gares, le Musée de l’Illusion propose un parcours où l’on se met soi-même en scène. On paraît minuscule sur une chaise, on se multiplie dans les miroirs et l’on découvre que ses yeux peuvent brouiller ses repères. Pour une famille en séjour, c’est une sortie à l’intérieur dont l’intérêt tient autant aux réactions des enfants qu’aux effets eux-mêmes.

Le lieu se prête aux essais et aux échanges: changer de place, comparer ce que l’on voit, chercher comment ça marche. Les photos font partie du plaisir, mais certaines installations méritent qu’on repose le téléphone pour observer ce qui nous trompe.

## Trois expériences à regarder de plus près

<!-- article-image-body:01 -->

![Exemple du principe de la chaise de Beuchet sur le parcours optique de Wetzlar, en Allemagne](/images/articles/2026/11/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille-body-01.webp)

<!-- /article-image-body:01 -->

### La Chaise Beuchet: changer de taille en changeant de point de vue

Une personne assise semble toute petite à côté de celle qui reste debout. Le truc repose sur la perspective: des éléments placés à des distances différentes s’alignent depuis un point précis et donnent l’impression de former une chaise ordinaire. Le réseau des musées détaille ce mécanisme dans son [explication de la Chaise Beuchet](https://museumofillusions.es/en/b-beuchet-chair-optical-illusion/).

Prenez une première photo, puis proposez à celui qui observe de se décaler. L’assemblage devient plus facile à comprendre quand l’alignement disparaît. Échangez ensuite les rôles: l’enfant peut choisir le cadrage pendant que le parent devient le personnage miniature.

### La Salle de l’Infini: suivre un reflet

Dans cette salle, les miroirs multiplient les silhouettes et donnent une impression d’espace sans fin. Un petit geste suffit pour explorer l’effet: lever une main, puis suivre ses répétitions dans les reflets.

Avec les plus jeunes, cherchez où se trouve la personne réelle parmi toutes ses images. Avec les plus grands, essayez de repérer les limites de la pièce malgré la profondeur apparente.

### Le Tunnel Vortex: quand les yeux brouillent l’équilibre

Le décor tourne autour d’un passage qui reste fixe, ce qui peut donner l’impression de perdre l’équilibre. Après l’essai, comparez vos sensations: qu’est-ce qui bougeait réellement, et qu’a-t-on eu l’impression de sentir?

Cette expérience peut impressionner davantage que les miroirs. Laissez chaque enfant choisir s’il souhaite l’essayer, sans en faire un défi à réussir.

## Quel intérêt selon les enfants?

Un jeune enfant peut s’amuser d’un parent devenu minuscule sans comprendre le dispositif. Pour celui qui aime résoudre des énigmes, le plaisir sera aussi de trouver le détail qui révèle l’illusion. Les adolescents peuvent davantage investir les cadrages et les mises en scène.

L’adulte a donc un rôle au-delà de la prise de photos: participer et laisser l’enfant chercher. Une question sur ce qui vient de se passer suffit souvent, sans transformer chaque installation en exercice.

Pour des enfants qui ont surtout besoin de courir et de se dépenser, prévoyez aussi une activité dehors. Ici, l’essentiel consiste à observer et à essayer des dispositifs.

## Prévoir la visite et réserver

<!-- article-image-body:02 -->

![La gare de Lille-Europe, à proximité du musée de l’Illusion](/images/articles/2026/11/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille-body-02.webp)

*Photo: [Marc Ryckaert ( MJJR )](https://commons.wikimedia.org/wiki/File:Gare_Lille_Europe_R01.jpg) - [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le musée annonce une durée habituelle de **45 à 90 minutes**, avec une découverte à son rythme. Si vous venez avant un départ en train, ajoutez une marge pour rejoindre votre quai. Les réservations sont prioritaires sur les achats à l’accueil.

Vous pouvez [réserver votre entrée au Musée de l’Illusion de Lille sur GetYourGuide](https://www.getyourguide.com/fr-fr/lille-l643/lille-admission-ticket-to-the-museum-of-illusion-t957830/). Avant de choisir un créneau, comparez le total pour votre famille avec les tarifs et l’offre temporaire ci-dessous: les formules du musée ne sont pas nécessairement disponibles chez les revendeurs.

### Combien coûte la sortie en famille?

Les tarifs de référence affichés par le musée en novembre 2026 sont les suivants:

- **19 €** par adulte, à partir de 16 ans;
- **13 €** par enfant de 4 à 15 ans;
- entrée gratuite jusqu’à 3 ans inclus;
- **49 €** pour deux adultes et deux enfants de 4 à 15 ans, contre **64 €** en billets individuels.

Pour les visites du lundi au vendredi entre le **20 novembre et le 18 décembre 2026**, hors jours fériés, le musée annonce également un billet enfant offert par billet adulte acheté, avec le code **KIDSFREE** sur sa billetterie en ligne. Cette offre concerne les enfants de **4 à 12 ans**, pour des billets achetés et utilisés pendant la période, dans la limite de huit billets par réservation et sans cumul avec d’autres offres. Deux adultes accompagnés de deux enfants de cette tranche d’âge peuvent ainsi payer **38 €** si les conditions sont remplies. Ne présumez pas que cette promotion s’applique à une réservation chez un revendeur.

### Adresse, horaires et accessibilité

Le musée se trouve au **101 avenue Le Corbusier**, près de Lille-Flandres et Lille-Europe. Pour une arrivée en voiture, il indique le parking Euralille Gare A.

Les horaires habituels sont de **10 h à 20 h les lundi, mardi, mercredi et dimanche**, et de **10 h à 22 h les jeudi, vendredi et samedi**. Le musée annonce une ouverture toute l’année, avec des horaires particuliers pour certaines fêtes: vérifiez ceux de votre date avant le déplacement.

Les locaux sont accessibles aux fauteuils roulants. Les enfants de moins de 12 ans doivent être accompagnés d’un adulte. Nourriture et boissons sont interdites à l’intérieur: gardez le goûter pour la sortie.

## Prolonger la journée dans le centre de Lille

Une visite en matinée peut se poursuivre par un déjeuner, puis une promenade vers la Grand’Place. L’[office de tourisme présente cette place et ses monuments](https://www.lilletourism.com/explorer/lille-et-ses-environs/musees-et-sites-touristiques/), dont la Vieille Bourse: une façon de découvrir le centre sans ajouter une seconde entrée payante.

Pour choisir une pause, notre article sur les [gaufres et estaminets à découvrir en famille à Lille](/articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/) propose des étapes à intégrer au séjour.

## Rester une nuit près des gares

Pour un week-end, le secteur des gares permet de rejoindre le musée et le centre à pied. Le [Novotel Suites Lille Europe sur Booking.com](https://www.booking.com/hotel/fr/suitehotel-lille-europe.fr.html), face à Lille-Europe, est une option à examiner: l’établissement propose notamment des suites de 30 m² avec micro-ondes, dont une configuration pour quatre personnes. Saisissez l’âge de chaque enfant pour vérifier les suites proposées à vos dates, puis regardez les couchages et les conditions d’annulation de l’offre choisie.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/vie-pratique/aeroport-de-lille-avec-des-enfants-preparer-le-depart-jusqu-a-l-embarquement/ | Aéroport de Lille avec des enfants: préparer le départ jusqu’à l’embarquement | vie-pratique | Lesquin, Nord, Hauts-de-France
- /articles/activites/le-vaisseau-a-strasbourg-quel-billet-choisir-pour-une-sortie-avec-des-enfants/ | Le Vaisseau à Strasbourg: quel billet choisir pour une sortie avec des enfants | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/bons-plans/musee-fermat-en-famille-jeux-tarifs-et-visite-avec-des-enfants/ | Musée Fermat en famille: jeux, tarifs et visite avec des enfants | bons-plans | Beaumont-de-Lomagne, Tarn-et-Garonne, Occitanie
- /articles/sorties/giverny-en-famille-visiter-la-maison-de-monet-et-le-musee-des-impressionnismes/ | Giverny en famille: visiter la maison de Monet et le musée des impressionnismes | sorties | Giverny, Eure, Normandie
- /articles/sorties/historial-de-la-vendee-le-nouveau-musee-des-enfants-vaut-il-la-sortie/ | Historial de la Vendée: le nouveau musée des enfants vaut-il la sortie? | sorties | Les Lucs-sur-Boulogne, Vendée, Pays de la Loire
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/ | Musée de l’Illusion à Lille: une visite à partager en famille | voyages | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/bons-plans/c-art-tribu-a-lille-quand-l-abonnement-familial-a-65-vaut-le-coup/ | C'ART Tribu à Lille: quand l'abonnement familial à 65 € vaut le coup | bons-plans | Lille, Nord, Hauts-de-France
- /articles/parentalite/creche-a-lille-comment-faire-la-preinscription-et-prevoir-un-accueil-occasionnel/ | Crèche à Lille: comment faire la préinscription et prévoir un accueil occasionnel | parentalite | Lille, Nord, Hauts-de-France
- /articles/parentalite/entrer-en-maternelle-avant-3-ans-a-lille-comment-fonctionne-l-action-passerelle/ | Entrer en maternelle avant 3 ans à Lille: comment fonctionne l'action Passerelle | parentalite | Lille, Nord, Hauts-de-France
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/activites/lewarde-en-famille-decouvrir-la-mine-et-la-vie-des-mineurs/ | Lewarde en famille: découvrir la mine et la vie des mineurs | activites | Lewarde, Nord, Hauts-de-France
- /articles/vie-pratique/transports-gratuits-a-lille-comment-obtenir-le-titre-moins-de-18-ans/ | Transports gratuits à Lille: comment obtenir le titre moins de 18 ans ? | vie-pratique | Nord, Hauts-de-France
- /articles/voyages/un-week-end-a-montargis-en-famille-canaux-musee-et-balades-sans-voiture/ | Un week-end à Montargis en famille: canaux, musée et balades sans voiture | voyages | Montargis, Loiret, Centre-Val de Loire
- /articles/voyages/etang-de-biguglia-en-famille-observer-les-oiseaux-en-hiver/ | Étang de Biguglia en famille: observer les oiseaux en hiver | voyages | Haute-Corse, Corse
- /articles/voyages/bar-sur-aube-en-famille-un-week-end-entre-patrimoine-riviere-et-piscine/ | Bar-sur-Aube en famille: un week-end entre patrimoine, rivière et piscine | voyages | Bar-sur-Aube, Aube, Grand Est
- /articles/voyages/tours-de-la-rochelle-en-famille-de-la-chaine-a-la-lanterne/ | Tours de La Rochelle en famille: de la Chaîne à la Lanterne | voyages | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
