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
title: "Noël 2026 à Toulon en famille: marché, patinoire et horaires"
subtitle: Ateliers gratuits, patinoire, spectacles et parkings pour Noël 2026 avec des enfants
summary: "Noël 2026 à Toulon: ateliers enfants, spectacle des Halles, arrivée du Père Noël, prix de la patinoire et parkings gratuits à certaines dates."
category: evenements
location:
  city: Toulon
  department: Var
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants.webp
  alt: Place de la Liberté à Toulon photographiée en été, lieu prévu pour le marché de Noël 2026
sources:
  - title: Ville de Toulon - Dossier de presse Noël 2026 et calendrier
    url: https://toulon.fr/sites/default/files/2026-11/Dossier-Presse-No%C3%ABl.pdf
  - title: Ville de Toulon - Magazine Noël 2026 et parkings
    url: https://toulon.fr/sites/default/files/2026-11/Magazine%20No%C3%ABl%202026%20Basse%20D%C3%A9finition.pdf
  - title: Ville de Toulon - Marché de Noël et Père Noël
    url: https://toulon.fr/agenda/marche-de-noel
  - title: Ville de Toulon - Village des Enfants
    url: https://toulon.fr/agenda/le-village-des-enfants
  - title: Ville de Toulon - Patinoire et tarifs
    url: https://toulon.fr/agenda/village-des-enfants-la-patinoire
  - title: Ville de Toulon - Crèche animée
    url: https://toulon.fr/agenda/la-creche-animee
  - title: Ville de Toulon - Atelier de Noël du 9 décembre
    url: https://toulon.fr/agenda/atelier-creatif-realisation-de-gravure-sur-bois-et-sapin-de-noel
  - title: Ville de Toulon - Son et lumière sur les Halles
    url: https://toulon.fr/agenda/son-et-lumiere-sur-les-halles
  - title: Ville de Toulon - Dispositif parking malin
    url: https://toulon.fr/deplacement-et-stationnement
eventEndsAt: 2027-01-03
reviewAt: 2026-11-25
topic:
  key: evenements|toulon|noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants|2026
  keywords:
    - Noël Toulon 2026 famille
    - marché de Noël Toulon place de la Liberté
    - Village des Enfants Toulon place d'Armes
    - patinoire Toulon Noël 2026
slug: noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants
status: published
publishedAt: 2026-10-31T10:28:17.323Z
updatedAt: 2026-11-16T04:35:03.962Z
readingTime: 6
affiliate:
  enabled: true
  type: travel
  destination: Toulon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/index.md
  targetSha: 1c88941c2f25729fab73b5cfe7dcaa6638be5e03
  targetUrl: /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/
  decision: Choisir les animations de Noël adaptées à l'âge des enfants et au budget, organiser le parcours entre les places avec les nouveaux rendez-vous datés, et connaître les possibilités de stationnement offertes.
  affiliationPotential: Conserver l'hébergement familial Appartement T3 cœur de Toulon déjà proposé sur Booking.com, avec vérification des capacités et disponibilités; aucune billetterie partenaire précise confirmée pour les animations municipales.
  gsc:
    retrievedAt: 2026-11-30T06:32:01.254Z
    dataThrough: 2026-11-28
    signal: uncertain
    basis: "Visibilité récente : 47 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-01
    peakEnd: 2026-11-03
    recentStart: 2026-11-26
    recentEnd: 2026-11-28
    peakImpressions: 47
    recentImpressions: 9
    commonQueries: 0
    positionDelta: null
    impressionRatio: 1
    focusQueries:
      - marche noel toulon 2026
      - activités en famille
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Place_Libert%C3%A9_Toulon_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **27 novembre 2026 au 3 janvier 2027**, Toulon propose plusieurs façons de fêter Noël en famille. Pour une balade entre les chalets, commencez **place de la Liberté**; pour la patinoire et les ateliers enfants, choisissez **la place d'Armes**. La place Monsenergue et les Halles ajoutent cette année une étape gourmande et un spectacle gratuit. Le budget dépend surtout des attractions payantes, et certaines animations ne se tiennent qu'à des dates précises.

## Place de la Liberté: marché, crèche animée et Père Noël

Le [marché de Noël](https://toulon.fr/agenda/marche-de-noel) compte **58 chalets**, dont 35 consacrés à la restauration et 23 à l'artisanat, en plus du chalet du Père Noël. La balade au milieu des chalets est libre; une **piste de luge** et un **sapin-manège** sont prévus pour les enfants. Leurs tarifs, ainsi que celui des photos avec le Père Noël, ne sont pas précisés dans les informations municipales consultées.

Au cœur du marché, la **crèche provençale animée** présente un spectacle de **26 minutes** avec santons et décors. Les billets coûtent **3 € pour un adulte**, **1 € de 6 à 12 ans** et sont **gratuits avant 6 ans**. Pour deux adultes et deux enfants de 6 à 12 ans, prévoyez donc **8 €** pour cette visite.

Pour rencontrer le Père Noël et déposer une lettre dans sa boîte, les horaires annoncés au chalet sont:

- **Du 28 novembre au 17 décembre:** mercredi, samedi et dimanche de **13 h à 20 h**; lundi, mardi, jeudi et vendredi de **17 h à 20 h**.
- **Du 18 au 24 décembre:** de **13 h à 20 h**, sauf les **23 et 24 décembre**, où l'accueil s'achève à **18 h**.

La fiche municipale fait se chevaucher les deux périodes au 18 décembre; la seconde plage est retenue pour ce jour. Si votre déplacement dépend d'une séance photo, vérifiez le créneau et le prix avant de venir.

## Place d'Armes: patinoire, manèges et ateliers gratuits

Le [Village des Enfants](https://toulon.fr/agenda/le-village-des-enfants) réunit **cinq manèges**, **sept chalets gourmands** et des jeux tels que la pêche aux canards et le jeu de pince. Les restrictions d'âge ou de taille et les prix de chaque attraction ne sont pas détaillés dans la présentation de la Ville.

La **patinoire de 600 m²**, avec des patinettes pour les plus jeunes, affiche les tarifs suivants:

- **2,50 € les 30 minutes**, location de patins comprise;
- **2,50 € l'heure** sans location de patins;
- **5,50 €** pour une entrée couplée à une paire de gants.

**Les gants sont obligatoires.** Pour les moins de **12 ans**, le casque est recommandé et mis à disposition à l'accueil avec une charlotte. Deux enfants patinant 30 minutes avec des patins loués paient ainsi **5 € au total**, hors gants si vous devez en acheter. Pensez à prendre des gants pour éviter cette dépense.

Autre possibilité pour les **3-12 ans**: des **ateliers créatifs gratuits**, organisés dans un chalet de la place d'Armes, **de 14 h à 18 h aux dates prévues**. Les séances durent environ **15 à 25 minutes**, avec **une dizaine d'enfants au maximum**, encadrés par deux animateurs. Le programme prévoit notamment les **2, 9 et 16 décembre**, puis les **21, 22, 23 et 26 au 30 décembre**. On y retrouve par exemple la confection de biscuits, de décorations et de petits objets. Les places ne sont pas garanties: arrivez assez tôt et consultez la [fiche d'un atelier de la Ville](https://toulon.fr/agenda/atelier-creatif-realisation-de-gravure-sur-bois-et-sapin-de-noel) pour confirmer votre date.

## Deux rendez-vous gratuits à ne pas manquer

**Du 11 au 24 décembre, place Vincent-Raspail**, la façade des Halles accueille un [son et lumière gratuit](https://toulon.fr/agenda/son-et-lumiere-sur-les-halles). Les projections sont prévues **de 18 h à 20 h**, **toutes les 15 minutes**; chaque spectacle dure environ **8 minutes**. C'est une activité courte à ajouter à la promenade avec des enfants qui fatiguent vite.

**Le jeudi 24 décembre à 15 h, au Carré du Port**, le Père Noël doit **arriver par la mer**, suivi d'une grande parade. Cet événement est distinct des rencontres au chalet photo de la place de la Liberté. Si vous voulez assister à son arrivée, ne la confondez pas avec les horaires habituels du chalet.

D'autres déambulations et spectacles sont prévus dans le centre et les quartiers, notamment au Mourillon, au Pont-du-Las et à Saint-Jean-du-Var. Le [calendrier du programme municipal](https://toulon.fr/sites/default/files/2026-11/Dossier-Presse-No%C3%ABl.pdf) permet de choisir le jour plutôt que de compter sur une animation à chaque passage.

## Place Monsenergue: une pause pour manger

À proximité du Village des Enfants, la **place Monsenergue** accueille désormais un **sapin de 13 mètres entouré de huit food-trucks**, annoncés dans le programme municipal **du 27 novembre au 3 janvier**. C'est une possibilité supplémentaire pour faire une pause entre les attractions et la promenade. L'annonce de la présence des food-trucks ne garantit toutefois pas les horaires de chaque commerçant.

## Horaires d'ouverture et jours particuliers

Pour le marché, la crèche, le Village des Enfants et la patinoire, les horaires municipaux communiqués sont:

- **Du lundi au jeudi et le dimanche:** de **10 h 30 à 21 h 30**.
- **Vendredi et samedi:** de **10 h 30 à 22 h 30**.
- **24 et 31 décembre:** de **10 h 30 à 18 h 30**.
- **25 décembre:** de **15 h 30 à 20 h 30**.
- **1er janvier 2027:** de **15 h 30 à 18 h 30**.

Le **27 novembre**, jour de lancement, avait une plage de **10 h 30 à 22 h 30**. Les créneaux du Père Noël, des ateliers et du son et lumière sont **distincts de ces horaires d'ouverture**. Des adaptations restent possibles en fonction de la météo ou des impératifs d'organisation.

## Venir en voiture: quand le parking est-il gratuit?

Le [magazine Noël 2026 de la Ville](https://toulon.fr/sites/default/files/2026-11/Magazine%20No%C3%ABl%202026%20Basse%20D%C3%A9finition.pdf) précise des offres limitées à certains parcs et créneaux:

- **Dimanches 13 et 20 décembre, de 9 h à 20 h:** stationnement **gratuit** aux parkings **Liberté, Facultés, place d'Armes et Porte d'Italie**.
- **Le samedi, parking Liberté:** **deux heures offertes par entrée**, de **8 h à minuit**.
- **Le samedi, parkings place d'Armes, Facultés et Delaune (Pont-du-Las):** **deux heures offertes par entrée**, de **8 h à 20 h**.

D'autres offres sont annoncées, notamment **gratuité à Delaune les mercredis 16 et 23 décembre de 9 h à 20 h**, et des créneaux spécifiques à Porte d'Italie, Peiresc et Lafayette. Vérifiez la signalétique et les conditions du parking choisi; **la gratuité ne s'applique pas à tous les parkings ni à toutes les heures**. Pour les règles habituelles hors opérations de Noël, la Ville détaille aussi son [dispositif de stationnement « parking malin »](https://toulon.fr/deplacement-et-stationnement).

Si vous venez **en train**, le guide de la [gare de Toulon avec des enfants](https://www.fam-space.fr/articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/) permet de préparer les correspondances, l'arrivée avec des bagages et l'accès aux toilettes avec nurserie.

## Poussette, toilettes et repas avec les enfants

<!-- article-image-body:01 -->

![Gare ferroviaire de Toulon, point d'arrivée des familles venant en train](/images/articles/2026/10/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Gare_Toulon_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le règlement prévoit des **toilettes pour les visiteurs**, nettoyées quotidiennement. Leur emplacement exact, la présence de **tables à langer** et l'accessibilité de tous les cheminements ne sont pas confirmés. Avec une poussette, les abords des manèges peuvent être chargés aux heures de pointe: prévoyez de quoi changer et nourrir un bébé sans dépendre de services non annoncés.

Des chalets gourmands sont installés sur les places principales, en complément des food-trucks de Monsenergue. Pour une visite en soirée avec de jeunes enfants, un passage par les ateliers avant **18 h**, puis par les illuminations ou le spectacle des Halles, permet de profiter des animations sans multiplier les allers-retours.

## Passer un week-end à Toulon

Pour un séjour plus long, l'[Appartement T3 climatisé, cœur de Toulon, sur Booking.com](https://www.booking.com/hotel/fr/appartement-t3-coeur-de-toulon.fr.html) est présenté près de la gare et propose une **cuisine équipée**, avec une capacité annoncée **jusqu'à quatre personnes**. La fiche de cet hébergement n'a pas permis de confirmer de manière fiable **la disposition des lits** ni les **disponibilités aux dates de Noël**: contrôlez ces deux points, ainsi que le tarif total, avant de réserver.

Pour compléter le séjour, le [Mont Faron en famille](https://www.fam-space.fr/articles/sorties/mont-faron-en-famille-telepherique-parc-animalier-et-conseils-2026/) offre une autre idée de sortie; consultez les horaires hivernaux du téléphérique avant de l'inclure dans votre programme.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/index.md

---
title: "Noël 2026 à Toulon en famille: marché, patinoire et horaires"
subtitle: "Place de la Liberté et place d'Armes: animations, horaires et budget à prévoir avec des enfants"
summary: "Noël 2026 à Toulon, du 27 novembre au 3 janvier: deux places à visiter, tarifs de la patinoire et de la crèche, horaires du Père Noël et conseils avec des enfants."
category: evenements
location:
  city: Toulon
  department: Var
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants.webp
  alt: Place de la Liberté à Toulon photographiée en été, lieu prévu pour le marché de Noël 2026
sources:
  - title: Ville de Toulon - Marché de Noël et horaires du Père Noël
    url: https://toulon.fr/agenda/marche-de-noel
  - title: Ville de Toulon - Patinoire du Village des Enfants et tarifs
    url: https://toulon.fr/agenda/village-des-enfants-la-patinoire
  - title: Ville de Toulon - Crèche animée et tarifs
    url: https://toulon.fr/agenda/la-creche-animee
  - title: Ville de Toulon - Village des Enfants
    url: https://toulon.fr/agenda/le-village-des-enfants
eventEndsAt: 2027-01-03
reviewAt: 2026-11-25
topic:
  key: evenements|toulon|noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants|2026
  keywords:
    - Noël Toulon 2026 famille
    - marché de Noël Toulon place de la Liberté
    - Village des Enfants Toulon place d'Armes
    - patinoire Toulon Noël 2026
slug: noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants
status: published
publishedAt: 2026-10-31T10:28:17.323Z
updatedAt: 2026-11-16T04:35:03.962Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Toulon
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Place_Libert%C3%A9_Toulon_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **27 novembre 2026 au 3 janvier 2027**, les fêtes de Noël à Toulon se découvrent principalement sur deux places proches du centre-ville. La **place de la Liberté** accueille le marché, le Père Noël et une crèche animée; la **place d'Armes** rassemble la patinoire et les manèges du Village des Enfants. Les deux peuvent se combiner lors d'une sortie, mais certaines activités sont payantes.

## Place de la Liberté: marché, crèche et Père Noël

Le marché de Noël annoncé par la Ville réunit une soixantaine de chalets d'artisanat et de gourmandises, une piste de luge, un sapin-manège et des décorations. Se promener entre les chalets ne nécessite pas de billet; le prix de la luge, du manège et des photos avec le Père Noël n'est pas indiqué dans les fiches municipales consultées.

La **crèche provençale animée** propose un spectacle de **26 minutes** avec santons et décors. L'entrée coûte **3 € par adulte**, **1 € pour les enfants de 6 à 12 ans** et reste **gratuite avant 6 ans**. Une famille de deux adultes et deux enfants de 6 à 12 ans paie donc **8 €** pour cette activité.

Pour rencontrer le Père Noël au chalet de la place de la Liberté, la Ville annonce les créneaux suivants:
- **Du 28 novembre au 17 décembre:** mercredi, samedi et dimanche de 13 h à 20 h; lundi, mardi, jeudi et vendredi de 17 h à 20 h.
- **Du 18 au 24 décembre:** de 13 h à 20 h, avec fermeture à **18 h les 23 et 24 décembre**.

La fiche municipale inclut le 18 décembre dans les deux périodes; les horaires ci-dessus privilégient la seconde plage pour ce jour. Pour une photo, vérifiez sur place les conditions et le tarif.

## Place d'Armes: patinoire et manèges

Le Village des Enfants annonce **cinq manèges** et **sept chalets gourmands** autour des attractions. Un document préparatoire évoquait notamment un mini-grand huit, un manège enfantin et un petit train; la fiche actuelle ne confirme pas individuellement ces modèles. Les tarifs et éventuelles restrictions d'âge ou de taille ne sont pas précisés.

La **patinoire de 600 m²** dispose de patinettes pour les plus jeunes. Ses tarifs publiés pour 2026 sont:
- **2,50 € les 30 minutes**, location des patins incluse.
- **2,50 € l'heure**, sans location des patins.
- **5,50 € la formule** comprenant une entrée et une paire de gants.

**Les gants sont obligatoires.** Avant 12 ans, le casque est recommandé et mis à disposition avec une charlotte à l'accueil. Pour deux enfants qui louent des patins pendant 30 minutes, comptez **5 € hors achat éventuel de gants**. La formule à 5,50 € peut être utile si vous n'en avez pas.

Des animations et déambulations sont également annoncées dans le centre-ville pendant les fêtes; leurs dates et parcours sont à consulter dans le programme municipal.

## Horaires du 27 novembre au 3 janvier

Les fiches officielles annoncent les horaires suivants pour le marché et le Village des Enfants:
- **Du lundi au jeudi et le dimanche:** 10 h 30 à 21 h 30.
- **Vendredi et samedi:** 10 h 30 à 22 h 30.
- **Jeudi 24 décembre:** 10 h 30 à 18 h 30.
- **Vendredi 25 décembre:** 15 h 30 à 20 h 30.
- **Jeudi 31 décembre:** 10 h 30 à 18 h 30.
- **Vendredi 1er janvier 2027:** 15 h 30 à 18 h 30.

L'inauguration du **vendredi 27 novembre** est annoncée de 10 h 30 à 22 h 30. La Ville peut adapter ces horaires pour des motifs d'organisation, de sécurité ou de météo. Avec de jeunes enfants, arriver en fin d'après-midi permet de profiter des illuminations sans finir trop tard.

## Toilettes, poussette et repas avec des enfants

<!-- article-image-body:01 -->

![Gare ferroviaire de Toulon, point d'arrivée des familles venant en train](/images/articles/2026/10/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Gare_Toulon_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le règlement municipal prévoit des **toilettes pour les visiteurs**, nettoyées quotidiennement. Leur emplacement exact, les équipements de **change pour bébé** et les cheminements accessibles ne sont toutefois pas détaillés. Si vous venez avec une poussette, anticipez les zones de forte affluence autour des manèges.

Des chalets gourmands sont annoncés sur les deux places. La Ville a également lancé un appel à candidatures pour des **food-trucks place Monsenergue**, près de la place d'Armes; leur présence effective et leurs horaires restent à vérifier. Pour un bébé, prévoyez le nécessaire pour le repas et le change plutôt que de compter sur des équipements non confirmés.

Si vous arrivez en train, notre guide de la [gare de Toulon avec des enfants](https://www.fam-space.fr/articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/) détaille les toilettes avec nurserie, les correspondances et la gestion des bagages.

## Passer un week-end à Toulon

Pour les familles venant de plus loin, un appartement avec cuisine peut faciliter le retour après les animations. L'[Appartement T3 climatisé, cœur de Toulon, sur Booking.com](https://www.booking.com/hotel/fr/appartement-t3-coeur-de-toulon.fr.html), près de la gare et de la place de la Liberté, annonce jusqu'à **quatre personnes** et une cuisine. Vérifiez la disposition des lits, présentée différemment selon les rubriques de l'annonce, ainsi que les tarifs et disponibilités pour votre séjour.

Pour compléter la visite, notre guide du [Mont Faron en famille](https://www.fam-space.fr/articles/sorties/mont-faron-en-famille-telepherique-parc-animalier-et-conseils-2026/) présente cette autre sortie toulonnaise; contrôlez les horaires hivernaux du téléphérique avant de partir.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/ | Gare de Toulon avec des enfants: bagages, parking et correspondances | vie-pratique | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/maison/chambre-d-enfant-a-petit-budget-dans-le-var-ou-acheter-des-meubles-d-occasion/ | Chambre d'enfant à petit budget dans le Var: où acheter des meubles d'occasion? | maison | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/sorties/mont-faron-en-famille-telepherique-parc-animalier-et-conseils-2026/ | Mont Faron en famille: téléphérique, parc animalier et conseils 2026 | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/braderie-ete-toulon-2026-famille/ | Braderie d’été de Toulon 2026 en famille: animations gratuites et accès au centre-ville | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/musee-des-beaux-arts-de-draguignan-en-famille-gratuites-et-ateliers/ | Musée des Beaux-Arts de Draguignan en famille: gratuités et ateliers | bons-plans | Draguignan, Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-var-ou-aller-avec-son-enfant/ | Lieux d'accueil enfants-parents dans le Var: où aller avec son enfant ? | parentalite | Var, Provence-Alpes-Côte d’Azur
- /articles/cuisine/huile-d-olive-dans-le-var-en-famille-trois-adresses-et-des-idees-pour-cuisiner/ | Huile d’olive dans le Var en famille: trois adresses et des idées pour cuisiner | cuisine | Var, Provence-Alpes-Côte d’Azur
- /articles/activites/ecopark-la-castille-avec-des-enfants-quel-parcours-choisir-selon-leur-taille/ | Ecopark La Castille avec des enfants: quel parcours choisir selon leur taille? | activites | Solliès-Ville, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-de-la-chataigne-a-collobrieres-quel-dimanche-choisir-avec-des-enfants/ | Fête de la Châtaigne à Collobrières: quel dimanche choisir avec des enfants? | evenements | Collobrières, Var, Provence-Alpes-Côte d’Azur
- /articles/voyages/gorges-du-verdon-avec-des-enfants-dormir-a-aiguines-ou-pres-du-lac-de-sainte-croix/ | Gorges du Verdon avec des enfants: dormir à Aiguines ou près du lac de Sainte-Croix? | voyages | Aiguines, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/porquerolles-en-famille-sans-exploser-le-budget-les-bons-choix-pour-une-journee-ou-un-week-end/ | Porquerolles en famille sans exploser le budget: les bons choix pour une journée ou un week-end | bons-plans | Hyères, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- refresh | /articles/evenements/fete-de-la-chataigne-a-collobrieres-quel-dimanche-choisir-avec-des-enfants/ | 2026-10-08T10:21:36.677Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | 2026-10-19T06:36:34.978Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
