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
title: "Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+"
subtitle: Carte Oùra, billets Scolaire+ à 0 € et réductions TER possibles pour les accompagnants
summary: Avec Scolaire+, les élèves éligibles voyagent sans supplément sur certains cars et TER. Carte Oùra, billet à 0 € et tarifs pour les accompagnants.
slug: transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire
status: published
publishedAt: 2026-12-09T11:58:30+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|puy-de-dome|transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire|2026
  keywords:
    - transport scolaire Puy-de-Dôme
    - Scolaire+ Mobilité Région
    - carte Oùra
    - TER vacances scolaires Auvergne
image:
  src: /images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire.webp
  alt: Deux trains régionaux AGC stationnés en gare de Clermont-Ferrand, dans le Puy-de-Dôme
sources:
  - title: "Région: inscriptions et fonctionnement du transport scolaire"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/inscriptions-horaires-et-espace-transports-scolaires-du-puy-de-dome/
  - title: "Région: questions fréquentes du Puy-de-Dôme"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/contact-et-question-du-transport-scolaire-du-puy-de-dome/
  - title: "Région: règlements et tarifs 2026-2027"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/infos-et-documents-du-transport-scolaire-du-puy-de-dome/
  - title: "SNCF TER: liaison Riom - Clermont-Ferrand"
    url: https://www.ter.sncf.com/auvergne-rhone-alpes/trajet-riom-chatel-guyon-clermont-ferrand
  - title: "T2C: gratuité les samedis et dimanches"
    url: https://www.t2c.fr/page/la-gratuite-les-samedis-et-dimanches
  - title: "SNCF TER: tarif illico PROMO, conditions et achat"
    url: https://www.ter.sncf.com/auvergne-rhone-alpes/tarifs-cartes/billets-reduction/illico-promo
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(12)/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/index.md
  targetSha: 90cea3bf45b22f0a1ee635191470b7668ebc66c4
  targetUrl: /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/
  decision: Déterminer si un élève titulaire de Scolaire+ peut prendre le trajet de loisirs choisi, quel titre gratuit obtenir et présenter selon le véhicule, et comment les parents ou accompagnants paient leur propre trajet sans supposer de gratuité familiale.
  affiliationPotential: Aucune affiliation naturelle pour le fonctionnement d'un droit au transport scolaire. Le billet TER illico PROMO est un tarif public à vérifier pour les accompagnants, pas une prestation affiliée. Ne pas ajouter d'hébergement ni de lien commercial artificiel.
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: uncertain
    basis: "Visibilité récente : 37 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-12
    peakEnd: 2026-12-14
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 37
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.125
    focusQueries:
      - transport scolaire
      - voyage scolaire train
      - billet scolaire+ mobilité région
      - transport scolaire auvergne-rhône-alpes
      - sncf scolaire
reviewAt: 2027-08-01
---

<!-- article-image-credit -->
*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:X_76535_et_X_76767_en_gare_de_Clermont-Ferrand_2023-05-11.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans le Puy-de-Dôme, l'abonnement régional Scolaire+ Mobilité Région ne sert pas uniquement à rejoindre son établissement scolaire. Il permet aussi aux élèves qui en bénéficient de prendre certains trains et cars pour rendre visite à leurs proches, rejoindre une activité ou partir en excursion. Ce droit facilite les sorties de loisirs, à condition de préparer les bons titres de transport pour chaque voyageur.

## Quels élèves peuvent en profiter?

Pour l'année scolaire 2026-2027, les déplacements supplémentaires sont compris dans l'abonnement du 1er septembre 2026 au 31 août 2027. Ils sont réservés aux titulaires de Scolaire+ Mobilité Région, et non à tous les enfants scolarisés dans le département.

L'inscription au transport scolaire régional dépend notamment du domicile, de la distance jusqu'à l'établissement, de l'âge et de la scolarisation. Les élèves qui habitent et étudient au sein d'un même périmètre de transport local, notamment ceux de Clermont, Riom ou du bassin thiernois, peuvent relever d'un autre organisme. À Issoire, des règles spécifiques s'appliquent également.

Si votre enfant possède uniquement un abonnement urbain, ne présumez pas qu'il bénéficie de Scolaire+. Pour une première inscription ou un changement de situation, consultez les [règlements et grilles tarifaires 2026-2027](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/infos-et-documents-du-transport-scolaire-du-puy-de-dome/), qui distinguent notamment les élèves relevant de la Région et ceux de l'Agglo Pays d'Issoire. Les voyages supplémentaires sont sans supplément, mais l'abonnement scolaire initial peut être payant.

## Vérifier que la carte Oùra est prête

<!-- article-image-body:01 -->

![Valideur de carte Oùra photographié en gare de Pont-de-Veyle, dans l'Ain](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-01.webp)

*Photo: [Bastienstcyr](https://commons.wikimedia.org/wiki/File:Validateur_de_carte_O%C3%B9ra_.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour les déplacements de loisirs, votre enfant doit emporter sa carte Oùra chargée de Scolaire+. Une carte neuve envoyée par la Région avec l'abonnement chargé est directement utilisable. Si votre enfant conserve une ancienne carte, il faut activer le nouvel abonnement:

- Pour un trajet scolaire habituel en car, utilisez un valideur à bord d'un car Région ou l'application Oùra si la carte est compatible (modèles orange et bleu).
- Pour un trajet scolaire habituel en TER, effectuez le chargement sur un distributeur TER en gare.

La [page régionale consacrée aux inscriptions et à l'utilisation de Scolaire+](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/inscriptions-horaires-et-espace-transports-scolaires-du-puy-de-dome/) présente les démarches et les modes d'emploi.

Attention à la carte papier éventuellement remise pour le circuit scolaire: elle ne remplace pas la carte Oùra pour les déplacements de loisirs.

## Faut-il réserver un billet gratuit?

<!-- article-image-body:02 -->

![Distributeur de billets TER en gare d'Aigueperse, sur le quai en direction de Clermont-Ferrand](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-02.webp)

*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:Gare_d%27Aigueperse_-_DTT_TER_(c%C3%B4t%C3%A9_sud)_2025-05-30.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La démarche dépend du véhicule emprunté.

**Dans un car Région classique**, l'enfant valide sa carte Oùra en montant, auprès du conducteur ou sur le valideur.

**Dans un TER (train ou car) ou un car Région Express**, il doit obtenir un billet Scolaire+ à 0 € pour chaque déplacement occasionnel, même s'il possède déjà sa carte. Pour un aller-retour, prévoyez les titres correspondant aux deux trajets.

Le billet gratuit est disponible dans l'application Oùra, sur les sites Oùra et TER Auvergne-Rhône-Alpes, ainsi qu'en gare (guichet ou distributeur). Pour les cars Région Express, le conducteur peut également délivrer ce billet. La carte chargée de l'abonnement doit accompagner le billet lors du contrôle. L'oubli du billet peut entraîner une verbalisation.

Pour le parcours scolaire habituel en TER déjà couvert par l'abonnement, la validation de la carte suffit: il ne faut pas commander un billet supplémentaire pour ce même parcours.

## Préparer une sortie en famille: l'exemple de Riom à Clermont-Ferrand

<!-- article-image-body:03 -->

![Parvis et façade de la gare de Riom-Châtel-Guyon dans le Puy-de-Dôme](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-03.webp)

*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:Parvis_et_fa%C3%A7ade_gare_Riom_2016-08-13.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Un élève titulaire de Scolaire+ peut prendre un TER entre Riom-Châtel-Guyon et Clermont-Ferrand pour une sortie qui ne correspond pas à son trajet scolaire habituel. La [fiche de cette liaison publiée par SNCF TER](https://www.ter.sncf.com/auvergne-rhone-alpes/trajet-riom-chatel-guyon-clermont-ferrand), consultée le 9 décembre 2026, annonce des trajets directs à partir de neuf minutes et une fréquence pouvant atteindre un train par heure.

Choisissez la date de votre déplacement dans le calculateur SNCF avant de commander les billets: la desserte peut changer pendant les vacances ou le week-end. Vérifiez également le retour, notamment si vous prévoyez de rester en ville en soirée.

Le droit Scolaire+ est individuel: les parents et les autres accompagnants doivent avoir leur propre titre de transport. Pour un voyage en TER, le tarif illico PROMO peut être intéressant lorsque plusieurs personnes se déplacent ensemble.

## Comment payer moins cher le TER pour les accompagnants?

Le [billet illico PROMO de TER Auvergne-Rhône-Alpes](https://www.ter.sncf.com/auvergne-rhone-alpes/tarifs-cartes/billets-reduction/illico-promo) offre **40 % de réduction sur le tarif normal** et la **gratuité pour les enfants de moins de 12 ans** aux groupes de **2 à 5 voyageurs, dont au moins un adulte**. Les voyageurs concernés doivent être ensemble **dans le même train, à la même date et dans la même classe**. Cette offre est proposée **le samedi** et **pendant les vacances scolaires de la zone A**; elle n'est pas automatiquement valable tous les autres jours.

Le billet **illico PROMO VACANCES** s'achète **uniquement en ligne**. La version **illico PROMO SAMEDI** s'achète en ligne ou en gare. Ces billets sont **non échangeables, non remboursables et non cumulables avec d'autres réductions**: vérifiez donc le nombre de voyageurs et le retour avant l'achat.

**Ne comptez pas automatiquement l'élève déjà muni de son billet Scolaire+ à 0 € comme un membre du groupe illico PROMO.** Les conditions publiées par la SNCF ne confirment pas ce cumul de deux dispositifs distincts. Avec deux adultes accompagnants, ceux-ci peuvent examiner l'offre pour leurs propres billets; avec un seul adulte et l'élève titulaire de Scolaire+, faites confirmer l'éligibilité du groupe par la SNCF avant de réserver. Comparez alors le prix réel des billets nécessaires, sans supposer que la gratuité de l'élève s'étend au parent.

## Les lignes qui ne sont pas comprises

<!-- article-image-body:04 -->

![Tramway de la ligne A du réseau T2C à l'arrêt 1er Mai de Clermont-Ferrand en 2013](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-04.webp)

*Photo: [Jules78120](https://commons.wikimedia.org/wiki/File:Tram_Clermont-Ferrand.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

Le dispositif couvre les lignes éligibles des cars Région, cars Région Express et TER Auvergne-Rhône-Alpes. Les services de proximité, certains services saisonniers, le transport à la demande et les réseaux urbains distincts ne sont pas compris.

La circulation est normalement limitée au territoire régional, avec des exceptions annoncées par la Région pour Mâcon et Genève via Bellegarde. Un trajet vers une autre région ne doit donc pas être considéré comme gratuit par défaut.

À Clermont-Ferrand, une autre mesure peut néanmoins faciliter les sorties: le [réseau T2C est gratuit le week-end](https://www.t2c.fr/page/la-gratuite-les-samedis-et-dimanches) pour tous, du samedi à 4h15 au lundi à 1h30, jusqu'en août 2027 selon l'exploitant. Les jours fériés tombant en semaine ne sont pas concernés. Cette gratuité est indépendante de Scolaire+ et peut permettre aux parents comme aux enfants de poursuivre leur déplacement en bus ou en tramway.

## Carte perdue, non reçue ou inutilisable: que faire?

Si le dossier scolaire est complet et payé, un titre provisoire peut être disponible dans l'espace transport. Il sert au trajet scolaire en car, mais ne permet pas de profiter librement du réseau régional pendant les vacances.

Pour un trajet scolaire en train, la Région indique une procédure différente: un titre de courtoisie à 30 €, valable dix jours, à obtenir au guichet SNCF. Son remboursement est prévu après réception de la carte chargée, sur présentation de la carte chargée, des titres et des justificatifs d'achat. Ce titre ne donne pas accès aux voyages de loisirs gratuits.

En cas de perte ou de vol, la demande de duplicata se fait depuis l'espace transport scolaire. Le coût annoncé est de 8 €, sauf défaut technique reconnu par le service régional. Pour vérifier un droit, signaler un problème de carte ou connaître les lignes exclues, consultez la [FAQ officielle du Puy-de-Dôme](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/contact-et-question-du-transport-scolaire-du-puy-de-dome/) ou appelez le 04 8000 7000 avant le départ.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(12)/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/index.md

---
title: "Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+"
subtitle: Carte Oùra, billets à 0 € et conditions pour prendre les cars et TER régionaux
summary: Les élèves abonnés à Scolaire+ peuvent voyager sans supplément sur les lignes régionales éligibles. Voici comment préparer leurs déplacements.
slug: transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire
status: published
publishedAt: 2026-12-09T11:58:30+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|puy-de-dome|transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire|2026
  keywords:
    - transport scolaire Puy-de-Dôme
    - Scolaire+ Mobilité Région
    - carte Oùra
    - TER vacances scolaires Auvergne
image:
  src: "/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire.webp"
  alt: "Deux trains régionaux AGC stationnés en gare de Clermont-Ferrand, dans le Puy-de-Dôme"
sources:
  - title: "Région: inscriptions et fonctionnement du transport scolaire"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/inscriptions-horaires-et-espace-transports-scolaires-du-puy-de-dome/
  - title: "Région: questions fréquentes du Puy-de-Dôme"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/contact-et-question-du-transport-scolaire-du-puy-de-dome/
  - title: "Région: règlements et tarifs 2026-2027"
    url: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/infos-et-documents-du-transport-scolaire-du-puy-de-dome/
  - title: "SNCF TER: liaison Riom - Clermont-Ferrand"
    url: https://www.ter.sncf.com/auvergne-rhone-alpes/trajet-riom-chatel-guyon-clermont-ferrand
  - title: "T2C: gratuité les samedis et dimanches"
    url: https://www.t2c.fr/page/la-gratuite-les-samedis-et-dimanches
---
<!-- article-image-credit -->
*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:X_76535_et_X_76767_en_gare_de_Clermont-Ferrand_2023-05-11.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans le Puy-de-Dôme, l'abonnement régional Scolaire+ Mobilité Région ne sert pas uniquement à rejoindre son établissement scolaire. Il permet aussi aux élèves qui en bénéficient de prendre certains trains et cars pour rendre visite à leurs proches, rejoindre une activité ou partir en excursion. Un avantage intéressant pendant les vacances de Noël, à condition de préparer les bons titres de transport.

## Quels élèves peuvent en profiter?

Pour l'année scolaire 2026-2027, les déplacements supplémentaires sont compris dans l'abonnement du 1er septembre 2026 au 31 août 2027. Ils sont réservés aux titulaires de Scolaire+ Mobilité Région, et non à tous les enfants scolarisés dans le département.

L'inscription au transport scolaire régional dépend notamment du domicile, de la distance jusqu'à l'établissement, de l'âge et de la scolarisation. Les élèves qui habitent et étudient au sein d'un même périmètre de transport local, notamment ceux de Clermont, Riom ou du bassin thiernois, peuvent relever d'un autre organisme. À Issoire, des règles spécifiques s'appliquent également.

Si votre enfant possède uniquement un abonnement urbain, ne présumez pas qu'il bénéficie de Scolaire+. Pour une première inscription ou un changement de situation, consultez les [règlements et grilles tarifaires 2026-2027](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/infos-et-documents-du-transport-scolaire-du-puy-de-dome/), qui distinguent notamment les élèves relevant de la Région et ceux de l'Agglo Pays d'Issoire. Les voyages supplémentaires sont sans supplément, mais l'abonnement scolaire initial peut être payant.

## Vérifier que la carte Oùra est prête

<!-- article-image-body:01 -->

![Valideur de carte Oùra photographié en gare de Pont-de-Veyle, dans l'Ain](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-01.webp)

*Photo: [Bastienstcyr](https://commons.wikimedia.org/wiki/File:Validateur_de_carte_O%C3%B9ra_.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour les déplacements de loisirs, votre enfant doit emporter sa carte Oùra chargée de Scolaire+. Une carte neuve envoyée par la Région avec l'abonnement chargé est directement utilisable. Si votre enfant conserve une ancienne carte, il faut activer le nouvel abonnement:

- Pour un trajet scolaire habituel en car, utilisez un valideur à bord d'un car Région ou l'application Oùra si la carte est compatible (modèles orange et bleu).
- Pour un trajet scolaire habituel en TER, effectuez le chargement sur un distributeur TER en gare.

La [page régionale consacrée aux inscriptions et à l'utilisation de Scolaire+](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/inscriptions-horaires-et-espace-transports-scolaires-du-puy-de-dome/) présente les démarches et les modes d'emploi.

Attention à la carte papier éventuellement remise pour le circuit scolaire: elle ne remplace pas la carte Oùra pour les déplacements de loisirs.

## Faut-il réserver un billet gratuit?

<!-- article-image-body:02 -->

![Distributeur de billets TER en gare d'Aigueperse, sur le quai en direction de Clermont-Ferrand](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-02.webp)

*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:Gare_d%27Aigueperse_-_DTT_TER_(c%C3%B4t%C3%A9_sud)_2025-05-30.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La démarche dépend du véhicule emprunté.

**Dans un car Région classique**, l'enfant valide sa carte Oùra en montant, auprès du conducteur ou sur le valideur.

**Dans un TER (train ou car) ou un car Région Express**, il doit obtenir un billet Scolaire+ à 0 € pour chaque déplacement occasionnel, même s'il possède déjà sa carte. Pour un aller-retour, prévoyez les titres correspondant aux deux trajets.

Le billet gratuit est disponible dans l'application Oùra, sur les sites Oùra et TER Auvergne-Rhône-Alpes, ainsi qu'en gare (guichet ou distributeur). Pour les cars Région Express, le conducteur peut également délivrer ce billet. La carte chargée de l'abonnement doit accompagner le billet lors du contrôle. L'oubli du billet peut entraîner une verbalisation.

Pour le parcours scolaire habituel en TER déjà couvert par l'abonnement, la validation de la carte suffit: il ne faut pas commander un billet supplémentaire pour ce même parcours.

## Préparer une sortie en famille: l'exemple de Riom à Clermont-Ferrand

<!-- article-image-body:03 -->

![Parvis et façade de la gare de Riom-Châtel-Guyon dans le Puy-de-Dôme](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-03.webp)

*Photo: [Tabl-trai](https://commons.wikimedia.org/wiki/File:Parvis_et_fa%C3%A7ade_gare_Riom_2016-08-13.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Un élève titulaire de Scolaire+ peut prendre un TER entre Riom-Châtel-Guyon et Clermont-Ferrand pour une sortie qui ne correspond pas à son trajet scolaire habituel. La [fiche de cette liaison publiée par SNCF TER](https://www.ter.sncf.com/auvergne-rhone-alpes/trajet-riom-chatel-guyon-clermont-ferrand), consultée le 9 décembre 2026, annonce des trajets directs à partir de neuf minutes et une fréquence pouvant atteindre un train par heure.

Choisissez la date de votre déplacement dans le calculateur SNCF avant de commander les billets: la desserte peut changer pendant les vacances ou le week-end. Vérifiez également le retour, notamment si vous prévoyez de rester en ville en soirée.

Les parents et les autres accompagnants doivent disposer de leur propre titre de transport. Le droit Scolaire+ est individuel; il ne rend pas le voyage gratuit pour toute la famille. La SNCF indique également des réductions illico PROMO pour certains voyages en groupe pendant les vacances scolaires: vérifiez les conditions pour votre date.

## Les lignes qui ne sont pas comprises

<!-- article-image-body:04 -->

![Tramway de la ligne A du réseau T2C à l'arrêt 1er Mai de Clermont-Ferrand en 2013](/images/articles/2026/12/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire-body-04.webp)

*Photo: [Jules78120](https://commons.wikimedia.org/wiki/File:Tram_Clermont-Ferrand.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

Le dispositif couvre les lignes éligibles des cars Région, cars Région Express et TER Auvergne-Rhône-Alpes. Les services de proximité, certains services saisonniers, le transport à la demande et les réseaux urbains distincts ne sont pas compris.

La circulation est normalement limitée au territoire régional, avec des exceptions annoncées par la Région pour Mâcon et Genève via Bellegarde. Un trajet vers une autre région ne doit donc pas être considéré comme gratuit par défaut.

À Clermont-Ferrand, une autre mesure peut néanmoins faciliter les sorties: le [réseau T2C est gratuit le week-end](https://www.t2c.fr/page/la-gratuite-les-samedis-et-dimanches) pour tous, du samedi à 4h15 au lundi à 1h30, jusqu'en août 2027 selon l'exploitant. Les jours fériés tombant en semaine ne sont pas concernés. Cette gratuité est indépendante de Scolaire+ et peut permettre aux parents comme aux enfants de poursuivre leur déplacement en bus ou en tramway.

## Carte perdue, non reçue ou inutilisable: que faire?

Si le dossier scolaire est complet et payé, un titre provisoire peut être disponible dans l'espace transport. Il sert au trajet scolaire en car, mais ne permet pas de profiter librement du réseau régional pendant les vacances.

Pour un trajet scolaire en train, la Région indique une procédure différente: un titre de courtoisie à 30 €, valable dix jours, à obtenir au guichet SNCF. Son remboursement est prévu après réception de la carte chargée, sur présentation de la carte chargée, des titres et des justificatifs d'achat. Ce titre ne donne pas accès aux voyages de loisirs gratuits.

En cas de perte ou de vol, la demande de duplicata se fait depuis l'espace transport scolaire. Le coût annoncé est de 8 €, sauf défaut technique reconnu par le service régional. Pour vérifier un droit, signaler un problème de carte ou connaître les lignes exclues, consultez la [FAQ officielle du Puy-de-Dôme](https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/contact-et-question-du-transport-scolaire-du-puy-de-dome/) ou appelez le 04 8000 7000 avant le départ.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/transport-scolaire-en-ardeche-peut-on-utiliser-scolaire-le-week-end-et-pendant-les-vacances/ | Transport scolaire en Ardèche: peut-on utiliser Scolaire+ le week-end et pendant les vacances? | vie-pratique | Privas, Ardèche, Auvergne-Rhône-Alpes
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/ | Puy de Dôme en famille: train, randonnée ou les deux? | sorties | Orcines, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-fourme-d-ambert-visite-libre-ou-guidee-avec-des-enfants/ | Maison de la Fourme d'Ambert: visite libre ou guidée avec des enfants? | cuisine | Ambert, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/radon-a-clermont-ferrand-comment-reduire-l-exposition-dans-son-logement/ | Radon à Clermont-Ferrand: comment réduire l'exposition dans son logement | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/vacances-scolaires-2026-2027-les-dates-a-retenir-selon-votre-zone/ | Vacances scolaires 2026-2027: les dates à retenir selon votre zone | vie-pratique
- /articles/vie-pratique/transport-scolaire-dans-les-pyrenees-atlantiques-txik-txak-ou-region-en-2026-2027/ | Transport scolaire dans les Pyrénées-Atlantiques: TXIK TXAK ou Région en 2026-2027? | vie-pratique | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/super-besse-en-famille-premiers-skis-et-activites-sans-ski-en-hiver-2026-2027/ | Super-Besse en famille: premiers skis et activités sans ski en hiver 2026-2027 | voyages | Besse-et-Saint-Anastaise, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/mont-dore-en-famille-telepherique-funiculaire-et-bons-billets-en-2026/ | Mont-Dore en famille fin septembre 2026: funiculaire ouvert, téléphérique fermé | bons-plans | Mont-Dore, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/location-de-voiture-a-clermont-ferrand-avec-des-enfants-quoi-verifier-avant-de-reserver/ | Location de voiture à Clermont-Ferrand avec des enfants: quoi vérifier avant de réserver | vie-pratique | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-a-la-toussaint-2026-1-ou-2-jours-billets-et-ou-dormir/ | Vulcania à la Toussaint 2026: 1 ou 2 jours, billets et où dormir | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-en-famille-en-2026-un-ou-deux-jours-ou-dormir-et-quel-budget-prevoir/ | Vulcania en famille: 1 ou 2 jours, tarifs et hébergements 2026 | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
