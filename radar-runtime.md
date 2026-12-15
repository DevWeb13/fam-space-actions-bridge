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
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: "Transport scolaire 2026-2027: liO, Foix-Varilhes, aides et transport adapté selon le trajet"
summary: "En Ariège, identifiez le bon service pour l'inscription scolaire: liO, Foix-Varilhes ou Département pour le transport adapté au handicap, avec les frais, conditions et démarches utiles."
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: 2026-11-30T08:37:37.721Z
category: vie-pratique
readingTime: 9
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
  - title: Département de l'Ariège - Règlement départemental d'aide sociale 2026, fiche 27
    url: https://ariege.fr/app/uploads/2026/03/RDAS-2026.pdf
reviewAt: 2027-02-01
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md
  targetSha: dfcc316080554b63fde51db71b93d008c077844b
  targetUrl: /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/
  decision: "Permettre à une famille ariégeoise de choisir sans erreur son interlocuteur et sa procédure de transport scolaire 2026-2027: liO, Foix-Varilhes ou Département/MDPSH lorsque le handicap nécessite une prise en charge adaptée; savoir quelle demande formuler si aucun car ne convient, avec quelles conditions et quels frais."
  affiliationPotential: "Aucune affiliation naturelle: démarche de service public, sans hébergement ni billetterie ni transport privé à promouvoir."
  gsc:
    retrievedAt: 2026-12-15T06:35:48.400Z
    dataThrough: 2026-12-12
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-23
    peakEnd: 2026-11-25
    recentStart: 2026-12-10
    recentEnd: 2026-12-12
    peakImpressions: 32
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - lio ariege
      - transport scolaire
---

<!-- article-image-credit -->
*Photo: [Joan](https://commons.wikimedia.org/wiki/File:Foix.jpg) - [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En Ariège, **le bon interlocuteur dépend du domicile, de l'établissement et de la situation de l'enfant**. La Région Occitanie (liO) et l'agglomération Pays de Foix-Varilhes organisent leurs transports scolaires respectifs. Le Département intervient, sous conditions distinctes, pour le transport adapté des élèves et étudiants en situation de handicap. Pour 2026-2027, identifiez d'abord le service compétent avant de vous inscrire ou de demander une prise en charge.

## Région, Foix-Varilhes ou Département: qui contacter?

Le premier réflexe est d'utiliser le [simulateur officiel liO](https://www.lio-occitanie.fr/transport-scolaire). Il oriente les familles vers le service compétent selon **le domicile et l'établissement fréquenté**. Sa réponse reste indicative: seule l'instruction du dossier confirme le droit au transport et à sa gratuité.

**L'agglomération Pays de Foix-Varilhes** organise les transports scolaires réalisés à l'intérieur de son territoire de 42 communes. Pour un enfant qui y réside **et** fréquente un établissement situé dans l'agglomération, la [procédure locale](https://www.agglo-foix-varilhes.fr/transports-scolaires/46/) prévoit une inscription sur son portail lorsque le domicile se trouve à plus de 3 km de l'établissement. Les établissements cités comprennent les écoles primaires, le collège Lakanal et les lycées Gabriel-Fauré et Jean-Durroux.

- **Domicile et établissement dans l'agglomération, situation relevant du service local**: utilisez le [portail d'inscription Foix-Varilhes](https://lagglo.montransportscolaire.net/transcol/web/).
- **Domicile dans l'agglomération, établissement en dehors**: l'inscription relève de la Région, par la [page transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire).
- **Autre trajet en Ariège**: commencez par le simulateur liO, qui précisera si la Région ou une autre autorité est compétente.

Un élève habitant à moins de 3 km, ou fréquentant un établissement particulier, ne doit pas déduire de ces règles une gratuité automatique: faites confirmer sa situation à l'organisateur compétent. **Si un handicap nécessite un transport scolaire adapté**, la démarche relève du Département et de la MDPSH 09, dans des conditions précisées plus loin.

## Inscription Foix-Varilhes: documents, prix et carte

Sur le [portail local 2026-2027](https://lagglo.montransportscolaire.net/transcol/web/), le responsable légal crée son compte puis inscrit ses enfants; il retrouve ce compte pour les renouvellements. Pour une première inscription, préparez **un justificatif de domicile de moins de trois mois** et **une photo d'identité récente**. L'agglomération précise que ces pièces ne sont normalement pas exigées lors d'un renouvellement, sauf nouveau justificatif de domicile en cas de déménagement; vérifiez toutefois les demandes affichées dans votre espace.

Les inscriptions sans frais pour les élèves éligibles étaient ouvertes du 15 juin au 31 juillet 2026. **Depuis le 1er août, l'inscription tardive coûte 25 €**. Le [barème propre à Foix-Varilhes](https://www.agglo-foix-varilhes.fr/transports-scolaires/46/) mentionne également:

- **10 €** pour un duplicata de carte;
- **50 €** pour un élève interne en BTS;
- **72 €** pour un élève demi-pensionnaire en BTS;
- **195 €** pour un élève non ayant droit.

Ces tarifs correspondent à des situations différentes: ils ne signifient pas que tous les élèves doivent payer un abonnement. Ne les confondez pas avec ceux du transport scolaire régional.

Après validation, l'agglomération annonce une carte disponible **dans les trois semaines**, à retirer au siège à Foix du lundi au vendredi de 9 h à 12 h, ou transmise par courrier ou par l'établissement selon les cas. Pour les horaires des circuits, consultez les **fiches de lignes en bas de la page transports scolaires de l'agglomération**.

Besoin d'aide pour le dossier local? Service transports scolaires, **siège de l'agglomération, Espace Pyrénées à Foix**, au **05 34 09 09 39** ou à **transport-scolaire@agglo-pfv.fr**. Les agents de France Services à Varilhes peuvent aussi renseigner les familles. Un formulaire papier est proposé par l'agglomération en cas d'impossibilité de s'inscrire en ligne.

## Transport scolaire régional liO: qui bénéficie de la gratuité?

Pour les trajets relevant de la Région, le transport scolaire est gratuit **sous conditions**, de la petite section de maternelle à la terminale. Le [règlement présenté par liO](https://www.lio-occitanie.fr/transport-scolaire) demande notamment:

- une résidence en Occitanie et le respect de la distance minimale domicile-établissement prévue pour la situation;
- une scolarisation dans l'établissement de secteur, public ou privé sous contrat, sauf dérogation pédagogique reconnue (établissement le plus proche proposant l'enseignement concerné);
- une **utilisation régulière du transport, au moins 70 % des trajets hebdomadaires**.

Une dérogation scolaire ne garantit pas, à elle seule, une prise en charge gratuite. Pour un élève hors secteur, la [FAQ régionale](https://www.lio-occitanie.fr/faq-transport-scolaire/) précise qu'un accès payant peut être possible si le service existe et dispose de places.

L'inscription ou le renouvellement régional avait lieu du **15 juin au 31 juillet 2026**. Une demande reste possible après cette date, avec une **participation de 25 € par élève pour inscription tardive** et sous réserve de places disponibles. La FAQ annonce alors environ trois semaines d'instruction et d'envoi de carte. Faites la démarche depuis la [plateforme accessible sur liO](https://www.lio-occitanie.fr/transport-scolaire): la première carte est envoyée au domicile, tandis qu'une carte existante peut être rechargée.

En **garde alternée**, si l'enfant utilise deux services scolaires différents, il faut effectuer les demandes correspondant aux deux trajets; un trajet unique ne nécessite qu'une carte, même si les points de montée varient. Les deux domiciles doivent être déclarés et les droits examinés.

## Aucun car à proximité: comment demander l'aide individuelle régionale?

Lorsqu'un élève relevant de la Région n'a accès à aucun service de transport scolaire ou que les arrêts sont trop éloignés, liO peut étudier une **aide individuelle au transport**. Cette aide liée à la desserte ne doit pas être confondue avec la prise en charge départementale du transport adapté au handicap. Les cas indiqués par liO comprennent l'absence de service, un arrêt le plus proche situé à plus de **3 km du domicile**, ou un dernier arrêt situé à plus de **3 km de l'établissement**.

La [page officielle du transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire), dans la rubrique « Faire une demande d'aide individuelle au transport », affiche désormais un intitulé de téléchargement pour le **formulaire 2026-2027**. Elle indique que les demandes se font **entre octobre et mars**. Voici la marche à suivre:

1. Retrouvez le formulaire d'aide individuelle depuis cette rubrique et complétez-le.
2. Faites-le **signer par le chef d'établissement**.
3. Joignez les justificatifs demandés **sur le formulaire** et transmettez le dossier au service régional des mobilités **avant la date limite qui y figure**.

Si le formulaire ne s'ouvre pas, [contactez liO](https://www.lio-occitanie.fr/contact-et-aide/) pour obtenir le dossier et connaître la date limite.

**L'aide n'est pas automatique.** Après examen, la Région décide du mode de transport, du réseau à utiliser ou de l'attribution d'une allocation. Si elle est accordée, son montant est versé en une seule fois **au troisième trimestre de l'année scolaire**.

Si un circuit existe mais qu'un **nouvel arrêt** serait nécessaire, sollicitez d'abord votre **mairie**: c'est elle qui transmet la demande au service régional des mobilités. Pour un trajet relevant de Foix-Varilhes, adressez-vous au service local plutôt que d'appliquer d'office la procédure d'aide régionale.

## Handicap: le transport adapté relève du Département

Pour un élève ou un étudiant en situation de handicap qui ne peut pas emprunter normalement les transports ordinaires, **la procédure ne se limite pas à l'inscription liO**. La [fiche 27 du règlement départemental d'aide sociale 2026 (pages 81 et 82)](https://ariege.fr/app/uploads/2026/03/RDAS-2026.pdf#page=81) décrit une prise en charge distincte, instruite par le Département de l'Ariège avec la **MDPSH 09** et sur avis de la commission des droits et de l'autonomie des personnes handicapées (CDAPH). Il ne suffit pas d'indiquer qu'aucun car ne dessert son domicile pour obtenir un véhicule adapté.

**Les critères prévus par le règlement** comprennent notamment un domicile en Ariège, un trajet de **plus de 3 km** entre le domicile et l'établissement ou le lieu de stage et, pour les élèves de maternelle, élémentaire et secondaire fréquentant un établissement général, agricole ou professionnel public ou privé sous contrat, une **scolarisation en ULIS ou un taux d'incapacité d'au moins 50 %**. Pour les étudiants de l'enseignement supérieur, le règlement indique également un **taux d'incapacité d'au moins 50 %**. L'autorisation est donnée pour l'année scolaire après l'avis de la CDAPH. Les services de transport scolaire et les transports en commun existants doivent être considérés en priorité lorsqu'ils conviennent à la situation.

**Deux modalités, non cumulables, peuvent être accordées:**

- **La famille assure les trajets avec son véhicule:** elle peut obtenir un **remboursement kilométrique**, calculé selon le barème de référence prévu par le règlement, après acceptation de la prise en charge.
- **Un transport adapté est nécessaire:** le Département peut mettre gratuitement à disposition un **transport individuel ou groupé**, organisé avec un transporteur désigné (taxi, véhicule sanitaire léger ou autre transporteur selon les besoins et la décision).

**Pour préparer la demande**, contactez la **MDPSH 09 ou la Direction adjointe de l'autonomie du Département** afin de connaître le circuit de dépôt et l'instruction de votre situation. La fiche 27 prévoit notamment une notification MDPH en cours de validité précisant l'orientation ou le taux d'incapacité (ou, selon le dossier, une carte mobilité inclusion à 80 %), et un justificatif de domicile. Ajoutez, selon le cas, un jugement ou une attestation de garde alternée, une attestation de placement en famille d'accueil ou un certificat de scolarité pour l'étudiant. **Pour un remboursement kilométrique**, prévoyez également la **carte grise du véhicule** et un **RIB**. Le Département organise lui-même la prestation avec le transporteur lorsqu'un transport par un professionnel a été accordé.

Ces règles départementales ne remplacent ni les conditions d'inscription au réseau liO ni la procédure particulière de Foix-Varilhes. **Aucune prise en charge n'est automatique**: la décision dépend de l'examen du dossier.

## Carte liO: école, week-ends et vacances

Lorsque l'enfant bénéficie de la **prise en charge régionale**, sa carte couvre le trajet scolaire attribué: **un aller-retour par jour** pour un externe ou un demi-pensionnaire pendant le calendrier scolaire. Pour les **internes**, les deux pages officielles ne concordent pas entièrement: la [page transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire) indique **un aller-retour par semaine**, tandis que la [FAQ](https://www.lio-occitanie.fr/faq-transport-scolaire/) mentionne **un à deux allers-retours**. Demandez au service régional des mobilités de confirmer le droit applicable au dossier avant d'organiser plusieurs retours hebdomadaires.

Cette carte permet aussi de circuler **gratuitement et sans limitation sur les lignes régulières de cars liO jusqu'au 31 août 2027**, les week-ends et vacances compris. Elle ne donne pas un accès libre à tous les circuits exclusivement scolaires. Pour les loisirs, un enfant de **moins de 11 ans** doit être accompagné d'un adulte ou d'un membre de sa famille de plus de **15 ans**, conformément au [rappel liO d'octobre 2026](https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/).

Ces droits concernent la carte **régionale liO** des élèves pris en charge par la Région: **ne les supposez pas acquis avec une carte délivrée par Foix-Varilhes**.

En cas de perte de la carte régionale, demandez un duplicata à 10 € depuis votre dossier. La carte régionale peut être en papier ou sans contact. Sur les cars équipés, la carte sans contact doit être validée; la carte papier doit être présentée en cas de contrôle. Pour trouver le bon horaire scolaire, recherchez la commune, le point de montée ou l'établissement dans la plateforme d'inscription, plutôt que de vous fier uniquement aux horaires des lignes régulières. Pensez à autoriser les alertes par courriel ou SMS dans votre dossier pour être prévenu des perturbations.

## Contacts utiles en Ariège

Pour un **dossier régional liO**, appelez le **0 806 800 350** (service gratuit + prix d'un appel) ou utilisez le [formulaire de contact](https://www.lio-occitanie.fr/contact-et-aide/). Le service régional des mobilités de l'Ariège reçoit à la **Maison de Ma Région, 21 cours Gabriel-Fauré, 09122 Foix**: du lundi au vendredi de **8 h 30 à 12 h et de 13 h 30 à 17 h 30**. Selon l'[annuaire régional](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/), l'accueil téléphonique local de l'après-midi se termine à **16 h 30**.

Avant de contacter l'organisateur compétent, préparez la commune de résidence, l'établissement fréquenté, la classe, le point de montée éventuel, la distance jusqu'à l'arrêt le plus proche si vous demandez une aide et, en garde alternée, les deux adresses. Cela permettra de vérifier la desserte et les droits sans multiplier les démarches.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md

---
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: "Transport scolaire 2026-2027: choisir entre liO et Foix-Varilhes, s'inscrire et demander une aide"
summary: En Ariège, l'inscription dépend du trajet scolaire. Retrouvez les portails liO et Foix-Varilhes, les frais et les démarches si aucun car ne dessert votre enfant.
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: 2026-11-30T08:37:37.721Z
category: vie-pratique
readingTime: 7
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

Besoin d'aide pour le dossier local? Service transports scolaires, **siège de l'agglomération, Espace Pyrénées à Foix**, au **05 34 09 09 39** ou à **transport-scolaire@agglo-pfv.fr**. Les agents de France Services à Varilhes peuvent aussi renseigner les familles. Un formulaire papier est proposé par l'agglomération en cas d'impossibilité de s'inscrire en ligne.

## Transport scolaire régional liO: qui bénéficie de la gratuité?

Pour les trajets relevant de la Région, le transport scolaire est gratuit **sous conditions**, de la petite section de maternelle à la terminale. Le [règlement présenté par liO](https://www.lio-occitanie.fr/transport-scolaire) demande notamment:

- une résidence en Occitanie et le respect de la distance minimale domicile-établissement prévue pour la situation;
- une scolarisation dans l'établissement de secteur, public ou privé sous contrat, sauf dérogation pédagogique reconnue (établissement le plus proche proposant l'enseignement concerné);
- une **utilisation régulière du transport, au moins 70 % des trajets hebdomadaires**.

Une dérogation scolaire ne garantit pas, à elle seule, une prise en charge gratuite. Pour un élève hors secteur, la [FAQ régionale](https://www.lio-occitanie.fr/faq-transport-scolaire/) précise qu'un accès payant peut être possible si le service existe et dispose de places.

L'inscription ou le renouvellement régional avait lieu du **15 juin au 31 juillet 2026**. Une demande reste possible après cette date, avec une **participation de 25 € par élève pour inscription tardive** et sous réserve de places disponibles. La FAQ annonce alors environ trois semaines d'instruction et d'envoi de carte. Faites la démarche depuis la [plateforme accessible sur liO](https://www.lio-occitanie.fr/transport-scolaire): la première carte est envoyée au domicile, tandis qu'une carte existante peut être rechargée.

En **garde alternée**, si l'enfant utilise deux services scolaires différents, il faut effectuer les demandes correspondant aux deux trajets; un trajet unique ne nécessite qu'une carte, même si les points de montée varient. Les deux domiciles doivent être déclarés et les droits examinés.

## Aucun car à proximité: comment demander l'aide individuelle régionale?

Lorsqu'aucun transport adapté n'est accessible, la Région peut étudier une **aide individuelle au transport**. Les cas indiqués par liO comprennent l'absence de service, un arrêt le plus proche situé à plus de **3 km du domicile**, ou un dernier arrêt situé à plus de **3 km de l'établissement**.

La [page officielle du transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire), dans la rubrique « Faire une demande d'aide individuelle au transport », affiche désormais un intitulé de téléchargement pour le **formulaire 2026-2027**. Elle indique que les demandes se font **entre octobre et mars**. Voici la marche à suivre:

1. Retrouvez le formulaire d'aide individuelle depuis cette rubrique et complétez-le.
2. Faites-le **signer par le chef d'établissement**.
3. Joignez les justificatifs demandés **sur le formulaire** et transmettez le dossier au service régional des mobilités **avant la date limite qui y figure**.

Si le formulaire ne s'ouvre pas, [contactez liO](https://www.lio-occitanie.fr/contact-et-aide/) pour obtenir le dossier et connaître la date limite.

**L'aide n'est pas automatique.** Après examen, la Région décide du mode de transport, du réseau à utiliser ou de l'attribution d'une allocation. Si elle est accordée, son montant est versé en une seule fois **au troisième trimestre de l'année scolaire**.

Si un circuit existe mais qu'un **nouvel arrêt** serait nécessaire, sollicitez d'abord votre **mairie**: c'est elle qui transmet la demande au service régional des mobilités. Pour un trajet relevant de Foix-Varilhes, adressez-vous au service local plutôt que d'appliquer d'office la procédure d'aide régionale.

## Carte liO: école, week-ends et vacances

Lorsque l'enfant bénéficie de la **prise en charge régionale**, sa carte couvre le trajet scolaire attribué: **un aller-retour par jour** pour un externe ou un demi-pensionnaire, ou **un aller-retour par semaine** pour un interne, pendant le calendrier scolaire.

Cette carte permet aussi de circuler **gratuitement et sans limitation sur les lignes régulières de cars liO jusqu'au 31 août 2027**, les week-ends et vacances compris. Elle ne donne pas un accès libre à tous les circuits exclusivement scolaires. Pour les loisirs, un enfant de **moins de 11 ans** doit être accompagné d'un adulte ou d'un membre de sa famille de plus de **15 ans**, conformément au [rappel liO d'octobre 2026](https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/).

Ces droits concernent la carte **régionale liO** des élèves pris en charge par la Région: **ne les supposez pas acquis avec une carte délivrée par Foix-Varilhes**.

En cas de perte de la carte régionale, demandez un duplicata à 10 € depuis votre dossier. La carte régionale peut être en papier ou sans contact. Sur les cars équipés, la carte sans contact doit être validée; la carte papier doit être présentée en cas de contrôle. Pour trouver le bon horaire scolaire, recherchez la commune, le point de montée ou l'établissement dans la plateforme d'inscription, plutôt que de vous fier uniquement aux horaires des lignes régulières. Pensez à autoriser les alertes par courriel ou SMS dans votre dossier pour être prévenu des perturbations.

## Contacts utiles en Ariège

Pour un **dossier régional liO**, appelez le **0 806 800 350** (service gratuit + prix d'un appel) ou utilisez le [formulaire de contact](https://www.lio-occitanie.fr/contact-et-aide/). Le service régional des mobilités de l'Ariège reçoit à la **Maison de Ma Région, 21 cours Gabriel-Fauré, 09122 Foix**: du lundi au vendredi de **8 h 30 à 12 h et de 13 h 30 à 17 h 30**. Selon l'[annuaire régional](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/), l'accueil téléphonique local de l'après-midi se termine à **16 h 30**.

Avant de contacter l'organisateur compétent, préparez la commune de résidence, l'établissement fréquenté, la classe, le point de montée éventuel, la distance jusqu'à l'arrêt le plus proche si vous demandez une aide et, en garde alternée, les deux adresses. Cela permettra de vérifier la desserte et les droits sans multiplier les démarches.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/transport-scolaire-en-aveyron-que-faire-apres-la-date-limite-d-inscription/ | Transport scolaire en Aveyron: que faire après la date limite d'inscription ? | vie-pratique | Rodez, Aveyron, Occitanie
- /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/ | Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles | vie-pratique | Albi, Tarn, Occitanie
- /articles/vie-pratique/transport-scolaire-dans-l-eure-nomad-epn-ou-semo-quel-reseau-choisir/ | Transport scolaire dans l'Eure: NOMAD, EPN ou SEMO, quel réseau choisir ? | vie-pratique | Eure, Normandie
- /articles/bons-plans/packs-sites-touristiques-ariege-2026/ | Packs Ariège 2026: jusqu'à cinq sites au prix de trois | bons-plans | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/foix-comme-camp-de-base-en-ariege-chateau-labouiche-et-ax-les-thermes/ | Foix comme camp de base en Ariège: château, Labouiche et Ax-les-Thermes | voyages | Foix, Ariège, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/voyages/tarascon-sur-ariege-en-famille-niaux-parc-de-la-prehistoire-ou-les-deux-quel-budget-prevoir/ | Tarascon-sur-Ariège en famille: Niaux, Parc de la Préhistoire ou les deux, quel budget prévoir | voyages | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/activites/parc-animalier-de-lapenne-en-famille-a-pied-ou-avec-la-visite-en-tracteur/ | Parc animalier de Lapenne en famille: à pied ou avec la visite en tracteur ? | activites | Lapenne, Ariège, Occitanie
- /articles/evenements/foire-de-la-barguillere-a-foix-samedi-ou-dimanche-avec-des-enfants/ | Foire de la Barguillère à Foix: samedi ou dimanche avec des enfants ? | evenements | Foix, Ariège, Occitanie
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/arriver-a-ajaccio-en-famille-sans-voiture-navette-taxi-et-bagages/ | Arriver à Ajaccio en famille sans voiture: navette, taxi et bagages | vie-pratique | Ajaccio, Corse-du-Sud, Corse
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/gare-de-perpignan-en-famille-correspondances-bagages-et-trajets-tardifs/ | Gare de Perpignan en famille: correspondances, bagages et trajets tardifs | vie-pratique | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France

### Historique Radar lié

- refresh | /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | 2026-11-30T08:37:37.808Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
