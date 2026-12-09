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
title: "Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ?"
subtitle: Marionnettes, contes musicaux et rendez-vous avant les congés
summary: "Trois spectacles jeune public à Nantes en février 2027: comparez les âges conseillés, les horaires et les budgets pour préparer votre sortie."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 3
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: /images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp
  alt: La Compagnie du Café-Théâtre à Nantes
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md
  targetSha: f590ba5eba1fe81074ca6b2379b3dc47e25f8b9b
  targetUrl: /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/
  decision: Choisir un spectacle réellement programmé pendant les deux semaines des vacances d'hiver 2027 à Nantes, selon l'âge de chaque enfant, les dates, les horaires et le prix total des billets.
  affiliationPotential: "Conserver l'hébergement Booking Aparthotel Adagio Nantes Centre (studios familiaux pour quatre vérifiés, disponibilité aux dates non contrôlée). Pour les billets, aucune offre exacte vérifiée chez Tiqets, GetYourGuide ou Klook: consulter les billetteries responsables; l'offre Eventim existante pour Un animal, des amis mots est annoncée dès 14 €, à comparer aux tarifs directs du théâtre de 10/12 € hors frais sans supposer le prix final."
  gsc:
    retrievedAt: 2026-12-09T08:49:49.706Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Visibilité récente : 63 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-05
    recentEnd: 2026-12-07
    peakImpressions: 63
    recentImpressions: 20
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.286
    focusQueries:
      - spectacle enfant nantes 2027
      - autres spectacles
      - janvier ou février 2027
      - nantes
      - spectacle enfants nantes 2027
---

## Mission retenue

Améliorer le guide des spectacles jeune public à Nantes autour des vacances d'hiver **du 20 février au 7 mars 2027**. Il présente trois spectacles mais laisse de côté plusieurs représentations confirmées pendant les congés, notamment pour les plus jeunes.

## Pourquoi cette mission

L'omission empêche une famille avec un enfant de **2 ans** de voir deux choix de spectacle pendant les vacances. Le Théâtre de Jeanne confirme **Tambouille & Cocotte** du 22 au 26 février, dès 2 ans, puis **Gabilolo à la ferme** du 28 février au 7 mars, de 2 à 8 ans. La Compagnie du Café-Théâtre confirme **L'Enfant Psy** du 23 au 25 février, qui complète le programme musical. Autre amélioration décisionnelle: pour **Un animal, des amis mots**, l'article cite « dès 14 € » via Eventim alors que le théâtre affiche 10 € enfant et 12 € adulte, hors frais. Le signal GSC (63 puis 20 impressions sur trois jours) reste **uncertain**: aucune cause SEO démontrée.

## Décision du lecteur

Identifier un spectacle adapté aux enfants dès 2, 3 ou 5 ans, choisir entre première et deuxième semaine de vacances, éviter les séances antérieures aux congés et comparer un budget familial sans mélanger prix d'appel et frais de réservation.

## Faits à traiter

- **Préserver** Le Petit Prince (dès 5 ans, ~50 min, 19–27 février, 10 € de 18 mois à 11 ans / 12 € dès 12 ans hors frais), Les émotions de la planète (26–27 février, 11 h, 10 € enfant / 15 € adulte, durée et âge à vérifier), Un animal, des amis mots (3–10 ans, ~50 min, 10, 14 et 17 février **avant vacances**). Garder crédits de l'image, adresses, contact, conseils et hébergement.
- **Ajouter de façon concise** Tambouille & Cocotte (dès 2 ans, 45 min, 22–26 février à 11 h, 10/12 € hors frais), Gabilolo à la ferme (2–8 ans, ~50 min, 28 février–7 mars, séances après-midi selon jour, 10/12 € hors frais), L'Enfant Psy (23–25 février à 11 h, 10 € enfant / 15 € adulte; **âge conseillé et durée à confirmer**, ne rien inventer). Éviter de transformer le guide en catalogue.
- Clarifier **tarif d'admission vs âge conseillé** et frais; à 2 ans, Tambouille ou Gabilolo sont plus cohérents que Le Petit Prince conseillé dès 5 ans. Pour Un animal, des amis mots, afficher les tarifs officiels 10/12 € **hors frais**, distinguer du prix Eventim à partir de 14 € et ne pas affirmer que le total est toujours inférieur sans comparer les frais.
- Conserver la zone B (début vacances après les cours du 20 février, reprise 8 mars). **Réviser eventEndsAt** si le guide couvre les représentations jusqu'au 7 mars (actuellement 27 février): ne pas laisser disparaître la page alors que les vacances continuent.
- Préserver la sélection Booking de l'Aparthotel Adagio Nantes Centre, avec studio familial quatre places, sous réserve de disponibilité; garder lien vers le musée Dobrée.

## Sources de départ

- Ministère, calendrier scolaire 2026–2027: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
- Théâtre de Jeanne, programmation jeune public: https://www.theatre-jeanne.com/spectacles-enfants/
- Théâtre de Jeanne, Tambouille & Cocotte: https://www.theatre-jeanne.com/spectacle/tambouille-cocotte/2027-02-22/
- Théâtre de Jeanne, Gabilolo à la ferme: https://www.theatre-jeanne.com/spectacle/gabilolo-a-la-ferme/2027-02-28/
- Théâtre de Jeanne, Le Petit Prince: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
- Théâtre de Jeanne, Un animal, des amis mots: https://www.theatre-jeanne.com/spectacle/un-animal-des-amis-mots/2027-02-10/
- Compagnie du Café-Théâtre, L'Enfant Psy: https://nantes-spectacles.com/spectacle/lenfant-psy-roberdam-nantes/
- Compagnie du Café-Théâtre, Les émotions de la planète: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/

## Affiliation

Une entrée principale en billetterie partenaire n'est pas vérifiée pour ces représentations; ne pas en inventer. Conserver le logement sur Booking comme option pour familles en séjour et éviter de promettre prix ou disponibilité.

## Continuations internes

- Le guide Fam Space du musée Dobrée, présent sur `master`, reste le prolongement naturel d'une visite en ville.
- Ne pas recopier le contenu de l'article spécifique Fam Space sur La Folle Journée de Nantes 2027: sujet distinct.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/index.md

---
title: "Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ?"
subtitle: Marionnettes, contes musicaux et rendez-vous avant les congés
summary: "Trois spectacles jeune public à Nantes en février 2027: comparez les âges conseillés, les horaires et les budgets pour préparer votre sortie."
slug: spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances
status: published
publishedAt: 2026-11-28T01:57:17+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 3
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: evenements|nantes|spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances|2026
  keywords:
    - spectacles enfants Nantes février 2027
    - vacances hiver Nantes
    - théâtre jeune public Nantes
image:
  src: "/images/articles/2026/11/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances.webp"
  alt: "La Compagnie du Café-Théâtre à Nantes"
sources:
  - title: Ministère de l'Éducation nationale - Calendrier scolaire
    url: https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148
  - title: Théâtre de Jeanne - Le Petit Prince
    url: https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/
  - title: Nantes Métropole - Un animal, des amis mots
    url: https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots
  - title: Eventim - Un Animal, des Amis Mots
    url: https://www.eventim.fr/artist/un-animal-des-amis-mots/
  - title: Nantes Spectacles - Les émotions de la planète
    url: https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/
affiliate:
  enabled: true
  type: travel
  destination: Nantes
---
<!-- article-image-credit -->
*Photo: [Lacompagnie44](https://commons.wikimedia.org/wiki/File:La_Compagnie_du_Caf%C3%A9-Th%C3%A9%C3%A2tre.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Nantes, les vacances d'hiver 2027 offrent notamment l'occasion de découvrir Le Petit Prince sur scène ou un conte musical consacré à notre relation avec la Terre. Pour les plus petits, un concert autour des animaux est également prévu avant les congés.

L'académie de Nantes appartient à la zone B: selon le [calendrier scolaire officiel](https://www.education.gouv.fr/calendrier-scolaire-toutes-les-dates-des-cours-et-des-vacances-100148), les cours se terminent le samedi 20 février et reprennent le lundi 8 mars 2027. Les enfants qui n'ont pas classe le samedi sont en vacances dès le vendredi soir.

## Dès 5 ans: Le Petit Prince au Théâtre de Jeanne

Cette adaptation du récit de Saint-Exupéry associe comédiens et grandes marionnettes. Le format d'environ 50 minutes permet de découvrir les personnages et les rencontres du héros sans devoir connaître le livre.

Le théâtre annonce les séances suivantes:

- Vendredi 19 février à 14h (avant les vacances).
- Samedis 20 et 27 février à 16h.
- Dimanche 21 février à 15h.
- Lundi 22 et vendredi 26 février à 14h30.
- Du mardi 23 au jeudi 25 février à 14h30 ou 16h.

Les places coûtent 10 € de 18 mois à 11 ans et 12 € à partir de 12 ans, hors frais de réservation. Comptez donc 44 € pour deux adultes et deux enfants de 5 à 11 ans. Attention: l'âge auquel une place devient payante ne correspond pas à l'âge conseillé pour apprécier le spectacle.

La salle se trouve au 5 rue des Salorges. Les horaires, les tarifs et la réservation sont accessibles sur la [fiche du Petit Prince au Théâtre de Jeanne](https://www.theatre-jeanne.com/spectacle/le-petit-prince-dantoine-de-saint-exupery/2027-02-20/). Pour venir avec un enfant de moins de 18 mois, contactez préalablement le théâtre au 06 99 10 76 05.

## Une sortie musicale en matinée: Les émotions de la planète

Roberdam propose un spectacle chanté à deux voix autour des relations entre les humains et leur environnement. C'est une autre façon d'aborder l'écologie avec les enfants, en passant par les émotions plutôt que par une leçon.

Les représentations ont lieu les vendredi 26 et samedi 27 février à 11h, à La Compagnie du Café-Théâtre, au 6 rue des Carmélites. Cette salle de 95 places se situe dans le centre de Nantes, près des arrêts de tramway Bouffay et Duchesse Anne.

Les billets sont annoncés à 10 € pour les enfants et 15 € pour les adultes, soit 50 € pour une famille de quatre personnes (deux adultes et deux enfants). L'âge conseillé et la durée restent à confirmer auprès de la salle, notamment pour un enfant de maternelle. La [fiche du spectacle de Roberdam](https://nantes-spectacles.com/spectacle/emotions-de-la-planete-roberdam/) donne accès à la billetterie.

## Dès 3 ans: un concert avant les vacances nantaises

Si votre enfant préfère les chansons aux histoires parlées, Un animal, des amis mots, de Laurent Deschamps, mêle différents styles musicaux à une aventure dans une ferme. Les personnages sont fabriqués avec des matériaux récupérés.

Ce rendez-vous destiné aux 3-10 ans dure 50 minutes. Il est annoncé au Théâtre de Jeanne les mercredis 10 et 17 février à 14h30 ainsi que le dimanche 14 février à 15h. Ces trois dates précèdent les vacances de la zone B, mais peuvent convenir aux familles disponibles le mercredi ou le dimanche.

L'[agenda de Nantes Métropole](https://openagenda.com/eu/nantesmetropole/events/77081258_jeune-public-concertconte-musical-un-animal-des-amis-mots) indique les séances et renvoie vers la réservation du théâtre. Les billets sont proposés à partir de 14 € sur [Eventim](https://www.eventim.fr/artist/un-animal-des-amis-mots/); vérifiez le tarif applicable à votre enfant auprès du théâtre.

## Prolonger la sortie par un week-end à Nantes

Si vous venez de loin, l'[Aparthotel Adagio Nantes Centre](https://www.booking.com/hotel/fr/adagio-city-aparthotel-nantes-centre.fr.html), près de la gare, propose des studios équipés pouvant accueillir quatre personnes. Vérifiez le prix et les disponibilités pour vos dates après avoir choisi votre spectacle.

Pour compléter le programme avec une visite adaptée à l'âge des enfants, découvrez aussi notre [guide du musée Dobrée en famille](https://www.fam-space.fr/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | Festi'Mômes 2026 à Nantes: séances, spectacles et tarifs en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/broyeur-de-vegetaux-a-nantes-metropole-acheter-a-plusieurs-ou-profiter-des-operations-gratuites/ | Broyeur de végétaux à Nantes Métropole: acheter à plusieurs ou profiter des opérations gratuites ? | maison | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/tarification-solidaire-naolib-a-nantes-combien-paie-une-famille-et-comment-faire-la-demande/ | Tarification solidaire Naolib à Nantes: combien paie une famille et comment faire la demande? | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/folie-plantes-nantes-2026-famille/ | Folie des plantes 2026 à Nantes: un week-end gratuit à découvrir en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/voyage-a-nantes-2026-en-famille/ | Voyage à Nantes 2026 en famille: parcours court et plan | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/chateau-de-chateaubriant-en-famille-une-sortie-a-petit-budget/ | Château de Châteaubriant en famille, une sortie à petit budget | bons-plans | Châteaubriant, Loire-Atlantique, Pays de la Loire
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- opportunity | /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | 2026-10-17T11:48:00.184Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z
- refresh | /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | 2026-11-11T11:27:51.931Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
