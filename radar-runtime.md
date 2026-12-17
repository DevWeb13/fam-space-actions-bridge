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
title: "Noël à Trévarez 2026 en famille: dates, horaires et réservation"
subtitle: Billets, ateliers, horaires de projection et accès au château avec les enfants
summary: "Noël à Trévarez 2026 jusqu'au 10 janvier 2027: prix des billets, réservation du parcours intérieur et des ateliers, horaires de projection et conseils en famille."
slug: noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation
status: published
publishedAt: 2026-09-24T05:57:30+02:00
updatedAt: 2026-11-29T01:34:26.767Z
eventEndsAt: 2027-01-10
category: evenements
readingTime: 6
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
  - title: Les murmures de l'eau - parcours expérience
    url: https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau
  - title: Réservation couplée Noël à Trévarez et parcours intérieur
    url: https://reservation.cdp29.fr/parcours-experience-dans-le-chateau.html
  - title: Les sirènes se tapent l'affiche - atelier famille
    url: https://www.cdp29.fr/fr/ma-visite/offer/1987/les-sirenes-se-tapent-l-affiche
  - title: Réservation Noël à Trévarez et atelier Les sirènes
    url: https://reservation.cdp29.fr/entree-noel-et-atelier-les-sirenes-se-tapent-l-affiche.html
  - title: Noël à Trévarez et Terres de Nataé - réduction croisée
    url: https://www.cdp29.fr/fr/actualites/view/436/noel-a-trevarez-2026-et-les-terres-de-natae-s-associent-pour-illuminer-votre-hiver
affiliate:
  enabled: true
  type: travel
  destination: Saint-Goazec
radar:
  schemaVersion: 1
  phase: 2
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

Du **21 novembre 2026 au 10 janvier 2027**, le Domaine départemental de Trévarez, à Saint-Goazec (Finistère), présente **Le rêve de la Petite Sirène**. Ondine, venue du monde sous-marin, y rencontre James de Kerjégu, bâtisseur du château. La visite passe par les anciennes écuries, les allées illuminées et une projection sur la façade. Deux activités supplémentaires, dans le château ou en atelier, se réservent séparément : bien choisir la formule évite d'acheter un billet inutile ou de manquer son créneau.

## Parcours lumineux, château ou atelier : que choisir ?

- **La visite classique** comprend les décors des écuries, le parcours lumineux extérieur et la projection sur le château. Elle suffit si les enfants préfèrent se promener et admirer les installations.
- **« Les murmures de l'eau »** ajoute un parcours d'énigmes **à l'intérieur du château**, d'environ **45 minutes**. Quatre créatures y laissent des indices à retrouver. Il faut réserver cette activité **en plus du billet d'entrée**, avec **2 € de supplément par personne**. Sans ce supplément réservé, l'intérieur du château n'est pas accessible.
- **« Les sirènes se tapent l'affiche ! »** est un atelier créatif où chacun assemble formes et motifs pour inventer une créature marine. Il dure **45 minutes**, s'adresse aux familles **dès 6 ans** (particulièrement aux 6-12 ans) et coûte **2 € supplémentaires par participant**, en plus du billet d'entrée. **Un adulte doit accompagner les enfants et disposer lui aussi d'une réservation pour l'atelier.** L'activité est annoncée **les mercredis et dimanches**, à **16h30, 17h30 et 18h15**, dans la limite de **20 places par séance**. Les séances réellement ouvertes sont à vérifier sur la [réservation de l'atelier](https://reservation.cdp29.fr/entree-noel-et-atelier-les-sirenes-se-tapent-l-affiche.html).

L'atelier et le parcours intérieur sont **deux activités différentes** : le billet de l'une ne donne pas accès à l'autre. Avec de jeunes enfants, un seul supplément peut suffire pour garder du temps aux lumières et à la projection.

## La réservation du château : deux billets, un même créneau

Pour **« Les murmures de l'eau »**, la billetterie précise que **les créneaux réservés pour l'entrée à Noël à Trévarez et pour l'activité intérieure doivent être identiques**. Il ne faut donc pas choisir deux horaires différents en pensant disposer librement de toute la soirée pour entrer au château.

Autre contrainte : **800 mètres séparent la billetterie du château**, soit **environ dix minutes à pied** sans les arrêts des enfants. Le parcours intérieur est notamment annoncé de **16h15 à 17h** et de **17h15 à 18h**. Le domaine ouvrant normalement à 16h, demandez à la billetterie comment rejoindre à temps le premier créneau avant de réserver : ne supposez pas qu'un billet à 16h15 autorise automatiquement une arrivée anticipée au domaine. Consultez la [fiche de réservation du parcours intérieur](https://reservation.cdp29.fr/parcours-experience-dans-le-chateau.html) pour les consignes et places du jour.

## Combien coûte Noël à Trévarez en famille ?

Pour l'entrée classique, les [tarifs officiels](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/) sont :

- **Adultes dès 18 ans : 12 €**.
- **Jeunes de 7 à 17 ans et étudiants : 6 €**.
- **Enfants de moins de 7 ans : gratuit**, mais réservation nécessaire.
- **Tarif partenaires : 10,50 €** ; **tarif réduit : 1 €**, notamment selon les justificatifs pour les demandeurs d'emploi, bénéficiaires des minima sociaux, abonnés et personnes en situation de handicap, avec accompagnant selon les conditions de l'organisateur.
- **Activité intérieure ou atelier : + 2 € par participant concerné**, en plus de l'entrée.

Par exemple, **deux adultes et deux enfants de 8 et 10 ans** paient **36 €** pour le parcours classique ou **44 €** si les quatre participent au parcours intérieur. Avec un enfant de moins de 7 ans, l'entrée de l'enfant reste gratuite, mais le supplément d'une activité réservée peut rester dû.

Deux réductions méritent un contrôle si vous visitez d'autres sites :
- Dans les **Domaines et Musées départementaux du Finistère**, l'achat d'un billet plein tarif ouvre un **tarif réduit dans un autre site** de ce réseau, selon les conditions annoncées **jusqu'en janvier 2027**. Consultez les [bons plans de Trévarez](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques).
- Si vous possédez un **billet plein tarif du Festival des Animaux de Lumière des Terres de Nataé**, une **réduction de 1,50 €** est annoncée sur le billet pour Noël à Trévarez, sur présentation du justificatif. Inversement, un billet de Trévarez ouvre **1,50 € de réduction en caisse** sur un billet plein tarif de ce festival, prévu jusqu'au **3 janvier 2027**. Les [conditions du partenariat](https://www.cdp29.fr/fr/actualites/view/436/noel-a-trevarez-2026-et-les-terres-de-natae-s-associent-pour-illuminer-votre-hiver) précisent cette distinction : ne supposez pas que les avantages sont cumulables.

## Quand venir pour voir la projection ?

Le domaine ouvre normalement **de 16h à 21h30**. Les illuminations commencent vers **16h30** et la projection sur le château se déroule **à partir de 18h15**, avec des passages jusqu'à **20h15** en horaire normal. Pour un enfant qui se couche tôt, un créneau d'arrivée permettant de voir les décors avant 18h15 sera plus pratique qu'une arrivée tardive.

**Les 24 et 31 décembre 2026, le domaine ferme à 20h**, plus tôt qu'habituellement. Il est **ouvert les 25 décembre et 1er janvier**. Les fermetures particulières de novembre et du début décembre ainsi que les « Mercredis magiques » terminés le 16 décembre ne sont plus des rendez-vous à venir. En cas de **vigilance orange pour vent violent dans le Finistère**, le domaine et son parc ferment pour raisons de sécurité. Consultez les [informations pratiques](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques) avant de partir, notamment en cas de mauvais temps.

## Réserver sans se tromper

Pour les visiteurs individuels, **la réservation en ligne est obligatoire**, même pour les enfants bénéficiant de la gratuité, les invitations ou les abonnements. **Aucun billet n'est vendu sur place.** Sélectionnez le jour, l'heure d'arrivée au domaine et le nombre exact de visiteurs sur la [billetterie officielle](https://reservation.cdp29.fr/noel-a-trevarez-2026.html). L'heure portée sur le billet correspond à **l'arrivée à la billetterie du domaine**; en cas de retard, l'accès n'est pas garanti. Il n'y a pas de coupe-file.

Le règlement en ligne se fait par **carte bancaire ou ANCV Connect**. Pour un autre moyen de paiement, contactez la billetterie au **02 98 95 03 01**. Téléchargez les billets reçus par e-mail avant votre départ, au format papier ou numérique.

En principe, les billets **ne sont pas remboursables**. Un changement de créneau est possible **dans la limite des places disponibles** sur demande au service billetterie. En cas d'empêchement médical justifié, l'organisateur prévoit d'abord un report, puis un remboursement si le report est impossible : consultez sa [FAQ](https://www.cdp29.fr/fr/infos-faq/).

## Poussette, accessibilité et repas

La plupart des allées du parc sont accessibles en poussette, mais **le chemin des Camélias** peut être difficile selon l'état du sol ou la météo. Dans les écuries, les poussettes sont déconseillées ; en période de forte affluence, il peut être demandé de les laisser à l'entrée. Un **porte-bébé** est utile avec un tout-petit. Prévoyez des chaussures adaptées aux chemins humides et des vêtements chauds.

Le domaine annonce **tables à langer, toilettes pour enfants et sanitaires adaptés**. La billetterie, les écuries, le rez-de-chaussée du château, le café et la boutique sont accessibles. Une **navette gratuite**, adaptée à un fauteuil roulant, transporte les personnes à mobilité réduite des écuries vers le château dans la limite des places disponibles. Le parcours intérieur pouvant comporter des espaces à l'étage, renseignez-vous sur les parties accessibles avant d'acheter le supplément.

Pour manger, vous trouverez **des stands salés**, un espace de pâtisseries et **le café de Trévarez**. Les pique-niques sont autorisés et des tables sont installées dans le parc et sous le préau.

## Stationnement et nuit près du domaine

**Deux grands parkings éclairés** sont prévus avec emplacements PMR et dépose-minute près de la billetterie. La circulation peut être aménagée les week-ends et pendant les vacances scolaires.

Si vous voulez éviter une longue route après les illuminations, **Châteauneuf-du-Faou**, à environ **5 km du domaine**, est une base pratique : vous pouvez [comparer les hébergements sur Booking.com](https://www.booking.com/city/fr/chateauneuf-du-faou.fr.html) selon la composition de la famille et les dates souhaitées.

Pour une adresse précise avec cuisine, le [gîte Le Roc'h Mousse, à Plonévez-du-Faou](https://www.booking.com/hotel/fr/le-roc-h-mousse-gite-de-charme-en-centre-finistere.fr.html), est annoncé pour **quatre personnes**, avec **deux chambres** (un lit double et deux lits simples), **une cuisine équipée**, **un parking privé gratuit** et des **équipements bébé** signalés sur une fiche d'hébergement. Cette fiche mentionne aussi **une caution de 200 €** ; confirmez les conditions et le montant applicables à votre réservation. Le gîte n'est pas dans le domaine : prévoyez un déplacement en voiture entre l'hébergement et Trévarez. **Prix, disponibilité, frais et conditions d'annulation varient selon les dates et l'offre réservée** ; ils ne sont pas confirmés ici.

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
