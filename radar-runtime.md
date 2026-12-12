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
title: "Cité immersive des Fables à Paris: découvrir La Fontaine en famille"
subtitle: Les histoires du parcours, l’âge conseillé et les repères pour préparer la sortie
summary: Décors, projections et jeux font découvrir La Fontaine aux enfants. Âge conseillé, ambiance, tarifs et accès pour préparer cette sortie à Paris.
slug: cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille
status: published
publishedAt: 2026-11-25T14:31:56+01:00
updatedAt: null
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: evenements|paris|cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille|2026
  keywords:
    - Cité immersive des Fables
    - La Fontaine en famille
    - exposition enfants Paris
image:
  src: /images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille.webp
  alt: Vue de la rue de Berri dans le 8e arrondissement de Paris en 2021
sources:
  - title: "Paris je t’aime: Cité immersive des Fables"
    url: https://parisjetaime.com/evenement/exposition-la-cite-immersive-des-fables-e1800
  - title: "Cités Immersives: dossier de presse des Fables"
    url: https://cites-immersives.fr/wp-content/uploads/2025/11/CITES-IMMERSIVES-FABLES-PRESS-KIT.pdf
  - title: "Cité immersive des Fables: présentation et FAQ officielles"
    url: https://fables.cites-immersives.fr/paris/
  - title: "Fever: billetterie et informations de visite"
    url: https://feverup.com/m/391266
  - title: "Accor: Aparthotel Adagio Paris Haussmann Champs-Élysées"
    url: https://all.accor.com/hotel/6793/index.fr.shtml
  - title: "Assurance Maladie: vivre au quotidien avec une épilepsie"
    url: https://www.ameli.fr/assure/sante/themes/epilepsie/epilepsie-vie-quotidienne
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/index.md
  targetSha: 1b50085621d61355ad89ce127f5869afc8f2f661
  targetUrl: /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/
  decision: Choisir un billet et un créneau réellement adaptés à la famille, en connaissant avant paiement les fermetures, les conditions d'annulation et les contraintes d'arrivée.
  affiliationPotential: Conserver le lien Tiqets existant vers cette visite, toujours référencée ; vérifier ses conditions propres (annulation gratuite annoncée jusqu'à 48 h) et maintenir l'hébergement Booking.com existant uniquement pour les familles en séjour.
  gsc:
    retrievedAt: 2026-12-12T07:29:17.554Z
    dataThrough: 2026-12-09
    signal: needs_query_check
    basis: "Visibilité récente : 84 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-27
    peakEnd: 2026-11-29
    recentStart: 2026-12-07
    recentEnd: 2026-12-09
    peakImpressions: 84
    recentImpressions: 8
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Cité immersive des Fables
      - La Fontaine en famille
      - exposition enfants Paris
reviewAt: 2027-01-02
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Rue_Berri_-_Paris_VIII_(FR75)_-_2021-08-22_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Paris, près des Champs-Élysées, la Cité immersive des Fables fait entrer les familles dans les histoires de La Fontaine grâce à des décors, des projections et des jeux interactifs. Conseillée à partir de 4 ans par l’organisateur, cette exposition du 8e arrondissement permet de rencontrer le Renard, le Loup ou la Grenouille, puis de reparler ensemble de leurs ruses et de leurs choix.

## Quelles fables découvre-t-on?

<!-- article-image-body:01 -->

![Sculpture du Corbeau et du Renard au pied du monument à La Fontaine, jardin du Ranelagh à Paris](/images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille-body-01.webp)

*Photo: [Guilhem Vellut from Paris, France](https://commons.wikimedia.org/wiki/File:Crow_%26_fox_@_Statue_of_Jean_de_La_Fontaine_@Jardin_du_Ranelagh_@_Paris_(33264813800).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parcours décrit dans le [dossier de presse de l’organisateur](https://cites-immersives.fr/wp-content/uploads/2025/11/CITES-IMMERSIVES-FABLES-PRESS-KIT.pdf) commence dans le bureau de La Fontaine, avant de traverser plusieurs univers animaliers. Les dialogues sont en partie modernisés.

Dans le jardin du Renard, *Le Corbeau et le Renard* met la flatterie en scène. La forêt du Loup accueille *Le Loup et le Chien*, autour du choix entre liberté et confort.

Le marais de la Grenouille évoque notamment *La Grenouille qui se veut faire aussi grosse que le Bœuf*. La cour du Lion reprend *Les Animaux malades de la peste*: les animaux s’y réunissent en visioconférence pour chercher un coupable.

Le parcours s’achève par une projection à 360° d’environ vingt minutes dans la Salle des Rêves, sous la direction musicale de Bon Entendeur.

## Dès 4 ans, avec des attentes différentes selon l’enfant

L’âge conseillé ne signifie pas qu’un enfant saisira toute l’ironie des fables. Pour les plus jeunes, reconnaître un personnage, suivre son envie ou comprendre une ruse peut déjà nourrir la découverte. Les plus grands pourront s’interroger sur la liberté ou l’injustice.

Inutile de préparer une leçon avant de venir. Si votre enfant connaît une fable, proposez-lui de comparer ce qu’il imaginait avec la mise en scène. Une seule question peut suffire pour prolonger la sortie: le Renard pense-t-il vraiment les compliments qu’il fait au Corbeau?

## Casque audio, projections et pauses

Un casque audio est fourni en français ou en anglais. Selon la FAQ officielle, les contenus se déclenchent automatiquement en fonction de votre position dans le parcours.

Prévoyez **1h30 à 2h sur place**. La visite se fait à votre rythme, avec des assises et la possibilité de revenir dans une salle. La poussette peut vous accompagner ou être déposée dans un espace dédié à l’entrée.

L’expérience comprend des projections à 360° et des effets lumineux intenses. Si votre enfant supporte mal ces ambiances, renseignez-vous avant de réserver sur les séquences et les possibilités de les éviter. La présence de sièges ne garantit pas une pause à l’écart des stimulations.

En cas d’épilepsie déclenchée par la lumière, l’[Assurance Maladie recommande de limiter les stimulations lumineuses excessives ou clignotantes](https://www.ameli.fr/assure/sante/themes/epilepsie/epilepsie-vie-quotidienne). Ce point mérite donc d’être examiné avant de choisir cette sortie.

## Réserver et prévoir le budget

Les billets correspondent à un créneau horaire. Pour préparer une visite pendant les vacances ou le week-end, vous pouvez [consulter les disponibilités et réserver votre entrée à la Cité immersive des Fables sur Tiqets](https://www.tiqets.com/fr/activites-attractions-paris-c66746/billets-pour-paris-la-cite-immersive-des-fables-p1120696/).

Au 12 décembre 2026, l’organisateur annonce des tarifs à partir de 19,90 € par adulte et 13,90 € pour les 4-17 ans, soit un budget indicatif de 67,60 € pour deux adultes et deux jeunes au tarif de départ. Le montant réel dépend du créneau et du vendeur. La billetterie Fever propose également une formule pour deux adultes et deux jeunes et une offre de groupe à partir de cinq billets. Comparez le total des quatre places avec celui de la formule famille avant de payer.

Pour les tout-petits, l’organisateur annonce 1,50 € de 0 à 3 ans inclus, tandis que Fever indique un tarif pour les moins de 3 ans. **Pour un enfant de 3 ans, faites confirmer le billet à sélectionner avant l’achat.**

Si vos projets risquent de changer, examinez les conditions du billet: l’offre Tiqets consultée permet un remboursement intégral ou un changement de créneau jusqu’à 48 heures avant la visite. La FAQ de Fever prévoit également un changement jusqu’à 48 heures avant le créneau, mais exclut le remboursement. Vérifiez les conditions de votre billet avant paiement.

## Horaires et accès

<!-- article-image-body:02 -->

![Entrée de la station de métro George V sur les Champs-Élysées à Paris](/images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Entr%C3%A9e_Station_M%C3%A9tro_George_V_Avenue_Champs_%C3%89lys%C3%A9es_-_Paris_VIII_(FR75)_-_2021-08-31_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Les horaires publiés par l’organisateur distinguent deux périodes:

- Pendant les vacances scolaires: tous les jours de 10h à 19h, avec une dernière entrée à 17h30.
- Hors vacances scolaires: fermeture le lundi, ouverture le mardi de 13h à 18h et du mercredi au dimanche de 10h à 18h.

L’organisateur annonce des fermetures exceptionnelles les 12 et 25 décembre 2026 et le 1er janvier 2027. Confirmez le créneau de votre journée avant de partir.

Prévoyez d’arriver cinq minutes avant l’heure réservée. Pour le dernier créneau, Fever indique qu’un retard supérieur à dix minutes entraîne un refus d’entrée, avec possibilité de reporter le billet. Avec des enfants, privilégiez un créneau laissant une marge pour le trajet.

L’adresse est le **5 rue de Berri, Paris 8e**. L’entrée se trouve dans la galerie marchande Berri-Washington, accessible par un passage couvert. Paris je t’aime indique notamment le métro George V, sur la ligne 1, et le RER A à Charles de Gaulle-Étoile. L’organisateur annonce le lieu accessible aux personnes à mobilité réduite.

Avec une poussette, notre guide pour [choisir entre métro, RER et bus à Paris](/articles/voyages/paris-avec-une-poussette-metro-rer-ou-bus-quel-trajet-choisir/) aide à préparer les accès et les correspondances.

## Prolonger la sortie en week-end à Paris

Pour un séjour, l’Adagio Paris Haussmann Champs-Élysées propose des appartements avec une chambre pour quatre personnes et une cuisine, au 129-131 boulevard Haussmann, dans le même arrondissement. Vous pouvez [consulter les appartements de l’Adagio Paris Haussmann Champs-Élysées sur Booking.com](https://www.booking.com/hotel/fr/residence-pierre-vacances-city-haussmann.fr.html) en renseignant l’âge des enfants pour vérifier les disponibilités, les couchages et le tarif total.

## Une fable à emporter à la maison

Après la visite, laissez chacun choisir le personnage qui l’a amusé, agacé ou intrigué, puis relisez la fable correspondante dans un recueil illustré.

Pour prolonger l’échange, proposez d’inventer une autre fin. Le Corbeau aurait-il pu garder son fromage tout en répondant au Renard? Voilà une façon de revenir au texte avec une question à résoudre, plutôt qu’une morale à réciter.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/index.md

---
title: "Cité immersive des Fables à Paris: découvrir La Fontaine en famille"
subtitle: Les histoires du parcours, l’âge conseillé et les repères pour préparer la sortie
summary: Décors, projections et jeux font découvrir La Fontaine aux enfants. Âge conseillé, ambiance, tarifs et accès pour préparer cette sortie à Paris.
slug: cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille
status: published
publishedAt: 2026-11-25T14:31:56+01:00
updatedAt: null
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: evenements|paris|cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille|2026
  keywords:
    - Cité immersive des Fables
    - La Fontaine en famille
    - exposition enfants Paris
image:
  src: "/images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille.webp"
  alt: "Vue de la rue de Berri dans le 8e arrondissement de Paris en 2021"
sources:
  - title: "Paris je t’aime: Cité immersive des Fables"
    url: https://parisjetaime.com/evenement/exposition-la-cite-immersive-des-fables-e1800
  - title: "Cités Immersives: dossier de presse des Fables"
    url: https://cites-immersives.fr/wp-content/uploads/2025/11/CITES-IMMERSIVES-FABLES-PRESS-KIT.pdf
  - title: "Cité immersive des Fables: présentation et FAQ officielles"
    url: https://fables.cites-immersives.fr/paris/
  - title: "Fever: billetterie et informations de visite"
    url: https://feverup.com/m/391266
  - title: "Accor: Aparthotel Adagio Paris Haussmann Champs-Élysées"
    url: https://all.accor.com/hotel/6793/index.fr.shtml
  - title: "Assurance Maladie: vivre au quotidien avec une épilepsie"
    url: https://www.ameli.fr/assure/sante/themes/epilepsie/epilepsie-vie-quotidienne
affiliate:
  enabled: true
  type: travel
  destination: Paris
---
<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Rue_Berri_-_Paris_VIII_(FR75)_-_2021-08-22_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Paris, près des Champs-Élysées, la Cité immersive des Fables fait entrer les familles dans les histoires de La Fontaine grâce à des décors, des projections et des jeux interactifs. Conseillée à partir de 4 ans par l’organisateur, cette exposition du 8e arrondissement permet de rencontrer le Renard, le Loup ou la Grenouille, puis de reparler ensemble de leurs ruses et de leurs choix.

## Quelles fables découvre-t-on?

<!-- article-image-body:01 -->

![Sculpture du Corbeau et du Renard au pied du monument à La Fontaine, jardin du Ranelagh à Paris](/images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille-body-01.webp)

*Photo: [Guilhem Vellut from Paris, France](https://commons.wikimedia.org/wiki/File:Crow_%26_fox_@_Statue_of_Jean_de_La_Fontaine_@Jardin_du_Ranelagh_@_Paris_(33264813800).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parcours décrit dans le [dossier de presse de l’organisateur](https://cites-immersives.fr/wp-content/uploads/2025/11/CITES-IMMERSIVES-FABLES-PRESS-KIT.pdf) commence dans le bureau de La Fontaine, avant de traverser plusieurs univers animaliers. Les dialogues sont en partie modernisés.

Dans le jardin du Renard, *Le Corbeau et le Renard* met la flatterie en scène. La forêt du Loup accueille *Le Loup et le Chien*, autour du choix entre liberté et confort.

Le marais de la Grenouille évoque notamment *La Grenouille qui se veut faire aussi grosse que le Bœuf*. La cour du Lion reprend *Les Animaux malades de la peste*: les animaux s’y réunissent en visioconférence pour chercher un coupable.

Le parcours s’achève par une projection à 360° d’environ vingt minutes dans la Salle des Rêves, sous la direction musicale de Bon Entendeur.

## Dès 4 ans, avec des attentes différentes selon l’enfant

L’âge conseillé ne signifie pas qu’un enfant saisira toute l’ironie des fables. Pour les plus jeunes, reconnaître un personnage, suivre son envie ou comprendre une ruse peut déjà nourrir la découverte. Les plus grands pourront s’interroger sur la liberté ou l’injustice.

Inutile de préparer une leçon avant de venir. Si votre enfant connaît une fable, proposez-lui de comparer ce qu’il imaginait avec la mise en scène. Une seule question peut suffire pour prolonger la sortie: le Renard pense-t-il vraiment les compliments qu’il fait au Corbeau?

## Casque audio, projections et pauses

Un casque audio est fourni en français ou en anglais. Selon la FAQ officielle, les contenus se déclenchent automatiquement en fonction de votre position dans le parcours.

Prévoyez **1h30 à 2h sur place**. La visite se fait à votre rythme, avec des assises et la possibilité de revenir dans une salle. La poussette peut vous accompagner ou être déposée dans un espace dédié à l’entrée.

L’expérience comprend des projections à 360° et des effets lumineux intenses. Si votre enfant supporte mal ces ambiances, renseignez-vous avant de réserver sur les séquences et les possibilités de les éviter. La présence de sièges ne garantit pas une pause à l’écart des stimulations.

En cas d’épilepsie déclenchée par la lumière, l’[Assurance Maladie recommande de limiter les stimulations lumineuses excessives ou clignotantes](https://www.ameli.fr/assure/sante/themes/epilepsie/epilepsie-vie-quotidienne). Ce point mérite donc d’être examiné avant de choisir cette sortie.

## Réserver et prévoir le budget

Les billets correspondent à un créneau horaire. Pour préparer une visite pendant les vacances ou le week-end, vous pouvez [consulter les disponibilités et réserver votre entrée à la Cité immersive des Fables sur Tiqets](https://www.tiqets.com/fr/activites-attractions-paris-c66746/billets-pour-paris-la-cite-immersive-des-fables-p1120696/).

Au **25 novembre 2026**, Fever, la billetterie reliée au site officiel, affiche 20,90 € par adulte et 14,90 € pour les 4-17 ans sur le créneau consulté. Cela représente **71,60 € pour deux adultes et deux enfants de 4 à 17 ans**, hors formule famille, également proposée. Les prix varient selon le créneau et la billetterie: comparez le montant total pour votre famille.

Pour les tout-petits, l’organisateur annonce 1,50 € de 0 à 3 ans inclus, tandis que Fever affiche « moins de 3 ans ». **Pour un enfant de 3 ans, faites confirmer le billet à sélectionner avant l’achat.**

Vérifiez aussi les conditions de report et d’annulation de l’offre choisie.

## Horaires et accès

<!-- article-image-body:02 -->

![Entrée de la station de métro George V sur les Champs-Élysées à Paris](/images/articles/2026/11/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Entr%C3%A9e_Station_M%C3%A9tro_George_V_Avenue_Champs_%C3%89lys%C3%A9es_-_Paris_VIII_(FR75)_-_2021-08-31_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Les horaires publiés par l’organisateur distinguent deux périodes:

- Pendant les vacances scolaires: tous les jours de 10h à 19h, avec une dernière entrée à 17h30.
- Hors vacances scolaires: fermeture le lundi, ouverture le mardi de 13h à 18h et du mercredi au dimanche de 10h à 18h.

Confirmez le créneau proposé pour votre journée, notamment autour des jours fériés.

L’adresse est le **5 rue de Berri, Paris 8e**. L’entrée se trouve dans la galerie marchande Berri-Washington, accessible par un passage couvert. Paris je t’aime indique notamment le métro George V, sur la ligne 1, et le RER A à Charles de Gaulle-Étoile. L’organisateur annonce le lieu accessible aux personnes à mobilité réduite.

Avec une poussette, notre guide pour [choisir entre métro, RER et bus à Paris](/articles/voyages/paris-avec-une-poussette-metro-rer-ou-bus-quel-trajet-choisir/) aide à préparer les accès et les correspondances.

## Prolonger la sortie en week-end à Paris

Pour un séjour, l’Adagio Paris Haussmann Champs-Élysées propose des appartements avec une chambre pour quatre personnes et une cuisine, au 129-131 boulevard Haussmann, dans le même arrondissement. Vous pouvez [consulter les appartements de l’Adagio Paris Haussmann Champs-Élysées sur Booking.com](https://www.booking.com/hotel/fr/residence-pierre-vacances-city-haussmann.fr.html) en renseignant l’âge des enfants pour vérifier les disponibilités, les couchages et le tarif total.

## Une fable à emporter à la maison

Après la visite, laissez chacun choisir le personnage qui l’a amusé, agacé ou intrigué, puis relisez la fable correspondante dans un recueil illustré.

Pour prolonger l’échange, proposez d’inventer une autre fin. Le Corbeau aurait-il pu garder son fromage tout en répondant au Renard? Voilà une façon de revenir au texte avec une question à résoudre, plutôt qu’une morale à réciter.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/activites/stages-de-science-a-la-cite-des-sciences-pendant-la-toussaint-2026-lequel-choisir-selon-l-age/ | Stages de science à la Cité des sciences à la Toussaint 2026: durées, âges et tarifs | activites | Paris, Paris, Île-de-France
- /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | Rencontres du ciel et de l’espace 2026 à Paris: ateliers, âges et billets en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/ | Vacances de la Toussaint 2026 à la Cité des sciences: les ateliers numériques gratuits avec des enfants | sorties | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/ti-bwa-au-coeur-a-basse-terre-un-conte-musical-a-decouvrir-en-famille/ | Ti Bwa au cœur à Basse-Terre: un conte musical à découvrir en famille | evenements | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/evenements/les-petits-as-2027-a-tarbes-en-famille-onze-jours-de-tennis-en-acces-gratuit/ | Les Petits As 2027 à Tarbes en famille: onze jours de tennis en accès gratuit | evenements | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne
- /articles/evenements/a-montbeliard-une-exposition-sur-le-corps-pour-les-3-6-ans/ | À Montbéliard, une exposition sur le corps pour les 3-6 ans | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté

### Historique Radar lié

- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-12-02T09:29:48.072Z
- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | 2026-11-04T05:34:42.508Z
- refresh | /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | 2026-12-09T11:29:15.715Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
