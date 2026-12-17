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
title: "Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille"
subtitle: Une promenade nocturne à découvrir seule ou après la visite du parc animalier
summary: Jusqu’au 17 janvier 2027, les lanternes illuminent la Réserve Africaine de Sigean les week-ends et pendant les vacances scolaires. Tarifs, horaires et conseils pour préparer la sortie.
slug: lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille
status: published
publishedAt: 2026-11-20T17:26:32+01:00
updatedAt: null
eventEndsAt: 2027-01-17
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Sigean
  department: Aude
  region: Occitanie
topic:
  key: evenements|sigean|lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille|2026
  keywords:
    - Lumières d’Afrique 2026-2027
    - Sigean en famille
    - festival de lanternes Aude
image:
  src: /images/articles/2026/11/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille.webp
  alt: Gros plan d'un émeu photographié à la Réserve africaine de Sigean, hors festival des lanternes
sources:
  - title: "Lumières d’Afrique: présentation et informations pratiques"
    url: https://www.reserveafricainesigean.fr/visitez-la-reserve/lumieres-d-afrique/
  - title: Billetterie officielle de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/billetterie/achat-de-billet/
  - title: Questions fréquentes de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/infos-pratiques/faq/
  - title: Horaires de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/infos-pratiques/horaires/
  - title: Restauration et pique-nique
    url: https://www.reserveafricainesigean.fr/infos-pratiques/restauration-pique-nique/
affiliate:
  enabled: true
  type: travel
  destination: Sigean
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/index.md
  targetSha: bc7920b2b70cada71317b9d57ebd8ee5e03af948
  targetUrl: /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/
  decision: Comparer précisément les coûts et contraintes des lanternes seules et du combiné safari + lanternes, notamment le Pack Famille dès trois enfants de 4 à 14 ans, pour choisir le bon billet et la bonne journée.
  affiliationPotential: "Billetterie du festival : aucune offre partenaire précise vérifiée sur Tiqets, GetYourGuide ou Klook, lien officiel utile. Hébergement : conserver La Barbacane à Sigean sur Booking.com, fiche identifiée par recherche alternative et recoupée avec le site du gîte ; capacité, couchages et prix à vérifier à la réservation."
  gsc:
    retrievedAt: 2026-12-17T04:52:00.000Z
    dataThrough: 2026-12-15
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-22
    peakEnd: 2026-11-28
    recentStart: 2026-12-09
    recentEnd: 2026-12-15
    peakImpressions: 317
    recentImpressions: 148
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Lumières d’Afrique 2026-2027
      - Sigean en famille
      - festival de lanternes Aude
---

## Mission retenue

Améliorer l'article existant « Lumières d’Afrique 2026-2027 à Sigean : les lanternes en famille » (Réserve Africaine de Sigean, Aude, 25 octobre 2026 au 17 janvier 2027), sans créer de doublon avec le guide général du safari.

## Pourquoi cette mission

Les quatre articles à `rapidDrop` du snapshot ont déjà été traités. Parmi les autres candidats, cette page a enregistré 317 puis 148 impressions sur les fenêtres comparées, signal `needs_query_check` : **la cause de cette baisse et tout recul de position restent indéterminés**. Une lacune indépendante et vérifiée justifie pourtant le refresh : le Pack Famille applicable à la journée avec lanternes n'est pas expliqué, empêchant de comparer correctement les budgets.

## Décision du lecteur

Savoir si acheter la soirée seule ou passer une journée au parc avant les illuminations, quel montant prévoir selon la composition familiale et quelles conditions vérifier avant de réserver.

## Faits à traiter

- **Tarifs officiels 2026-2027 :** lanternes seules 17,90 € adulte et 14,50 € enfant de 4 à 14 ans ; journée parc animalier avec lanternes 34 € adulte et 24 € enfant. **Pack Famille du billet journée : 31 € par adulte et 21 € par enfant, pour deux adultes et à partir de trois enfants de 4 à 14 ans.** Exemple avec exactement trois enfants : **125 €** contre **140 €** hors pack (gain **15 €**). Pour la soirée seule, la même famille paierait **79,30 €** à l'unité. Ne pas attribuer le Pack Famille à la soirée seule.
- Tarif « personne en situation de handicap » de **14,50 €** sur présentation de la **carte mobilité inclusion**, annoncé pour les deux formules ; ne pas déduire d'autres droits ou aménagements non précisés. Gratuité avant quatre ans à recouper avec la FAQ officielle.
- Le festival ouvre les **week-ends et tous les jours pendant les vacances scolaires**, jusqu'au **17 janvier 2027** ; vérifier le créneau exact et les éventuelles exceptions avant achat. Billets datés à réserver en ligne, nombre limité. Accès soirée 17 h-18 h 30, lanternes 17 h 30-20 h ; en formule journée, **toute sortie est définitive** et les animaux ne sont pas visibles pendant la soirée.
- Préserver toutes les informations encore utiles : promenade de plus d'un kilomètre, poussettes, interdiction vélo/trottinette/draisienne, durée des deux circuits du safari, horaires d'hiver, restauration (plats chauds jusqu'à 17 h), repas/piquenique, photo, crédit et `eventEndsAt` au 17 janvier 2027.
- Prendre garde au chevauchement avec l'article « Réserve Africaine de Sigean : combien de temps prévoir entre safari et visite à pied ? » ; le conserver comme continuation plutôt que redévelopper les deux circuits.

## Sources de départ

- Réserve, présentation et calendrier du festival : https://www.reserveafricainesigean.fr/visitez-la-reserve/lumieres-d-afrique/
- Réserve, billetterie officielle avec Pack Famille et tarif handicap : https://www.reserveafricainesigean.fr/billetterie/achat-de-billet/
- Réserve, annonce de la troisième édition et ouverture quotidienne pendant les vacances : https://www.reserveafricainesigean.fr/la-magie-des-lumieres-d-afrique-s-apprete-a-reilluminer-la-reserve-de-sigean/
- Réserve, FAQ : https://www.reserveafricainesigean.fr/infos-pratiques/faq/
- La Barbacane, site de l'hébergement (faits matériels, non réservation) : https://labarbacanesigean.lodgify.com/

## Affiliation

La billetterie de l'événement est celle de la Réserve : aucune offre spécifique concurrente clairement identifiée dans les catalogues partenaires consultés. Conserver **La Barbacane sur Booking.com** : https://www.booking.com/hotel/fr/la-barbacane-sigean.fr.html . L'accès direct renvoie une vérification automatique, mais la recherche par nom exact, commune et `site:booking.com/hotel/` retrouve la fiche **27 rue de la Barbacane, 11130 Sigean**, appartement/gîte de **trois chambres et deux salles de bains**. Le site du gîte confirme cuisine, piscine extérieure **seulement en saison**, possibilité de stationnement gratuit devant, capacité annoncée **jusqu'à huit personnes dont six adultes maximum** et **inaccessibilité aux PMR**. Attention : la capacité visible sur certaines fiches Booking est de sept ; **vérifier le nombre exact de voyageurs et les couchages de la catégorie réservée**, sans promettre huit occupants. Prix et disponibilités par dates, caution, annulation et attribution de commission non vérifiés. Ne pas ajouter de lien de réservation directe concurrent.

## Continuations internes

- Préserver le lien vers le guide Fam Space « Réserve Africaine de Sigean : combien de temps prévoir entre safari et visite à pied ? » pour les détails du circuit safari.
- Aucun doublon avec les nouvelles publications/Destinations en cours décrites dans le runtime.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/index.md

---
title: "Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille"
subtitle: Une promenade nocturne à découvrir seule ou après la visite du parc animalier
summary: Jusqu’au 17 janvier 2027, les lanternes illuminent la Réserve Africaine de Sigean les week-ends et pendant les vacances scolaires. Tarifs, horaires et conseils pour préparer la sortie.
slug: lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille
status: published
publishedAt: 2026-11-20T17:26:32+01:00
updatedAt: null
eventEndsAt: 2027-01-17
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Sigean
  department: Aude
  region: Occitanie
topic:
  key: evenements|sigean|lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille|2026
  keywords:
    - Lumières d’Afrique 2026-2027
    - Sigean en famille
    - festival de lanternes Aude
image:
  src: "/images/articles/2026/11/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille.webp"
  alt: "Gros plan d'un émeu photographié à la Réserve africaine de Sigean, hors festival des lanternes"
sources:
  - title: "Lumières d’Afrique: présentation et informations pratiques"
    url: https://www.reserveafricainesigean.fr/visitez-la-reserve/lumieres-d-afrique/
  - title: Billetterie officielle de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/billetterie/achat-de-billet/
  - title: Questions fréquentes de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/infos-pratiques/faq/
  - title: Horaires de la Réserve Africaine de Sigean
    url: https://www.reserveafricainesigean.fr/infos-pratiques/horaires/
  - title: Restauration et pique-nique
    url: https://www.reserveafricainesigean.fr/infos-pratiques/restauration-pique-nique/
affiliate:
  enabled: true
  type: travel
  destination: Sigean
---

À Sigean, dans l’Aude, les paysages africains se découvrent aussi à la lumière des lanternes. À la nuit tombée, la Réserve Africaine accueille une promenade musicale parmi des animaux et des végétaux lumineux. Le festival [Lumières d’Afrique](https://www.reserveafricainesigean.fr/visitez-la-reserve/lumieres-d-afrique/) se tient du 25 octobre 2026 au **17 janvier 2027, uniquement les week-ends et pendant les vacances scolaires**.

Sur plus d’un kilomètre, douze scènes animalières évoquent la savane, les forêts équatoriales, les déserts et les côtes océaniques. Avec les enfants, les changements de décor donnent un fil conducteur à la balade: repérer les animaux, comparer les paysages et prendre le temps de regarder les installations.

## Quel billet choisir pour les lanternes?

**Les animaux vivants ne sont pas visibles pendant la soirée.** Pour les observer, il faut visiter la réserve en journée.

La [billetterie officielle](https://www.reserveafricainesigean.fr/billetterie/achat-de-billet/) propose deux formules:

- **Les lanternes seules**: 17,90 € par adulte et 14,50 € par enfant de 4 à 14 ans inclus. Ce billet donne uniquement accès au festival.
- **Le parc animalier en journée avec les lanternes**: 34 € par adulte et 24 € par enfant de 4 à 14 ans inclus. L’accès au festival est compris sans supplément les jours où il a lieu.

La réserve indique dans sa [FAQ](https://www.reserveafricainesigean.fr/infos-pratiques/faq/) que l’entrée est gratuite pour les moins de 4 ans, avec un justificatif d’âge susceptible d’être demandé.

L’achat des entrées en ligne est obligatoire et leur nombre est limité. Sélectionnez votre date et votre créneau d’arrivée avant de vous déplacer: le festival n’ouvre pas tous les soirs de la période annoncée.

## Venir seulement pour la soirée avec les plus jeunes

La visite nocturne seule évite d’ajouter plusieurs heures au parc animalier avant la promenade.

L’accès au festival est possible de 17h à **18h30, heure de la dernière admission**. Les lanternes s’allument à 17h30 et s’éteignent à 20h, à la fermeture. Une arrivée proche de l’allumage permet de profiter des décors sans prolonger l’attente avec les enfants.

Pour ceux qui marchent encore peu, les poussettes sont autorisées sur les chemins du circuit pédestre, goudronnés et en pente douce selon la FAQ. Les vélos, trottinettes et draisiennes sont interdits. Prévoyez des vêtements chauds pour cette promenade extérieure en soirée.

## Associer le parc animalier et les illuminations

<!-- article-image-body:01 -->

![Girafes photographiées dans la Réserve africaine de Sigean en journée, hors festival des lanternes](/images/articles/2026/11/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille-body-01.webp)

*Photo: [Sacamol](https://commons.wikimedia.org/wiki/File:Girafes_Sigean.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La réserve ouvre à 10h. Pour profiter des deux visites sans trop presser les enfants, gardez du temps pour le déjeuner et les pauses: le safari en voiture dure environ une heure, puis le parcours animalier à pied demande entre deux heures trente et trois heures, selon les [repères de durée de la réserve](https://www.reserveafricainesigean.fr/infos-pratiques/faq/).

Les [horaires d’hiver](https://www.reserveafricainesigean.fr/infos-pratiques/horaires/) imposent deux limites: le circuit en voiture ferme à 16h et le parc animalier à pied à 17h les jours du festival. Une arrivée en fin de matinée laisse davantage de marge qu’un début de visite après le déjeuner.

**Toute sortie est définitive.** Pour voir les lanternes avec votre billet de journée, vous devez rester dans l’enceinte de la réserve. Une pause à l’hébergement entre les deux visites n’est donc pas possible avec le même billet.

Notre guide de la [Réserve Africaine de Sigean entre safari et visite à pied](/articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/) détaille l’organisation des deux circuits.

## Anticiper le repas du soir

Le snack-bar Le Serengeti reste ouvert jusqu’à 19h pendant le festival, mais **les plats chauds sont annoncés seulement jusqu’à 17h** sur la [page restauration](https://www.reserveafricainesigean.fr/infos-pratiques/restauration-pique-nique/). Son ouverture en soirée ne garantit donc pas un dîner chaud après les lanternes.

Pour une journée complète, vous pouvez aussi apporter votre repas et utiliser les aires de pique-nique. Prévoyez le dîner avant la visite ou au retour, selon l’heure à laquelle vous souhaitez repartir.

## Passer la nuit à Sigean

Si vous transformez la sortie en week-end, un hébergement à Sigean permet de limiter le trajet après les illuminations. [La Barbacane sur Booking.com](https://www.booking.com/hotel/fr/la-barbacane-sigean.fr.html) propose un logement de trois chambres avec cuisine, utile pour préparer le repas du retour.

Renseignez vos dates et l’âge des enfants pour vérifier les disponibilités, le prix total et les conditions d’annulation. Convenez de l’heure d’arrivée avec l’hébergement avant de partir à la réserve.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | Réserve Africaine de Sigean: combien de temps prévoir entre safari et visite à pied ? | sorties | Sigean, Aude, Occitanie
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-tete-de-mioche-2027-a-l-horme-quels-spectacles-choisir-avec-les-enfants/ | Festival Tête de mioche 2027 à L'Horme: quels spectacles choisir avec les enfants ? | evenements | L'Horme, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/evenements/les-expressifs-2026-a-poitiers-trois-jours-de-spectacles-gratuits/ | Les Expressifs 2026 à Poitiers: trois jours de spectacles gratuits | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/nuits-indiennes-2026-2027-au-jardin-d-acclimatation-en-famille/ | Nuits Indiennes 2026-2027 au Jardin d’Acclimatation: billets et horaires en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/sorties/chateau-et-remparts-de-carcassonne-en-famille-preparer-la-visite-en-hiver/ | Château et remparts de Carcassonne en famille: préparer la visite en hiver | sorties | Carcassonne, Aude, Occitanie
- /articles/voyages/narbonne-en-famille-hors-saison-un-week-end-entre-romains-halles-et-canal/ | Narbonne en famille hors saison: un week-end entre Romains, Halles et canal | voyages | Narbonne, Aude, Occitanie
- /articles/evenements/carnaval-de-limoux-2027-en-famille-dates-fecos-et-conseils-pratiques/ | Carnaval de Limoux 2027 en famille: dates, Fécos et conseils pratiques | evenements | Limoux, Aude, Occitanie
- /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | Saint-Nicolas 2026 à Carcassonne: campements médiévaux et marche aux flambeaux en famille | evenements | Carcassonne, Aude, Occitanie
- /articles/voyages/gouffre-geant-de-cabrespine-en-famille-quelle-visite-choisir-en-2026/ | Gouffre Géant de Cabrespine en famille: quelle visite choisir en 2026? | voyages | Cabrespine, Aude, Occitanie
- /articles/voyages/carcassonne-en-famille-1-ou-2-jours-billets-et-budget-a-prevoir/ | Carcassonne en famille: 1 ou 2 jours, billets et budget à prévoir | voyages | Carcassonne, Aude, Occitanie
- /articles/sorties/petit-archeologue-puilaurens-famille-2026/ | Le petit archéologue à Puilaurens: un jeu de piste en famille | sorties | Puilaurens, Aude, Occitanie
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie

### Historique Radar lié

- refresh | /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | 2026-12-16T10:48:39.657Z
- opportunity | /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | 2026-10-13T05:01:12.150Z
- opportunity | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-10-22T09:37:18.560Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-13T10:29:37.013Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-29T13:36:14.323Z
- opportunity | /articles/evenements/nuits-indiennes-2026-2027-au-jardin-d-acclimatation-en-famille/ | 2026-10-09T14:37:47.734Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-10-02T18:25:59.965Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-11-21T13:54:20.292Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-10-27T00:35:14.931Z
- refresh | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-11-17T06:29:57.590Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
