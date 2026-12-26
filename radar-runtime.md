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
title: "Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien"
subtitle: Demande encore possible en cours d'année, montant selon le quotient familial et dates limites à ne pas manquer
summary: "Carte Tattoo Isère 2026-2027: 60 € du Département, bonus Caf de 60 € sous conditions, dépenses couvertes, demande en cours d'année et cagnotte à utiliser avant le 31 juillet 2027."
slug: carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien
status: published
publishedAt: 2026-09-12T18:04:35+02:00
updatedAt: 2026-09-13T13:24:25+02:00
category: bons-plans
readingTime: 5
location:
  city: Grenoble
  department: Isère
  region: Auvergne-Rhône-Alpes
topic:
  key: bons-plans|grenoble|carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien|2026
  keywords:
    - carte Tattoo Isère 2026 2027
    - aide activités collégien Isère
image:
  src: /images/articles/2026/09/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien.webp
  alt: Bâtiment du collège Olympique à Grenoble, en Isère
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(09)/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/index.md
  targetSha: 64b0aab69a6cef4e1f6829b37780507b4d751b78
  targetUrl: /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/
  decision: Savoir, en cours d'année scolaire, s'il est encore temps de demander la carte Tattoo Isère pour son collégien, combien la famille peut réellement utiliser selon son quotient familial, pour quelles dépenses, et jusqu'à quelles dates limites
  affiliationPotential: "Aucune affiliation naturelle: aide départementale et Caf, aucun achat partenaire à recommander"
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-07
    peakEnd: 2026-12-13
    recentStart: 2026-12-18
    recentEnd: 2026-12-24
    peakImpressions: 236
    recentImpressions: 71
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - carte Tattoo Isère 2026 2027
      - aide activités collégien Isère
sources:
  - title: Département de l'Isère, obtenir la carte Tattoo Isère
    url: https://www.isere.fr/aides-demarches/obtenir-la-carte-tattoo-isere
    accessedAt: 2026-12-26
  - title: Règlement officiel du dispositif Tattoo Isère
    url: https://tattoo.isere.fr/conditions-d-utilisation
    accessedAt: 2026-12-26
  - title: Caf de l'Isère, carte Tattoo pour les collégiens
    url: https://caf.fr/allocataires/caf-de-l-isere/offre-de-service/vie-personnelle/carte-tattoo-plus-de-sport-et-de-culture-pour-les-collegiens
    accessedAt: 2026-12-26
---

<!-- article-image-credit -->
*Photo: [Jean-Paul Corlin](https://commons.wikimedia.org/wiki/File:Coll%C3%A8ge_Olympique_de_Grenoble.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Vous découvrez la carte Tattoo Isère en cours d'année scolaire ? Pour 2026-2027, une première demande reste possible : le flyer grand public du Département indique une inscription à réaliser avant le **30 avril 2027**. Le règlement du dispositif mentionne de son côté une inscription possible jusqu'au 31 mai de l'année suivante. Dans le doute, retenez la date la plus prudente, le 30 avril 2027, et ne tardez pas : la carte est envoyée après validation du dossier, puis la cagnotte n'est activée qu'après confirmation de la scolarité par l'établissement.

La carte donne accès à une cagnotte de 60 € pour les activités sportives, artistiques ou culturelles annuelles d'un collégien isérois. Certaines familles peuvent atteindre 120 € grâce à un bonus culture de la Caf de l'Isère. La cagnotte 2026-2027 doit être utilisée au plus tard le **31 juillet 2027** : les crédits non consommés à cette date sont perdus et ne sont pas reportables sur l'année suivante.

## Qui peut obtenir la carte Tattoo Isère ?

Le dispositif est destiné aux collégiens qui résident en Isère et sont scolarisés dans un collège public ou privé sous contrat. Le Département indique aussi qu'il est ouvert aux jeunes scolarisés dans certains établissements spécialisés ou professionnels, en IME, ainsi qu'aux collégiens qui suivent un enseignement à distance.

La carte est gratuite et reste valable pendant toute la scolarité au collège, de la 6e à la 3e. Une famille qui l'a déjà obtenue n'a donc pas à commander une nouvelle carte chaque année. Le dossier doit en revanche être mis à jour chaque année, et la cagnotte est renouvelée le 1er septembre pour les jeunes toujours éligibles, sous réserve de la confirmation de la scolarité par l'établissement.

## Combien peut-on réellement utiliser ?

La base est une cagnotte de **60 € par collégien**, financée par le Département de l'Isère. Elle sert principalement à payer une inscription annuelle auprès d'un partenaire Tattoo pour une activité sportive, artistique ou culturelle.

Sur ces 60 €, jusqu'à **10 €** peuvent être consacrés à des dépenses culturelles ponctuelles chez les partenaires isérois conventionnés. Le règlement du dispositif vise plus large que la seule librairie : achats en librairie (ouvrages papier ou numériques et contenus multimédia hors jeux vidéo), billetterie, inscription à des stages ou ateliers ponctuels proposés par des opérateurs de diffusion artistique et culturelle (salles de spectacles et de concerts, cinémas labellisés art et essai, musées, centres d'art), ainsi que l'accès à des festivals artistiques et culturels. Ces 10 € ne s'ajoutent pas aux 60 € : ils sont prélevés sur la même cagnotte.

Les familles dont le quotient familial est inférieur à **1 200 €** peuvent bénéficier d'un **bonus culture de 60 €** financé par la Caf de l'Isère. La cagnotte peut alors atteindre **120 €**, mais ce bonus supplémentaire est réservé aux activités annuelles artistiques et culturelles. Il ne constitue pas 60 € supplémentaires utilisables librement pour le sport. L'éligibilité au bonus est validée à partir du quotient familial en vigueur lors de la souscription la première année, puis à partir de celui du mois de septembre lors du renouvellement les années suivantes.

## Comment faire la demande pour 2026-2027 ?

La demande se fait en ligne depuis [Isère Connect](https://isereconnect.fr/carte-tattoo/). Le compte doit être créé au nom d'un parent ou du représentant légal.

Pour une première demande, le Département demande notamment un justificatif d'identité de l'enfant, une photo et un justificatif de domicile de moins de trois mois. Les informations concernant la scolarité sont ensuite vérifiées avant l'activation de la cagnotte.

Une fois le dossier validé, la carte physique est envoyée au domicile, inactive pour des raisons de sécurité. Le Département active la cagnotte dès que l'établissement a confirmé les informations de scolarité, et la famille est informée par mail ou depuis l'espace personnel. La carte existe aussi en version dématérialisée dans l'espace personnel et l'application Tattoo Isère.

## Comment payer une activité avec la cagnotte ?

Avant d'inscrire l'enfant, vérifiez que le club, l'association ou la structure figure parmi les partenaires Tattoo. Une fois la carte activée, le paiement se fait directement auprès du partenaire : le montant choisi est débité de la cagnotte. La carte est utilisable exclusivement en Isère auprès des partenaires conventionnés.

Si le club souhaité n'est pas encore partenaire, tout n'est pas perdu. Le Département précise qu'une structure éligible peut rejoindre gratuitement le dispositif à tout moment. Il peut donc être utile de demander au club s'il accepte de s'inscrire avant de payer l'adhésion avec un autre moyen de paiement.

En cas de perte ou de vol, la production d'une nouvelle carte est facturée **5 €**, déduits de la cagnotte du collégien ; si le solde est insuffisant, la carte ne peut pas être reproduite. En cas de vol, il faut aussi informer l'assistance téléphonique au [04 80 80 66 25](tel:0480806625) pour faire désactiver la carte.

## Ne regardez pas seulement la cagnotte : les bons plans peuvent valoir le détour

La carte donne aussi accès à des réductions, gratuités et invitations proposées ponctuellement par les partenaires. Le Département cite notamment des places gratuites pour certains matchs ou des initiations à des activités.

Ces offres changent au cours de l'année. Le plus efficace est donc de consulter régulièrement [l'espace Tattoo Isère](https://tattoo.isere.fr/) ou l'application mobile, surtout avant d'acheter séparément une sortie ou une activité pour le collégien.

## Les dates à retenir pour l'année scolaire 2026-2027

Pour une première demande, retenez le **30 avril 2027**, date annoncée pour l'année 2026-2027 dans le flyer grand public du Département, même si le règlement du dispositif évoque une inscription possible jusqu'au 31 mai de l'année suivante. La cagnotte peut être utilisée jusqu'au **31 juillet 2027**, sans report des crédits restants.

Il vaut mieux effectuer la demande dès que possible si une activité annuelle est déjà choisie. La carte doit être validée et la cagnotte activée avant que le partenaire puisse débiter l'aide.

En cas de difficulté avec le dossier ou la carte, la hotline Tattoo Isère pour les familles est joignable au [04 80 80 66 25](tel:0480806625), du lundi au vendredi de 9 h à 12 h et de 13 h à 18 h, hors jours fériés. Les demandes écrites peuvent également être envoyées depuis l'espace personnel Tattoo.

Pour vérifier les règles détaillées avant une dépense, le [Département de l'Isère récapitule les conditions, les montants et la démarche](https://www.isere.fr/aides-demarches/obtenir-la-carte-tattoo-isere), et le [règlement du dispositif Tattoo Isère](https://tattoo.isere.fr/conditions-d-utilisation) précise le calendrier et les dépenses couvertes.

Familles en limite de département : les collégiens savoyards relèvent de la [Carte OKAY Savoie 2026-2027](/articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/), et ceux de la Drôme de la [Carte Top Dép'Art](/articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(09)/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/index.md

---
title: "Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien"
subtitle: Qui peut la demander, quelles dépenses sont couvertes et jusqu'à quand utiliser la cagnotte
summary: La carte Tattoo finance sport et culture pour les collégiens isérois. Montant, bonus Caf, demande, dépenses autorisées et dates à connaître.
slug: carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien
status: published
publishedAt: 2026-09-12T18:04:35+02:00
updatedAt: 2026-09-13T13:24:25+02:00
category: bons-plans
readingTime: 4
location:
  city: Grenoble
  department: Isère
  region: Auvergne-Rhône-Alpes
topic:
  key: bons-plans|grenoble|carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien|2026
  keywords:
    - carte Tattoo Isère 2026 2027
    - aide activités collégien Isère
image:
  src: "/images/articles/2026/09/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien.webp"
  alt: "Bâtiment du collège Olympique à Grenoble, en Isère"
---
<!-- article-image-credit -->
*Photo: [Jean-Paul Corlin](https://commons.wikimedia.org/wiki/File:Coll%C3%A8ge_Olympique_de_Grenoble.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

La carte Tattoo Isère peut alléger directement le budget des activités d'un collégien. Pour l'année scolaire 2026-2027, elle donne accès à une cagnotte de 60 € pour les activités sportives, artistiques ou culturelles annuelles. Certaines familles peuvent atteindre 120 € grâce à un bonus culture de la Caf de l'Isère.

Le point important est de ne pas attendre la fin de l'année scolaire: les demandes 2026-2027 sont possibles en ligne jusqu'au 30 avril 2027 et la cagnotte doit être utilisée avant le 31 juillet 2027.

## Qui peut obtenir la carte Tattoo Isère?

Le dispositif est destiné aux collégiens qui résident en Isère et sont scolarisés dans un collège public ou privé sous contrat. Le Département indique aussi qu'il est ouvert aux jeunes scolarisés dans certains établissements spécialisés ou professionnels, en IME, ainsi qu'aux collégiens qui suivent un enseignement à distance.

La carte est gratuite et reste valable pendant toute la scolarité au collège, de la 6e à la 3e. Une famille qui l'a déjà obtenue n'a donc pas à commander une nouvelle carte chaque année. Le dossier doit en revanche rester à jour et la cagnotte est renouvelée pour les jeunes qui sont toujours éligibles.

## Combien peut-on réellement utiliser?

La base est une cagnotte de **60 € par collégien**, financée par le Département de l'Isère. Elle sert principalement à payer une inscription annuelle auprès d'un partenaire Tattoo pour une activité sportive, artistique ou culturelle.

Sur ces 60 €, jusqu'à **10 €** peuvent être consacrés à certaines dépenses culturelles: achats en librairie, places de spectacle ou séances dans des cinémas labellisés art et essai. Ces 10 € ne s'ajoutent pas aux 60 €: ils sont prélevés sur la même cagnotte.

Les familles dont le quotient familial est inférieur à **1 200 €** peuvent bénéficier d'un **bonus culture de 60 €** financé par la Caf de l'Isère. La cagnotte peut alors atteindre **120 €**, mais ce bonus supplémentaire est réservé aux activités annuelles artistiques et culturelles. Il ne constitue pas 60 € supplémentaires utilisables librement pour le sport.

## Comment faire la demande pour 2026-2027?

La demande se fait en ligne depuis [Isère Connect](https://isereconnect.fr/carte-tattoo/). Le compte doit être créé au nom d'un parent ou du représentant légal.

Pour une première demande, le Département demande notamment un justificatif d'identité de l'enfant, une photo et un justificatif de domicile de moins de trois mois. Les informations concernant la scolarité sont ensuite vérifiées avant l'activation de la cagnotte.

Une fois le dossier validé, la carte physique est envoyée au domicile. Elle existe aussi en version dématérialisée dans l'espace personnel et l'application Tattoo Isère.

## Comment payer une activité avec la cagnotte?

Avant d'inscrire l'enfant, vérifiez que le club, l'association ou la structure figure parmi les partenaires Tattoo. Une fois la carte activée, le paiement se fait directement auprès du partenaire: le montant choisi est débité de la cagnotte.

Si le club souhaité n'est pas encore partenaire, tout n'est pas perdu. Le Département précise qu'une structure éligible peut rejoindre gratuitement le dispositif à tout moment. Il peut donc être utile de demander au club s'il accepte de s'inscrire avant de payer l'adhésion avec un autre moyen de paiement.

La cagnotte 2026-2027 est utilisable jusqu'au **31 juillet 2027**.

## Ne regardez pas seulement la cagnotte: les bons plans peuvent valoir le détour

La carte donne aussi accès à des réductions, gratuités et invitations proposées ponctuellement par les partenaires. Le Département cite notamment des places gratuites pour certains matchs ou des initiations à des activités.

Ces offres changent au cours de l'année. Le plus efficace est donc de consulter régulièrement [l'espace Tattoo Isère](https://tattoo.isere.fr/) ou l'application mobile, surtout avant d'acheter séparément une sortie ou une activité pour le collégien.

## Les dates à retenir pour l'année scolaire 2026-2027

Pour une première demande, le Département annonce une inscription en ligne possible jusqu'au **30 avril 2027**. La cagnotte peut être utilisée jusqu'au **31 juillet 2027**.

Il vaut mieux effectuer la demande dès que possible si une activité annuelle est déjà choisie. La carte doit être validée et la cagnotte activée avant que le partenaire puisse débiter l'aide.

En cas de difficulté avec le dossier ou la carte, la hotline Tattoo Isère pour les familles est joignable au [04 80 80 66 25](tel:0480806625), du lundi au vendredi de 9 h à 12 h et de 13 h à 18 h, hors jours fériés. Les demandes écrites peuvent également être envoyées depuis l'espace personnel Tattoo.

Pour vérifier les règles détaillées avant une dépense, le [Département de l'Isère récapitule les conditions, les montants et la démarche](https://www.isere.fr/aides-demarches/obtenir-la-carte-tattoo-isere).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/ | Carte Top Dép'Art: comment utiliser les 45 € et les 4 sorties offertes dans la Drôme | bons-plans | Valence, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/maison/maison-de-vacances-a-lans-en-vercors-en-famille-les-criteres-qui-changent-vraiment-le-sejour/ | Maison de vacances à Lans-en-Vercors en famille: les critères qui changent vraiment le séjour | maison | Lans-en-Vercors, Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/ | Ordi'Lot 2026-2027: prix, démarches et délais pour les familles | vie-pratique | Lot, Occitanie
- /articles/vie-pratique/guad-iles-qui-peut-obtenir-la-reduction-sur-les-traversees-en-guadeloupe/ | GUAD'ÎLES: qui peut obtenir la réduction sur les traversées en Guadeloupe ? | vie-pratique | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/ | Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle? | vie-pratique | Bourges, Cher, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/foire-de-grenoble-2026-en-famille-jours-gratuits-animations-et-budget/ | Foire de Grenoble 2026 en famille: jours gratuits, programme et tarifs | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-a-grenoble-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Grenoble: où aller avec un enfant de moins de 6 ans? | parentalite | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/3-recettes-de-l-isere-faciles-a-preparer-en-famille/ | 3 recettes de l'Isère faciles à préparer en famille | cuisine | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/sorties/ete-oh-parcs-grenoble-2026-famille/ | L’Été Oh! Parcs Grenoble 2026: horaires et activités gratuites | sorties | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/maison/energie-et-humidite-en-isere-trois-kits-a-emprunter-pour-comprendre-son-logement/ | Énergie et humidité en Isère: trois kits à emprunter pour comprendre son logement | maison | Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transaltitude-hiver-2026-2027-partir-a-la-neige-en-isere-sans-voiture/ | Transaltitude hiver 2026-2027: partir à la neige en Isère sans voiture | vie-pratique | Isère, Auvergne-Rhône-Alpes
- /articles/activites/cremieu-en-famille-balade-gratuite-dans-la-cite-medievale/ | Crémieu en famille: balade gratuite dans la cité médiévale | activites | Crémieu, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/foulee-blanche-2027-en-famille-courses-ages-tarifs-et-programme-a-autrans/ | Foulée Blanche 2027 en famille: courses, âges, tarifs et programme à Autrans | evenements | Autrans-Méaudre en Vercors, Isère, Auvergne-Rhône-Alpes
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/musees-et-bibliotheques-gratuits-a-nimes-ce-que-les-familles-paient-vraiment/ | Musées et bibliothèques gratuits à Nîmes: ce que les familles paient vraiment | bons-plans | Nîmes, Gard, Occitanie
- /articles/bons-plans/bus-gratuits-le-week-end-a-quimper-comment-en-profiter-en-famille/ | Bus gratuits le week-end à Quimper: comment en profiter en famille | bons-plans | Quimper, Finistère, Bretagne
- /articles/bons-plans/activite-sport-ou-culture-dans-l-orne-jusqu-a-80-d-aide-caf-par-enfant/ | Activité sport ou culture dans l'Orne: jusqu'à 80 € d'aide Caf par enfant | bons-plans | Orne, Normandie

### Historique Radar lié

- refresh | /articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/ | 2026-12-21T11:21:57.067Z
- refresh | /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/ | 2026-12-17T10:26:09.691Z
- refresh | /articles/vie-pratique/transaltitude-hiver-2026-2027-partir-a-la-neige-en-isere-sans-voiture/ | 2026-12-05T17:29:22.802Z
- refresh | /articles/evenements/foulee-blanche-2027-en-famille-courses-ages-tarifs-et-programme-a-autrans/ | 2026-11-23T19:33:26.394Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- opportunity | /articles/evenements/foire-de-grenoble-2026-en-famille-jours-gratuits-animations-et-budget/ | 2026-10-21T13:33:34.395Z
- refresh | /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | 2026-10-06T08:50:37.159Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
