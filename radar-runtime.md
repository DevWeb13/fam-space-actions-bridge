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
title: "Natur’Armor 2027 à Paimpol: préparer sa visite en famille"
subtitle: Ateliers, biodiversité et sorties nature du 19 au 21 février 2027
summary: Natur’Armor revient à Paimpol du 19 au 21 février 2027. Découvrez ce que le festival propose aux familles et les informations à vérifier avant de partir.
slug: natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille
status: published
publishedAt: 2026-11-20T14:35:16+01:00
updatedAt: null
eventEndsAt: 2027-02-21
category: evenements
readingTime: 4
location:
  city: Paimpol
  department: Côtes-d'Armor
  region: Bretagne
topic:
  key: evenements|paimpol|natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille|2026
  keywords:
    - Natur'Armor 2027 Paimpol
    - festival nature Bretagne famille
    - sortie enfants Côtes-d'Armor février 2027
image:
  src: /images/articles/2026/11/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille.webp
  alt: Vue du port de Paimpol en décembre, illustration de la commune accueillant Natur’Armor 2027
sources:
  - title: VivArmor Nature - Festival Natur’Armor
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/
  - title: Côtes d’Armor Destination - Festival Natur’Armor à Paimpol
    url: https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/
  - title: VivArmor Nature - Être bénévole à Natur’Armor
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/etre-benevole-a-naturarmor/
  - title: VivArmor Nature - Infos pratiques de l’édition 2025
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Paimpol
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/index.md
  targetSha: 3228c15082b7889ca3962a5004da5b418d1aaf00
  targetUrl: /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/
  decision: Savoir où se déroulera Natur’Armor 2027 à Paimpol, comment préparer une visite avec des enfants et quelles informations doivent encore être confirmées.
  affiliationPotential: Conserver les hébergements familiaux à Paimpol déjà proposés pour les visiteurs venant de loin; aucune nouvelle offre ni billetterie partenaire non vérifiée.
  gsc:
    retrievedAt: 2026-12-08T06:37:40.255Z
    dataThrough: 2026-12-06
    signal: needs_query_check
    basis: "Visibilité récente : 29 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-04
    recentEnd: 2026-12-06
    peakImpressions: 29
    recentImpressions: 6
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Natur'Armor 2027 Paimpol
      - festival nature Bretagne famille
      - sortie enfants Côtes-d'Armor février 2027
---

## Mission retenue
Actualiser les informations pratiques du festival Natur’Armor 2027 à Paimpol à partir de la page actuelle de l'organisateur, sans refondre le guide familial.

## Pourquoi cette mission
L'article publié dit que l'adresse exacte du festival n'est pas encore annoncée. Or VivArmor Nature a désormais identifié trois lieux d'accueil et publié un courriel de contact dédié. Cette lacune indépendante et vérifiée justifie un refresh utile pour organiser la sortie. Le signal GSC « needs_query_check » et la baisse d'impressions ne prouvent pas une perte de classement ni sa cause; ne pas prétendre qu'une mise à jour la résoudra.

## Décision du lecteur
Repérer les sites concernés à Paimpol, anticiper les déplacements avec les enfants, contacter l'organisateur au besoin et distinguer les renseignements confirmés de ceux encore attendus.

## Faits à traiter
- Maintenir les dates confirmées du vendredi 19 au dimanche 21 février 2027 à Paimpol.
- Remplacer l'affirmation « adresse exacte du lieu d'accueil à revérifier » par les TROIS sites annoncés par VivArmor Nature: gymnase de Kerraoul, centre culturel La Sirène et cinéma associatif Breizh Paimpol. Ne pas attribuer arbitrairement un atelier, une conférence, un horaire ou une séance à l'un des sites: répartition et programme détaillé non encore publiés.
- Ajouter le contact officiel festival@vivarmor.fr pour les questions d'accueil d'enfants, accessibilité, inscriptions et renseignements logistiques; ne pas reprendre comme numéro visiteurs la ligne de bénévolat.
- L'organisateur annonce plus de 50 acteurs de la protection de la biodiversité, mais ne publie pas encore le programme complet. Conserver les activités générales (stands, ateliers enfants, sorties nature, conférences) en distinguant clairement habitudes et programmation 2027 confirmée.
- Ne pas recycler les adresses, horaires 10h-18h, prix ou modalités de 2025 à Quévert comme s'ils valaient pour Paimpol. Les tarifs précis, horaires publics, ateliers et réservations 2027 restent à vérifier.
- Préserver les conseils familiaux existants, les nuances par âge, les avertissements concernant l'hiver, les liens d'hébergements utiles et le maillage Bretagne, sans répétition ni rallonge artificielle.

## Sources de départ
- VivArmor Nature, page actuelle du festival, dates, trois lieux et contact: https://www.vivarmor.fr/festival-naturarmor/
- Côtes d'Armor Destination, fiche événement: https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/
- VivArmor Nature, ancienne page pratique explicitement consacrée à Quévert 2025, à ne pas transposer: https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/

## Affiliation
Conserver les deux pistes d'hébergements familiaux déjà liées à Paimpol si leurs liens restent utiles. Aucune billetterie partenaire Natur’Armor trouvée et aucune offre supplémentaire à insérer artificiellement.

## Continuations internes
- Préserver le lien vers les destinations Bretagne pour prolonger le séjour.
- Laisser à l'organisateur l'annonce future du programme, des activités par site, des prix et des horaires; ne pas les anticiper.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/index.md

---
title: "Natur’Armor 2027 à Paimpol: préparer sa visite en famille"
subtitle: Ateliers, biodiversité et sorties nature du 19 au 21 février 2027
summary: Natur’Armor revient à Paimpol du 19 au 21 février 2027. Découvrez ce que le festival propose aux familles et les informations à vérifier avant de partir.
slug: natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille
status: published
publishedAt: 2026-11-20T14:35:16+01:00
updatedAt: null
eventEndsAt: 2027-02-21
category: evenements
readingTime: 4
location:
  city: Paimpol
  department: Côtes-d'Armor
  region: Bretagne
topic:
  key: evenements|paimpol|natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille|2026
  keywords:
    - Natur'Armor 2027 Paimpol
    - festival nature Bretagne famille
    - sortie enfants Côtes-d'Armor février 2027
image:
  src: "/images/articles/2026/11/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille.webp"
  alt: "Vue du port de Paimpol en décembre, illustration de la commune accueillant Natur’Armor 2027"
sources:
  - title: VivArmor Nature - Festival Natur’Armor
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/
  - title: Côtes d’Armor Destination - Festival Natur’Armor à Paimpol
    url: https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/
  - title: VivArmor Nature - Être bénévole à Natur’Armor
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/etre-benevole-a-naturarmor/
  - title: VivArmor Nature - Infos pratiques de l’édition 2025
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Paimpol
---
<!-- article-image-credit -->
*Photo: [Kev22](https://commons.wikimedia.org/wiki/File:Paimpol_-_Port_11.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **vendredi 19 au dimanche 21 février 2027**, Natur’Armor revient à Paimpol, dans les Côtes-d’Armor. Organisé par **VivArmor Nature**, ce festival invite petits et grands à découvrir la biodiversité bretonne à travers des stands, des rencontres et des animations. Pour une famille, c’est l’occasion de poser des questions à des naturalistes, d’observer des photographies animalières et d’explorer les milieux naturels de la région.

L’[organisateur confirme les dates et la ville](https://www.vivarmor.fr/nos-actions/festival-naturarmor/). Le programme détaillé de cette édition reste toutefois à consulter avant de choisir sa journée.

## Que découvrir avec les enfants?

Natur’Armor réunit habituellement une soixantaine de stands consacrés à la protection de la nature, ainsi que des photographes, des artistes naturalistes et des éditeurs spécialisés. **Des ateliers pour enfants sont proposés sur la plupart des stands**, selon la présentation du festival par VivArmor Nature.

Cette diversité permet de visiter à son rythme: une famille peut s’attarder sur les oiseaux, les insectes ou les paysages bretons selon les thèmes effectivement représentés cette année-là. Les animations précises de chaque exposant ne sont pas encore garanties pour 2027.

Le samedi et/ou le dimanche, le festival propose aussi habituellement un **coin des tout-petits**, des conférences, des siestes sonores et des sorties nature. Ces formats figurent sur la [fiche de Côtes d’Armor Destination](https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/), mais leurs créneaux et conditions d’accès pour Paimpol restent à confirmer.

## Quel parcours selon l’âge des enfants?

**Avec des enfants de 1 à 6 ans**, privilégiez quelques stands et, si son ouverture est confirmée, le coin des tout-petits. VivArmor Nature décrit cet espace dans sa [présentation des missions bénévoles](https://www.vivarmor.fr/nos-actions/festival-naturarmor/etre-benevole-a-naturarmor/). Il est généralement animé le week-end. Une visite courte laisse davantage de liberté pour faire des pauses.

**Avec des enfants plus grands**, commencez par les stands pour repérer un thème qui les intéresse, puis choisissez éventuellement une conférence ou une sortie nature adaptée à leur âge. Vérifiez le public visé, la durée, le lieu de rendez-vous et les éventuelles inscriptions. Les sorties peuvent dépendre de la météo et du nombre de places disponibles.

Le **vendredi 19 février** comporte notamment des animations scolaires prévues dans l’organisation du festival. Pour une visite familiale hors cadre scolaire, le samedi ou le dimanche peut être plus simple, sous réserve des horaires publics définitifs.

## Dates, tarifs et accès: ce qui est confirmé

Le festival est annoncé **du 19 au 21 février 2027 à Paimpol**. La fiche touristique indique une **entrée payante**, sans publier à ce stade de tarif détaillé pour les adultes et les enfants.

L’adresse exacte du lieu d’accueil, les conditions de réservation, les horaires définitifs et les modalités d’accessibilité propres à Paimpol doivent être revérifiés avant le départ. Les informations de bénévolat évoquent des horaires d’accueil, mais elles ne remplacent pas une fiche pratique définitive destinée aux visiteurs.

Attention: la page [« Infos pratiques » de VivArmor Nature](https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/) décrit encore **l’édition 2025 à Quévert**. Ses prix, son adresse et ses indications d’accès ne doivent pas être appliqués automatiquement à l’édition 2027.

Avant de partir, consultez les [annonces de VivArmor Nature](https://www.vivarmor.fr/nos-actions/festival-naturarmor/) pour confirmer le lieu, les tarifs, l’accès avec une poussette ou un fauteuil roulant et les activités nécessitant une inscription. Pour une sortie extérieure en février, prévoyez des vêtements adaptés à la pluie et au froid.

## Prolonger la sortie par un séjour à Paimpol

Une journée peut suffire pour parcourir les stands. Si vous venez de loin ou souhaitez découvrir le port et le centre-ville, rester une nuit permet de profiter de Paimpol sans concentrer toutes les visites sur la même journée.

Pour quatre personnes, deux logements à examiner sont [Le coco(n) Paimpolais](https://www.booking.com/hotel/fr/le-coco-n-paimpolais-classe-2-etoiles.fr.html), avec deux chambres et une cuisine, et [Échappée Paimpolaise](https://www.booking.com/hotel/fr/echappee-paimpolaise.fr.html), avec une chambre et un canapé-lit. Ce dernier appartement se trouve au premier étage, avec un escalier non adapté aux personnes à mobilité réduite. **Les disponibilités, prix et conditions d’annulation pour février 2027 restent à vérifier** avant toute réservation.

Pour préparer d’autres découvertes dans la région, parcourez également [les idées de sorties en Bretagne sur Fam Space](https://www.fam-space.fr/destinations/bretagne/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/cuisine/biscuiterie-menou-a-plougonver-une-visite-gratuite-a-prevoir-avec-les-enfants/ | Biscuiterie Ménou à Plougonver: une visite gratuite à prévoir avec les enfants | cuisine | Plougonver, Côtes-d'Armor, Bretagne
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/ | La Vallée des Saints à Carnoët: visiter les géants de granit en famille | voyages | Carnoët, Côtes-d'Armor, Bretagne
- /articles/maison/secheresse-dans-les-cotes-d-armor-ce-qui-est-interdit-a-la-maison/ | Sécheresse dans les Côtes-d'Armor: ce qui est interdit à la maison | maison | Saint-Brieuc, Côtes-d'Armor, Bretagne
- /articles/activites/famille-kreizy-centre-bretagne-2026/ | La Famille Kreizy 2026 en Centre-Bretagne: 12 aventures et 3 badges à collectionner | activites | Rostrenen, Côtes-d’Armor, Bretagne
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | Natur’Armor 2027 à Paimpol: préparer sa visite en famille | evenements | Paimpol, Côtes-d'Armor, Bretagne
- /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | Ludothèques autour de Dinan: emprunter des jeux pour la maison | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/sorties/ile-de-brehat-en-famille-hors-saison-bateau-balades-et-marees/ | Île de Bréhat en famille hors saison: bateau, balades et marées | sorties | Île-de-Bréhat, Côtes-d'Armor, Bretagne
- /articles/bons-plans/la-roche-jagu-en-famille-a-l-automne-hiver-2026-parc-gratuit-tarifs-et-jours-d-ouverture/ | La Roche-Jagu en famille à l'automne-hiver 2026: parc gratuit, tarifs et jours d'ouverture | bons-plans | Ploëzal, Côtes-d'Armor, Bretagne
- /articles/activites/sept-iles-en-bateau-avec-des-enfants-tarifs-duree-et-conseils-depuis-perros-guirec/ | Sept-Îles en bateau avec des enfants: tarifs, durée et conseils depuis Perros-Guirec | activites | Perros-Guirec, Côtes-d'Armor, Bretagne
- /articles/voyages/perros-guirec-en-famille-ou-dormir-selon-votre-programme/ | Perros-Guirec en famille: où dormir selon votre programme | voyages | Perros-Guirec, Côtes-d'Armor, Bretagne
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- refresh | /articles/voyages/la-vallee-des-saints-a-carnoet-visiter-les-geants-de-granit-en-famille/ | 2026-11-21T20:28:50.734Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-11T22:30:20.462Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-26T09:34:30.693Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
