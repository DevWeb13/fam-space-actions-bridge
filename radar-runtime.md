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
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: "Transport scolaire 2026-2027: choisir entre liO et Foix-Varilhes, s'inscrire et demander une aide"
summary: En Ariège, l'inscription dépend du trajet scolaire. Retrouvez les portails liO et Foix-Varilhes, les frais et les démarches si aucun car ne dessert votre enfant.
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: null
category: vie-pratique
readingTime: 6
location:
  city: ""
  department: Ariège
  region: Occitanie
topic:
  key: vie-pratique|ariege|transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile|2026
  keywords:
    - transport scolaire Ariège 2026-2027
    - car scolaire liO gratuit
    - aide individuelle transport scolaire Ariège
image:
  src: /images/articles/2026/11/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile.webp
  alt: Vue de la ville de Foix depuis son château, illustration géographique du département de l'Ariège sans représentation du transport scolaire
sources:
  - title: liO Occitanie - Transport scolaire régional
    url: https://www.lio-occitanie.fr/transport-scolaire
  - title: liO Occitanie - Inscriptions 2026-2027
    url: https://www.lio-occitanie.fr/inscription-transport-scolaire-2026
  - title: liO Occitanie - Carte scolaire et vacances 2026-2027
    url: https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/
  - title: liO Occitanie - FAQ transport scolaire
    url: https://www.lio-occitanie.fr/faq-transport-scolaire/
  - title: liO Occitanie - Contact et aide
    url: https://www.lio-occitanie.fr/contact-et-aide/
  - title: liO Occitanie - Annuaire des services régionaux des mobilités
    url: https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/
  - title: Agglomération Pays de Foix-Varilhes - Transports scolaires
    url: https://www.agglo-foix-varilhes.fr/transports-scolaires/46/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md
  targetSha: 2bfcb14b30bf245515c86f2dcac2854119f55bdc
  targetUrl: /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/
  decision: Identifier le bon organisme selon le domicile et l'établissement, puis déposer le dossier ou demander l'aide individuelle sans attendre inutilement.
  affiliationPotential: Aucune affiliation naturelle pour cette démarche administrative.
  gsc:
    retrievedAt: 2026-11-30T06:32:01.254Z
    dataThrough: 2026-11-28
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-23
    peakEnd: 2026-11-25
    recentStart: 2026-11-26
    recentEnd: 2026-11-28
    peakImpressions: 32
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.25
    focusQueries:
      - lio ariege
      - transport scolaire
      - transport scolaire foix
reviewAt: 2027-02-01
---

<!-- article-image-credit -->
*Photo: [Joan](https://commons.wikimedia.org/wiki/File:Foix.jpg) - [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En Ariège, **le bon site d'inscription dépend du domicile de l'enfant et de son établissement**. Certains trajets sont organisés par la Région Occitanie avec liO, d'autres par l'agglomération Pays de Foix-Varilhes. Avant de payer des frais ou de demander une aide faute de car, vérifiez qui gère le trajet de votre enfant pour l'année scolaire 2026-2027.

## Région ou agglomération de Foix-Varilhes: où inscrire son enfant?

Le premier réflexe est d'utiliser le [simulateur officiel liO](https://www.lio-occitanie.fr/transport-scolaire). Il oriente les familles vers le service compétent selon **le domicile et l'établissement fréquenté**. Sa réponse reste indicative: seule l'instruction du dossier confirme le droit au transport et à sa gratuité.

**L'agglomération Pays de Foix-Varilhes** organise les transports scolaires réalisés à l'intérieur de son territoire de 42 communes. Pour un enfant qui y réside **et** fréquente un établissement situé dans l'agglomération, la [procédure locale](https://www.agglo-foix-varilhes.fr/transports-scolaires/46/) prévoit une inscription sur son portail lorsque le domicile se trouve à plus de 3 km de l'établissement. Les établissements cités comprennent les écoles primaires, le collège Lakanal et les lycées Gabriel-Fauré et Jean-Durroux.

- **Domicile et établissement dans l'agglomération, situation relevant du service local**: utilisez le [portail d'inscription Foix-Varilhes](https://lagglo.montransportscolaire.net/transcol/web/).
- **Domicile dans l'agglomération, établissement en dehors**: l'inscription relève de la Région, par la [page transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire).
- **Autre trajet en Ariège**: commencez par le simulateur liO, qui précisera si la Région ou une autre autorité est compétente.

Un élève habitant à moins de 3 km, ou fréquentant un établissement particulier, ne doit pas déduire de ces règles une gratuité automatique: faites confirmer sa situation à l'organisateur compétent.

## Inscription Foix-Varilhes: documents, prix et carte

Sur le [portail local 2026-2027](https://lagglo.montransportscolaire.net/transcol/web/), le responsable légal crée son compte puis inscrit ses enfants; il retrouve ce compte pour les renouvellements. Pour une première inscription, préparez **un justificatif de domicile de moins de trois mois** et **une photo d'identité récente**. L'agglomération précise que ces pièces ne sont normalement pas exigées lors d'un renouvellement, sauf nouveau justificatif de domicile en cas de déménagement; vérifiez toutefois les demandes affichées dans votre espace.

Les inscriptions sans frais pour les élèves éligibles étaient ouvertes du 15 juin au 31 juillet 2026. **Depuis le 1er août, l'inscription tardive coûte 25 €**. Le [barème propre à Foix-Varilhes](https://www.agglo-foix-varilhes.fr/transports-scolaires/46/) mentionne également:

- **10 €** pour un duplicata de carte;
- **50 €** pour un élève interne en BTS;
- **72 €** pour un élève demi-pensionnaire en BTS;
- **195 €** pour un élève non ayant droit.

Ces tarifs correspondent à des situations différentes: ils ne signifient pas que tous les élèves doivent payer un abonnement. Ne les confondez pas avec ceux du transport scolaire régional.

Après validation, l'agglomération annonce une carte disponible **dans les trois semaines**, à retirer au siège à Foix du lundi au vendredi de 9 h à 12 h, ou transmise par courrier ou par l'établissement selon les cas. Pour les horaires des circuits, consultez les **fiches de lignes en bas de la page transports scolaires de l'agglomération**.

Besoin d'aide pour le dossier local? Service transports scolaires, **1A avenue du Général-de-Gaulle, 09000 Foix**, au **05 34 09 09 39** ou à **transport-scolaire@agglo-pfv.fr**. Les agents de France Services à Varilhes peuvent aussi renseigner les familles. Un formulaire papier est proposé par l'agglomération en cas d'impossibilité de s'inscrire en ligne.

## Transport scolaire régional liO: qui bénéficie de la gratuité?

Pour les trajets relevant de la Région, le transport scolaire est gratuit **sous conditions**, de la petite section de maternelle à la terminale. Le [règlement présenté par liO](https://www.lio-occitanie.fr/transport-scolaire) demande notamment:

- une résidence en Occitanie et le respect de la distance minimale domicile-établissement prévue pour la situation;
- une scolarisation dans l'établissement de secteur, public ou privé sous contrat, sauf dérogation pédagogique reconnue;
- une **utilisation régulière du transport, au moins 70 % des trajets hebdomadaires**.

Une dérogation scolaire ne garantit pas, à elle seule, une prise en charge gratuite. Pour un élève hors secteur, la [FAQ régionale](https://www.lio-occitanie.fr/faq-transport-scolaire/) précise qu'un accès payant peut être possible si le service existe et dispose de places.

L'inscription ou le renouvellement régional avait lieu du **15 juin au 31 juillet 2026**. Une demande reste possible après cette date, avec une **participation de 25 € pour inscription tardive** et sous réserve de places disponibles. La FAQ annonce alors environ trois semaines d'instruction et d'envoi de carte. Faites la démarche depuis la [plateforme accessible sur liO](https://www.lio-occitanie.fr/transport-scolaire): la première carte est envoyée au domicile, tandis qu'une carte existante peut être rechargée.

En **garde alternée**, si l'enfant utilise deux services scolaires différents, il faut effectuer les demandes correspondant aux deux trajets; un trajet unique ne nécessite qu'une carte, même si les points de montée varient. Les deux domiciles doivent être déclarés et les droits examinés.

## Aucun car à proximité: comment demander l'aide individuelle régionale?

Lorsqu'aucun transport adapté n'est accessible, la Région peut étudier une **aide individuelle au transport**. Les cas indiqués par liO comprennent l'absence de service, un arrêt le plus proche situé à plus de **3 km du domicile**, ou un dernier arrêt situé à plus de **3 km de l'établissement**.

La [page officielle du transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire), dans la rubrique « Faire une demande d'aide individuelle au transport », affiche désormais un intitulé de téléchargement pour le **formulaire 2026-2027**. Elle indique que les demandes se font **entre octobre et mars**. Voici la marche à suivre:

1. Retrouvez le formulaire d'aide individuelle depuis cette rubrique et complétez-le.
2. Faites-le **signer par le chef d'établissement**.
3. Joignez les justificatifs demandés **sur le formulaire** et transmettez le dossier au service régional des mobilités **avant la date limite qui y figure**.

Le texte du formulaire téléchargeable n'ayant pas pu être vérifié directement, ne présumez ni d'une liste de pièces exhaustive ni d'un jour limite précis: contrôlez ces mentions sur le document et, si le téléchargement ne fonctionne pas, [contactez liO](https://www.lio-occitanie.fr/contact-et-aide/) sans attendre la fin de la période.

**L'aide n'est pas automatique.** Après examen, la Région décide du mode de transport, du réseau à utiliser ou de l'attribution d'une allocation. Si elle est accordée, son montant est versé en une seule fois **au troisième trimestre de l'année scolaire**.

Si un circuit existe mais qu'un **nouvel arrêt** serait nécessaire, sollicitez d'abord votre **mairie**: c'est elle qui transmet la demande au service régional des mobilités. Pour un trajet relevant de Foix-Varilhes, adressez-vous au service local plutôt que d'appliquer d'office la procédure d'aide régionale.

## Carte liO: école, week-ends et vacances

Lorsque l'enfant bénéficie de la **prise en charge régionale**, sa carte couvre le trajet scolaire attribué: **un aller-retour par jour** pour un externe ou un demi-pensionnaire, ou **un aller-retour par semaine** pour un interne, pendant le calendrier scolaire.

Cette carte permet aussi de circuler **gratuitement et sans limitation sur les lignes régulières de cars liO jusqu'au 31 août 2027**, les week-ends et vacances compris. Elle ne donne pas un accès libre à tous les circuits exclusivement scolaires. Pour les loisirs, un enfant de **moins de 11 ans** doit être accompagné d'un adulte ou d'un membre de sa famille de plus de **15 ans**, conformément au [rappel liO d'octobre 2026](https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/).

Ces droits concernent la carte **régionale liO** des élèves pris en charge par la Région: **ne les supposez pas acquis avec une carte délivrée par Foix-Varilhes**.

La carte régionale peut être en papier ou sans contact. Sur les cars équipés, la carte sans contact doit être validée; la carte papier doit être présentée en cas de contrôle. Pour trouver le bon horaire scolaire, recherchez la commune, le point de montée ou l'établissement dans la plateforme d'inscription, plutôt que de vous fier uniquement aux horaires des lignes régulières. Pensez à autoriser les alertes par courriel ou SMS dans votre dossier pour être prévenu des perturbations.

## Contacts utiles en Ariège

Pour un **dossier régional liO**, appelez le **0 806 800 350** (service gratuit + prix d'un appel) ou utilisez le [formulaire de contact](https://www.lio-occitanie.fr/contact-et-aide/). Le service régional des mobilités de l'Ariège reçoit à la **Maison de Ma Région, 21 cours Gabriel-Fauré, 09122 Foix**: du lundi au vendredi de **8 h 30 à 12 h et de 13 h 30 à 17 h 30**. Selon l'[annuaire régional](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/), l'accueil téléphonique local de l'après-midi se termine à **16 h 30**.

Avant de contacter l'organisateur compétent, préparez la commune de résidence, l'établissement fréquenté, la classe, le point de montée éventuel et, en garde alternée, les deux adresses. Cela permettra de vérifier la desserte et les droits sans multiplier les démarches.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md

---
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: Les démarches 2026-2027, les trajets autorisés par la carte et les solutions pour les familles éloignées d'un arrêt
summary: En Ariège, vérifiez le réseau scolaire de votre enfant, les frais d'inscription tardive et les aides possibles lorsque le domicile est mal desservi.
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Ariège
  region: Occitanie
topic:
  key: vie-pratique|ariege|transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile|2026
  keywords:
    - transport scolaire Ariège 2026-2027
    - car scolaire liO gratuit
    - aide individuelle transport scolaire Ariège
image:
  src: "/images/articles/2026/11/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile.webp"
  alt: "Vue de la ville de Foix depuis son château, illustration géographique du département de l'Ariège sans représentation du transport scolaire"
sources:
  - title: liO Occitanie - Transport scolaire régional
    url: https://www.lio-occitanie.fr/transport-scolaire
  - title: liO Occitanie - Inscriptions 2026-2027
    url: https://www.lio-occitanie.fr/inscription-transport-scolaire-2026
  - title: liO Occitanie - Carte scolaire et vacances 2026-2027
    url: https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/
  - title: liO Occitanie - FAQ transport scolaire
    url: https://www.lio-occitanie.fr/faq-transport-scolaire/
  - title: liO Occitanie - Contact et aide
    url: https://www.lio-occitanie.fr/contact-et-aide/
  - title: liO Occitanie - Annuaire des services régionaux des mobilités
    url: https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/
---
<!-- article-image-credit -->
*Photo: [Joan](https://commons.wikimedia.org/wiki/File:Foix.jpg) - [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En Ariège, le transport scolaire régional liO peut permettre aux enfants de rejoindre gratuitement leur établissement, de la maternelle au lycée, sous conditions. Encore faut-il vérifier quel organisme dessert votre commune. Pour l'année 2026-2027, voici comment inscrire votre enfant, utiliser sa carte et demander une aide si aucun car ne passe à proximité.

## Vérifier d'abord le réseau compétent

Commencez par le [simulateur officiel de transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire). Selon votre domicile et l'établissement fréquenté, il vous oriente vers la Région ou vers un autre organisateur. C'est notamment important dans l'agglomération Pays de Foix-Varilhes, où les règles régionales ne s'appliquent pas automatiquement à toutes les situations.

Le simulateur donne une indication, pas une décision définitive. Seule l'instruction du dossier confirme l'éligibilité au transport régional et à sa gratuité.

## Gratuité et inscription tardive en 2026-2027

Le transport scolaire régional est **gratuit pour les élèves qui remplissent les conditions du règlement**. Les inscriptions et renouvellements étaient prévus du 15 juin au 31 juillet 2026. Depuis le 1er août, une **participation de 25 € par élève** est demandée pour toute inscription tardive. Il s'agit de frais liés au retard d'inscription, pas d'un abonnement mensuel.

Si votre enfant n'est pas encore inscrit, rendez-vous sur la [page officielle du transport scolaire](https://www.lio-occitanie.fr/transport-scolaire) pour accéder à la plateforme et déposer ou suivre son dossier. Après traitement, une première carte est envoyée au domicile; en cas de renouvellement, la carte existante peut être rechargée. La [notice d'inscription 2026-2027](https://www.lio-occitanie.fr/inscription-transport-scolaire-2026) confirme ces modalités.

En cas de **garde alternée**, une démarche de seconde carte existe. Déclarez les deux domiciles et faites vérifier les dessertes: les deux trajets ne sont pas automatiquement accordés.

## La carte sert aussi pendant les vacances

Pour les déplacements scolaires, l'abonnement couvre le trajet domicile-établissement attribué, à raison d'un aller-retour par jour pour les externes et demi-pensionnaires ou d'un aller-retour par semaine pour les internes, selon le calendrier scolaire.

Il permet aussi de voyager **gratuitement et sans limitation sur les lignes régulières de cars liO jusqu'au 31 août 2027**, y compris les week-ends et pendant les vacances. Cette possibilité ne concerne pas les cars réservés exclusivement au transport scolaire. Pour ces déplacements de loisirs, un enfant de moins de 11 ans doit être accompagné d'un adulte ou d'un membre de sa famille de plus de 15 ans. Ces règles ont été rappelées par [liO le 2 octobre 2026](https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/).

Selon le circuit, la carte est en papier ou sans contact. Sur les véhicules équipés, la carte sans contact doit être validée; la carte papier doit être présentée lors des contrôles. Pour connaître l'horaire du car scolaire, recherchez la commune, le point de montée ou l'établissement dans la plateforme d'inscription plutôt que de consulter uniquement les horaires des lignes régulières.

## Aucun car ou arrêt à plus de 3 km: l'aide individuelle

Si vous devez conduire votre enfant faute de desserte adaptée, une **aide individuelle au transport** peut être accordée sous conditions. La Région prévoit notamment l'examen des situations où aucun service de transport n'est accessible, où l'arrêt le plus proche est à plus de 3 km du domicile ou où le dernier arrêt du trajet est à plus de 3 km de l'établissement.

Les demandes se font **entre octobre et mars**. La procédure annoncée consiste à remplir le formulaire dédié, le faire signer par le chef d'établissement puis l'adresser avec les justificatifs au service régional des mobilités avant la date indiquée. Au moment de cette vérification, la [page officielle liO](https://www.lio-occitanie.fr/transport-scolaire) indiquait toujours que le formulaire serait disponible prochainement. Si vous ne le trouvez pas, contactez le service plutôt que d'attendre la fin de la période de demande.

L'aide n'est pas automatique et son montant n'est pas garanti. Après instruction, la Région décide de la solution retenue ou de l'attribution d'une allocation. Si une allocation est accordée, son versement est annoncé en une seule fois au troisième trimestre de l'année scolaire.

Si votre difficulté vient de l'emplacement d'un arrêt existant, la demande de création d'un nouvel arrêt passe d'abord par **la mairie**, qui la transmet au service régional des mobilités. La [FAQ liO](https://www.lio-occitanie.fr/faq-transport-scolaire/) précise cette procédure.

## Qui contacter en Ariège?

Pour une inscription, un trajet, une carte ou une demande d'aide, contactez liO au **0 806 800 350** (service gratuit, coût d'un appel local) ou utilisez le [formulaire de contact](https://www.lio-occitanie.fr/contact-et-aide/).

Le service régional des mobilités de l'Ariège reçoit également les familles à la **Maison de Ma Région, 21 cours Gabriel-Fauré, 09122 Foix**. Selon l'[annuaire officiel](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/), l'accueil physique est ouvert du lundi au vendredi de 8 h 30 à 12 h et de 13 h 30 à 17 h 30. L'accueil téléphonique local se termine à 16 h 30 l'après-midi. Vérifiez les horaires avant de vous déplacer.

Pour faciliter le traitement de votre demande, indiquez le domicile, l'établissement, la classe de l'élève et, si nécessaire, les deux adresses de garde alternée ou la distance jusqu'à l'arrêt le plus proche.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/transport-scolaire-en-aveyron-que-faire-apres-la-date-limite-d-inscription/ | Transport scolaire en Aveyron: que faire après la date limite d'inscription ? | vie-pratique | Rodez, Aveyron, Occitanie
- /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/ | Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles | vie-pratique | Albi, Tarn, Occitanie
- /articles/vie-pratique/transport-scolaire-dans-l-eure-nomad-epn-ou-semo-quel-reseau-choisir/ | Transport scolaire dans l'Eure: NOMAD, EPN ou SEMO, quel réseau choisir ? | vie-pratique | Eure, Normandie
- /articles/bons-plans/packs-sites-touristiques-ariege-2026/ | Packs Ariège 2026: jusqu'à cinq sites au prix de trois | bons-plans | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/foix-comme-camp-de-base-en-ariege-chateau-labouiche-et-ax-les-thermes/ | Foix comme camp de base en Ariège: château, Labouiche et Ax-les-Thermes | voyages | Foix, Ariège, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/voyages/tarascon-sur-ariege-en-famille-niaux-parc-de-la-prehistoire-ou-les-deux-quel-budget-prevoir/ | Tarascon-sur-Ariège en famille: Niaux, Parc de la Préhistoire ou les deux, quel budget prévoir | voyages | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/vie-pratique/transport-scolaire-remi-41-que-faire-apres-la-rentree/ | Transport scolaire Rémi 41: que faire après la rentrée ? | vie-pratique | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/activites/parc-animalier-de-lapenne-en-famille-a-pied-ou-avec-la-visite-en-tracteur/ | Parc animalier de Lapenne en famille: à pied ou avec la visite en tracteur ? | activites | Lapenne, Ariège, Occitanie
- /articles/evenements/foire-de-la-barguillere-a-foix-samedi-ou-dimanche-avec-des-enfants/ | Foire de la Barguillère à Foix: samedi ou dimanche avec des enfants ? | evenements | Foix, Ariège, Occitanie
- /articles/vie-pratique/location-de-velos-familiaux-a-bourg-en-bresse-tester-le-cargo-au-quotidien/ | Location de vélos familiaux à Bourg-en-Bresse: tester le cargo au quotidien | vie-pratique | Bourg-en-Bresse, Ain, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/ | Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ? | vie-pratique | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/vie-pratique/se-deplacer-en-famille-en-haute-saone-sans-voiture-au-quotidien/ | Se déplacer en famille en Haute-Saône sans voiture au quotidien | vie-pratique | Haute-Saône, Bourgogne-Franche-Comté
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ? | vie-pratique | Val-de-Marne, Île-de-France
- /articles/vie-pratique/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/ | Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur | vie-pratique | Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/littoral-des-alpes-maritimes-en-famille-se-deplacer-sans-voiture/ | Littoral des Alpes-Maritimes en famille: se déplacer sans voiture | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/transaltitude-hiver-2026-2027-partir-a-la-neige-en-isere-sans-voiture/ | Transaltitude hiver 2026-2027: partir à la neige en Isère sans voiture | vie-pratique | Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/ | Ordi'Lot 2026-2027: prix, démarches et délais pour les familles | vie-pratique | Lot, Occitanie

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
