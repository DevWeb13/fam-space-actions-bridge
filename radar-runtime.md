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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`. Lien Expedia toujours en `expedia.fr`, jamais `expedia.com` ni `expedia.net`.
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
title: "Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement"
subtitle: Les solutions proposées autour de Vannes, Locminé, Lorient, Auray, Pontivy et Ploërmel, avec ou sans jardin
summary: Composteur gratuit, aide de 20 €, compostage partagé ou collecte des déchets alimentaires, découvrez les dispositifs de six collectivités du Morbihan.
slug: compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement
status: published
publishedAt: 2026-12-13T19:59:57+01:00
updatedAt: null
category: maison
readingTime: 5
location:
  city: ""
  department: Morbihan
  region: Bretagne
topic:
  key: maison|morbihan|compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement|2026
  keywords:
    - composteur gratuit Morbihan
    - compostage Vannes
    - aide composteur Lorient
    - biodéchets Centre Morbihan
image:
  src: /images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement.webp
  alt: Composteur en bois ouvert contenant des matières organiques et des outils de brassage, image d’illustration
sources:
  - title: "Golfe du Morbihan Vannes Agglomération: compostage"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/
  - title: "Centre Morbihan Communauté: trier mes déchets alimentaires"
    url: https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/
  - title: "Lorient Agglomération: aide à l'achat d'un composteur"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=923
  - title: "Lorient Agglomération: FAQ déchets"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=622
  - title: "Auray Quiberon Terre Atlantique: formation compostage et distribution de composteur"
    url: https://www.je-vis-ici.fr/agenda/formation-compostage-et-distribution-composteur-11/
  - title: "Pontivy Communauté: règlement de collecte des déchets ménagers et assimilés"
    url: https://www.pontivy-communaute.bzh/medias/2024/01/Reglement-de-collecte.pdf
  - title: "Ploërmel Communauté: guide de la redevance déchets pour les particuliers"
    url: https://www.ploermelcommunaute.bzh/wp-content/uploads/2025/03/Guide-Redevance-Dechets-V2-Mars-2025-1.pdf
  - title: "Ploërmel Communauté: règlement de collecte des déchets ménagers et assimilés"
    url: https://www.ploermelcommunaute.bzh/wp-content/uploads/2024/07/ENVT_REGLEMENT-DE-COLLECTE-DES-DECHETS-MENAGERS-ET-ASSIMILES_2024_SEUILS-ET-BIODECHETS-VF_signed.pdf
  - title: "Service Public: ordures ménagères"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F16217
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(12)/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/index.md
  targetSha: 4c913f46cfbd2f8ce132cccf579ca472fb8bb17b
  targetUrl: /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/
  decision: Selon sa commune et son logement, savoir où obtenir un composteur gratuit ou aidé dans le Morbihan, et quelle solution utiliser sans jardin, sans être renvoyé vers sa mairie pour les territoires déjà couverts par un dispositif public.
  affiliationPotential: "Absence d'affiliation naturelle: service public local, aucun hébergement ni billet à réserver."
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: uncertain
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-17
    peakEnd: 2026-12-19
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 25
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 2
    focusQueries:
      - don de compost
      - compost gratuit autour de moi
      - composteur gratuit mairie
---

Avant d'acheter un composteur dans le Morbihan, renseignez-vous auprès de votre intercommunalité. Certaines en fournissent gratuitement, d'autres participent au prix d'achat. Et si vous vivez en appartement, il existe des solutions qui ne nécessitent ni jardin ni balcon.

Depuis le 1er janvier 2024, les ménages doivent séparer leurs biodéchets des ordures résiduelles. Comme le précise [Service Public](https://www.service-public.gouv.fr/particuliers/vosdroits/F16217), les collectivités organisent les dispositifs permettant ce tri. Il ne s'agit donc pas d'une obligation générale d'installer un composteur chez soi.

## Autour de Vannes: un composteur gratuit sans rendez-vous

<!-- article-image-body:01 -->

![Exemple de site de compostage partagé de la résidence Symphonie du Sicoval, hors Morbihan](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-01.webp)

*Photo: [Jérémy Gourdin](https://commons.wikimedia.org/wiki/File:Site_de_compostage_partag%C3%A9.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les habitants de Golfe du Morbihan Vannes Agglomération qui disposent d'un jardin peuvent obtenir gratuitement un composteur individuel.

La [page compostage de l'agglomération](https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/) propose deux modalités de retrait: une permanence sans inscription ou une distribution organisée sur réservation, notamment à l'occasion d'ateliers de jardinage.

La permanence se tient le jeudi de **15 h 30 à 18 h 30**, au centre d'exploitation des déchets, rue Jean Guyomarc'h, zone d'activités Saint-Léonard à Theix-Noyalo. Le jeudi 31 décembre 2026, la permanence se termine exceptionnellement à 16 h 30. Consultez la page avant de partir.

Si vous habitez en immeuble, l'agglomération peut accompagner l'installation d'un composteur partagé lorsque les espaces verts et l'organisation de la résidence le permettent. Le projet nécessite notamment l'accord des responsables de l'immeuble et la participation de résidents volontaires.

Pour les logements sans jardin, plus de 150 points de dépôt des déchets alimentaires sont annoncés dans plusieurs communes, dont Vannes, Saint-Avé, Séné et Sarzeau. Une carte sur la page de l'agglomération permet de repérer les équipements. Pour un projet de compostage partagé, contactez le **02 97 68 33 81**.

## Autour de Locminé: un composteur et un bioseau après une formation

<!-- article-image-body:02 -->

![Pichet réutilisé pour transporter les déchets alimentaires vers un composteur, exemple de récipient domestique](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-02.webp)

*Photo: [cogdogblog](https://commons.wikimedia.org/wiki/File:Compost_Transport_Receptacle_(4556918630).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

[Centre Morbihan Communauté](https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/) propose aux habitants de maisons avec jardin un composteur et un bioseau gratuits. Le bioseau est le petit récipient qui permet de transporter les déchets de la cuisine jusqu'au composteur.

Pour bénéficier du dispositif:

- Inscrivez-vous depuis la page de la collectivité.
- Munissez-vous d'un justificatif de domicile.
- Participez à une initiation d'environ 30 minutes avant de récupérer le matériel.

Un seul composteur est attribué par foyer. Si vous compostez déjà, vous pouvez demander uniquement un bioseau.

Sans jardin, la collectivité propose des sites de compostage partagé ou des conteneurs dédiés aux déchets alimentaires dans certaines zones d'habitat dense. La collectivité fournit également un bioseau aux habitants qui utilisent ces conteneurs. Les cartes et les consignes sont accessibles sur son site. Le service prévention des déchets peut vous orienter au **02 97 60 43 42** ou à **rienajeter@cmc.bzh**.

## Autour de Lorient: une aide de 20 € si vous achetez un composteur

Lorient Agglomération fonctionne différemment. Son [formulaire d'aide à l'achat](https://www.lorient-agglo.bzh/index.php?L=2&id=923) prévoit une participation de **20 €**, dans la limite de 80 % de financement public.

Vous choisissez le volume et le matériau du composteur. Les accessoires, le montage et la livraison restent à votre charge. L'aide est limitée à un versement par foyer, avec un délai de dix ans avant une nouvelle demande. Consultez les conditions du formulaire avant l'achat.

Vous pouvez également utiliser le bac à couvercle vert pour les déchets alimentaires. Il reste utile même si vous compostez chez vous, notamment pour certains restes difficiles à traiter dans un composteur domestique, comme les os ou les coquillages.

Attention: les tontes et autres déchets du jardin ne doivent pas être déposés dans ce bac. La [FAQ déchets de Lorient Agglomération](https://www.lorient-agglo.bzh/index.php?L=2&id=622) détaille les consignes de tri et les démarches relatives aux équipements de collecte.

## Autour d'Auray et de Quiberon: un composteur gratuit après une formation de 45 minutes

[Auray Quiberon Terre Atlantique](https://www.je-vis-ici.fr/agenda/formation-compostage-et-distribution-composteur-11/) offre gratuitement un composteur individuel, accompagné d'un bioseau et d'un aérateur.

La formation de 45 minutes est obligatoire avant la remise du matériel. Prévoyez environ une heure avec le temps de distribution, et pensez à apporter un justificatif de domicile ou votre pass déchèterie.

Les sessions ont lieu chaque mois sur inscription, avec des dates prévues en 2027 à partir du 20 janvier. Les inscriptions ouvrent trois mois avant chaque distribution et le lieu change selon la session. Consultez donc la page d'inscription pour connaître le lieu exact de la date que vous visez.

## Autour de Pontivy: un composteur gratuit par foyer, sur inscription

Selon son [règlement de collecte](https://www.pontivy-communaute.bzh/medias/2024/01/Reglement-de-collecte.pdf), Pontivy Communauté accorde gratuitement un composteur individuel par foyer.

La distribution est collective, une fois par mois, au Centre Technique Intercommunal, avec une formation aux techniques de compostage pendant la séance. L'inscription se fait au préalable par téléphone, au **02 97 25 01 70**.

Pour les habitats collectifs, des composteurs collectifs peuvent aussi être installés. Le service déchets estime d'abord la quantité de déchets à traiter pour dimensionner correctement l'aire de compostage.

## Autour de Ploërmel: un kit de compostage gratuit, avec une limite au nord du territoire

Ploërmel Communauté propose, dans son [guide pour les particuliers](https://www.ploermelcommunaute.bzh/wp-content/uploads/2025/03/Guide-Redevance-Dechets-V2-Mars-2025-1.pdf), de demander gratuitement un kit de compostage et de suivre l'initiation aux bons gestes. Son règlement de collecte précise qu'il s'agit d'une mise à disposition gratuite de composteurs individuels, avec aussi une aide à l'achat pour les lombricomposteurs.

Sans jardin, vous pouvez déposer vos déchets alimentaires dans une borne dédiée à Ploërmel ou à Josselin, et un compostage en pied d'immeuble est possible dans certains collectifs.

Attention au périmètre: le guide pour les particuliers concerne les 17 communes du sud du territoire. Les communes du nord relèvent d'une autre collectivité, le SMICTOM Centre-Ouest 35, avec ses propres règles. Pour toute question, contactez le service déchets au **02 97 73 20 96**.

## Bien démarrer sans odeurs ni matériel superflu

Si vous avez choisi le compostage domestique, gardez une réserve de feuilles mortes ou de petites branches broyées près du composteur. Ces matières sèches complètent les déchets humides de cuisine et favorisent la circulation de l'air.

L'[ADEME recommande](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) de mélanger les apports, de brasser régulièrement et de surveiller l'humidité. Si le compost est détrempé, ajoutez des matières sèches; s'il est trop sec, humidifiez-le légèrement.

Les enfants peuvent participer en déposant les épluchures avec un adulte ou en ajoutant des feuilles sèches. Pour un composteur collectif ou un bac de collecte, suivez plutôt les consignes affichées sur place: tous les dispositifs n'acceptent pas les mêmes déchets.

Vous habitez ailleurs dans le Morbihan? Les dispositifs présentés ici ne couvrent pas toutes les intercommunalités du département. Vérifiez auprès du service déchets de la vôtre les équipements disponibles à votre adresse avant d'engager une dépense.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(12)/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/index.md

---
title: "Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement"
subtitle: Les solutions proposées autour de Vannes, Locminé et Lorient, avec ou sans jardin
summary: "Composteur gratuit, aide de 20 €, compostage partagé ou collecte des déchets alimentaires: découvrez les dispositifs de trois collectivités du Morbihan."
slug: compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement
status: published
publishedAt: 2026-12-13T19:59:57+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Morbihan
  region: Bretagne
topic:
  key: maison|morbihan|compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement|2026
  keywords:
    - composteur gratuit Morbihan
    - compostage Vannes
    - aide composteur Lorient
    - biodéchets Centre Morbihan
image:
  src: "/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement.webp"
  alt: "Composteur en bois ouvert contenant des matières organiques et des outils de brassage, image d’illustration"
sources:
  - title: "Golfe du Morbihan Vannes Agglomération: compostage"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/
  - title: "Centre Morbihan Communauté: trier mes déchets alimentaires"
    url: https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/
  - title: "Lorient Agglomération: aide à l'achat d'un composteur"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=923
  - title: "Lorient Agglomération: FAQ déchets"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=622
  - title: "Service Public: ordures ménagères"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F16217
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
---

Avant d'acheter un composteur dans le Morbihan, renseignez-vous auprès de votre intercommunalité. Certaines en fournissent gratuitement, d'autres participent au prix d'achat. Et si vous vivez en appartement, il existe des solutions qui ne nécessitent ni jardin ni balcon.

Depuis le 1er janvier 2024, les ménages doivent séparer leurs biodéchets des ordures résiduelles. Comme le précise [Service Public](https://www.service-public.gouv.fr/particuliers/vosdroits/F16217), les collectivités organisent les dispositifs permettant ce tri. Il ne s'agit donc pas d'une obligation générale d'installer un composteur chez soi.

## Autour de Vannes: un composteur gratuit sans rendez-vous

<!-- article-image-body:01 -->

![Exemple de site de compostage partagé de la résidence Symphonie du Sicoval, hors Morbihan](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-01.webp)

*Photo: [Jérémy Gourdin](https://commons.wikimedia.org/wiki/File:Site_de_compostage_partag%C3%A9.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les habitants de Golfe du Morbihan Vannes Agglomération qui disposent d'un jardin peuvent obtenir gratuitement un composteur individuel.

La [page compostage de l'agglomération](https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/) propose deux modalités de retrait: une permanence sans inscription ou une distribution organisée sur réservation, notamment à l'occasion d'ateliers de jardinage.

La permanence se tient le jeudi de **15 h 30 à 18 h 30**, au centre d'exploitation des déchets, rue Jean Guyomarc'h, zone d'activités Saint-Léonard à Theix-Noyalo. Les 24 et 31 décembre 2026, la permanence se termine exceptionnellement à 16 h 30. Consultez la page avant de partir.

Si vous habitez en immeuble, l'agglomération peut accompagner l'installation d'un composteur partagé lorsque les espaces verts et l'organisation de la résidence le permettent. Le projet nécessite notamment l'accord des responsables de l'immeuble et la participation de résidents volontaires.

Pour les logements sans jardin, plus de 150 points de dépôt des déchets alimentaires sont annoncés dans plusieurs communes, dont Vannes, Saint-Avé, Séné et Sarzeau. Une carte sur la page de l'agglomération permet de repérer les équipements. Pour un projet de compostage partagé, contactez le **02 97 68 33 81**.

## Autour de Locminé: un composteur et un bioseau après une formation

<!-- article-image-body:02 -->

![Pichet réutilisé pour transporter les déchets alimentaires vers un composteur, exemple de récipient domestique](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-02.webp)

*Photo: [cogdogblog](https://commons.wikimedia.org/wiki/File:Compost_Transport_Receptacle_(4556918630).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

[Centre Morbihan Communauté](https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/) propose aux habitants de maisons avec jardin un composteur et un bioseau gratuits. Le bioseau est le petit récipient qui permet de transporter les déchets de la cuisine jusqu'au composteur.

Pour bénéficier du dispositif:

- Inscrivez-vous depuis la page de la collectivité.
- Munissez-vous d'un justificatif de domicile.
- Participez à une initiation d'environ 30 minutes avant de récupérer le matériel.

Un seul composteur est attribué par foyer. Si vous compostez déjà, vous pouvez demander uniquement un bioseau.

Sans jardin, la collectivité propose des sites de compostage partagé ou des conteneurs dédiés aux déchets alimentaires dans certaines zones d'habitat dense. La collectivité fournit également un bioseau aux habitants qui utilisent ces conteneurs. Les cartes et les consignes sont accessibles sur son site. Le service prévention des déchets peut vous orienter au **02 97 60 43 42** ou à **rienajeter@cmc.bzh**.

## Autour de Lorient: une aide de 20 € si vous achetez un composteur

Lorient Agglomération fonctionne différemment. Son [formulaire d'aide à l'achat](https://www.lorient-agglo.bzh/index.php?L=2&id=923) prévoit une participation de **20 €**, dans la limite de 80 % de financement public.

Vous choisissez le volume et le matériau du composteur. Les accessoires, le montage et la livraison restent à votre charge. L'aide est limitée à un versement par foyer, avec un délai de dix ans avant une nouvelle demande. Consultez les conditions du formulaire avant l'achat.

Vous pouvez également utiliser le bac à couvercle vert pour les déchets alimentaires. Il reste utile même si vous compostez chez vous, notamment pour certains restes difficiles à traiter dans un composteur domestique, comme les os ou les coquillages.

Attention: les tontes et autres déchets du jardin ne doivent pas être déposés dans ce bac. La [FAQ déchets de Lorient Agglomération](https://www.lorient-agglo.bzh/index.php?L=2&id=622) détaille les consignes de tri et les démarches relatives aux équipements de collecte.

## Bien démarrer sans odeurs ni matériel superflu

Si vous avez choisi le compostage domestique, gardez une réserve de feuilles mortes ou de petites branches broyées près du composteur. Ces matières sèches complètent les déchets humides de cuisine et favorisent la circulation de l'air.

L'[ADEME recommande](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) de mélanger les apports, de brasser régulièrement et de surveiller l'humidité. Si le compost est détrempé, ajoutez des matières sèches; s'il est trop sec, humidifiez-le légèrement.

Les enfants peuvent participer en déposant les épluchures avec un adulte ou en ajoutant des feuilles sèches. Pour un composteur collectif ou un bac de collecte, suivez plutôt les consignes affichées sur place: tous les dispositifs n'acceptent pas les mêmes déchets.

Vous habitez ailleurs dans le Morbihan, par exemple autour de Pontivy, d'Auray ou de Ploërmel? Ces trois dispositifs ne s'appliquent pas automatiquement à votre commune. Contactez votre mairie ou le service déchets de votre intercommunalité pour connaître les équipements disponibles à votre adresse avant d'engager une dépense.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/maison/fsl-dans-le-morbihan-jusqu-a-1-200-pour-entrer-dans-un-logement/ | FSL dans le Morbihan: jusqu'à 1 200 € pour entrer dans un logement | maison | Vannes, Morbihan, Bretagne
- /articles/maison/composteur-gratuit-a-orleans-metropole-comment-en-profiter-en-2026/ | Composteur gratuit à Orléans Métropole: comment en profiter en 2026 | maison | Orléans, Loiret, Centre-Val de Loire
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/composteur-gratuit-a-bordeaux-metropole-que-choisir-selon-son-logement/ | Composteur gratuit à Bordeaux Métropole: que choisir selon son logement? | maison | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne
- /articles/activites/les-alignements-de-carnac-en-famille-comprendre-les-menhirs-et-choisir-sa-visite/ | Les alignements de Carnac en famille: comprendre les menhirs et choisir sa visite | activites | Carnac, Morbihan, Bretagne
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/activites/nuits-de-branfere-2026-preparer-une-sortie-en-famille-dans-le-morbihan/ | Nuits de Branféré 2026: préparer une sortie en famille dans le Morbihan | activites | Le Guerno, Morbihan, Bretagne
- /articles/evenements/semaine-du-golfe-2027-en-famille-ou-voir-les-bateaux/ | Semaine du Golfe 2027 en famille: où voir les bateaux ? | evenements | Morbihan, Bretagne
- /articles/voyages/belle-ile-en-mer-en-famille-sans-voiture-ferry-et-deplacements/ | Belle-Île-en-Mer en famille sans voiture: ferry et déplacements | voyages | Le Palais, Morbihan, Bretagne
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/sorties/cite-de-la-voile-eric-tabarly-en-famille-quel-parcours-selon-l-age/ | Cité de la Voile Éric Tabarly en famille: quel parcours selon l'âge? | sorties | Lorient, Morbihan, Bretagne
- /articles/maison/demenager-a-dijon-en-famille-camion-ecole-et-prime-caf/ | Déménager à Dijon en famille: camion, école et prime CAF | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/logement-froid-ou-factures-d-energie-trop-lourdes-dans-les-yvelines-qui-appeler-selon-votre-situation/ | Logement froid ou factures d'énergie trop lourdes dans les Yvelines: qui appeler selon votre situation ? | maison | Yvelines, Île-de-France
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/maison/debroussailler-sa-maison-en-corse-du-sud-les-50-metres-le-voisin-et-le-bon-moment/ | Débroussailler sa maison en Corse-du-Sud: les 50 mètres, le voisin et le bon moment | maison | Corse-du-Sud, Corse

### Historique Radar lié

- refresh | /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | 2026-12-26T20:22:19.606Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z
- refresh | /articles/evenements/semaine-du-golfe-2027-en-famille-ou-voir-les-bateaux/ | 2026-11-22T21:32:12.761Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/voyages/belle-ile-en-mer-en-famille-sans-voiture-ferry-et-deplacements/ | 2026-11-11T14:37:08.889Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
