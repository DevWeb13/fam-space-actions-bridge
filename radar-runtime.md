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

## Candidat validé de la phase précédente

---
title: "Natur’Armor 2027 à Paimpol: préparer sa visite en famille"
subtitle: Trois lieux, animations nature et conseils du 19 au 21 février 2027
summary: Natur’Armor revient du 19 au 21 février 2027 sur trois sites à Paimpol. Repérez les lieux, les activités familiales et les informations encore à confirmer.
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
  - title: VivArmor Nature - Festival Natur’Armor 2027
    url: https://www.vivarmor.fr/festival-naturarmor/
  - title: Côtes d’Armor Destination - Festival Natur’Armor à Paimpol
    url: https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/
  - title: VivArmor Nature - Informations pratiques de l’édition 2025 à Quévert
    url: https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Paimpol
radar:
  schemaVersion: 1
  phase: 2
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

<!-- article-image-credit -->
*Photo: [Kev22](https://commons.wikimedia.org/wiki/File:Paimpol_-_Port_11.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **vendredi 19 au dimanche 21 février 2027**, Natur’Armor revient à Paimpol, dans les Côtes-d’Armor. Organisé par **VivArmor Nature**, ce festival permet aux familles de rencontrer des passionnés de biodiversité, de découvrir les milieux naturels bretons et de profiter d’animations adaptées à différents âges. L’organisateur annonce **plus de 50 acteurs de la protection de la biodiversité** pour cette édition.

Trois lieux d’accueil sont désormais connus. En revanche, le programme détaillé et la répartition des activités ne sont pas encore publiés.

## Où se déroulera Natur’Armor 2027 à Paimpol?

Selon la [page officielle de VivArmor Nature](https://www.vivarmor.fr/festival-naturarmor/), le festival investira **le gymnase de Kerraoul, le centre culturel La Sirène et le cinéma associatif Breizh Paimpol**.

Ces trois sites sont confirmés, mais il n’est pas encore possible d’attribuer un atelier, une conférence, une projection ou un horaire à l’un d’eux. Avec des enfants, repérez les lieux avant le départ et attendez le plan ou le programme pour organiser vos déplacements entre les espaces. Vérifiez également les accès et les possibilités de stationnement ou de transport selon le site où vous devrez vous rendre.

## Que découvrir avec les enfants?

Natur’Armor fait la part belle aux stands consacrés à la nature, aux rencontres avec des naturalistes et aux expositions de photographies ou d’arts naturalistes. Lors des éditions habituelles, **des ateliers sont proposés aux enfants sur de nombreux stands**. Les familles peuvent ainsi s’arrêter sur les thèmes qui intéressent le plus leurs enfants, des oiseaux aux insectes en passant par les paysages bretons.

La [fiche de Côtes d’Armor Destination](https://www.cotesdarmor.com/fr/fiche/fetes-et-manifestations/festival-natur-armor-paimpol_TFOFMABRE022V53LIRV/) évoque aussi, parmi les formats habituels du festival, un **coin pour les tout-petits**, des conférences, des siestes sonores et des sorties nature, notamment le week-end. Leur présence, leurs lieux et leurs créneaux précis pour **2027** restent toutefois à confirmer.

## Préparer une visite selon l’âge

**Avec des enfants de 1 à 6 ans**, mieux vaut prévoir une visite souple, limitée à quelques stands, avec des pauses. Le coin des tout-petits peut être une bonne option s’il est reconduit et si ses horaires conviennent.

**Avec des enfants plus grands**, commencez par choisir un thème à explorer, puis regardez si une conférence ou une sortie nature correspond à leurs centres d’intérêt. Pour toute activité encadrée, vérifiez l’âge conseillé, la durée, le point de rendez-vous, les éventuelles inscriptions et les conditions météo.

Si vous souhaitez venir **le vendredi 19 février**, vérifiez les horaires d’ouverture au public et les activités accessibles aux familles hors groupes scolaires avant de fixer votre journée.

## Tarifs, horaires et accès: les points à vérifier

**L’entrée est annoncée payante** par Côtes d’Armor Destination, mais les tarifs exacts pour adultes et enfants ne sont pas encore détaillés. Les horaires d’ouverture, les réservations éventuelles, la restauration sur place et les modalités d’accessibilité de chacun des trois sites restent également à préciser.

Attention aux informations anciennes: la page [« Infos pratiques » de VivArmor Nature](https://www.vivarmor.fr/nos-actions/festival-naturarmor/infos-pratiques/) concerne **Quévert en 2025**. Ses prix, ses horaires et ses indications d’accès ne s’appliquent pas automatiquement à Paimpol en 2027.

Pour toute question sur l’accueil d’un jeune enfant, la poussette, l’accès en fauteuil roulant, les inscriptions ou l’organisation entre les sites, contactez directement le festival à **[festival@vivarmor.fr](mailto:festival@vivarmor.fr)**. La [page de l’organisateur](https://www.vivarmor.fr/festival-naturarmor/) annoncera les informations complémentaires. Pour une sortie nature en février, prévoyez aussi des vêtements adaptés au froid et à la pluie.

## Prolonger la sortie par une nuit à Paimpol

Si vous venez de loin, dormir à Paimpol permet de visiter le festival à votre rythme et de profiter également du port et du centre-ville.

Deux hébergements peuvent être examinés: [Le coco(n) Paimpolais](https://www.booking.com/hotel/fr/le-coco-n-paimpolais-classe-2-etoiles.fr.html), avec deux chambres et une cuisine, et [Échappée Paimpolaise](https://www.booking.com/hotel/fr/echappee-paimpolaise.fr.html), avec une chambre et un canapé-lit. Ce second logement se trouve **au premier étage, sans ascenseur**, avec un escalier non adapté aux personnes à mobilité réduite. Vérifiez pour chacun la **capacité d’accueil**, les disponibilités du 19 au 21 février 2027, les prix et les conditions d’annulation avant de réserver.

Pour poursuivre votre séjour, retrouvez d’autres [idées de sorties en Bretagne sur Fam Space](https://www.fam-space.fr/destinations/bretagne/).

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
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France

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
