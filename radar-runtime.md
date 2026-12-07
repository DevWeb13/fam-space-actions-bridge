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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Ferme des Chanteraines en famille: animaux, ateliers et balade gratuite"
subtitle: À Villeneuve-la-Garenne, une sortie nature à organiser au rythme des enfants
summary: "Visite gratuite, animaux, jardin et ateliers sur réservation: les informations pratiques pour découvrir la ferme des Chanteraines en famille."
slug: ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite
status: published
publishedAt: 2026-11-21T09:59:21+01:00
updatedAt: null
category: activites
readingTime: 3
location:
  city: Villeneuve-la-Garenne
  department: Hauts-de-Seine
  region: Île-de-France
topic:
  key: activites|villeneuve-la-garenne|ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite|2026
  keywords:
    - ferme des Chanteraines en famille
    - ferme pédagogique Villeneuve-la-Garenne
    - parc des Chanteraines enfants
image:
  src: /images/articles/2026/11/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite.webp
  alt: Bâtiments de la ferme éducative du parc des Chanteraines à Villeneuve-la-Garenne
sources:
  - title: Département des Hauts-de-Seine - La ferme des Chanteraines
    url: https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines
  - title: Destination Hauts-de-Seine - Ferme des Chanteraines
    url: https://destination.hauts-de-seine.fr/cdt92/ferme-des-chanteraines-villeneuve-la-garenne.html
  - title: Département des Hauts-de-Seine - Décoration de l'arbre de Noël à la ferme
    url: https://www.hauts-de-seine.fr/toutes-les-actualites/detail/decoration-de-larbre-de-noel-a-la-ferme-du-parc-departemental-des-chanteraines
  - title: Département des Hauts-de-Seine - FAQ du parc des Chanteraines
    url: https://www.hauts-de-seine.fr/faq-parc-departemental-des-chanteraines
  - title: Département des Hauts-de-Seine - Parc des Chanteraines
    url: https://www.hauts-de-seine.fr/le-parc-des-chanteraines
affiliate:
  enabled: true
  type: travel
  destination: Villeneuve-la-Garenne
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(11)/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/index.md
  targetSha: 02d8f1aa5f774c7cacb7bdba41b347fa5162f5da
  targetUrl: /articles/activites/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/
  decision: Savoir quand venir à la ferme gratuitement, choisir un atelier réellement à venir selon l'âge des enfants et prolonger la visite dans le bon secteur du parc.
  affiliationPotential: "Aucun billet partenaire pour la ferme et ses ateliers gratuits. Deux hébergements Booking.com figurent déjà dans l'article pour un vrai séjour en Île-de-France : vérifier leur pertinence et leur disponibilité, sans les présenter comme nécessaires à cette sortie."
  gsc:
    retrievedAt: 2026-12-07T09:36:37.317Z
    dataThrough: 2026-12-05
    signal: uncertain
    basis: "Visibilité récente : 56 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-25
    peakEnd: 2026-11-27
    recentStart: 2026-12-03
    recentEnd: 2026-12-05
    peakImpressions: 56
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.111
    focusQueries:
      - aire de jeux parc des chanteraines
      - ferme des chanteraines
      - ferme chantereine
      - ferme de chanteraines villeneuve la garenne
      - ferme de villeneuve la garenne
---

## Mission retenue
Actualiser et rendre plus utile le guide de la ferme pédagogique des Chanteraines à Villeneuve-la-Garenne, sans changer son angle de sortie gratuite en famille.

## Pourquoi cette mission
L'article figure parmi les chutes rapides d'impressions GSC, mais la cause SEO n'est pas établie. Lacune indépendante confirmée : il présente encore l'atelier du **2 décembre 2026** comme « à venir », alors qu'il est passé, et ignore les ateliers officiellement annoncés pour les vacances de décembre.

## Décision du lecteur
Choisir entre une visite libre gratuite aux heures d'ouverture et un atelier daté sur inscription adapté à l'âge des enfants ; savoir où entrer et comment compléter la sortie dans le parc.

## Faits à traiter
- Retirer la présentation de l'animation du 2 décembre comme future ; garder l'explication durable « visite libre / atelier sur réservation ».
- Calendrier officiel à vérifier avant rédaction : **22 décembre** potager d'hiver dès 3 ans ; **24 décembre** équidés dès 5 ans ; **29 décembre** potager d'hiver dès 6 ans ; **31 décembre** oiseaux du parc dès 6 ans. Ateliers annoncés à **10 h**, **1 h 30**, **gratuits sur inscription** par courriel ; ne pas promettre de places disponibles, ni confondre cet horaire spécifique avec l'ouverture ordinaire.
- Confirmer les horaires d'hiver de la **ferme** : semaine 13 h–16 h 15, week-end 10 h–16 h 15 ; les distinguer de ceux du **parc** (8 h–17 h de novembre à janvier). Conserver le repère d'entrée des Hautes Bornes, 89 boulevard Charles-de-Gaulle, et les indications de transport déjà utiles.
- Répondre sans extrapoler aux familles cherchant aussi des jeux : distinguer la ferme du grand parc ; l'aire de jeux d'eau du secteur des Fiancés est **estivale**, non une activité disponible en décembre. Utiliser les plans/FAQ officiels plutôt que prétendre que tous les jeux sont près de la ferme.
- Préserver les descriptions utiles des animaux, du jardin, de la promenade, les précautions d'accessibilité et les liens de sources déjà pertinents. Pas de changement de date cosmétique.

## Sources de départ
- Département, fiche de la ferme, calendrier et horaires : https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines
- Département, ateliers de vacances (dates, âges, durée, inscription) : https://www.hauts-de-seine.fr/agenda/detail/vacances-a-la-ferme
- Département, FAQ parc et jeux d'eau saisonniers : https://www.hauts-de-seine.fr/faq-parc-departemental-des-chanteraines
- Département, parc et entrées : https://www.hauts-de-seine.fr/le-parc-des-chanteraines

## Affiliation
L'entrée et les ateliers n'appellent aucune billetterie affiliée. Pour un séjour plus large, conserver au maximum une ou deux offres d'hébergement réellement pertinentes après vérification ; les deux liens Booking.com existants ne garantissent pas la disponibilité aux dates du lecteur. Aucune offre partenaire ne doit remplacer l'information officielle sur la ferme.

## Continuations internes
- Garder le lien existant vers la destination Hauts-de-Seine pour préparer d'autres sorties, sans dupliquer sa portée géographique.
- L'article général « Ferme pédagogique en famille » peut compléter les critères de choix selon l'âge ; ne pas répéter son contenu ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/index.md

---
title: "Ferme des Chanteraines en famille: animaux, ateliers et balade gratuite"
subtitle: À Villeneuve-la-Garenne, une sortie nature à organiser au rythme des enfants
summary: "Visite gratuite, animaux, jardin et ateliers sur réservation: les informations pratiques pour découvrir la ferme des Chanteraines en famille."
slug: ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite
status: published
publishedAt: 2026-11-21T09:59:21+01:00
updatedAt: null
category: activites
readingTime: 3
location:
  city: Villeneuve-la-Garenne
  department: Hauts-de-Seine
  region: Île-de-France
topic:
  key: activites|villeneuve-la-garenne|ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite|2026
  keywords:
    - ferme des Chanteraines en famille
    - ferme pédagogique Villeneuve-la-Garenne
    - parc des Chanteraines enfants
image:
  src: "/images/articles/2026/11/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite.webp"
  alt: "Bâtiments de la ferme éducative du parc des Chanteraines à Villeneuve-la-Garenne"
sources:
  - title: Département des Hauts-de-Seine - La ferme des Chanteraines
    url: https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines
  - title: Destination Hauts-de-Seine - Ferme des Chanteraines
    url: https://destination.hauts-de-seine.fr/cdt92/ferme-des-chanteraines-villeneuve-la-garenne.html
  - title: Département des Hauts-de-Seine - Décoration de l'arbre de Noël à la ferme
    url: https://www.hauts-de-seine.fr/toutes-les-actualites/detail/decoration-de-larbre-de-noel-a-la-ferme-du-parc-departemental-des-chanteraines
  - title: Département des Hauts-de-Seine - FAQ du parc des Chanteraines
    url: https://www.hauts-de-seine.fr/faq-parc-departemental-des-chanteraines
  - title: Département des Hauts-de-Seine - Parc des Chanteraines
    url: https://www.hauts-de-seine.fr/le-parc-des-chanteraines
affiliate:
  enabled: true
  type: travel
  destination: Villeneuve-la-Garenne
---
<!-- article-image-credit -->
*Photo: [P.poschadel](https://commons.wikimedia.org/wiki/File:Villeneuve-la-Garenne_(92),_parc_d%C3%A9pt._des_Chanteraines,_ferme_1.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Villeneuve-la-Garenne, la ferme pédagogique des Chanteraines propose une sortie gratuite autour des animaux et du jardin, au cœur d'un grand parc départemental. Avec de jeunes enfants, on peut prendre le temps d'observer les enclos, puis prolonger la visite par une promenade. Les ateliers, eux, nécessitent une réservation.

## Observer les animaux et découvrir le jardin

<!-- article-image-body:01 -->

![Abeille domestique posée sur une fleur dans le parc des Chanteraines](/images/articles/2026/11/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite-body-01.webp)

*Photo: [Alexis Lours](https://commons.wikimedia.org/wiki/File:Apis_mellifera_on_a_flower.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Moutons, chèvres et autres animaux de ferme vivent dans un ensemble de bâtiments inspirés des fermes du Vexin, avec notamment une grange, un poulailler et des enclos. Les enfants découvrent les animaux à leur rythme, sans avoir à suivre un parcours imposé. Leur présence dans chaque enclos peut varier.

Le jardin en permaculture permet aussi de parler des plantes, des insectes et du travail de la terre. La ferme présente l'éco-pâturage: des moutons et des chèvres contribuent à entretenir certains espaces verts du parc. La [présentation officielle de la ferme](https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines) détaille ces activités.

## Visite libre ou atelier: que choisir?

**La visite libre est gratuite**, sans réservation d'atelier. Elle permet de découvrir les lieux et les animaux pendant les horaires d'ouverture, mais ne garantit ni animation encadrée ni rencontre avec les soigneurs.

Les **ateliers pédagogiques** suivent un calendrier spécifique. Les thèmes, les âges minimums et les places disponibles changent selon les séances. Les enfants restent sous la responsabilité d'un parent ou d'un responsable légal.

Un exemple à venir: le **mercredi 2 décembre 2026**, à partir de 13 h 30, le Département annonce un atelier pain d'épices dès 6 ans (15 places), un atelier de boules de Noël dès 3 ans (12 places), puis une décoration collective de l'arbre. Cette programmation est ponctuelle, et les places peuvent être épuisées. Retrouvez les annonces sur la [page officielle de la ferme](https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines).

Pour connaître les modalités et réserver un atelier, écrivez à **fermedeschanteraines-reservations@hauts-de-seine.fr**.

## Compléter la visite par une promenade

<!-- article-image-body:02 -->

![Vue du lac des Chanteraines depuis le belvédère du parc à Gennevilliers](/images/articles/2026/11/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite-body-02.webp)

<!-- /article-image-body:02 -->

Après la ferme, les allées du secteur des Hautes Bornes permettent de marcher près des espaces verts et de l'étang. Avec des petits, mieux vaut rester dans ce secteur plutôt que chercher à parcourir tout le parc. La [présentation du parc](https://www.hauts-de-seine.fr/le-parc-des-chanteraines) aide à repérer les différents espaces.

Une grande partie du parc dispose de chemins stabilisés et d'accès adaptés, mais cela ne garantit pas l'accessibilité de chaque partie de la ferme. En cas de besoin particulier, renseignez-vous directement avant la visite. Par mauvais temps, le parc peut fermer exceptionnellement.

## Adresse, horaires et accès

**Adresse:** entrée des Hautes Bornes, 89 boulevard Charles-de-Gaulle, 92390 Villeneuve-la-Garenne.

D'après le [Département des Hauts-de-Seine](https://www.hauts-de-seine.fr/le-parc-des-chanteraines/la-ferme-des-chanteraines), les horaires d'hiver de la ferme sont:

- Du lundi au vendredi: **13 h à 16 h 15**.
- Samedi et dimanche: **10 h à 16 h 15**.

La fiche de Destination Hauts-de-Seine mentionne une fermeture à 16 h 30 en hiver. Pour éviter une arrivée trop tardive, retenez l'horaire plus prudent de **16 h 15** et vérifiez avant de partir. Les horaires peuvent changer lors de circonstances exceptionnelles.

Le **parc**, distinct de la ferme, est ouvert de **8 h à 17 h de novembre à janvier** selon sa [FAQ officielle](https://www.hauts-de-seine.fr/faq-parc-departemental-des-chanteraines). Les sorties commencent à être organisées avant la fermeture des portails.

En transports, le **RER C** dessert la gare de Gennevilliers, d'où l'on peut traverser le parc. Le **bus 137** dessert également le secteur. Le **tramway T1** permet d'accéder au parc côté Gennevilliers, avec davantage de marche jusqu'à la ferme. Préparez votre trajet jusqu'à l'entrée des Hautes Bornes.

## Et pour un séjour dans les Hauts-de-Seine?

Si vous visitez la région parisienne sur plusieurs jours, deux appartements à Villeneuve-la-Garenne peuvent servir de point de départ: [Très joli appartement mignon confortable à Paris Villeneuve-la-Garenne](https://www.booking.com/hotel/fr/tres-joli-appartement-mignon-confortable-a-paris-villeneuve-la-garenne.html), annoncé avec deux chambres et une capacité de quatre personnes, et [Escale Cosy à Villeneuve](https://www.booking.com/hotel/fr/escale-cosy-a-villeneuve.fr.html), avec cuisine. Vérifiez les couchages, les tarifs et la disponibilité pour vos dates.

Pour organiser d'autres visites, consultez [les sorties en famille dans les Hauts-de-Seine](https://www.fam-space.fr/destinations/ile-de-france/hauts-de-seine/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/parc-de-l-auxois-avec-des-enfants-comment-combiner-animaux-maneges-et-piscine/ | Parc de l'Auxois avec des enfants: comment combiner animaux, manèges et piscine | activites | Arnay-sous-Vitteaux, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/sortie-ferme-pedagogique-en-famille/ | Ferme pédagogique en famille: comment choisir une visite adaptée aux enfants | sorties
- /articles/evenements/la-seine-musicale-en-famille-en-2027-quels-concerts-et-ateliers-selon-l-age/ | La Seine Musicale en famille en 2027: quels concerts et ateliers selon l'âge ? | evenements | Boulogne-Billancourt, Hauts-de-Seine, Île-de-France
- /articles/cuisine/maison-des-fromages-de-chevre-a-celles-sur-belle-visite-et-ateliers-en-famille/ | Maison des Fromages de Chèvre à Celles-sur-Belle: visite et ateliers en famille | cuisine | Celles-sur-Belle, Deux-Sèvres, Nouvelle-Aquitaine
- /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | Foire de Dijon 2026 avec les enfants: gratuités, ateliers et Ferme Côte-d'Or | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/balade-a-velo-autour-de-rennes-quel-parcours-choisir-avec-des-enfants/ | Balade à vélo autour de Rennes: quel parcours choisir avec des enfants? | activites | Rennes, Ille-et-Vilaine, Bretagne
- /articles/activites/cremieu-en-famille-balade-gratuite-dans-la-cite-medievale/ | Crémieu en famille: balade gratuite dans la cité médiévale | activites | Crémieu, Isère, Auvergne-Rhône-Alpes
- /articles/sorties/chateau-de-boutheon-avec-des-enfants-chateau-parc-ou-billet-couple/ | Château de Bouthéon avec des enfants: château, parc ou billet couplé? | sorties | Andrézieux-Bouthéon, Loire, Auvergne-Rhône-Alpes
- /articles/activites/ferme-des-chanteraines-en-famille-animaux-ateliers-et-balade-gratuite/ | Ferme des Chanteraines en famille: animaux, ateliers et balade gratuite | activites | Villeneuve-la-Garenne, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/voyages/sejourner-a-saint-cloud-en-famille-pour-visiter-paris-bon-compromis/ | Séjourner à Saint-Cloud en famille pour visiter Paris: bon compromis? | voyages | Saint-Cloud, Hauts-de-Seine, Île-de-France
- /articles/sorties/cite-de-l-histoire-a-puteaux-est-ce-une-bonne-sortie-avec-des-enfants/ | Cité de l'Histoire à Puteaux: est-ce une bonne sortie avec des enfants? | sorties | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/bons-plans/musees-des-hauts-de-seine-en-famille-les-bons-plans-pour-payer-moins/ | Musées des Hauts-de-Seine en famille: les bons plans pour payer moins | bons-plans | Boulogne-Billancourt, Hauts-de-Seine, Île-de-France
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/depuis-sagone-decouvrir-le-maquis-corse-en-4x4-avec-des-enfants/ | Depuis Sagone, découvrir le maquis corse en 4x4 avec des enfants | activites | Corse-du-Sud, Corse
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/futuroscope-en-famille-choisir-les-attractions-selon-la-taille-et-les-envies/ | Futuroscope en famille: choisir les attractions selon la taille et les envies | activites | Chasseneuil-du-Poitou, Vienne, Nouvelle-Aquitaine
- /articles/activites/petits-architectes-a-la-villa-savoye-de-poissy-une-visite-en-famille/ | Petits architectes à la villa Savoye de Poissy: une visite en famille | activites | Poissy, Yvelines, Île-de-France
- /articles/activites/chateau-de-fontainebleau-en-famille-decouvrir-la-vie-des-souverains/ | Château de Fontainebleau en famille: découvrir la vie des souverains | activites | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/activites/chateau-du-haut-koenigsbourg-en-famille-explorer-la-vie-au-moyen-age/ | Château du Haut-Koenigsbourg en famille: explorer la vie au Moyen Âge | activites | Orschwiller, Bas-Rhin, Grand Est

### Historique Radar lié

- opportunity | /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | 2026-10-21T16:31:41.000Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
