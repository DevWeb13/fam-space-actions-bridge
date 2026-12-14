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
title: "Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature"
subtitle: "Balade libre, enquête en livret ou jeu sur téléphone: distances, âges et budgets"
summary: "Parcours de la Chouette gratuit, livret d'enquête ou défis numériques: quatre façons de découvrir Dijon en famille, avec les tarifs et les contraintes à connaître."
slug: jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature
status: published
publishedAt: 2026-12-02T05:03:48+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: activites|dijon|jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature|2026
  keywords:
    - jeu de piste Dijon
    - parcours de la Chouette
    - escape game Dijon en famille
    - activité enfants Dijon
image:
  src: /images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature.webp
  alt: Un jeune visiteur devant la sculpture de la Chouette sur l'église Notre-Dame de Dijon
sources:
  - title: Dijon Bourgogne Tourisme - Le parcours de la Chouette
    url: https://www.destinationdijon.com/sejourner/on-a-teste-pour-vous/le-parcours-de-la-chouette-a-dijon/
  - title: Dijon Bourgogne Tourisme - Les livrets Chouette Enquête
    url: https://www.destinationdijon.com/destination/dijon-destination-durable/nos-activites-bas-carbone/
  - title: Dijon Bourgogne Tourisme - Prix des livrets Chouette et Chouette Enquête
    url: https://www.destinationdijon.com/blog-actualites-infos/des-toutous-partout/
  - title: Chouette Enquête - Fonctionnement des enquêtes et matériel nécessaire
    url: https://chouetteenquete21.e-monsite.com/
  - title: Urban Quest - Jeu de piste à Dijon
    url: https://urbanquest.fr/jeux-de-piste/dijon/jeu-de-piste-a-dijon/
  - title: Coddy - L'Alchimiste à Dijon
    url: https://www.coddygames.com/fr/family-friends/game/lalchimiste-dijon
  - title: Le Défi des Ducs - Salles et conditions de participation
    url: https://www.ledefidesducs.com/
  - title: Hôtel des Ducs - Chambre familiale et équipements
    url: https://www.hoteldesducs.com/fr/chambres/chambre-familiale.html
affiliate:
  enabled: true
  type: travel
  destination: Dijon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(12)/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/index.md
  targetSha: 7cedb397505f3f28286f95b834ce662b3ec4b9c5
  targetUrl: /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/
  decision: Choisir à Dijon une balade libre gratuite, une enquête papier sans écran ou un jeu numérique en fonction de l'âge, de la marche, du nombre de joueurs, du budget total et des contraintes de téléphone; pour un week-end, réserver un hébergement avec des couchages réellement adaptés.
  affiliationPotential: "Conserver l'Hôtel des Ducs sur Booking.com, fiche exacte retrouvée par recherche web: 5 rue Lamonnoye, chambre familiale pour quatre sur Booking, mais configuration de lits à contrôler pour la catégorie choisie; le site de l'hôtel décrit un lit double 160 cm et un canapé-lit, avec lit bébé gratuit sur demande. Ses annexes ne sont pas toutes dans le bâtiment principal. Prix, disponibilité, annulation et parking à confirmer selon les dates. Pour les jeux précis Urban Quest, Coddy, Parcours de la Chouette et Chouette Enquête, aucune offre exacte vérifiée chez Tiqets, GetYourGuide ou Klook; conserver les liens informatifs officiels utiles sans inventer d'affiliation."
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: uncertain
    basis: "Visibilité récente : 40 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-04
    peakEnd: 2026-12-06
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 40
    recentImpressions: 10
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.2
    focusQueries:
      - chouette jeu dijon
      - chasse au trésor dijon
---

À Dijon, en Côte-d'Or, le centre historique se découvre aussi en jouant. On peut suivre gratuitement les chouettes incrustées dans les pavés, résoudre une enquête avec un livret ou choisir des défis sur téléphone. Ces formules ne demandent ni le même budget, ni le même équipement, ni le même effort aux enfants.

## Le parcours de la Chouette: marcher librement, avec ou sans livret

<!-- article-image-body:01 -->

![Marqueur au sol indiquant le parcours de la Chouette dans les rues de Dijon](/images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature-body-01.webp)

*Photo: [Sebleouf](https://commons.wikimedia.org/wiki/File:Dijon_-_Marqueur_Parcours_de_la_Chouette.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Des chouettes en bronze inscrites dans le sol balisent **22 étapes** du centre-ville, entre le palais des Ducs, les Halles et l'église Notre-Dame, où se trouve la petite chouette porte-bonheur. Le départ officiel est au jardin Darcy.

**Suivre le circuit à pied est gratuit**: les 4 € annoncés par l'[office de tourisme pour le parcours de la Chouette](https://www.destinationdijon.com/sejourner/on-a-teste-pour-vous/le-parcours-de-la-chouette-a-dijon/) correspondent au **livret facultatif**, proposé notamment à l'accueil du 11 rue des Forges. Les flèches au sol permettent de se promener sans l'acheter.

Comptez environ une heure de marche effective, ou **1 h 30 à 2 h** pour observer les monuments et faire des pauses. Ce n'est pas un escape game: aucune énigme n'empêche d'avancer. Avec de jeunes enfants, proposez-leur de repérer les flèches, les détails des façades ou un monument à dessiner. Rien n'oblige à finir la boucle en une fois.

## Chouette Enquête: un livret d'énigmes, mais pas sans téléphone

Pour les familles qui veulent vraiment résoudre une histoire, l'office de tourisme présente les [livrets « Chouette Enquête »](https://www.destinationdijon.com/destination/dijon-destination-durable/nos-activites-bas-carbone/), destinés plutôt aux plus grands. Le tarif annoncé est de **12 € le livret**, distinct de la brochure classique à 4 €.

Attention à une différence importante: le [créateur de Chouette Enquête](https://chouetteenquete21.e-monsite.com/) indique qu'il faut un livret-jeu, un stylo, **un smartphone connecté et de quoi lire les QR codes** pour les parcours présentés. Ce n'est donc pas une chasse au trésor garantie sans écran. Vérifiez le scénario et le matériel requis pour le titre choisi au moment de l'achat; l'office ne donne pas un âge minimum unique pour toute la collection.

Si vous souhaitez une promenade entièrement déconnectée ou librement interrompue, restez sur le parcours balisé de la Chouette plutôt que sur une enquête à déverrouiller.

## Urban Quest: des défis chronométrés dès 7 ans

<!-- article-image-body:02 -->

![Vue de la place de la Libération à Dijon, lieu de départ du parcours Urban Quest](/images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Place_Lib%C3%A9ration_-_Dijon_(FR21)_-_2022-04-16_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

[Urban Quest Dijon](https://urbanquest.fr/jeux-de-piste/dijon/jeu-de-piste-a-dijon/) propose des énigmes, des défis et un classement entre équipes. Le départ est place de la Libération, devant le palais des Ducs. L'organisateur annonce **29,90 € pour deux à quatre joueurs**, dès 7 ans accompagnés d'un adulte, **environ 3,4 km** et une heure de jeu.

Le lien reçu par courriel après l'achat s'ouvre dans le **navigateur du smartphone**: aucune application à installer, mais une connexion Internet est nécessaire. On démarre le jour de son choix, sans réserver de créneau.

Point décisif avec des enfants: **une fois lancée, la partie ne peut pas être mise en pause**. Prévoyez toilettes, eau et goûter avant le départ. Ce rythme et cette distance conviennent moins aux enfants qui marchent lentement ou réclament des arrêts fréquents. Pour cinq ou six personnes, il faut en principe deux sessions de deux à quatre joueurs, au tarif standard de **59,80 €** au total.

## L'Alchimiste de Coddy: une enquête pour les adolescents

Dans [L'Alchimiste à Dijon](https://www.coddygames.com/fr/family-friends/game/lalchimiste-dijon), les joueurs enquêtent en 1555 sur le sort de Josyne, accusée de sorcellerie, en interrogeant des personnages et en choisissant la suite du récit.

La fiche du jeu indique **39,99 € pour une équipe d'un à six joueurs**, **dès 12 ans**, une durée estimée de **deux heures** et **2,8 km** à pied. Le parcours part du jardin Darcy et se termine place Saint-Fiacre. Le jeu est proposé en français.

Contrairement à Urban Quest, il faut utiliser **l'application gratuite Coddy**. Un téléphone suffit pour l'équipe. Aucun créneau n'est imposé: le code reçu par courriel est annoncé comme **valable trois ans à compter de l'achat** sur la fiche dijonnaise, et remboursable avant son activation selon l'éditeur. Contrôlez les conditions affichées lors de votre achat.

Cette enquête narrative convient davantage à des adolescents qui aiment lire, observer et discuter des indices qu'à de très jeunes enfants.

## Quel budget pour quatre personnes?

Pour une famille de quatre, hors transport, repas et éventuelle connexion mobile, voici les montants annoncés par les organisateurs au **14 décembre 2026**:

- **0 €** pour suivre simplement les flèches du parcours de la Chouette; **4 €** avec un livret classique partagé.
- **12 €** pour un livret Chouette Enquête partagé, sous réserve de choisir une aventure adaptée à l'âge des enfants et au matériel disponible.
- **29,90 €** pour une session Urban Quest de quatre joueurs.
- **39,99 €** pour une session L'Alchimiste de Coddy, jusqu'à six joueurs.

Vérifiez les tarifs avant de payer. Pour un enfant qui a besoin de pauses, la liberté de s'arrêter peut peser davantage dans le choix que l'écart de prix.

## Accessibilité et solution en cas de pluie

Le centre ancien comporte des passages pavés et des rues étroites. L'office de tourisme avertit que certaines portions du parcours de la Chouette compliquent le déplacement en fauteuil roulant. Avec une poussette, prévoyez du temps et soyez prêts à adapter l'itinéraire. Pour les jeux sur téléphone, chargez la batterie et confiez à un adulte la vigilance aux traversées.

Si une balade devient impraticable à cause de la pluie, [Le Défi des Ducs](https://www.ledefidesducs.com/) propose notamment **Nautilus**, une salle inspirée de Jules Verne pour deux à cinq participants, dès 7 ans, d'une durée d'une heure. Un adulte doit accompagner les groupes d'enfants de 7 à 12 ans; les autres salles d'escape game sont annoncées dès 10 ans. Vérifiez les créneaux et le prix du groupe avant de vous déplacer.

## Rester une nuit dans le centre de Dijon

Pour un week-end à pied, l'[Hôtel des Ducs sur Booking.com](https://www.booking.com/hotel/fr/des-ducs-dijon.fr.html), au **5 rue Lamonnoye** près du palais des Ducs, propose des chambres familiales et des appartements. L'établissement décrit notamment une chambre familiale avec **un lit double de 160 cm et un canapé-lit**, et un lit bébé gratuit sur demande à la réservation.

Les catégories ne présentent pas toutes les mêmes couchages, et certaines annexes se trouvent à **150 à 300 m** du bâtiment principal, parfois sans ascenseur. Renseignez l'âge de chaque enfant et contrôlez précisément le logement, les lits, l'accès, le stationnement, le tarif total et les conditions d'annulation pour vos dates, sans supposer que toutes les chambres familiales sont identiques.

Pour organiser d'autres visites à proximité, consultez notre page [Dijon en famille](https://www.fam-space.fr/destinations/bourgogne-franche-comte/cote-d-or/dijon/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(12)/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/index.md

---
title: "Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature"
subtitle: Trois façons de découvrir le centre historique, selon l'âge des enfants et le budget
summary: "Balade sans écran, défis chronométrés ou enquête historique: comparez trois parcours à Dijon pour choisir une aventure adaptée à votre famille."
slug: jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature
status: published
publishedAt: 2026-12-02T05:03:48+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: activites|dijon|jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature|2026
  keywords:
    - jeu de piste Dijon
    - parcours de la Chouette
    - escape game Dijon en famille
    - activité enfants Dijon
image:
  src: "/images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature.webp"
  alt: "Un jeune visiteur devant la sculpture de la Chouette sur l'église Notre-Dame de Dijon"
sources:
  - title: Dijon Bourgogne Tourisme - Le parcours de la Chouette
    url: https://www.destinationdijon.com/sejourner/on-a-teste-pour-vous/le-parcours-de-la-chouette-a-dijon/
  - title: Urban Quest - Jeu de piste à Dijon
    url: https://urbanquest.fr/jeux-de-piste/dijon/jeu-de-piste-a-dijon/
  - title: Coddy - L'Alchimiste à Dijon
    url: https://www.coddygames.com/fr/family-friends/game/lalchimiste-dijon
  - title: Le Défi des Ducs - Salles et conditions de participation
    url: https://www.ledefidesducs.com/
affiliate:
  enabled: true
  type: travel
  destination: Dijon
---

À Dijon, en Côte-d'Or, les rues anciennes, les hôtels particuliers et les sculptures du centre historique offrent un décor idéal pour jouer aux explorateurs. On peut y suivre les traces d'une chouette sculptée, relever des défis en équipe ou mener une enquête inspirée du XVIe siècle. Ces trois expériences ne demandent cependant ni le même budget ni la même endurance aux enfants.

## Le parcours de la Chouette: une découverte à son rythme

<!-- article-image-body:01 -->

![Marqueur au sol indiquant le parcours de la Chouette dans les rues de Dijon](/images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature-body-01.webp)

*Photo: [Sebleouf](https://commons.wikimedia.org/wiki/File:Dijon_-_Marqueur_Parcours_de_la_Chouette.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Des flèches en bronze incrustées dans le sol guident les promeneurs à travers 22 étapes du centre historique. Parmi elles figurent le palais des Ducs, les Halles et l'église Notre-Dame, sur laquelle se trouve la petite chouette devenue porte-bonheur des Dijonnais.

Le [parcours de la Chouette proposé par l'office de tourisme](https://www.destinationdijon.com/sejourner/on-a-teste-pour-vous/le-parcours-de-la-chouette-a-dijon/) est accessible toute l'année. Le livret coûte 4 € et peut notamment être récupéré au 11 rue des Forges. Le départ officiel se situe au jardin Darcy. Comptez une heure de marche effective, mais plutôt une heure et demie à deux heures pour observer les monuments et faire quelques pauses.

Ce n'est pas un escape game: aucune énigme ne bloque la progression. Pour rendre la visite ludique sans téléphone, confiez aux enfants la recherche des flèches, faites-leur repérer les détails des façades et laissez-les choisir un monument à dessiner. Avec des petits, rien ne vous oblige à terminer le circuit en une seule fois.

## Urban Quest: des défis dès 7 ans

<!-- article-image-body:02 -->

![Vue de la place de la Libération à Dijon, lieu de départ du parcours Urban Quest](/images/articles/2026/12/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Place_Lib%C3%A9ration_-_Dijon_(FR21)_-_2022-04-16_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Si vos enfants aiment les jeux d'observation et les petits challenges, [Urban Quest Dijon](https://urbanquest.fr/jeux-de-piste/dijon/jeu-de-piste-a-dijon/) propose une formule plus dynamique. Le départ se situe place de la Libération, devant le palais des Ducs. Les participants utilisent un smartphone pour recevoir les défis et accumuler des points qui alimentent un classement.

Le jeu coûte 29,90 € pour une équipe de deux à quatre personnes. Il est annoncé dès 7 ans, avec une heure de défis et environ 3,4 km à parcourir. Les instructions arrivent par courriel et la session peut être lancée librement.

La distance demande un bon rythme de marche. Avec un enfant qui se fatigue rapidement, mieux vaut privilégier la Chouette. À quatre, chacun peut avoir un rôle: lire les consignes, observer les bâtiments, chercher les réponses ou surveiller l'itinéraire.

## L'Alchimiste: une enquête pour les plus grands

Avec [L'Alchimiste de Coddy](https://www.coddygames.com/fr/family-friends/game/lalchimiste-dijon), la ville devient le décor d'une enquête autour d'une femme accusée de sorcellerie. Les joueurs interrogent des personnages et prennent des décisions qui influencent le récit.

La fiche de cette aventure recommande un âge minimum de 12 ans. Le jeu est disponible en français et coûte 39,99 € pour une équipe de six joueurs maximum. Il n'est pas nécessaire de réserver un créneau et le code reste valable 365 jours. Comptez environ deux heures pour 2,8 km, avec un départ au jardin Darcy.

C'est une formule intéressante avec des adolescents qui apprécient les mystères et les histoires interactives. Elle convient moins à de jeunes enfants qui risquent de décrocher pendant les échanges et les énigmes.

## Quel budget prévoir pour votre famille ?

Pour quatre personnes, un seul livret de la Chouette partagé revient à 4 €, contre 29,90 € pour Urban Quest et 39,99 € pour L'Alchimiste, hors repas et transport. Pour cinq ou six participants, L'Alchimiste conserve son tarif d'équipe, tandis qu'Urban Quest nécessite deux équipes, soit 59,80 € au tarif affiché.

Tarifs consultés le 2 décembre 2026.

## Préparer la sortie et prévoir un plan B

Le centre historique comporte des rues pavées et parfois étroites. L'office de tourisme signale que certaines portions du parcours de la Chouette peuvent compliquer les déplacements en fauteuil roulant. Avec une poussette, prévoyez davantage de temps et adaptez le trajet si nécessaire. Pour les jeux numériques, partez avec un téléphone chargé et gardez un adulte attentif aux traversées pendant que les enfants cherchent les indices.

Si la pluie compromet votre balade, [Le Défi des Ducs](https://www.ledefidesducs.com/) propose notamment Nautilus, un escape game inspiré de Jules Verne pour deux à cinq participants, accessible dès 7 ans. La partie dure une heure et un adulte doit accompagner les groupes d'enfants de 7 à 12 ans. Les autres salles d'escape game sont accessibles dès 10 ans. Vérifiez les créneaux et le tarif correspondant à votre groupe avant de vous déplacer.

## Prolonger la découverte sur un week-end

Pour alterner les jeux de piste et les pauses sans reprendre la voiture, l'[Hôtel des Ducs](https://www.booking.com/hotel/fr/des-ducs-dijon.fr.html) propose des chambres familiales et des appartements dans le centre historique, près du palais des Ducs. Consultez les tarifs selon vos dates et la composition de votre famille. Retrouvez également nos autres idées de sorties sur la page [Dijon en famille](https://www.fam-space.fr/destinations/bourgogne-franche-comte/cote-d-or/dijon/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | Fête foraine de Dijon 2026: dates, horaires et budget avec les enfants | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/activites/randonnee-famille-ete-parcours-enfants/ | Randonnée en famille cet été: choisir un parcours adapté aux enfants | activites
- /articles/sorties/cite-des-climats-a-beaune-en-famille-tarifs-parcours-enfants-et-billets/ | Cité des Climats à Beaune en famille: tarifs, parcours enfants et billets | sorties | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/musee-de-la-nacre-a-meru-en-famille-des-dominos-aux-ateliers-creatifs/ | Musée de la Nacre à Méru en famille: des dominos aux ateliers créatifs | activites | Méru, Oise, Hauts-de-France
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | Noël au château de Cheverny 2026: billets, mapping et animations en famille | evenements | Cheverny, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | Halloween 2026 à France Miniature avec des enfants: billets et visite | sorties | Élancourt, Yvelines, Île-de-France
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | Électroménager en panne à Dijon: réparer ou acheter reconditionné | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | Festival des Petits Explorateurs 2026 à Dijon: ateliers, horaires et tarifs | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | Foire de Dijon 2026 avec les enfants: gratuités, ateliers et Ferme Côte-d'Or | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/cuisine/a-beaune-fabriquer-sa-moutarde-en-famille-et-l-utiliser-en-cuisine/ | À Beaune, fabriquer sa moutarde en famille et l’utiliser en cuisine | cuisine | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/voyages/week-end-dans-l-auxois-en-famille-chateau-de-bussy-rabutin-et-semur-en-auxois/ | Week-end dans l'Auxois en famille: château de Bussy-Rabutin et Semur-en-Auxois | voyages | Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/visiter-l-abbaye-de-fontenay-avec-des-enfants-meme-en-hiver/ | Visiter l'abbaye de Fontenay avec des enfants, même en hiver | sorties | Marmagne, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/bons-plans/vacaf-2026-en-cote-d-or-jusqu-a-80-du-sejour-pris-en-charge/ | VACAF 2026 en Côte-d'Or: jusqu'à 80 % du séjour pris en charge | bons-plans | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique
- /articles/activites/musee-des-ursulines-a-macon-en-famille-enquetes-jeux-et-ateliers/ | Musée des Ursulines à Mâcon en famille: enquêtes, jeux et ateliers | activites | Mâcon, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/activites/chiens-de-traineau-en-savoie-en-famille-trois-balades-pour-l-hiver-2026-2027/ | Chiens de traîneau en Savoie en famille: trois balades pour l’hiver 2026-2027 | activites | Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-11-22T15:52:27.624Z
- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-12-08T22:28:20.074Z
- opportunity | /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | 2026-10-30T03:27:02.483Z
- opportunity | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-10-25T17:34:53.718Z
- refresh | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-11-12T12:32:06.313Z
- opportunity | /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | 2026-10-21T16:31:41.000Z
- opportunity | /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | 2026-10-08T18:25:52.752Z
- opportunity | /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | 2026-10-25T20:27:07.814Z
- opportunity | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-10-29T14:26:32.277Z
- refresh | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-11-28T09:34:30.839Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
