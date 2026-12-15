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
title: "Composter en Charente-Maritime: quelles solutions avec ou sans jardin ?"
subtitle: Composteurs gratuits ou à 10 €, équipements collectifs et collecte des déchets alimentaires
summary: À La Rochelle, Rochefort ou Saintes, découvrez les démarches pour trier vos déchets alimentaires et choisir une solution adaptée à votre logement.
slug: composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin
status: published
publishedAt: 2026-12-03T07:59:49+01:00
updatedAt: null
category: maison
readingTime: 5
location:
  city: ""
  department: Charente-Maritime
  region: Nouvelle-Aquitaine
topic:
  key: maison|charente-maritime|composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin|2026
  keywords:
    - compostage Charente-Maritime
    - composteur gratuit
    - tri des biodéchets
    - compostage partagé
image:
  src: /images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin.webp
  alt: Bacs de compostage remplis de matières végétales dans un jardin, photographie illustrative
sources:
  - title: "Agglomération de La Rochelle: besoin d'un composteur"
    url: https://www.agglo-larochelle.fr/-/besoin-d-un-composteur-rien-de-plus-facile-
  - title: "Rochefort Océan: composter"
    url: https://www.agglo-rochefortocean.fr/composter-0
  - title: "Agglomération de Saintes: questions fréquentes"
    url: https://agglo-saintes.fr/faq/
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
  - title: "ADEME: composter en appartement"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement
  - title: "Saintes Grandes Rives: tri et biodéchets"
    url: https://agglo-saintes.fr/au-quotidien/transition-ecologique/tri-et-biodechets/
  - title: "ADEME: tri des biodéchets"
    url: https://quefairedemesdechets.ademe.fr/categories/biodechets/
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(12)/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/index.md
  targetSha: d7a7ead9d2056b3a46b4017e51a25c3825b6117b
  targetUrl: /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/
  decision: Permettre à un foyer de Charente-Maritime de choisir le bon moyen de trier ses biodéchets, avec ou sans jardin, en identifiant le service de son intercommunalité et le coût, les conditions, l'adresse ou la carte nécessaires pour obtenir un composteur ou accéder à une solution collective.
  affiliationPotential: "Aucune affiliation naturelle: les composteurs, bioseaux et points de collecte sont des solutions de service public proposées par les collectivités. Ne pas ajouter de produit commercial."
  gsc:
    retrievedAt: 2026-12-15T06:35:48.400Z
    dataThrough: 2026-12-12
    signal: needs_query_check
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-07
    peakEnd: 2026-12-09
    recentStart: 2026-12-10
    recentEnd: 2026-12-12
    peakImpressions: 23
    recentImpressions: 4
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - compostage Charente-Maritime
      - composteur gratuit
      - tri des biodéchets
      - compostage partagé
---

Que faire des épluchures du dîner, du marc de café et des fruits abîmés quand on vit en appartement ou dans une maison avec jardin ? En Charente-Maritime, plusieurs collectivités fournissent gratuitement du matériel pour trier les déchets alimentaires.

Avec un composteur, vous pouvez transformer ces déchets en amendement pour vos plantations. Sans jardin, les équipements partagés et les bornes de collecte permettent aussi de réduire le contenu de votre poubelle. Depuis le 1er janvier 2024, le tri à la source des biodéchets concerne aussi les ménages. Cela ne signifie pas qu'il faut acheter un composteur: la collectivité doit proposer une solution adaptée, comme le rappelle [l'ADEME](https://quefairedemesdechets.ademe.fr/categories/biodechets/). Voici les démarches dans trois agglomérations du département.

## À La Rochelle: une solution pour chaque type de logement

<!-- article-image-body:01 -->

![Restes alimentaires de cuisine rassemblés en vue du compostage, photographie illustrative](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-01.webp)

*Photo: [Anna.Massini](https://commons.wikimedia.org/wiki/File:Nothing_will_be_wasted!_Kitchen_scraps_for_compost!.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Si vous habitez dans l'agglomération rochelaise et possédez un jardin, vous pouvez demander un composteur individuel gratuit à condition de ne pas être déjà équipé. Il faut prévoir environ un mètre carré de pleine terre. La livraison à domicile est possible sur demande.

Dans une résidence avec un espace vert, contactez votre syndic ou votre bailleur pour envisager un composteur commun. L'agglomération fournit et installe gratuitement le matériel, forme les habitants volontaires et les accompagne pendant six mois.

Si vous ne pouvez pas composter, vous pouvez obtenir un bioseau pour apporter vos déchets alimentaires aux points de dépôt prévus à cet effet. Ils sont ensuite acheminés vers le centre de valorisation organique de Périgny.

Les formulaires et la carte des points de dépôt figurent sur la [page compostage de l'agglomération de La Rochelle](https://www.agglo-larochelle.fr/-/besoin-d-un-composteur-rien-de-plus-facile-), mise à jour le 7 octobre 2026.

## À Rochefort Océan: où récupérer le matériel ?

Les composteurs et bioseaux sont gratuits. La distribution a lieu le lundi de 9 h à midi, au service de gestion des déchets, 3 avenue Maurice Chupin, à Rochefort. Pour retirer un composteur, apportez votre dernière facture de redevance des ordures ménagères et une pièce d'identité. Vous pouvez également vous renseigner auprès de votre commune.

L'agglomération recense 60 sites de compostage partagé dans ses communes. Ils permettent de déposer vos déchets alimentaires sans entretenir un bac chez vous. Recouvrez chaque apport de broyat disponible sur place. N'y déposez pas vos déchets de jardin.

À Rochefort, Tonnay-Charente et Fouras, l'agglomération indique disposer de 100 points de collecte accessibles avec un badge. Le badge et le bioseau sont gratuits. Vous pouvez demander à recevoir le badge chez vous en écrivant à redevance@agglo-rochefortocean.fr.

Consultez la [page compostage de Rochefort Océan](https://www.agglo-rochefortocean.fr/composter-0) pour retrouver les sites partagés et les coordonnées du service. Vérifiez les fermetures exceptionnelles avant de vous déplacer.

## À Saintes: un composteur à 10 € ou une solution collective

Saintes Grandes Rives propose un composteur individuel à **10 €**, d'environ 400 litres, occupant 1 m² au sol, pour les logements qui ne sont pas déjà équipés. Inscrivez-vous à dechets@agglo-saintes.fr ou au 05 46 93 41 50. Les distributions ont lieu le samedi matin avec une formation préalable, selon la [FAQ de l'agglomération](https://agglo-saintes.fr/faq/). Demandez la prochaine date avant de vous déplacer.

Sans jardin, consultez la [page tri et biodéchets de Saintes Grandes Rives](https://agglo-saintes.fr/au-quotidien/transition-ecologique/tri-et-biodechets/) pour localiser les points d'apport et connaître les possibilités de compostage en pied d'immeuble. Dans un site partagé, les déchets alimentaires sont déposés dans un bac puis recouverts de matière sèche provenant d'un autre bac; le compost poursuit ensuite sa maturation avant d'être partagé. Renseignez-vous auprès du service déchets pour connaître les modalités d'accès de votre résidence ou de votre commune.

Si vous résidez ailleurs en Charente-Maritime, renseignez-vous auprès du service déchets de votre intercommunalité avant d'acheter un composteur: les modalités de distribution varient selon le territoire.

## Comment éviter les mauvaises odeurs dans son composteur ?

<!-- article-image-body:02 -->

![Feuilles mortes sèches au sol, exemple de matière sèche utile au compost](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-02.webp)

<!-- /article-image-body:02 -->

Gardez une réserve de feuilles mortes ou de branchages broyés près de votre composteur de jardin pour équilibrer les apports humides de la cuisine.

- Alternez les déchets alimentaires et les matières sèches.
- Fragmentez les végétaux encombrants et brassez régulièrement le mélange pour l'aérer.
- En cas d'excès d'humidité ou de mauvaises odeurs, ajoutez des matières sèches.
- Si le contenu se dessèche, arrosez-le légèrement.

Les [cinq règles de l'ADEME pour réussir son compost](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) détaillent ces gestes. Vérifiez les consignes de votre équipement avant d'y déposer de la viande, du poisson, des produits laitiers ou des emballages compostables: les matières acceptées diffèrent selon le dispositif.

## Peut-on composter directement dans son appartement ?

<!-- article-image-body:03 -->

![Vers de terre dans la matière organique d’un bac de lombricompostage](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-03.webp)

<!-- /article-image-body:03 -->

Un lombricomposteur utilise des vers pour transformer une partie des déchets de cuisine en amendement pour vos plantes. Il peut être installé dans un espace ventilé, protégé de la pluie et du soleil direct. L'ADEME recommande une température comprise entre 15 et 25 °C: en hiver, mieux vaut donc le rentrer si votre balcon devient trop froid.

Les vers ne supportent pas tous les déchets alimentaires. Évitez notamment la viande, les laitages, les agrumes, l'ail et les oignons. Le [guide de l'ADEME sur le compostage en appartement](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement) explique comment démarrer et entretenir ce dispositif.

Pour faciliter le tri en famille, placez un petit récipient lavable près du plan de travail. Les enfants peuvent y déposer leurs épluchures en suivant les consignes du composteur ou de la borne utilisée.

Et pour éviter de produire des déchets alimentaires inutilement, retrouvez nos conseils pour [conserver les plats maison au réfrigérateur](/articles/cuisine/restes-de-repas-maison-combien-de-temps-les-garder-au-refrigerateur/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(12)/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/index.md

---
title: "Composter en Charente-Maritime: quelles solutions avec ou sans jardin ?"
subtitle: Composteurs gratuits, équipements collectifs et collecte des déchets alimentaires
summary: À La Rochelle, Rochefort ou Saintes, découvrez les démarches pour trier vos déchets alimentaires et choisir une solution adaptée à votre logement.
slug: composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin
status: published
publishedAt: 2026-12-03T07:59:49+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Charente-Maritime
  region: Nouvelle-Aquitaine
topic:
  key: maison|charente-maritime|composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin|2026
  keywords:
    - compostage Charente-Maritime
    - composteur gratuit
    - tri des biodéchets
    - compostage partagé
image:
  src: "/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin.webp"
  alt: "Bacs de compostage remplis de matières végétales dans un jardin, photographie illustrative"
sources:
  - title: "Agglomération de La Rochelle: besoin d'un composteur"
    url: https://www.agglo-larochelle.fr/-/besoin-d-un-composteur-rien-de-plus-facile-
  - title: "Rochefort Océan: composter"
    url: https://www.agglo-rochefortocean.fr/composter-0
  - title: "Agglomération de Saintes: questions fréquentes"
    url: https://agglo-saintes.fr/faq/
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
  - title: "ADEME: composter en appartement"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement
---

Que faire des épluchures du dîner, du marc de café et des fruits abîmés quand on vit en appartement ou dans une maison avec jardin ? En Charente-Maritime, plusieurs collectivités fournissent gratuitement du matériel pour trier les déchets alimentaires.

Avec un composteur, vous pouvez transformer ces déchets en amendement pour vos plantations. Sans jardin, les équipements partagés et les bornes de collecte permettent aussi de réduire le contenu de votre poubelle. Voici les démarches dans trois agglomérations du département.

## À La Rochelle: une solution pour chaque type de logement

<!-- article-image-body:01 -->

![Restes alimentaires de cuisine rassemblés en vue du compostage, photographie illustrative](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-01.webp)

*Photo: [Anna.Massini](https://commons.wikimedia.org/wiki/File:Nothing_will_be_wasted!_Kitchen_scraps_for_compost!.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Si vous habitez dans l'agglomération rochelaise et possédez un jardin, vous pouvez demander un composteur individuel gratuit à condition de ne pas être déjà équipé. Il faut prévoir environ un mètre carré de pleine terre. La livraison à domicile est possible sur demande.

Dans une résidence avec un espace vert, contactez votre syndic ou votre bailleur pour envisager un composteur commun. L'agglomération fournit et installe gratuitement le matériel, forme les habitants volontaires et les accompagne pendant six mois.

Si vous ne pouvez pas composter, vous pouvez obtenir un bioseau pour apporter vos déchets alimentaires aux points de dépôt prévus à cet effet. Ils sont ensuite acheminés vers le centre de valorisation organique de Périgny.

Les formulaires et la carte des points de dépôt figurent sur la [page compostage de l'agglomération de La Rochelle](https://www.agglo-larochelle.fr/-/besoin-d-un-composteur-rien-de-plus-facile-), mise à jour le 7 octobre 2026.

## À Rochefort Océan: où récupérer le matériel ?

Les composteurs et bioseaux sont gratuits. La distribution a lieu le lundi de 9 h à midi, au service de gestion des déchets, 3 avenue Maurice Chupin, à Rochefort. Pour retirer un composteur, apportez votre dernière facture de redevance des ordures ménagères et une pièce d'identité. Vous pouvez également vous renseigner auprès de votre commune.

Les composteurs partagés permettent de déposer vos déchets alimentaires sans entretenir un bac chez vous. Recouvrez chaque apport de broyat disponible sur place. N'y déposez pas vos déchets de jardin.

À Rochefort, Tonnay-Charente et Fouras, des bornes de collecte accessibles avec un badge sont également disponibles. Le badge et le bioseau sont gratuits. Vous pouvez demander à recevoir le badge chez vous en écrivant à redevance@agglo-rochefortocean.fr.

Consultez la [page compostage de Rochefort Océan](https://www.agglo-rochefortocean.fr/composter-0) pour retrouver les sites partagés et les coordonnées du service. Vérifiez les fermetures exceptionnelles avant de vous déplacer.

## À Saintes: une formation avant de recevoir son composteur

Pour obtenir un composteur dans l'agglomération de Saintes, inscrivez-vous auprès de l'accueil de la collectivité. Les distributions sont organisées le samedi matin et nécessitent une formation préalable.

La [FAQ officielle de l'agglomération de Saintes](https://agglo-saintes.fr/faq/) détaille cette démarche. Les prochaines dates et le prix éventuel du matériel sont à confirmer auprès de l'accueil au 05 46 93 41 50.

Si vous résidez ailleurs en Charente-Maritime, renseignez-vous auprès du service déchets de votre intercommunalité avant d'acheter un composteur: les modalités de distribution varient selon le territoire.

## Comment éviter les mauvaises odeurs dans son composteur ?

<!-- article-image-body:02 -->

![Feuilles mortes sèches au sol, exemple de matière sèche utile au compost](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-02.webp)

<!-- /article-image-body:02 -->

Gardez une réserve de feuilles mortes ou de branchages broyés près de votre composteur de jardin pour équilibrer les apports humides de la cuisine.

- Alternez les déchets alimentaires et les matières sèches.
- Fragmentez les végétaux encombrants et brassez régulièrement le mélange pour l'aérer.
- En cas d'excès d'humidité ou de mauvaises odeurs, ajoutez des matières sèches.
- Si le contenu se dessèche, arrosez-le légèrement.

Les [cinq règles de l'ADEME pour réussir son compost](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) détaillent ces gestes. Vérifiez les consignes de votre équipement avant d'y déposer de la viande, du poisson, des produits laitiers ou des emballages compostables: les matières acceptées diffèrent selon le dispositif.

## Peut-on composter directement dans son appartement ?

<!-- article-image-body:03 -->

![Vers de terre dans la matière organique d’un bac de lombricompostage](/images/articles/2026/12/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin-body-03.webp)

<!-- /article-image-body:03 -->

Un lombricomposteur utilise des vers pour transformer une partie des déchets de cuisine en amendement pour vos plantes. Il peut être installé dans un espace ventilé, protégé de la pluie et du soleil direct. L'ADEME recommande une température comprise entre 15 et 25 °C: en hiver, mieux vaut donc le rentrer si votre balcon devient trop froid.

Les vers ne supportent pas tous les déchets alimentaires. Évitez notamment la viande, les laitages, les agrumes, l'ail et les oignons. Le [guide de l'ADEME sur le compostage en appartement](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement) explique comment démarrer et entretenir ce dispositif.

Pour faciliter le tri en famille, placez un petit récipient lavable près du plan de travail. Les enfants peuvent y déposer leurs épluchures en suivant les consignes du composteur ou de la borne utilisée.

Et pour éviter de produire des déchets alimentaires inutilement, retrouvez nos conseils pour [conserver les plats maison au réfrigérateur](/articles/cuisine/restes-de-repas-maison-combien-de-temps-les-garder-au-refrigerateur/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/maison/composter-en-ardeche-ou-obtenir-un-composteur-et-comment-bien-demarrer/ | Composter en Ardèche: où obtenir un composteur et comment bien démarrer | maison | Privas, Ardèche, Auvergne-Rhône-Alpes
- /articles/maison/a-venaco-composter-en-famille-avec-ou-sans-jardin/ | À Venaco, composter en famille avec ou sans jardin | maison | Venaco, Haute-Corse, Corse
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/maison/composter-a-la-reunion-avec-ou-sans-jardin/ | Composter à La Réunion, avec ou sans jardin | maison | La Réunion
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/maison/composter-en-haute-loire-quelles-solutions-avec-ou-sans-jardin/ | Composter en Haute-Loire: quelles solutions avec ou sans jardin? | maison | Haute-Loire, Auvergne-Rhône-Alpes
- /articles/voyages/tours-de-la-rochelle-en-famille-de-la-chaine-a-la-lanterne/ | Tours de La Rochelle en famille: de la Chaîne à la Lanterne | voyages | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/ | Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur | vie-pratique | Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/corderie-royale-de-rochefort-en-famille-visite-tarifs-et-ateliers/ | Corderie Royale de Rochefort en famille: visite, tarifs et ateliers | activites | Rochefort, Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/ateliers-a-musees-a-la-rochelle-en-decembre-2026-quelle-seance-choisir-en-famille/ | Ateliers A'musées à La Rochelle: tissage et mosaïque en décembre 2026 | activites | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/festival-du-cerf-volant-2027-a-chatelaillon-plage-le-guide-des-familles/ | Festival du cerf-volant 2027 à Châtelaillon-Plage: le guide des familles | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/voyages/paleosite-de-saint-cesaire-en-famille-combien-de-temps-prevoir-en-2026/ | Paléosite de Saint-Césaire en famille: combien de temps prévoir en 2026? | voyages | Saint-Césaire, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/chateau-des-enigmes-de-pons-en-famille-preparer-la-visite-en-2026/ | Château des Énigmes de Pons en famille: préparer la visite en 2026 | sorties | Pons, Charente-Maritime, Nouvelle-Aquitaine
- /articles/bons-plans/la-rochelle-ocean-pass-avec-des-enfants-quand-est-il-vraiment-rentable/ | La Rochelle Océan Pass avec des enfants: quand est-il vraiment rentable ? | bons-plans | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/maison/composter-en-famille-en-seine-saint-denis-les-solutions-gratuites-d-est-ensemble/ | Composter en famille en Seine-Saint-Denis: les solutions gratuites d'Est Ensemble | maison | Seine-Saint-Denis, Île-de-France
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/maison/meubles-d-occasion-dans-l-eure-ou-s-equiper-a-petit-prix/ | Meubles d’occasion dans l’Eure: où s’équiper à petit prix | maison | Eure, Normandie

### Historique Radar lié

- opportunity | /articles/activites/ateliers-a-musees-a-la-rochelle-en-decembre-2026-quelle-seance-choisir-en-famille/ | 2026-10-31T00:36:57.118Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
