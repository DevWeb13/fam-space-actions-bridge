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
title: "Forte chaleur à la maison: garder le logement frais en famille"
subtitle: "Volets, aération nocturne, ventilateur et pièce refuge: une méthode simple pour limiter la surchauffe et protéger les enfants"
summary: Une méthode concrète pour bloquer la chaleur, aérer au bon moment, utiliser le ventilateur utilement et savoir quoi faire si le logement reste trop chaud avec des enfants.
slug: garder-logement-frais-forte-chaleur
status: published
publishedAt: 2026-07-16T11:44:32+02:00
updatedAt: 2026-09-13T02:32:16+02:00
category: maison
readingTime: 7
topic:
  key: maison|france|garder-logement-frais|evergreen
  keywords:
    - garder son logement frais
    - forte chaleur à la maison
    - aération nocturne
    - protection solaire des fenêtres
affiliate:
  enabled: false
sources:
  - title: "Canicule: comment rester au frais sans climatisation ?"
    url: https://agirpourlatransition.ademe.fr/particuliers/proteger-sante/periode-canicule/canicule-comment-garder-logement-frais
    accessedAt: 2026-08-20
  - title: Les recommandations en cas de vague de chaleur
    url: https://sante.gouv.fr/sante-et-environnement/risques-climatiques/article/recommandations-en-cas-de-canicule
    accessedAt: 2026-08-20
  - title: "Dangers météorologiques: canicule"
    url: https://vigilance.meteofrance.fr/fr/dangers-meteorologiques-canicule
    accessedAt: 2026-08-20
  - title: "Assurance maladie: gestes de prévention des fortes chaleurs"
    url: https://www.ameli.fr/assure/sante/themes/canicule-chaleur/que-faire
    accessedAt: 2026-12-11
  - title: "Assurance maladie: canicule et soins urgents"
    url: https://www.ameli.fr/assure/sante/themes/canicule-chaleur/canicule-et-soins-urgents-epuisement-deshydratation-et-coup-de-chaleur
    accessedAt: 2026-12-11
  - title: "Assurance maladie: protection des personnes fragiles et des enfants"
    url: https://www.ameli.fr/assure/actualites/fortes-chaleurs-comment-se-proteger-lorsque-l-est-fragile
    accessedAt: 2026-12-11
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(07)/garder-logement-frais-forte-chaleur/index.md
  targetSha: 84eb7628442b942600f4e697275ab071bc556e39
  targetUrl: /articles/maison/garder-logement-frais-forte-chaleur/
  decision: Savoir quand un ventilateur peut réellement aider, comment protéger un enfant si le logement reste trop chaud et à quels signes contacter immédiatement les secours.
  affiliationPotential: Aucune affiliation naturelle pour des gestes de prévention de la chaleur au domicile ; ne pas ajouter d'offre commerciale.
  gsc:
    retrievedAt: 2026-12-11T06:45:42.150Z
    dataThrough: 2026-12-08
    signal: uncertain
    basis: "Visibilité récente : 42 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-03
    peakEnd: 2026-12-05
    recentStart: 2026-12-06
    recentEnd: 2026-12-08
    peakImpressions: 42
    recentImpressions: 5
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.069
    focusQueries:
      - maison-a-ma-facon.fr aménagement chaleur
      - lejourdelamaison.fr chaude enfants
      - amenagez-votre-maison.fr chaud centimètres
      - amenagez-votre-maison.fr chaud
      - amenagez-votre-maison.fr chaud chiffon
---

Lorsque la chaleur dure plusieurs jours, le bon réflexe n'est pas d'attendre que le logement soit déjà surchauffé. Avec des enfants à la maison, l'objectif est double: empêcher autant que possible la chaleur d'entrer et organiser une solution de repli si les pièces deviennent malgré tout difficiles à supporter.

La stratégie la plus efficace reste simple: protéger les fenêtres avant qu'elles soient au soleil, fermer quand l'air extérieur devient plus chaud, aérer dès qu'il redevient plus frais, limiter les appareils qui chauffent et concentrer les activités dans la pièce la moins exposée.

## Commencer par bloquer le soleil

L'[ADEME](https://agirpourlatransition.ademe.fr/particuliers/proteger-sante/periode-canicule/canicule-comment-garder-logement-frais) recommande de fermer les volets avant que le soleil ne commence à frapper les fenêtres. Une protection extérieure est plus efficace qu'un simple rideau intérieur, car elle limite l'apport solaire avant que le rayonnement ne traverse le vitrage.

Il n'est pas nécessaire de fermer tout le logement au même moment. Suivez l'exposition: protégez les fenêtres dès qu'elles vont recevoir le soleil, en particulier les grandes baies et les façades sud et ouest. Des stores ou rideaux clairs peuvent aider lorsqu'aucune protection extérieure n'est disponible, même s'ils sont moins efficaces.

Dans une location ou une copropriété, vérifiez les règles avant d'installer durablement un store extérieur, une pergola ou un équipement fixé en façade.

## Ouvrir seulement quand il fait réellement plus frais dehors

La bonne règle n'est pas "ouvrir le soir" à heure fixe. Il faut comparer la température extérieure à celle du logement. Lorsque l'air extérieur est plus frais, ouvrez largement pour évacuer la chaleur accumulée. Lorsqu'il redevient plus chaud, refermez les fenêtres et les protections.

Deux thermomètres simples, l'un à l'intérieur et l'autre permettant de suivre l'extérieur, facilitent cette décision. Dans une maison à plusieurs niveaux, ouvrir en bas et en haut peut accélérer l'évacuation de l'air chaud. Dans un logement traversant, ouvrir sur deux façades améliore également la circulation de l'air.

Avec de jeunes enfants, gardez les ouvertures sécurisées. Un meuble déplacé ne doit jamais permettre d'atteindre une fenêtre ouverte, et les portes ou fenêtres susceptibles de claquer avec un courant d'air doivent être bloquées correctement.

## Réduire les sources de chaleur dans le logement

Le four, les plaques de cuisson, le sèche-linge, les ordinateurs puissants, les consoles et certains appareils électriques ajoutent de la chaleur dans les pièces. Pendant un épisode chaud, décalez si possible les usages les plus chauffants vers les heures fraîches.

Privilégiez les repas froids ou les cuissons courtes, évitez le sèche-linge lorsqu'une autre solution existe et éteignez réellement les appareils inutilisés. Dans une petite pièce, faire fonctionner simultanément plusieurs équipements peut aggraver une surchauffe déjà installée.

## Utiliser le ventilateur pour les personnes, pas pour la pièce vide

Un ventilateur ne fait pas baisser la température de l'air. Il améliore la sensation de fraîcheur en mettant l'air en mouvement. Il est donc inutile de le laisser fonctionner dans une pièce vide en espérant la retrouver plus froide plus tard.

Pour rafraîchir les personnes, l'[Assurance maladie](https://www.ameli.fr/assure/sante/themes/canicule-chaleur/que-faire) conseille le ventilateur lorsque la température ambiante est inférieure à 32 °C. Au-delà, le brassage d'air chaud peut accentuer l'inconfort. Ne comptez donc pas sur cet appareil seul si la pièce surchauffe : humidifiez la peau et rejoignez un endroit plus frais. Le jour, placez-le là où la famille passe réellement du temps. Le soir ou la nuit, lorsque l'air extérieur devient plus frais, il peut aider à faire circuler cet air dans le logement.

Avec des enfants, choisissez un appareil stable, gardez le câble hors des passages et rendez les pales inaccessibles. Pour un ventilateur de plafond, vérifiez que la hauteur disponible permet une installation conforme.

## Prévoir une pièce refuge et un lieu frais hors du logement

Toutes les pièces ne chauffent pas de la même façon. Une chambre orientée au nord, un rez-de-chaussée ou une pièce éloignée des grandes surfaces vitrées peut devenir la pièce principale pendant les heures les plus chaudes. Déplacez-y quelques jeux, de l'eau et ce qui est nécessaire pour une sieste ou un temps calme.

Mais les gestes sur le logement ont leurs limites. Le [ministère de la Santé](https://sante.gouv.fr/sante-et-environnement/risques-climatiques/article/recommandations-en-cas-de-canicule) recommande aussi de passer du temps dans un endroit frais lorsque la chaleur devient difficile à supporter: bibliothèque, cinéma, commerce climatisé ou autre lieu accessible à proximité.

Avec un bébé ou un jeune enfant, ne restez pas coûte que coûte dans une pièce surchauffée au seul motif que les volets sont fermés. Si le logement ne permet plus un repos correct, prévoyez ce plan B avant le milieu de journée.

## Protéger les enfants pendant les heures les plus chaudes

Les enfants, et particulièrement les bébés, demandent une vigilance renforcée. Le ministère de la Santé recommande de leur proposer régulièrement à boire, d'éviter les sorties aux heures les plus chaudes et de les habiller avec des vêtements légers et clairs lors des déplacements.

Ne laissez jamais un enfant seul dans une voiture, une pièce très chaude ou mal ventilée, même pour une courte durée.

Si vous allaitez, continuez à proposer le sein à la demande et pensez également à vous hydrater régulièrement vous-même.

### Quand appeler les secours ?

Après une exposition prolongée à une forte chaleur, appelez le **15 ou le 112** si votre enfant présente un signe d'alerte : mal de tête, vertiges, nausées ou vomissements, confusion, somnolence inhabituelle, température supérieure à 39 °C, modification de l'aspect de la peau, soif intense, respiration ou pouls accélérés. N'attendez pas une perte de connaissance.

En attendant les secours, installez l'enfant au frais, retirez les vêtements superflus et rafraîchissez sa peau avec de l'eau fraîche ou des linges humides. Suivez les instructions du médecin régulateur. Ne donnez rien à boire si l'enfant n'est pas pleinement conscient ou ne peut pas avaler. En cas de coup de chaleur suspecté, ne donnez pas de paracétamol, d'aspirine ou d'ibuprofène pour faire baisser sa température. Consultez les [consignes d'urgence de l'Assurance maladie](https://www.ameli.fr/assure/sante/themes/canicule-chaleur/canicule-et-soins-urgents-epuisement-deshydratation-et-coup-de-chaleur).

## Vérifier la vigilance avant d'organiser la journée

La [Vigilance Météo-France](https://vigilance.meteofrance.fr/fr/dangers-meteorologiques-canicule) permet de suivre le niveau de risque canicule et les consignes associées. Une canicule correspond à une chaleur intense et durable, de jour comme de nuit, pendant plusieurs jours.

La veille au soir ou tôt le matin, vérifiez:

- la vigilance canicule et les prévisions locales;
- l'heure à laquelle l'air extérieur devrait devenir plus chaud que l'intérieur;
- les fenêtres à protéger en premier;
- les appareils ou cuissons à décaler;
- la pièce la plus fraîche du logement;
- le lieu frais où aller si le logement reste trop chaud;
- les réserves d'eau nécessaires à la maison et pendant les déplacements.

Cette préparation prend quelques minutes et évite de décider dans l'urgence au moment où le logement est déjà inconfortable.

## Anticiper les améliorations durables

Si le logement surchauffe régulièrement, identifiez après l'été les causes les plus importantes: fenêtres sans protection, toiture très exposée, grandes surfaces vitrées, terrasse minérale ou absence de circulation d'air.

Des protections solaires extérieures, une isolation adaptée, de l'ombrage végétal ou un ventilateur de plafond peuvent améliorer durablement le confort. L'ADEME recommande aussi de ne pas acheter une climatisation dans l'urgence. Les climatiseurs mobiles imposent souvent une gaine dans une fenêtre entrouverte, ce qui laisse entrer de l'air chaud et limite leur efficacité.

Si une climatisation devient nécessaire, l'ADEME recommande de ne pas la mettre en marche avant que le logement atteigne 26 °C et de ne pas régler la consigne en dessous de 26 °C. Ce réglage limite les écarts importants de température et réduit fortement la consommation d'électricité.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(07)/garder-logement-frais-forte-chaleur/index.md

---
title: "Forte chaleur à la maison: garder le logement frais en famille"
subtitle: "Volets, aération nocturne, ventilateur et pièce refuge: une méthode simple pour limiter la surchauffe et protéger les enfants"
summary: "Une méthode concrète pour bloquer la chaleur, aérer au bon moment, utiliser le ventilateur utilement et savoir quoi faire si le logement reste trop chaud avec des enfants."
slug: "garder-logement-frais-forte-chaleur"
status: "published"
publishedAt: "2026-07-16T11:44:32+02:00"
updatedAt: "2026-09-13T02:32:16+02:00"
category: "maison"
readingTime: 7

topic:
  key: "maison|france|garder-logement-frais|evergreen"
  keywords:
    - "garder son logement frais"
    - "forte chaleur à la maison"
    - "aération nocturne"
    - "protection solaire des fenêtres"

affiliate:
  enabled: false

sources:
  - title: "Canicule: comment rester au frais sans climatisation ?"
    url: "https://agirpourlatransition.ademe.fr/particuliers/proteger-sante/periode-canicule/canicule-comment-garder-logement-frais"
    accessedAt: "2026-08-20"
  - title: "Les recommandations en cas de vague de chaleur"
    url: "https://sante.gouv.fr/sante-et-environnement/risques-climatiques/article/recommandations-en-cas-de-canicule"
    accessedAt: "2026-08-20"
  - title: "Dangers météorologiques: canicule"
    url: "https://vigilance.meteofrance.fr/fr/dangers-meteorologiques-canicule"
    accessedAt: "2026-08-20"
---

Lorsque la chaleur dure plusieurs jours, le bon réflexe n'est pas d'attendre que le logement soit déjà surchauffé. Avec des enfants à la maison, l'objectif est double: empêcher autant que possible la chaleur d'entrer et organiser une solution de repli si les pièces deviennent malgré tout difficiles à supporter.

La stratégie la plus efficace reste simple: protéger les fenêtres avant qu'elles soient au soleil, fermer quand l'air extérieur devient plus chaud, aérer dès qu'il redevient plus frais, limiter les appareils qui chauffent et concentrer les activités dans la pièce la moins exposée.

## Commencer par bloquer le soleil

L'[ADEME](https://agirpourlatransition.ademe.fr/particuliers/proteger-sante/periode-canicule/canicule-comment-garder-logement-frais) recommande de fermer les volets avant que le soleil ne commence à frapper les fenêtres. Une protection extérieure est plus efficace qu'un simple rideau intérieur, car elle limite l'apport solaire avant que le rayonnement ne traverse le vitrage.

Il n'est pas nécessaire de fermer tout le logement au même moment. Suivez l'exposition: protégez les fenêtres dès qu'elles vont recevoir le soleil, en particulier les grandes baies et les façades sud et ouest. Des stores ou rideaux clairs peuvent aider lorsqu'aucune protection extérieure n'est disponible, même s'ils sont moins efficaces.

Dans une location ou une copropriété, vérifiez les règles avant d'installer durablement un store extérieur, une pergola ou un équipement fixé en façade.

## Ouvrir seulement quand il fait réellement plus frais dehors

La bonne règle n'est pas "ouvrir le soir" à heure fixe. Il faut comparer la température extérieure à celle du logement. Lorsque l'air extérieur est plus frais, ouvrez largement pour évacuer la chaleur accumulée. Lorsqu'il redevient plus chaud, refermez les fenêtres et les protections.

Deux thermomètres simples, l'un à l'intérieur et l'autre permettant de suivre l'extérieur, facilitent cette décision. Dans une maison à plusieurs niveaux, ouvrir en bas et en haut peut accélérer l'évacuation de l'air chaud. Dans un logement traversant, ouvrir sur deux façades améliore également la circulation de l'air.

Avec de jeunes enfants, gardez les ouvertures sécurisées. Un meuble déplacé ne doit jamais permettre d'atteindre une fenêtre ouverte, et les portes ou fenêtres susceptibles de claquer avec un courant d'air doivent être bloquées correctement.

## Réduire les sources de chaleur dans le logement

Le four, les plaques de cuisson, le sèche-linge, les ordinateurs puissants, les consoles et certains appareils électriques ajoutent de la chaleur dans les pièces. Pendant un épisode chaud, décalez si possible les usages les plus chauffants vers les heures fraîches.

Privilégiez les repas froids ou les cuissons courtes, évitez le sèche-linge lorsqu'une autre solution existe et éteignez réellement les appareils inutilisés. Dans une petite pièce, faire fonctionner simultanément plusieurs équipements peut aggraver une surchauffe déjà installée.

## Utiliser le ventilateur pour les personnes, pas pour la pièce vide

Un ventilateur ne fait pas baisser la température de l'air. Il améliore la sensation de fraîcheur en mettant l'air en mouvement. Il est donc inutile de le laisser fonctionner dans une pièce vide en espérant la retrouver plus froide plus tard.

Le jour, placez-le là où la famille passe réellement du temps. Le soir ou la nuit, lorsque l'air extérieur devient plus frais, il peut aider à faire circuler cet air dans le logement.

Avec des enfants, choisissez un appareil stable, gardez le câble hors des passages et rendez les pales inaccessibles. Pour un ventilateur de plafond, vérifiez que la hauteur disponible permet une installation conforme.

## Prévoir une pièce refuge et un lieu frais hors du logement

Toutes les pièces ne chauffent pas de la même façon. Une chambre orientée au nord, un rez-de-chaussée ou une pièce éloignée des grandes surfaces vitrées peut devenir la pièce principale pendant les heures les plus chaudes. Déplacez-y quelques jeux, de l'eau et ce qui est nécessaire pour une sieste ou un temps calme.

Mais les gestes sur le logement ont leurs limites. Le [ministère de la Santé](https://sante.gouv.fr/sante-et-environnement/risques-climatiques/article/recommandations-en-cas-de-canicule) recommande aussi de passer du temps dans un endroit frais lorsque la chaleur devient difficile à supporter: bibliothèque, cinéma, commerce climatisé ou autre lieu accessible à proximité.

Avec un bébé ou un jeune enfant, ne restez pas coûte que coûte dans une pièce surchauffée au seul motif que les volets sont fermés. Si le logement ne permet plus un repos correct, prévoyez ce plan B avant le milieu de journée.

## Protéger les enfants pendant les heures les plus chaudes

Les enfants, et particulièrement les bébés, demandent une vigilance renforcée. Le ministère de la Santé recommande de leur proposer régulièrement à boire, d'éviter les sorties aux heures les plus chaudes et de les habiller avec des vêtements légers et clairs lors des déplacements.

Ne laissez jamais un enfant seul dans une voiture, une pièce très chaude ou mal ventilée, même pour une courte durée. En cas de signe inquiétant lié à la chaleur, consultez les recommandations du ministère de la Santé et demandez rapidement un avis médical adapté à la situation.

Si vous allaitez, continuez à proposer le sein à la demande et pensez également à vous hydrater régulièrement vous-même.

## Vérifier la vigilance avant d'organiser la journée

La [Vigilance Météo-France](https://vigilance.meteofrance.fr/fr/dangers-meteorologiques-canicule) permet de suivre le niveau de risque canicule et les consignes associées. Une canicule correspond à une chaleur intense et durable, de jour comme de nuit, pendant plusieurs jours.

La veille au soir ou tôt le matin, vérifiez:

- la vigilance canicule et les prévisions locales;
- l'heure à laquelle l'air extérieur devrait devenir plus chaud que l'intérieur;
- les fenêtres à protéger en premier;
- les appareils ou cuissons à décaler;
- la pièce la plus fraîche du logement;
- le lieu frais où aller si le logement reste trop chaud;
- les réserves d'eau nécessaires à la maison et pendant les déplacements.

Cette préparation prend quelques minutes et évite de décider dans l'urgence au moment où le logement est déjà inconfortable.

## Anticiper les améliorations durables

Si le logement surchauffe régulièrement, identifiez après l'été les causes les plus importantes: fenêtres sans protection, toiture très exposée, grandes surfaces vitrées, terrasse minérale ou absence de circulation d'air.

Des protections solaires extérieures, une isolation adaptée, de l'ombrage végétal ou un ventilateur de plafond peuvent améliorer durablement le confort. L'ADEME recommande aussi de ne pas acheter une climatisation dans l'urgence. Les climatiseurs mobiles imposent souvent une gaine dans une fenêtre entrouverte, ce qui laisse entrer de l'air chaud et limite leur efficacité.

Si une climatisation devient nécessaire, l'ADEME recommande de ne pas la mettre en marche avant que le logement atteigne 26 °C et de ne pas régler la consigne en dessous de 26 °C. Ce réglage limite les écarts importants de température et réduit fortement la consommation d'électricité.

## L'ordre des gestes à retenir

Pour une famille, la méthode la plus simple est de garder toujours le même ordre: bloquer le soleil, fermer lorsque l'extérieur devient plus chaud, aérer dès que l'extérieur redevient plus frais, limiter les sources de chaleur, utiliser le ventilateur seulement quand quelqu'un est présent et rejoindre un lieu plus frais si le logement reste difficile à supporter.

Ce sont surtout l'anticipation et la régularité qui font la différence. Les gestes commencent avant la première journée très chaude, pas lorsque toutes les pièces sont déjà surchauffées.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/chaleur-a-mayotte-comment-rendre-son-logement-plus-confortable/ | Chaleur à Mayotte: comment rendre son logement plus confortable | maison | Mayotte
- /articles/maison/maison-trop-chaude-dans-le-gard-garder-les-chambres-des-enfants-plus-fraiches/ | Maison trop chaude dans le Gard: garder les chambres des enfants plus fraîches | maison | Gard, Occitanie
- /articles/maison/saison-des-pluies-a-mayotte-preparer-sa-maison-en-famille/ | Saison des pluies à Mayotte: préparer sa maison en famille | maison | Mayotte, Mayotte
- /articles/maison/radon-a-clermont-ferrand-comment-reduire-l-exposition-dans-son-logement/ | Radon à Clermont-Ferrand: comment réduire l'exposition dans son logement | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/la-maison-des-petits-pas-a-troyes-un-lieu-pour-souffler-avec-son-jeune-enfant/ | La Maison des Petits Pas à Troyes: un lieu pour souffler avec son jeune enfant | parentalite | Troyes, Aube, Grand Est
- /articles/maison/humidite-et-moisissures-en-hiver-dans-le-haut-rhin-que-faire-et-qui-contacter/ | Humidité et moisissures en hiver dans le Haut-Rhin: que faire et qui contacter ? | maison | Haut-Rhin, Grand Est
- /articles/cuisine/maison-de-la-salers-visite-degustation-et-budget-avec-des-enfants/ | Maison de la Salers: visite, dégustation et budget avec des enfants | cuisine | Saint-Bonnet-de-Salers, Cantal, Auvergne-Rhône-Alpes
- /articles/cuisine/pique-nique-famille-conserver-aliments-chaleur/ | Pique-nique en famille par forte chaleur: bien conserver les aliments | cuisine
- /articles/maison/renover-sa-maison-dans-l-indre-ou-trouver-des-conseils-gratuits-avant-les-travaux/ | Rénover sa maison dans l'Indre: où trouver des conseils gratuits avant les travaux? | maison | Indre, Centre-Val de Loire
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/maison/compostage-dans-la-meuse-quelles-solutions-en-maison-ou-en-appartement/ | Compostage dans la Meuse: quelles solutions en maison ou en appartement? | maison | Meuse, Grand Est
- /articles/maison/energie-et-humidite-en-isere-trois-kits-a-emprunter-pour-comprendre-son-logement/ | Énergie et humidité en Isère: trois kits à emprunter pour comprendre son logement | maison | Isère, Auvergne-Rhône-Alpes
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/garder-sa-maison-fraiche-en-martinique-ombre-ventilation-et-brasseurs-d-air/ | Garder sa maison fraîche en Martinique: ombre, ventilation et brasseurs d'air | maison | Martinique, Martinique
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/maison/composter-au-havre-seine-metropole-les-solutions-avec-ou-sans-jardin/ | Composter au Havre Seine Métropole: les solutions avec ou sans jardin | maison | Seine-Maritime, Normandie
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/maison/renover-sa-maison-dans-l-aisne-en-2026-2027-les-demarches-et-les-aides/ | Rénover sa maison dans l’Aisne en 2026-2027: les démarches et les aides | maison | Aisne, Hauts-de-France

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
