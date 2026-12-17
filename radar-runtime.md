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
title: "Noël à Trévarez 2026 en famille: dates, horaires et réservation"
subtitle: "Illuminations, projection et parcours intérieur de la Petite Sirène: choisir son créneau et ses billets"
summary: Jusqu'au 10 janvier 2027, Noël à Trévarez invite les familles dans l'univers de la Petite Sirène. Horaires, tarifs, fermetures et réservation du château.
slug: noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation
status: published
publishedAt: 2026-09-24T05:57:30+02:00
updatedAt: 2026-11-29T01:34:26.767Z
eventEndsAt: 2027-01-10
category: evenements
readingTime: 4
location:
  city: Saint-Goazec
  department: Finistère
  region: Bretagne
topic:
  key: evenements|saint-goazec|noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation|2026
  keywords:
    - Noël à Trévarez 2026
    - Trévarez en famille
image:
  src: /images/articles/2026/09/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation.webp
  alt: Vue du château de Trévarez à Saint-Goazec
sources:
  - title: Noël à Trévarez 2026 - Chemins du patrimoine en Finistère
    url: https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/
  - title: Informations pratiques du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques
  - title: FAQ du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/infos-faq/
  - title: Billetterie Noël à Trévarez
    url: https://reservation.cdp29.fr/noel-a-trevarez-2026.html
  - title: Les murmures de l'eau
    url: https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau
affiliate:
  enabled: true
  type: travel
  destination: Saint-Goazec
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(09)/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/index.md
  targetSha: b58c94b356642b455db55b3cd7528b704ee71e80
  targetUrl: /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/
  decision: Permettre à une famille de choisir entre parcours lumineux, visite intérieure et atelier, réserver les bons billets et créneaux sans erreur, puis organiser le déplacement et le budget réels avant le 10 janvier 2027.
  affiliationPotential: "Billetterie de Noël à Trévarez uniquement confirmée sur le site de l'organisateur, sans offre exacte trouvée chez Tiqets, GetYourGuide ou Klook : conserver la réservation officielle utile. Préserver le lien Booking.com existant vers Châteauneuf-du-Faou; envisager une offre plus précise vérifiée : Le Roc'h Mousse Gîte de Charme en Centre Finistère, 18 Le Moustoir à Plonévez-du-Faou, 2 chambres/4 couchages et cuisine, fiche Booking https://www.booking.com/hotel/fr/le-roc-h-mousse-gite-de-charme-en-centre-finistere.fr.html, identité et capacité recoupées auprès de Gîtes de France et Gites.fr. Tarifs datés, disponibilités et annulation non vérifiés; à confirmer pour les dates des lecteurs."
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 1 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-19
    peakEnd: 2026-11-25
    recentStart: 2026-12-08
    recentEnd: 2026-12-14
    peakImpressions: 1371
    recentImpressions: 1201
    commonQueries: 1
    positionDelta: -0.366
    impressionRatio: 0.655
    focusQueries:
      - noël à trévarez tarif
      - noel à trevarez 2026 reservation
      - château de trévarez horaire d'ouverture 2026
      - noel a trevarez 2026 billetterie
      - noel a trevarez
---

## Mission retenue

Actualiser le guide **Noël à Trévarez 2026 en famille** (Domaine départemental de Trévarez, Saint-Goazec, jusqu'au 10 janvier 2027) pour choisir correctement entre trois expériences : parcours illuminé classique, parcours intérieur « Les murmures de l'eau » et atelier créatif familial « Les sirènes se tapent l'affiche ! ».

## Pourquoi cette mission

Sur le snapshot GSC consolidé au 14 décembre, 1 371 impressions sur la semaine haute contre 1 201 sur la semaine récente, signal `uncertain`. Ne pas appeler cela une perte de position : aucune cause SEO démontrée. L'article source sur `master`, déjà rafraîchi le 29 novembre, possède les tarifs et les accès mais omet une troisième formule, le couplage strict des créneaux entrée/intérieur, les 800 m de marche et des bons plans tarifaires utiles. Les deux `rapidDrop` de faible volume ont déjà été actualisés le 16 décembre ; le guide sur les transports parisiens a été rafraîchi le même jour. Le besoin de correction est indépendant du signal GSC.

## Décision du lecteur

Savoir quels billets acheter pour chaque adulte et enfant, réserver des créneaux cohérents et décider si la visite supplémentaire ou l'atelier vaut le supplément, sans manquer la projection ni subir un problème d'accès au château.

## Faits à traiter

- **Trois formules distinctes** : parcours extérieur et écuries avec le billet de base ; château avec « Les murmures de l'eau », supplément de 2 € par personne et réservation distincte ; ateliers familiaux les mercredis et dimanches, notamment « Les sirènes se tapent l'affiche ! » (dès 6 ans, recommandé 6-12 ans, 45 min, supplément annoncé de 2 € par participant, adulte accompagnateur et enfant chacun munis d'un billet). Pour cet atelier, les créneaux annoncés sont 16h30, 17h30 et 18h15, sous réserve de ceux réellement ouverts à la réservation. Distinguer clairement les options sans supposer que le billet du château inclut l'atelier.
- **Réservation intérieure déterminante** : la billetterie dédiée précise que les créneaux des deux billets, entrée Noël et « Les murmures de l'eau », doivent être **identiques**. De la billetterie au château, 800 m à pied, environ 10 minutes : anticiper la marche, notamment pour le créneau de 16h15, sans recommander d'horaires contradictoires. Le parcours intérieur dure 45 minutes, avec créneaux de référence 16h15-17h et 17h15-18h ; contrôler les disponibilités réelles lors de l'achat. Billets d'entrée obligatoires même pour les enfants gratuits, et atelier réservé aux participants.
- **Budget et réductions** : préserver adultes 12 €, jeunes 7-17 ans/étudiants 6 €, moins de 7 ans gratuit, tarif réduit 1 €, partenaires 10,50 €, supplément intérieur 2 € ; recalculer l'exemple deux adultes et deux enfants (36 € de base, 44 € avec intérieur pour quatre, sous réserve des conditions de billet). Présenter, sans les confondre, le bon plan « un plein tarif acheté = un tarif réduit dans un autre site des Domaines et Musées départementaux » valable jusqu'en janvier 2027, et la réduction croisée de 1,50 € avec le Festival des Animaux de Lumière des Terres de Nataé, sous conditions de billet plein tarif et de présentation du billet.
- **Dates et horaires** : 21 novembre 2026 au 10 janvier 2027, visite 16h-21h30, projection à partir de 18h15 ; **fermeture à 20h les 24 et 31 décembre**, ouvert le 25 décembre et le 1er janvier. Les fermetures des 23/30 novembre et 1er/7/14 décembre ainsi que les Mercredis magiques terminés le 16 décembre ne doivent plus être présentés comme « à venir ». Réservation en ligne obligatoire sans vente au guichet; billets non remboursables sauf conditions précisées pour maladie justifiée, modification selon places.
- **Anti-régression** : conserver le sens du spectacle, le conseil poussette/porte-bébé, les contraintes d'accessibilité et navette PMR, tables à langer, restauration et pique-nique, deux parkings éclairés, vigilance orange pour vents, et l'hébergement Booking existant. Ne pas supprimer d'information familiale encore valable. `eventEndsAt: 2027-01-10` est déjà correct : le préserver.

## Sources de départ

- Événement et prix, horaires, fermetures : https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/
- Formules et affluence : https://www.cdp29.fr/fr/actualites/view/429/la-billetterie-est-ouverte-calendrier-previsionnel-d-affluence-de-noel-a-trevarez
- Entrée + intérieur, accord des créneaux et marche de 800 m : https://reservation.cdp29.fr/parcours-experience-dans-le-chateau.html
- Parcours intérieur, horaires : https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau
- Atelier familial : https://www.cdp29.fr/fr/ma-visite/offer/1987/les-sirenes-se-tapent-l-affiche
- FAQ billetterie, enfants, accessibilité : https://www.cdp29.fr/fr/infos-faq/
- Informations pratiques et bon plan intersites : https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques
- Réduction croisée de 1,50 € : https://www.cdp29.fr/fr/actualites/view/436/noel-a-trevarez-2026-et-les-terres-de-natae-s-associent-pour-illuminer-votre-hiver

## Affiliation

Pas d'offre de réservation exacte de cet événement identifiée chez les partenaires billetterie examinés : le lien de billetterie officiel est nécessaire pour l'action principale, sans créer de fausse alternative affiliée. Pour un séjour familial, conserver le lien Booking de Châteauneuf-du-Faou ; l'établissement Le Roc'h Mousse a été retrouvé par sa fiche exacte Booking et recoupé avec https://www.gites-de-france.com/fr/bretagne/finistere/le-roch-mousse-29g39750 et https://www.gites.fr/gites_le-roc-h-mousse-gite-de-charme-en-centre-finistere_plonevez-du-faou_h8193635.htm. Proposer une seule adresse utile si la pertinence géographique et la disponibilité sont confirmées, sans renvoyer les lecteurs vers la réservation concurrente.

## Continuations internes

- Préserver l'URL de l'article et `eventEndsAt`; ne pas créer un second guide Trévarez. Les deux offres principales restent dans cet article.
- Vérifier le temps réel de visite et les correspondances entre créneaux avant de conseiller un enchaînement atelier/projection ; ne pas supposer que l'atelier est inclus dans la visite intérieure.
- Ne pas diluer l'article par un guide régional des fêtes ; le parcours famille et ses réservations sont le sujet.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(09)/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/index.md

---
title: "Noël à Trévarez 2026 en famille: dates, horaires et réservation"
subtitle: "Illuminations, projection et parcours intérieur de la Petite Sirène: choisir son créneau et ses billets"
summary: Jusqu'au 10 janvier 2027, Noël à Trévarez invite les familles dans l'univers de la Petite Sirène. Horaires, tarifs, fermetures et réservation du château.
slug: noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation
status: published
publishedAt: 2026-09-24T05:57:30+02:00
updatedAt: 2026-11-29T01:34:26.767Z
eventEndsAt: 2027-01-10
category: evenements
readingTime: 4
location:
  city: Saint-Goazec
  department: Finistère
  region: Bretagne
topic:
  key: evenements|saint-goazec|noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation|2026
  keywords:
    - Noël à Trévarez 2026
    - Trévarez en famille
image:
  src: /images/articles/2026/09/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation.webp
  alt: Vue du château de Trévarez à Saint-Goazec
sources:
  - title: Noël à Trévarez 2026 - Chemins du patrimoine en Finistère
    url: https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/
  - title: Informations pratiques du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques
  - title: FAQ du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/infos-faq/
  - title: Billetterie Noël à Trévarez
    url: https://reservation.cdp29.fr/noel-a-trevarez-2026.html
  - title: Les murmures de l'eau
    url: https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau
affiliate:
  enabled: true
  type: travel
  destination: Saint-Goazec
---

Du 21 novembre 2026 au 10 janvier 2027, le Domaine départemental de Trévarez, à Saint-Goazec, accueille **Le rêve de la Petite Sirène**. Ondine rencontre James de Kerjégu, le bâtisseur du château, dans une aventure inspirée du conte d'Andersen. Les décors des anciennes écuries, les installations lumineuses du parc et le spectacle projeté sur la façade composent la visite. L'intérieur du château nécessite désormais un billet supplémentaire.

## Quel créneau choisir avec les enfants?

Le domaine ouvre de 16h à 21h30. Les illuminations commencent à 16h30 selon la [billetterie officielle](https://reservation.cdp29.fr/noel-a-trevarez-2026.html). La projection sur le château commence à 18h15, avec une dernière séance débutant à 20h15 les jours d'ouverture normale.

Avec de jeunes enfants, privilégiez une arrivée vers 16h30 ou 17h, selon les places proposées, pour découvrir les décors avant la première projection. Les mercredis 2, 9 et 16 décembre bénéficient d'animations artistiques supplémentaires, annoncées dans le [programme de Noël](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/).

## Faut-il réserver aussi l'intérieur du château?

Le billet standard permet déjà de découvrir les écuries, le parcours extérieur et la projection. Pour les enfants qui aiment résoudre des énigmes, [Les murmures de l'eau](https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau) propose une exploration ludique de 45 minutes dans le château, à la recherche d'indices laissés par quatre créatures.

L'organisateur annonce notamment des créneaux de 16h15 à 17h et de 17h15 à 18h. Pour le premier créneau, choisissez une entrée dès l’ouverture et vérifiez auprès du domaine comment rejoindre le château à temps. Vérifiez les horaires proposés pour votre date lors de la réservation. Si vos enfants préfèrent les lumières et les grands décors, le billet standard peut suffire.

## Tarifs et réservation

- Adultes dès 18 ans: 12 €.
- Jeunes de 7 à 17 ans et étudiants: 6 €.
- Moins de 7 ans: gratuit.
- Tarif partenaires: 10,50 €.
- Tarif réduit: 1 € (notamment demandeurs d’emploi, bénéficiaires des minima sociaux, abonnés et personnes en situation de handicap avec un accompagnant).
- Parcours intérieur: supplément de 2 € par personne.

Deux adultes et deux enfants de 8 et 10 ans paient ainsi 36 € pour la visite standard, ou 44 € avec le parcours intérieur pour tous.

La réservation en ligne est obligatoire, y compris pour les places gratuites, les invitations et les abonnements. Comptez chaque visiteur dans votre commande. Aucun billet n'est vendu sur place. L'heure du billet correspond à votre arrivée à la billetterie du domaine: un retard peut compromettre votre admission.

La [FAQ officielle](https://www.cdp29.fr/fr/infos-faq/) précise que le paiement en ligne est possible par carte bancaire ou ANCV Connect. Pour les autres moyens de paiement, contactez la billetterie au 02 98 95 03 01. Téléchargez vos billets avant de partir. Ils ne sont normalement pas remboursables, mais une modification reste possible selon les disponibilités; en cas de maladie justifiée, un report ou, si celui-ci est impossible, un remboursement peut être demandé.

## Jours de fermeture et horaires particuliers

Les fermetures restant à venir sont les 30 novembre, 1er, 7 et 14 décembre. Le domaine ferme à 20h les 24 et 31 décembre: arrivez assez tôt pour profiter de la projection avant la fermeture. Il reste ouvert les 25 décembre et 1er janvier.

Consultez le calendrier prévisionnel de fréquentation accessible depuis les [informations pratiques](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques) pour choisir une journée moins chargée. En cas de vigilance orange pour vent violent dans le Finistère, le domaine et son parc ferment. Vérifiez les annonces avant de prendre la route.

## Poussette, accessibilité et repas

La plupart des allées sont praticables en poussette, mais le chemin des camélias peut devenir difficile selon l'état du sol. Dans les écuries, les poussettes sont déconseillées et il peut être demandé de les laisser à l’entrée les jours chargés. Un porte-bébé est alors préférable. Prévoyez des chaussures adaptées aux chemins humides et des vêtements chauds.

Le site dispose de tables à langer, de toilettes pour enfants et de sanitaires adaptés. La billetterie, les écuries, le rez-de-chaussée du château, le café et la boutique sont annoncés accessibles. Une navette gratuite adaptée aux fauteuils relie les écuries au château pour les personnes à mobilité réduite, selon les places disponibles. Le parcours intérieur comprenant aussi des espaces à l'étage, demandez au domaine quelles parties vous pourrez visiter avant d'acheter le supplément.

Pour dîner ou goûter sur place, des stands salés, un espace de pâtisseries et le café sont prévus. Vous pouvez également apporter un pique-nique: des tables sont disponibles dans le parc et sous le préau.

## Accès et hébergement près de Trévarez

Deux grands parkings éclairés accueillent les visiteurs, avec des emplacements PMR et un dépose-minute près de la billetterie. Un dispositif de circulation particulier est prévu les week-ends et pendant les vacances scolaires.

Si vous venez de loin, Châteauneuf-du-Faou se trouve à environ 5 km du domaine. Pour éviter un long trajet après la projection, vous pouvez [rechercher un hébergement à Châteauneuf-du-Faou sur Booking.com](https://www.booking.com/city/fr/chateauneuf-du-faou.fr.html) en renseignant vos dates et la composition de votre famille.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-fontevraud-2026-quel-jour-choisir-avec-les-enfants/ | Noël à Fontevraud 2026: patinoire, marché, dates et tarifs en famille | evenements | Fontevraud-l'Abbaye, Maine-et-Loire, Pays de la Loire
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/parentalite/trouver-un-mode-de-garde-dans-le-finistere-les-demarches-et-les-bons-contacts/ | Trouver un mode de garde dans le Finistère: les démarches et les bons contacts | parentalite | Finistère, Bretagne
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes | cuisine | Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | 2026-11-01T12:31:31.417Z
- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- refresh | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-12-01T15:27:55.115Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-fontevraud-2026-quel-jour-choisir-avec-les-enfants/ | 2026-10-28T01:34:03.741Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
