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
title: "Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal"
subtitle: Décors de Noël, lectures sur réservation et nocturne du 29 décembre
summary: Du 28 novembre 2026 au 3 janvier 2027, La Belle et la Bête investit le Logis royal de Loches. Décors, lectures, tarifs et accès pour préparer la sortie en famille.
slug: noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal
status: published
publishedAt: 2026-12-04T17:28:04+01:00
updatedAt: null
eventEndsAt: 2027-01-03
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Loches
  department: Indre-et-Loire
  region: Centre-Val de Loire
topic:
  key: evenements|loches|noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal|2026
  keywords:
    - Noël 2026 à Loches
    - La Belle et la Bête
    - Cité royale de Loches en famille
image:
  src: /images/articles/2026/12/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal.webp
  alt: Vue extérieure du Logis royal de Loches et de ses bâtiments en pierre
sources:
  - title: Programme officiel de Noël 2026 à la Cité royale de Loches
    url: https://citeroyaleloches.fr/agenda/npdc_2026
  - title: Visites de la Cité royale de Loches
    url: https://citeroyaleloches.fr/visite-chateau/visites
  - title: Lectures de contes des 6 et 13 décembre 2026
    url: https://citeroyaleloches.fr/agenda/lectures_decembre
  - title: Lectures de contes des vacances de Noël
    url: https://citeroyaleloches.fr/agenda/lectures_noel
  - title: Billetterie officielle des lectures de contes de Noël
    url: https://billetterie-cite-royale-loches.departement-touraine.fr/detail-activite/logis-lectures-contes-de-Noel
  - title: Nocturne du 29 décembre 2026
    url: https://citeroyaleloches.fr/agenda/nocturne_2026
  - title: Horaires et tarifs du monument
    url: https://citeroyaleloches.fr/visite-chateau/horaires-tarifs
  - title: Conditions officielles de réductions et de gratuités
    url: https://citeroyaleloches.fr/wp-content/uploads/2025/09/conditions_reducs_gratuit.pdf
  - title: Accessibilité de la Cité royale de Loches
    url: https://citeroyaleloches.fr/visite-chateau/accessibilite
  - title: FAQ de la Cité royale de Loches
    url: https://citeroyaleloches.fr/faq
affiliate:
  enabled: true
  type: travel
  destination: Loches
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/index.md
  targetSha: 91912458e59b8b6c130916acffd63862a48f7441
  targetUrl: /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/
  decision: Choisir entre visite libre des décors, lecture réservée ou nocturne du 29 décembre en connaissant l'heure réelle d'ouverture, les billets à prévoir par âge, les horaires du donjon et les contraintes pour les enfants.
  affiliationPotential: Conserver le billet d'entrée Cité royale de Loches avec tablette AR sur Tiqets pour la visite libre; il ne remplace pas la réservation spécifique des lectures. Conserver l'hébergement Pierre & Vacances Le Moulin des Cordeliers sur Booking.com, bien identifié à Loches et proposant des appartements familiaux avec kitchenette. Ne pas ajouter de vente officielle concurrente ni de prestation artificielle; disponibilités et prix finaux restent à vérifier à la réservation.
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: needs_query_check
    basis: "Visibilité récente : 152 impressions sur trois jours, puis 49 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-12
    peakEnd: 2026-12-14
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 152
    recentImpressions: 49
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël 2026 à Loches
      - La Belle et la Bête
      - Cité royale de Loches en famille
---

## Mission retenue
Refresh factuel et pratique de l'article « Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal », consacré aux décors du 28 novembre 2026 au 3 janvier 2027, aux lectures de contes et à la nocturne du 29 décembre.

## Pourquoi cette mission
Le snapshot GSC montre 152 puis 49 impressions sur deux fenêtres de trois jours, mais son signal « needs_query_check » ne permet aucune conclusion de perte de classement. Il existe en revanche une erreur décisionnelle indépendante et vérifiée dans l'article de master: la nocturne est annoncée de 9 h 30 à 20 h, tandis que sa fiche officielle dédiée affiche une ouverture du Logis royal de 10 h à 20 h. Un autre affichage de l'agenda a mentionné 9 h 30: ne pas présenter cette contradiction comme une certitude résolue pour tout le site; privilégier la fiche événement spécifique et inviter à vérifier le créneau avant le départ. Ce décalage d'une demi-heure est concret pour les familles planifiant leur arrivée le mardi 29 décembre.

## Décision du lecteur
Savoir quelle formule choisir à la date retenue et à quelle heure arriver, sans acheter deux fois l'entrée comprise dans la lecture ni compter sur l'ouverture du donjon pendant toute la nocturne.

## Faits à traiter
- Corriger ou nuancer l'heure « 9 h 30 » du 29 décembre: la fiche officielle spécifique affiche 10 h à 20 h pour le Logis; confirmer auprès de l'organisateur si nécessaire et ne pas en déduire que le donjon reste ouvert jusqu'à 20 h. Vérifier la dernière admission applicable à cette soirée plutôt que l'inférer des horaires ordinaires.
- Préserver les données utiles déjà présentes: période de l'événement jusqu'au 3 janvier 2027; fermeture les 25 décembre et 1er janvier; visites libres, Logis et donjon, HistoPad et durées; lectures pour les 4-11 ans à 11 h et 14 h 15 du 19 décembre au 3 janvier, suppression de la séance de 14 h 15 le 29 décembre; obligation de réserver, présence d'un adulte, arrivée dix minutes avant; tarifs 15/13/7 euros entrée incluse; visite libre à 12,50/10,50 euros et gratuité avant 7 ans, HistoPad à 5 euros pour les visiteurs exonérés; animations du 29 décembre incluses et foodtruck annoncé dès 11 h; escaliers, poussettes, accessibilité et stationnements.
- Bien distinguer les billets de visite libre vendus sur Tiqets (et leur règle de non-remboursement/non-modification) de la réservation distincte des lectures; ne pas transformer les horaires génériques Tiqets en preuve des horaires de décembre. Vérifier le lien exact existant.
- Hébergement Booking existant: Pierre & Vacances Le Moulin des Cordeliers, 1 rue des Ponts, Loches, offre des appartements pour 4 à 6 personnes et kitchenettes; repli web sur la fiche exacte et variantes de langue effectué. Ne pas prétendre avoir vérifié tarifs, disponibilité ou conditions d'annulation pour les dates de Noël.
- Conserver les crédits des images et le lien interne vers Noël à Chenonceau si la route existe. Maintenir le cycle de vie de l'événement au 3 janvier 2027; éviter les ajouts sans utilité.

## Sources de départ
- Programme officiel: https://citeroyaleloches.fr/agenda/npdc_2026
- Nocturne du 29 décembre, fiche spécifique: https://citeroyaleloches.fr/agenda/nocturne_2026
- Lectures de Noël: https://citeroyaleloches.fr/agenda/lectures_noel
- Horaires et tarifs du monument: https://citeroyaleloches.fr/visite-chateau/horaires-tarifs
- Accessibilité: https://citeroyaleloches.fr/visite-chateau/accessibilite
- FAQ sur le billet de visite et le stationnement: https://citeroyaleloches.fr/faq

## Affiliation
L'offre Tiqets de visite libre avec HistoPad et l'appart'hôtel Booking existants correspondent au besoin; pas de billetterie partenaire vérifiée pour les lectures elles-mêmes.

## Continuations internes
L'article sur Noël 2026 à Chenonceau traite une autre visite de château: conserver un renvoi discret plutôt que dupliquer son programme. Ne pas détourner l'article vers le Noël au château d'Amboise, également traité séparément.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/index.md

---
title: "Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal"
subtitle: Décors de Noël, lectures sur réservation et nocturne du 29 décembre
summary: Du 28 novembre 2026 au 3 janvier 2027, La Belle et la Bête investit le Logis royal de Loches. Décors, lectures, tarifs et accès pour préparer la sortie en famille.
slug: noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal
status: published
publishedAt: 2026-12-04T17:28:04+01:00
updatedAt: null
eventEndsAt: 2027-01-03
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Loches
  department: Indre-et-Loire
  region: Centre-Val de Loire
topic:
  key: evenements|loches|noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal|2026
  keywords:
    - Noël 2026 à Loches
    - La Belle et la Bête
    - Cité royale de Loches en famille
image:
  src: "/images/articles/2026/12/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal.webp"
  alt: "Vue extérieure du Logis royal de Loches et de ses bâtiments en pierre"
sources:
  - title: Programme officiel de Noël 2026 à la Cité royale de Loches
    url: https://citeroyaleloches.fr/agenda/npdc_2026
  - title: Visites de la Cité royale de Loches
    url: https://citeroyaleloches.fr/visite-chateau/visites
  - title: Lectures de contes des 6 et 13 décembre 2026
    url: https://citeroyaleloches.fr/agenda/lectures_decembre
  - title: Lectures de contes des vacances de Noël
    url: https://citeroyaleloches.fr/agenda/lectures_noel
  - title: Billetterie officielle des lectures de contes de Noël
    url: https://billetterie-cite-royale-loches.departement-touraine.fr/detail-activite/logis-lectures-contes-de-Noel
  - title: Nocturne du 29 décembre 2026
    url: https://citeroyaleloches.fr/agenda/nocturne_2026
  - title: Horaires et tarifs du monument
    url: https://citeroyaleloches.fr/visite-chateau/horaires-tarifs
  - title: Conditions officielles de réductions et de gratuités
    url: https://citeroyaleloches.fr/wp-content/uploads/2025/09/conditions_reducs_gratuit.pdf
  - title: Accessibilité de la Cité royale de Loches
    url: https://citeroyaleloches.fr/visite-chateau/accessibilite
  - title: FAQ de la Cité royale de Loches
    url: https://citeroyaleloches.fr/faq
affiliate:
  enabled: true
  type: travel
  destination: Loches
---
<!-- article-image-credit -->
*Photo: [Christophe.Finot](https://commons.wikimedia.org/wiki/File:Logis_royal_Loches.jpg) - [CC BY-SA 2.5](https://creativecommons.org/licenses/by-sa/2.5/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **28 novembre 2026 au 3 janvier 2027**, *La Belle et la Bête* s’installe au Logis royal de Loches, en Indre-et-Loire. Les salles de cette ancienne résidence royale accueillent des décors qui suivent les étapes du conte. On les découvre librement, au rythme des enfants, avec la possibilité d’ajouter une lecture sur réservation ou d’explorer le donjon, l’autre monument de la Cité royale.

## Découvrir le conte de salle en salle

<!-- article-image-body:01 -->

![Vue intérieure en pierre du donjon médiéval de la Cité royale de Loches](/images/articles/2026/12/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal-body-01.webp)

*Photo: [ManuD](https://commons.wikimedia.org/wiki/File:Donjon-loches-interieur.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Ambiances hivernales, salles décorées et installations scénographiques composent le parcours de Noël dans le Logis. L’histoire sert de fil conducteur à la découverte du monument, sans imposer de suivre une animation à heure fixe.

Avec les enfants qui connaissent déjà le conte, on peut chercher les épisodes représentés et s’attarder devant les scènes qui les intriguent. Pour préparer la sortie, la Cité royale propose aussi un [enregistrement de *La Belle et la Bête*](https://citeroyaleloches.fr/wp-content/uploads/2022/09/cecile_conte.mp3).

Le billet donne accès au **Logis royal et au donjon**, deux monuments distincts. Les décors de Noël se trouvent au Logis. Au donjon, la visite prend une autre tournure, avec la découverte de la forteresse médiévale et les reconstitutions en réalité augmentée de l’HistoPad.

Le monument indique environ **deux heures pour la visite libre de l’ensemble**, dont un parcours d’environ une heure au donjon avec la tablette. Avec de jeunes enfants, commencer par les décors permet de décider ensuite s’il reste assez d’énergie pour poursuivre. Si vous ajoutez une lecture et des pauses, prévoyez plutôt une demi-journée.

## Les lectures: trente minutes sur réservation

Les lectures de *La Belle et la Bête* s’adressent aux **enfants de 4 à 11 ans accompagnés**. Elles durent environ trente minutes et sont annoncées à **11 h et à 14 h 15**:

- Les dimanches **6 et 13 décembre 2026**.
- Du **19 décembre 2026 au 3 janvier 2027**, sauf les 25 décembre et 1er janvier.
- Le **29 décembre**, seule la séance de 11 h est maintenue.

**Un seul adulte accompagne le ou les enfants pendant l’activité.** La réservation est obligatoire sur la billetterie en ligne du monument, pour l’activité « Lectures contes de Noël ». Il faut se présenter à la billetterie du Logis dix minutes avant la séance.

La billetterie affiche **15 € pour l’adulte au plein tarif**, **13 € pour les enfants de 7 à 11 ans** et **7 € pour les 4 à 6 ans**. Ces billets comprennent déjà l’entrée à la Cité royale: inutile d’acheter une entrée ordinaire pour les mêmes participants.

Un second adulte ou un enfant ne participant pas à la lecture peut prendre un billet de visite libre pour découvrir les monuments. La gratuité des moins de 7 ans pour la visite ordinaire ne s’applique pas à cette activité.

## Quel budget pour voir les décors librement?

Les tarifs d’entrée annoncés par le monument sont de **12,50 € au plein tarif**, **10,50 € au tarif réduit** et **gratuit avant 7 ans**.

Les [conditions officielles de réduction](https://citeroyaleloches.fr/wp-content/uploads/2025/09/conditions_reducs_gratuit.pdf) incluent notamment les enfants de 7 à 18 ans et les détenteurs de la carte famille nombreuse, sur justificatif.

L’HistoPad du donjon est inclus avec une entrée payante. Pour un visiteur bénéficiant de la gratuité, la mise à disposition d’une tablette coûte 5 €.

Pour cette formule, vous pouvez [réserver l’entrée à la Cité royale de Loches avec HistoPad sur Tiqets](https://www.tiqets.com/fr/activites-attractions-loches-c96637/billets-pour-cite-royale-de-loches-billet-d-entree-tablette-ar-p980019/). L’offre comprend l’accès aux expositions en cours, dont les décors de *La Belle et la Bête*, mais ne remplace pas la réservation d’une lecture. Vérifiez les catégories d’âge et le prix final pour votre famille: ce billet est annoncé **non remboursable et non modifiable**.

## Le 29 décembre, des contes et de la musique jusqu’au soir

Le **mardi 29 décembre 2026**, le Logis royal bénéficie d’une ouverture exceptionnelle de **9 h 30 à 20 h**. Des séquences théâtrales et musicales d’environ vingt minutes sont jouées régulièrement dans les salles décorées, dès le début de l’après-midi et jusqu’en soirée.

Ces animations sont annoncées **incluses dans le droit d’entrée du monument**. Elles offrent une autre manière de découvrir le conte, avec des artistes qui investissent les décors. L’ouverture prolongée concerne le Logis: ne comptez pas sur une visite du donjon jusqu’à 20 h.

Un foodtruck est également annoncé dans le parc du Logis dès 11 h ce jour-là.

## Horaires et accès avec des enfants

En dehors de cette journée particulière, les horaires sont de **10 h à 17 h**, avec fermeture les **25 décembre et 1er janvier**. Le dernier billet est vendu trente minutes avant la fermeture. Le Logis royal se trouve au **5, place Charles-VII, à Loches**.

Les escaliers sont le principal point d’attention: le monument recense une cinquantaine de marches au Logis et environ 500 sur l’ensemble de la forteresse. Le rez-de-chaussée du Logis est accessible aux personnes à mobilité réduite, mais cela ne garantit pas l’accès à toutes les salles des décors ni à la salle des lectures. Pour vérifier un parcours adapté à vos besoins, contactez le monument au **02 47 19 18 08**.

Une aire de stationnement pour poussettes est prévue. Avec un tout-petit, un porte-bébé peut faciliter les déplacements dans les escaliers.

Pour garer la voiture, la FAQ du monument indique le **mail Droulin et la place de Verdun** comme emplacements gratuits. Les autres aires signalées en zone bleue sont limitées à une heure trente avec disque, une durée courte pour découvrir les deux monuments.

Hors offre exceptionnelle du 29 décembre, il n’y a pas de restauration dans les sites. Le pique-nique est autorisé dans leurs parcs, si la météo s’y prête. Pour déjeuner en ville pendant les vacances de Noël, vérifiez l’ouverture du restaurant choisi.

## Dormir à Loches après la nocturne

Pour éviter le trajet du retour après la soirée du 29 décembre, ou intégrer la sortie à un séjour en Touraine, les [appartements Pierre & Vacances Le Moulin des Cordeliers sur Booking.com](https://www.booking.com/hotel/fr/moulindescordeliers.fr.html) offrent une possibilité d’hébergement à Loches. L’établissement propose notamment des appartements avec kitchenette pour quatre à six personnes, pratiques pour préparer un repas. Vérifiez les disponibilités, la répartition des couchages et les conditions de réservation à vos dates.

Pour poursuivre le séjour autour des décors de fête, notre article sur [Noël 2026 à Chenonceau en famille](/articles/evenements/noel-2026-a-chenonceau-quel-jour-decouvrir-les-decors-en-famille/) présente les visites en journée et les soirées particulières du château.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | Noël au château d'Amboise 2026: animations, nocturnes et tarifs en famille | evenements | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/forteresse-royale-de-chinon-en-famille-tours-histoire-et-jeux/ | Forteresse royale de Chinon en famille: tours, histoire et jeux | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/camp-batisseurs-chinon-famille-2026/ | Camp des bâtisseurs à Chinon: une immersion médiévale en famille jusqu’au 28 août | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | Noël 2026 au château royal de Blois: décors, spectacles et tarifs en famille | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/corderie-royale-de-rochefort-en-famille-visite-tarifs-et-ateliers/ | Corderie Royale de Rochefort en famille: visite, tarifs et ateliers | activites | Rochefort, Charente-Maritime, Nouvelle-Aquitaine
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/voyages/la-saline-royale-d-arc-et-senans-avec-des-enfants-sel-images-et-jardins/ | La Saline royale d’Arc-et-Senans avec des enfants: sel, images et jardins | voyages | Arc-et-Senans, Doubs, Bourgogne-Franche-Comté
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/clos-luce-en-famille-decouvrir-les-idees-de-leonard-de-vinci-a-amboise/ | Clos Lucé en famille: découvrir les idées de Léonard de Vinci à Amboise | sorties | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/montlouis-sur-loire-emprunter-jeux-liseuses-et-objets-a-la-mediatheque/ | Montlouis-sur-Loire: emprunter jeux, liseuses et objets à la médiathèque | vie-pratique | Montlouis-sur-Loire, Indre-et-Loire, Centre-Val de Loire
- /articles/parentalite/aide-a-domicile-en-indre-et-loire-quel-soutien-pour-les-parents/ | Aide à domicile en Indre-et-Loire: quel soutien pour les parents ? | parentalite | Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/halles-de-tours-en-famille-un-panier-d-automne-deux-repas-simples/ | Halles de Tours en famille: un panier d’automne, deux repas simples | cuisine | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | Aquarium de Touraine en famille: que voir avec les enfants ? | activites | Lussault-sur-Loire, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/noel-2026-a-villandry-spectacles-et-ateliers-a-choisir-selon-l-age/ | Noël 2026 à Villandry: décors, spectacle d'ombres et ateliers en famille | evenements | Villandry, Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/emprunter-des-jeux-a-tours-mirabeau-ou-la-maison-des-jeux/ | Emprunter des jeux à Tours: Mirabeau ou la Maison des Jeux? | vie-pratique | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est

### Historique Radar lié

- refresh | /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | 2026-11-23T10:30:48.998Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-2026-a-villandry-spectacles-et-ateliers-a-choisir-selon-l-age/ | 2026-10-27T10:35:41.254Z
- opportunity | /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | 2026-10-24T06:28:53.730Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-d-amboise-visite-de-jour-ou-nocturne-aux-chandelles/ | 2026-11-14T15:26:52.936Z
- opportunity | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-10-27T22:28:21.356Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-11-18T14:33:26.167Z
- refresh | /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | 2026-12-17T13:28:34.491Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
