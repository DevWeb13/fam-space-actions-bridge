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
title: "Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ?"
subtitle: "Jardin seul, château, navette depuis Paris: tarifs, animations et retour après la projection jusqu'au 3 janvier"
summary: "Grand Noël 2026-2027 à Vaux-le-Vicomte: comparez jardin seul, château et navette de Paris, calculez le budget familial et préparez la projection sans rater le retour."
category: evenements
location:
  city: Maincy
  department: Seine-et-Marne
  region: Île-de-France
image:
  src: /images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget.webp
  alt: Château de Vaux-le-Vicomte photographié en septembre 2010, sans les décorations du Grand Noël 2026.
sources:
  - title: Château de Vaux-le-Vicomte - Le Grand Noël 2026, programme, horaires et tarifs
    url: https://vaux-le-vicomte.com/event/le-grand-noel-de-vaux-le-vicomte/
  - title: Château de Vaux-le-Vicomte - Offre enfant gratuit les deux premiers week-ends, conditions
    url: https://vaux-le-vicomte.com/en/news/grand-noel-at-vaux-le-vicomte-2026-free-child-ticket/
  - title: Château de Vaux-le-Vicomte - Informations pratiques, navette Grand Noël et accueil des familles
    url: https://vaux-le-vicomte.com/preparer-sa-visite-au-chateau-de-vaux-le-vicomte/informations-pratiques/
  - title: Château de Vaux-le-Vicomte - Accès et transports
    url: https://vaux-le-vicomte.com/preparer-ma-visite/acces-transports/
  - title: Office de tourisme Melun Val de Seine - Le Grand Noël
    url: https://www.melunvaldeseine-tourisme.com/fete-et-manifestation/le-grand-noel-au-chateau-de-vaux-le-vicomte
  - title: ibis Styles Melun Rubelles - Chambres et suites
    url: https://www.ibis-styles-melun-rubelles.com/chambres-et-suites
eventEndsAt: 2027-01-03
topic:
  key: evenements|maincy|grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget|2026
  keywords:
    - Grand Noël Vaux-le-Vicomte 2026 famille
    - Vaux-le-Vicomte Noël 2026 billet enfant offert
    - Grand Noël Maincy patinoire Odyssée Nordique
slug: grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget
status: published
publishedAt: 2026-10-20T22:29:05.320Z
updatedAt: 2026-11-21T13:19:24.336Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Maincy
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/index.md
  targetSha: 01aac0ec04b5634bf1d709585a29695d306747f5
  targetUrl: /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/
  decision: Choisir pour décembre 2026 ou début janvier 2027 un billet jardin seul, château et jardin ou château avec navette depuis Paris, connaître le budget familial et voir la projection sans rater le retour, sans compter sur une offre enfant terminée.
  affiliationPotential: "Tiqets : billet Grand Noël château et jardin existant et formule Grand Noël avec transfert aller-retour depuis Paris vérifiée ; Booking.com : hébergement familial à Rubelles déjà présent. Contrôler dates, prix du panier et conditions avant recommandation."
  gsc:
    retrievedAt: 2026-12-03T10:45:23.799Z
    dataThrough: 2026-12-01
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-17
    peakEnd: 2026-11-23
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 168
    recentImpressions: 123
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Grand Noël Vaux-le-Vicomte 2026 famille
      - Vaux-le-Vicomte Noël 2026 billet enfant offert
      - Grand Noël Maincy patinoire Odyssée Nordique
---

**Jusqu'au 3 janvier 2027**, le château de Vaux-le-Vicomte, à Maincy en Seine-et-Marne, accueille son **Grand Noël**: salons décorés sur le thème du voyage, automates, jardin illuminé et projection sur la façade. Pour vivre l'ensemble de la fête avec des enfants, comptez **environ quatre heures, voire davantage**, selon les pauses et les activités choisies.

Trois façons d'organiser la sortie: **jardin seul** pour les animations extérieures et les lumières, **château et jardin** pour découvrir aussi les salons, ou **château et jardin avec navette aller-retour depuis Paris** pour éviter de conduire. La réservation du billet d'entrée **en ligne est obligatoire**. La patinoire et le spectacle immersif sont en supplément.

## Jardin seul ou château et jardin: quel budget?

Le billet **château et jardin** coûte **25,90 € par adulte en semaine**, et **à partir de 27,90 € les week-ends ou pendant les vacances scolaires**. Pour un enfant de **3 à 17 ans**, comptez **20,90 € en semaine**, ou **à partir de 22,90 €** les jours les plus demandés. **Avant 3 ans, l'entrée est gratuite**, mais un billet gratuit doit être réservé.

Pour **deux adultes et deux enfants de 3 à 17 ans**, le total est donc de **93,60 € en semaine**, ou **au moins 101,60 €** les week-ends et vacances, **hors suppléments**. Les prix affichés « à partir de » varient potentiellement selon le créneau.

Le **jardin seul** coûte **19 € en semaine**, ou **à partir de 20 €** les week-ends et vacances. Il comprend les illuminations, la projection monumentale et les animations extérieures incluses, **mais pas les salons décorés du château**. Pour deux adultes, cela représente **38 € en semaine**, ou **au moins 40 €** le week-end. La grille publique ne distingue pas clairement le tarif « jardin seul » pour les enfants de 3 à 17 ans: impossible de calculer le total d'une famille de quatre sans consulter le panier. N'appliquez pas les tarifs famille habituels hors événement.

Si votre priorité est la promenade et la projection, le jardin seul peut suffire. Pour découvrir les décors intérieurs, choisissez la formule château et jardin et respectez **le créneau réservé pour la visite des salons**, qui dure environ une heure.

Le [billet « Grand Noël » château et jardin sur Tiqets](https://www.tiqets.com/fr/activites-attractions-maincy-c180111/billets-pour-chateau-de-vaux-le-vicomte-grand-noel-entry-ticket-p1142604/) inclut le château, les jardins et la projection. **Il ne correspond pas au billet jardin seul.** Vérifiez le prix total, les catégories d'âge et les disponibilités pour votre date. Selon sa fiche, il n'est **ni remboursable ni reprogrammable**.

**Attention aux anciennes promotions:** l'offre « 2 adultes + 1 enfant gratuit » était réservée aux **14, 15, 21 et 22 novembre 2026**. Elle est terminée et ne doit pas servir au calcul d'un budget pour décembre 2026 ou janvier 2027.

## Que comprennent les billets, et à quelle heure voir la projection?

<!-- article-image-body:01 -->

![Grand Salon du château de Vaux-le-Vicomte photographié en 2017, sans les décors du Grand Noël 2026](/images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget-body-01.webp)

*Photo: [Zairon](https://commons.wikimedia.org/wiki/File:Maincy_Ch%C3%A2teau_de_Vaux-le-Vicomte_Innen_Grand_Salon_7.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans les salons, les familles qui ont réservé la formule **château et jardin** parcourent les décors de Noël sur le thème du tour du monde. Dans le jardin, plusieurs activités sont **comprises dans l'entrée**:

- Le **« passeport du petit voyageur »**, chasse au trésor dès **3 ans**, de **10 h 30 à 18 h 30**.
- La **veillée gourmande autour des guimauves**, de **12 h à 18 h 30**.
- Le **bosquet des vœux**, de **10 h 30 à 18 h 30**.
- La **fabrique postale solidaire**, pour envoyer des cartes à des personnes isolées.

La **projection monumentale**, sur la façade du château, dure environ **huit minutes**. Les séances annoncées par [le domaine](https://vaux-le-vicomte.com/event/le-grand-noel-de-vaux-le-vicomte/) sont à **18 h, 18 h 30 et 19 h**, avec des projections supplémentaires lors des soirées prolongées. **Les 24 et 31 décembre**, une séance unique est annoncée à **17 h 40**. Consultez les horaires de votre date et les annonces du château: les activités extérieures peuvent être suspendues pour des raisons météorologiques ou techniques.

## Patinoire et Odyssée Nordique: les suppléments à anticiper

La **patinoire en glace** est annoncée de **11 h à 19 h 30**, sous réserve des jours où le domaine ferme plus tôt et des conditions sur place. Elle coûte **5 € par personne**, à payer **par carte bancaire sur place**, sans réservation en ligne. Pour quatre personnes qui patinent, ajoutez donc **20 €** au budget. Des patinettes et des aides à la glisse sont disponibles pour les enfants; les **gants sont fortement recommandés** et les mineurs doivent être accompagnés d'un adulte.

**« L'Odyssée Nordique »** est un spectacle immersif déambulatoire dans le château, **dès 6 ans**. Il dure environ **une heure debout**, sur **réservation séparée en ligne**. Le domaine indique **14,90 € à partir de 13 ans** et **10,90 € pour les moins de 12 ans**. La grille ne précise pas le prix à **12 ans**: contrôlez-le dans le panier. Ce spectacle n'est accessible **ni aux fauteuils roulants ni aux poussettes**. **L'accès au dôme et la location de costumes** sont également payants.

## Calendrier: quand venir avec les enfants?

<!-- article-image-body:02 -->

![Perspective des jardins à la française de Vaux-le-Vicomte en septembre 2010, de jour et sans illuminations de Noël](/images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget-body-02.webp)

<!-- /article-image-body:02 -->

- **Jusqu'au 18 décembre**, le domaine ouvre principalement **du mercredi au dimanche, de 10 h 30 à 20 h**, avec un dernier accès à **19 h**. **Les 5 et 12 décembre**, il ferme à **21 h**.
- **Du 19 décembre au 2 janvier**, il ouvre généralement **de 10 h 30 à 21 h**, hors jours d'exception; dernier accès annoncé à **19 h**.
- **Les 24 et 31 décembre**, ouverture **de 10 h 30 à 18 h**, dernier accès **16 h**.
- **Les 25 décembre et 1er janvier**, le domaine est **fermé**.
- **Le 3 janvier**, ouverture **de 10 h 30 à 20 h**, dernier accès **19 h**.

Si vous venez par vos propres moyens, arriver dans l'après-midi laisse le temps de voir le jardin avant la projection. Prévoyez des chaussures confortables et des vêtements chauds: une grande partie de la visite se déroule dehors.

## Sans voiture: quel billet et quelle navette depuis Paris?

Pour les familles sans voiture, [Tiqets propose une formule « Grand Noël » avec navette aller-retour depuis Paris](https://www.tiqets.com/fr/activites-attractions-maincy-c180111/billets-pour-chateau-de-vaux-le-vicomte-grand-noel-transfert-aller-retour-depuis-paris-p1142170/). Elle comprend **le transfert, l'entrée au château, les jardins, Grand Noël et la projection**. La patinoire et **L'Odyssée Nordique** n'y sont pas incluses. Comparez le prix total pour chaque membre de la famille et les dates disponibles avec un billet séparé et vos frais de transport. La fiche Tiqets indique une formule **non remboursable et non reprogrammable**.

Pour l'horaire habituel, le rendez-vous est à l'arrêt **« Terroirs de France »**, avenue des Terroirs de France, près du métro **Cour Saint-Émilion (ligne 14)**. Le **départ de Paris est à 14 h**, le créneau de **visite intérieure à 16 h 30** et le **départ retour du château à 19 h**. Présentez-vous **au moins 15 minutes avant le départ de Paris et 10 minutes avant le retour**. Téléchargez vos billets ou faites-en une capture avant le déplacement: la couverture mobile autour du domaine est limitée.

**La projection de 19 h est incompatible avec une navette qui repart à 19 h.** Celle de **18 h 30** laisse très peu de marge entre la fin du spectacle et l'embarquement: privilégiez **18 h**, après avoir vérifié le lieu du départ et le temps de marche.

**Exception importante les 24 et 31 décembre:** le château annonce un départ de navette de Paris **à 13 h** et un retour **à 18 h**. La projection unique à **17 h 40** se termine peu avant le départ: ne comptez pas pouvoir l'enchaîner avec la navette sans confirmation explicite. La fiche Tiqets présente un horaire général: **vérifiez les indications de votre date avant de réserver**.

Vous pouvez aussi emprunter la **ligne R depuis Paris-Gare-de-Lyon jusqu'à Melun**, puis prendre un **taxi ou VTC** pour les **10 à 15 minutes** de trajet annoncées jusqu'au château. Le domaine évoque une solution de navette depuis Melun, mais sans horaire de retour Grand Noël 2026 confirmé dans les informations consultées: ne prévoyez pas votre soirée sur la base d'horaires d'une ancienne saison. En voiture, un **parking gratuit** est disponible à Maincy, avec un peu de marche jusqu'à l'entrée.

## Accessibilité, poussettes et repas

Pour le Grand Noël, **le jardin est annoncé accessible aux personnes à mobilité réduite**, mais les **pavés et graviers** peuvent compliquer les déplacements en fauteuil ou avec une poussette. L'accès au château comporte **environ trente marches**; le parcours intérieur de Noël et **L'Odyssée Nordique** ne sont donc pas accessibles aux personnes à mobilité réduite. La formule **jardin seul** permet d'éviter l'intérieur sans garantir un sol facile partout. Des **voiturettes électriques** sont proposées à la location selon disponibilité; des **places de parking réservées** et des **toilettes accessibles** se trouvent près de l'entrée.

Les **poussettes et les parapluies ne sont pas admis dans le château**; un stationnement pour poussettes est prévu dans la coursive. Le **Relais de l'Écureuil** propose une restauration en libre-service et un **menu enfant**, avec **chaises hautes et micro-ondes**. Les poussettes restent à l'extérieur de ce restaurant. Les **tables à langer** se trouvent dans les toilettes femmes de la Cour de l'Écureuil, à l'entrée. Le kiosque du jardin et le chalet de la patinoire offrent aussi des pauses gourmandes.

## Dormir près du château pour éviter un retour tardif

Pour une famille qui vient de loin ou veut profiter de la soirée sans reprendre la route vers Paris, l'[ibis Styles Melun à Rubelles sur Booking.com](https://www.booking.com/hotel/fr/ibis-styles-melun.fr.html) constitue une option. L'hôtel confirme des **suites familiales pour quatre personnes**, avec **un grand lit et deux lits simples**, ainsi qu'un **parking privé gratuit** et le petit-déjeuner inclus dans ses tarifs. L'hôtel est à **Rubelles, et non dans le domaine**: prévoyez le trajet entre les deux. Vérifiez le prix, les disponibilités et la configuration pour vos dates et l'âge des enfants.

Pour une autre sortie en Seine-et-Marne, notre guide [Parrot World en famille](/articles/activites/parrot-world-en-famille-tarifs-2026-duree-et-conseils-pour-la-visite/) permet de préparer une journée au parc animalier.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/index.md

---
title: "Grand Noël 2026 à Vaux-le-Vicomte en famille: billets, offre enfant et animations"
subtitle: "Du 14 novembre au 3 janvier: comparer jardin seul et château, anticiper les suppléments et organiser le retour"
summary: "Grand Noël 2026-2027 à Vaux-le-Vicomte: tarifs jardin seul et château, offre enfant des 14, 15, 21 et 22 novembre, animations, projection, accessibilité et navette en famille."
category: evenements
location:
  city: Maincy
  department: Seine-et-Marne
  region: Île-de-France
image:
  src: /images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget.webp
  alt: Château de Vaux-le-Vicomte photographié en septembre 2010, sans les décorations du Grand Noël 2026.
sources:
  - title: Château de Vaux-le-Vicomte - Le Grand Noël 2026, programme, horaires et tarifs
    url: https://vaux-le-vicomte.com/event/le-grand-noel-de-vaux-le-vicomte/
  - title: Château de Vaux-le-Vicomte - Offre enfant gratuit les deux premiers week-ends, conditions
    url: https://vaux-le-vicomte.com/en/news/grand-noel-at-vaux-le-vicomte-2026-free-child-ticket/
  - title: Château de Vaux-le-Vicomte - Informations pratiques, navette Grand Noël et accueil des familles
    url: https://vaux-le-vicomte.com/preparer-sa-visite-au-chateau-de-vaux-le-vicomte/informations-pratiques/
  - title: Château de Vaux-le-Vicomte - Accès et transports
    url: https://vaux-le-vicomte.com/preparer-ma-visite/acces-transports/
  - title: Office de tourisme Melun Val de Seine - Le Grand Noël
    url: https://www.melunvaldeseine-tourisme.com/fete-et-manifestation/le-grand-noel-au-chateau-de-vaux-le-vicomte
  - title: ibis Styles Melun Rubelles - Chambres et suites
    url: https://www.ibis-styles-melun-rubelles.com/chambres-et-suites
eventEndsAt: 2027-01-03
topic:
  key: evenements|maincy|grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget|2026
  keywords:
    - Grand Noël Vaux-le-Vicomte 2026 famille
    - Vaux-le-Vicomte Noël 2026 billet enfant offert
    - Grand Noël Maincy patinoire Odyssée Nordique
slug: grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget
status: published
publishedAt: 2026-10-20T22:29:05.320Z
updatedAt: 2026-11-21T13:19:24.336Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Maincy
---

**Du 14 novembre 2026 au 3 janvier 2027**, le château de Vaux-le-Vicomte, à Maincy en Seine-et-Marne, propose son **Grand Noël**: salons décorés sur le thème du voyage, automates, jardin illuminé et projection sur la façade. Comptez **environ quatre heures, voire davantage**, pour une sortie familiale complète.

Le choix principal est celui du billet: **jardin seul** pour les illuminations et animations extérieures, ou **château et jardin** pour ajouter les salons décorés. La réservation en ligne est obligatoire. La patinoire et le spectacle immersif se paient séparément.

## Jardin seul ou château et jardin: quel budget?

Le billet **château et jardin** coûte **25,90 € par adulte en semaine** et **à partir de 27,90 € les week-ends ou pendant les vacances scolaires**. Pour les **3-17 ans**, comptez **20,90 € en semaine** ou **à partir de 22,90 €** sur les périodes les plus demandées. Les moins de 3 ans entrent gratuitement, avec billet gratuit à réserver.

Pour **deux adultes et deux enfants de 3 à 17 ans**, le total est de **93,60 € en semaine**, ou **au moins 101,60 €** les week-ends et vacances, hors suppléments. Les prix « à partir de » peuvent varier selon la date.

Le **jardin seul** est affiché à **19 € en semaine** et **à partir de 20 € les week-ends et vacances**. Il donne accès aux illuminations, à la projection monumentale et aux animations extérieures incluses, **mais pas aux salons décorés du château**. Deux adultes paient donc **38 € en semaine** ou **au moins 40 € le week-end** pour cette formule. **Attention:** la grille officielle ne précise pas distinctement le tarif jardin seul des enfants de 3 à 17 ans. Impossible d'annoncer un budget fiable pour deux adultes et deux enfants avec ce billet sans consulter les tarifs proposés dans le panier. Ne présumez pas que le tarif adulte s'applique aux enfants ni qu'une réduction est proposée. Le tarif famille habituel hors événement ne permet pas de calculer ce budget.

Si votre priorité est la projection et les activités du jardin, la formule extérieure évite de payer la visite des salons. Si vous voulez voir les décors intérieurs, réservez **château et jardin** et respectez le créneau de visite du château.

Pour réserver cette visite complète, [Tiqets propose un billet « Grand Noël » pour le château de Vaux-le-Vicomte](https://www.tiqets.com/fr/activites-attractions-maincy-c180111/billets-pour-chateau-de-vaux-le-vicomte-grand-noel-entry-ticket-p1142604/): il comprend l'entrée au château, l'accès aux jardins et la projection lumineuse. Ce billet **n'est ni la formule jardin seul, ni l'offre promotionnelle « 2 adultes + 1 enfant »** présentée ci-dessous. Avant de payer, comparez le prix total, les catégories d'âge et les disponibilités pour votre date. Tiqets indique que cette offre n'est ni remboursable ni reprogrammable.

## L'offre enfant gratuit des deux premiers week-ends

Les **14, 15, 21 et 22 novembre 2026**, l'offre de lancement permet d'acheter un billet **« 2 adultes + 1 enfant de 3 à 17 ans » à 55,80 €**, soit le prix de deux entrées adultes. Elle concerne uniquement **château et jardin**, avec deux adultes au plein tarif; elle ne s'applique ni aux tarifs réduits ni au jardin seul.

Les trois visiteurs doivent venir ensemble et réserver en ligne pour l'une des quatre dates. Avec **deux enfants de 3 à 17 ans**, ajoutez un billet enfant au panier. Les moins de 3 ans entrent gratuitement, mais leur billet gratuit doit être réservé.

Aux tarifs de base de week-end, **deux adultes et deux enfants** représentent **101,60 € sans promotion** contre **78,70 € avec l'offre et un second billet enfant à 22,90 €**: **22,90 € d'économie théorique**, à confirmer dans le panier. L'offre est donc particulièrement intéressante pour une famille qui souhaite visiter aussi le château. Un changement de date n'est possible qu'entre les quatre dates promotionnelles, au plus tard **cinq jours avant la date initiale**. Les conditions précises de l'offre, notamment le changement de date, figurent dans les sources officielles en bas de page.

## Animations comprises et projection du soir

<!-- article-image-body:01 -->

![Grand Salon du château de Vaux-le-Vicomte photographié en 2017, sans les décors du Grand Noël 2026](/images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget-body-01.webp)

*Photo: [Zairon](https://commons.wikimedia.org/wiki/File:Maincy_Ch%C3%A2teau_de_Vaux-le-Vicomte_Innen_Grand_Salon_7.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Avec le billet château et jardin, la famille parcourt les salons transformés en escales autour du monde. Cette visite intérieure dure **environ une heure**, sur un **créneau réservé à respecter**.

Dans le jardin, plusieurs activités sont comprises dans l'entrée: chasse au trésor du **« passeport du petit voyageur » dès 3 ans** (**10h30-18h30**), **veillée gourmande autour des guimauves** (**12h-18h30**), **bosquet des vœux** (**10h30-18h30**) et **fabrique postale solidaire** pour écrire à des personnes isolées.

La **projection monumentale**, visible depuis le jardin, dure environ **huit minutes**. Les séances annoncées sont à **18h, 18h30 et 19h**, sauf **les 24 et 31 décembre**, avec une séance unique à **17h40**. Les soirées prolongées jusqu'à 21h comportent des projections supplémentaires: vérifiez les horaires propres à votre date avant la visite.

## Patinoire et Odyssée Nordique: les suppléments

La **patinoire en glace** ouvre en principe de **11h à 19h30**, sous réserve des jours où le domaine ferme plus tôt. Elle coûte **5 € par personne**, à régler **sur place**, sans réservation en ligne. Des aides à la glisse sont prévues pour les enfants, les gants sont fortement recommandés et les mineurs doivent être accompagnés d'un adulte. **Quatre patineurs ajoutent 20 €** au budget.

Le spectacle déambulatoire **« L'Odyssée Nordique »**, dans le château, est proposé **dès 6 ans**. Prévoyez **environ une heure debout** et une **réservation en ligne séparée**. Les tarifs affichés sont **14,90 € à partir de 13 ans** et **10,90 € pour les moins de 12 ans**: le prix applicable à **12 ans** n'est pas explicité par cette grille, à vérifier lors de la réservation. L'activité est inaccessible aux fauteuils roulants et aux poussettes. **L'accès au dôme et la location de costumes** sont également en supplément.

## Calendrier: quand venir avec des enfants?

<!-- article-image-body:02 -->

![Perspective des jardins à la française de Vaux-le-Vicomte en septembre 2010, de jour et sans illuminations de Noël](/images/articles/2026/10/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget-body-02.webp)

<!-- /article-image-body:02 -->

- **Du 14 novembre au 18 décembre**, ouverture principalement **du mercredi au dimanche de 10h30 à 20h**, dernier accès **19h**; les **5 et 12 décembre**, fermeture à **21h**.
- **Du 19 décembre au 2 janvier**, ouverture généralement **de 10h30 à 21h**, avec exceptions.
- **Les 24 et 31 décembre**, ouverture **10h30-18h**, dernier accès **16h**.
- **Les 25 décembre et 1er janvier**, domaine **fermé**.
- **Le 3 janvier**, ouverture **10h30-20h**.

Arriver dans l'après-midi permet d'enchaîner les activités du jardin et la projection sans prolonger excessivement la soirée des plus jeunes. Prévoyez vêtements chauds et chaussures confortables: une bonne partie de la visite se fait dehors.

## Venir sans voiture: surtout anticiper le retour

Le domaine possède un **parking gratuit** à Maincy. Pour le Grand Noël, une **navette directe depuis Paris** est annoncée sur réservation, au départ de l'**avenue des Terroirs de France**, près du métro **Cour Saint-Émilion (ligne 14)**: départ de Paris à **14h**, retour du domaine à **19h**. **Les 24 et 31 décembre**, départ de Paris à **13h** et retour à **18h**.

**La navette de 19h ne permet pas de regarder la projection de 19h.** La séance de **18h30** laisse très peu de marge; privilégiez **18h** en confirmant le temps nécessaire pour rejoindre le départ. Les **24 et 31 décembre**, la projection unique à **17h40** finit peu avant la navette de **18h**: ne comptez pas sur cet enchaînement sans validation de l'organisateur.

Autre option: **ligne R depuis Paris-Gare-de-Lyon jusqu'à Melun**, puis taxi ou VTC, environ **10 à 15 minutes** jusqu'au château. Une navette depuis Melun est également évoquée par le domaine, mais **son horaire de retour pour le Grand Noël 2026 n'est pas confirmé ici**: ne vous appuyez pas sur des horaires d'années précédentes. Confirmez votre solution de retour avant d'acheter les billets.

## Accessibilité, poussettes et repas

Le jardin est annoncé accessible aux personnes à mobilité réduite pour le Grand Noël, mais ses **pavés et graviers** peuvent rendre le déplacement difficile, notamment en fauteuil roulant ou avec une poussette. Le château comporte **environ trente marches** à l'entrée: le parcours de Noël et **L'Odyssée Nordique** ne sont pas accessibles aux personnes à mobilité réduite. La formule **jardin seul** permet d'éviter ce parcours intérieur, sans garantir un cheminement facile. Des voiturettes électriques sont proposées à la location selon disponibilité; des places de stationnement réservées et des toilettes accessibles se trouvent à l'entrée du domaine.

**Les poussettes ne sont pas admises dans le château**; un espace de stationnement est prévu dans la coursive. Le **Relais de l'Écureuil** propose une restauration en libre-service et un **menu enfant**; des **chaises hautes et micro-ondes** sont disponibles, mais les poussettes restent à l'extérieur du restaurant. Les **tables à langer** se trouvent dans les toilettes femmes de la Cour de l'Écureuil, à l'entrée. Le kiosque du jardin et le chalet de la patinoire offrent aussi des pauses rapides.

## Prolonger la visite en Seine-et-Marne

Pour éviter un retour tardif vers Paris, l'[**ibis Styles Melun à Rubelles sur Booking.com**](https://www.booking.com/hotel/fr/ibis-styles-melun.fr.html) propose notamment des **suites familiales pour quatre personnes**, selon la présentation de l'hôtel. Il se trouve à Rubelles, **pas dans le domaine**: organisez le trajet jusqu'à l'hébergement. Vérifiez **prix, disponibilité et configuration exacte des couchages** pour vos dates.

Pour une autre sortie dans le département, consultez notre guide [**Parrot World en famille**](/articles/activites/parrot-world-en-famille-tarifs-2026-duree-et-conseils-pour-la-visite/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/toussaint-2026-a-vaux-le-vicomte-lampe-torche-ou-carnaval-des-animaux-avec-les-enfants/ | Toussaint 2026 à Vaux-le-Vicomte: les animations pour les enfants | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/maison/couches-lavables-dans-le-nord-de-la-seine-et-marne-acheter-louer-ou-choisir-l-occasion/ | Couches lavables dans le nord de la Seine-et-Marne: acheter, louer ou choisir l'occasion? | maison | Monthyon, Seine-et-Marne, Île-de-France
- /articles/evenements/marche-de-noel-de-cusset-2026-en-famille-quel-jour-choisir/ | Marché de Noël de Cusset 2026 en famille: quel jour choisir? | evenements | Cusset, Allier, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/contes-et-histoires-2026-comment-choisir-un-monument-a-visiter-avec-les-enfants/ | Contes et Histoires 2026: comment choisir un monument à visiter avec les enfants | evenements
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte en famille: billets, offre enfant et animations | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/activites/chateau-de-fontainebleau-en-famille-decouvrir-la-vie-des-souverains/ | Château de Fontainebleau en famille: découvrir la vie des souverains | activites | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/voyages/moret-sur-loing-en-famille-sans-voiture-une-journee-entre-remparts-et-riviere/ | Moret-sur-Loing en famille sans voiture: une journée entre remparts et rivière | voyages | Moret-sur-Loing, Seine-et-Marne, Île-de-France
- /articles/sorties/musee-de-la-grande-guerre-a-meaux-avec-des-enfants-que-voir-selon-leur-age/ | Musée de la Grande Guerre à Meaux avec des enfants: que voir selon leur âge ? | sorties | Meaux, Seine-et-Marne, Île-de-France
- /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | Château de Fontainebleau depuis Paris en famille: train R, bus 3401 et budget | voyages | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | Disneyland Paris en RER A avec des enfants: trajet et tarifs 2026 | voyages | Chessy, Seine-et-Marne, Île-de-France
- /articles/evenements/marie-antoinette-a-fontainebleau-2026-2027-exposition-ou-visite-guidee-avec-les-enfants/ | Marie-Antoinette à Fontainebleau 2026-2027: exposition, visites et tarifs en famille | evenements | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | 2026-10-31T16:31:36.357Z
- opportunity | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-10-31T04:29:30.633Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-10T06:36:15.602Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-25T19:14:12.858Z
- opportunity | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-10-20T22:29:05.422Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marie-antoinette-a-fontainebleau-2026-2027-exposition-ou-visite-guidee-avec-les-enfants/ | 2026-10-27T18:27:41.322Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | 2026-10-24T03:31:56.628Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
