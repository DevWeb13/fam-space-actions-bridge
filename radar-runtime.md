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
title: "Musée de la Marine à Toulon en famille: navires, plongée et jeux"
subtitle: Que découvrir avec les enfants, de l'histoire de l'arsenal à l'exposition sur les fonds marins
summary: "Maquettes, scaphandres, exposition sur l'exploration sous-marine et activités pour enfants: préparez une visite familiale du musée de la Marine à Toulon."
slug: musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux
status: published
publishedAt: 2026-12-12T20:06:44+01:00
updatedAt: null
category: sorties
readingTime: 6
location:
  city: Toulon
  department: Var
  region: Provence-Alpes-Côte d’Azur
topic:
  key: sorties|toulon|musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux|2026
  keywords:
    - musée marine Toulon en famille
    - musée national de la Marine Toulon enfants
    - Plongée(s) dans l'inconnu Toulon
    - sortie famille Var
image:
  src: /images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux.webp
  alt: Porte historique de l’arsenal abritant l’entrée du musée national de la Marine à Toulon.
sources:
  - title: Musée national de la Marine - Présentation du site de Toulon
    url: https://www.musee-marine.fr/nos-musees/toulon
  - title: Musée national de la Marine - Exposition Plongée(s) dans l'inconnu
    url: https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html
  - title: Musée national de la Marine - Offre culturelle et visites familiales
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html
  - title: Musée national de la Marine - Vacances de Noël 2026 et animations
    url: https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html
  - title: Musée national de la Marine - Accès, horaires, tarifs et accessibilité
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html
  - title: Musée national de la Marine - Services
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html
affiliate:
  enabled: true
  type: travel
  destination: Toulon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/index.md
  targetSha: 0ceee5b4ed0877ac7c5fcdd3dd67f8fdd83cc8a0
  targetUrl: /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/
  decision: Choisir le bon jour et la bonne heure pour visiter le musée de la Marine à Toulon en famille pendant les vacances de Noël, sans arriver après la dernière admission ni pendant la fermeture annuelle.
  affiliationPotential: Conserver le lien Booking.com existant vers le Grand Hôtel Dauphiné à Toulon, identité confirmée au 10 rue Berthelot ; revérifier en phase 2 la suite pour quatre, le lit bébé et le dépôt de garantie avant de garder ces affirmations, sans annoncer de tarif ni de disponibilité non consultés.
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: needs_query_check
    basis: "Visibilité récente : 27 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-16
    peakEnd: 2026-12-18
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 27
    recentImpressions: 6
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - musée marine Toulon en famille
      - musée national de la Marine Toulon enfants
      - Plongée(s) dans l'inconnu Toulon
      - sortie famille Var
reviewAt: 2027-01-04
---

<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Porte_principale_Arsenal_Toulon_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Toulon, le musée national de la Marine occupe l'entrée historique de l'arsenal, tout près du port. Il raconte quatre siècles de vie maritime à travers des maquettes de navires, des tableaux et des objets liés aux marins et à la construction navale. En famille, on peut passer des grands vaisseaux de l'époque de Louis XIV aux sous-marins modernes, puis découvrir comment les humains ont appris à explorer les profondeurs de la Méditerranée.

**À noter avant de prévoir votre sortie: le jeudi 31 décembre 2026, le musée fermera dès 17 h, avec une dernière admission à 16 h. Il sera ensuite fermé du 4 janvier au 5 février 2027 inclus.**

## Des maquettes aux sous-marins: que regarder avec les enfants ?

<!-- article-image-body:01 -->

![Grande maquette d’un navire à voiles exposée dans une salle du musée national de la Marine à Toulon.](/images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux-body-01.webp)

<!-- /article-image-body:01 -->

Le fil conducteur des collections permanentes est l'histoire de Toulon comme grand port militaire. Les modèles réduits permettent de comparer la silhouette d'un navire à voiles à celle d'un bâtiment moderne, tandis que les objets et les peintures racontent la vie à bord et les métiers de l'arsenal.

Pour éviter de transformer la visite en inventaire, on peut suivre deux questions simples: comment faisait-on avancer et manœuvrer ces navires, et qu'est-ce qui a changé dans la vie des équipages ? Les plus jeunes s'attarderont volontiers sur les maquettes et les détails visuels; les plus grands pourront faire le lien entre inventions techniques et exploration maritime. Les [collections et œuvres présentées par le musée](https://www.musee-marine.fr/nos-musees/toulon) offrent matière à ces deux approches.

## Jusqu'au 27 juin 2027: une aventure dans les profondeurs de la Méditerranée

<!-- article-image-body:02 -->

![Maquette en coupe du bathyscaphe FNRS III présentée au musée de la Marine de Toulon.](/images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux-body-02.webp)

*Photo: [Gnrc](https://commons.wikimedia.org/wiki/File:FNRS_III_maquette_bathyscaphe_coupe.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

L'exposition temporaire **« Plongée(s) dans l'inconnu. L'aventure sous-marine en Méditerranée »**, présentée du **18 novembre 2026 au 27 juin 2027**, prolonge naturellement la découverte des navires. Elle explique comment les scaphandres, la plongée autonome puis les bathyscaphes et les robots ont progressivement permis de descendre plus loin sous la surface.

Le parcours mêle photographies, équipements, archives, objets et films. Les enfants peuvent notamment comparer un scaphandrier lourd, dépendant de son équipement, aux engins télécommandés utilisés pour observer les fonds marins. L'histoire est liée à la région, de Saint-Raphaël aux travaux de Cousteau, et ouvre sur des questions actuelles de recherche et de protection du patrimoine sous-marin.

Le **FNRS III**, bathyscaphe qui a atteint **4 050 mètres de profondeur en 1954**, est un repère particulièrement parlant. L'exposition évoque son histoire à travers des documents et une maquette. L'engin historique, installé dans les jardins de la Tour Royale à Toulon, fait l'objet d'un projet de restauration: **ne pas compter sur la visite de l'engin lui-même**.

L'exposition est **comprise dans le billet d'entrée ordinaire**. Un dépliant de visite gratuit aide à la parcourir sans médiateur. Le [dossier officiel de l'exposition](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html) présente les thèmes et les objets à découvrir.

## Quel parcours choisir selon l'âge des enfants ?

**Avec un tout-petit**, mieux vaut privilégier une découverte courte et visuelle. Le musée propose aussi, à certaines dates, une visite contée intitulée « Le voyage du petit mousse », conçue pour les **6 mois à 3 ans** et leurs accompagnateurs, d'une durée de **45 minutes**. Deux adultes au maximum peuvent accompagner chaque enfant. Cette visite est proposée pendant les vacances scolaires, selon le calendrier.

**De 3 à 12 ans**, l'atelier « Toutes voiles dehors ! » associe découverte des navires anciens et fabrication d'un bateau en papier. Il dure 1 h 30 et dépend de la programmation du musée.

**Dès 7 ans**, une visite guidée de l'exposition permet d'entrer davantage dans les inventions et les aventures sous-marines. Les séances annoncées pendant les vacances de Noël 2026 durent **une heure**. Ce format convient mieux aux enfants disposés à écouter un médiateur et à poser des questions.

Pour donner un exemple concret sans confondre programme saisonnier et offre permanente, le musée annonce **« Plongée dans les couleurs » le mercredi 30 décembre 2026 à 10 h 30**, un atelier d'**1 h 30 dès 4 ans**, avec dessin et découpage autour du monde sous-marin. Il coûte **15 € au plein tarif, 13 € au tarif réduit et 6 € pour les moins de 18 ans**, sur **réservation en ligne uniquement**. Le billet de l'atelier inclut aussi l'accès aux collections. Les visites guidées de l'exposition des vacances sont annoncées de **6 à 15 €** selon le tarif applicable. Ces créneaux peuvent être complets et ne préjugent pas de la programmation de 2027.

Les dimanches 20 et 27 décembre 2026 et 3 janvier 2027, des visites flash de 20 minutes dès 7 ans sont également annoncées à 10 h 30, 11 h 30 et 16 h 30, sans supplément au billet d'entrée.

Consulter l'[offre culturelle familiale](https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html) et l'[agenda officiel des vacances de Noël 2026](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html) avant de choisir une séance.

## Combien coûte la sortie ?

Pour une **visite libre des collections et de l'exposition**, les tarifs actuellement annoncés sont:

- **9 €** pour un adulte au tarif plein;
- **7 €** au tarif réduit, si les conditions sont remplies;
- **gratuit pour les moins de 26 ans**.

Une famille de deux adultes au plein tarif et de deux enfants de moins de 18 ans paie donc **18 € pour la visite libre**, hors activités payantes. Ce prix n'est pas celui d'une visite guidée ou d'un atelier, qui disposent de leur propre billetterie. Le musée ne propose pas de gratuité générale le premier dimanche du mois. Les billets peuvent être achetés sur place ou réservés en ligne.

Le musée est aussi accessible avec le Pass Patrimoine. Pour les familles qui reviennent plusieurs fois dans l'année, l'abonnement « Visa pour la mer », à partir de 34 € par an, donne un accès illimité aux sites du musée national de la Marine; il ne se justifie pas pour une seule visite. La [billetterie et les tarifs officiels](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) permettent de contrôler les conditions des réductions et des activités avant tout achat.

## Attention aux fermetures de fin d'année et de janvier 2027

Le jeudi 31 décembre 2026, fermeture anticipée à 17 h: arrivez au plus tard à 16 h pour la dernière admission, et non à 17 h 15 comme les jours ordinaires. Le musée annonce une **fermeture annuelle du 4 janvier au 5 février 2027 inclus**. L'exposition reste programmée jusqu'au 27 juin, mais **il ne sera pas possible de la visiter pendant cette interruption**. Le musée est également fermé les **25 décembre, 1er janvier et 1er mai**, ainsi que le mardi en dehors de la période estivale.

En dehors de ces fermetures, les horaires de **septembre à juin** sont de **10 h à 18 h**, tous les jours **sauf le mardi**. Le dernier accès se fait **45 minutes avant la fermeture**. Vérifier tout changement exceptionnel avant de partir, notamment si l'on prépare un séjour pendant les vacances d'hiver.

## Accès et services avec des enfants

Le musée se trouve **place Monsenergue, quai de Norfolk, 83000 Toulon**, près du port. Depuis la gare SNCF, compter environ **10 minutes à pied**. Les bus 6, 15, 23, 40 et U desservent l'arrêt **Préfecture maritime**; en voiture, le parking souterrain payant de la **place d'Armes** se situe à environ **150 mètres**.

Le bâtiment dispose d'un **ascenseur utilisable avec l'aide du personnel**, de toilettes avec **table à langer sur demande**, d'une **consigne gratuite pour les sacs à dos** et du **prêt gratuit de porte-bébés et de poussettes** à l'accueil. Un audioguide peut être loué en supplément pour 2 €. Il est donc possible d'organiser la visite avec de jeunes enfants, tout en vérifiant les besoins d'accessibilité particuliers.

Ces informations figurent dans les pages officielles consacrées aux [horaires et à l'accès](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) et aux [services du musée](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html). Pour une activité encadrée ou un besoin particulier, contacter l'accueil au **04 22 42 02 01**.

## Prolonger la découverte du port sur un week-end

Pour enchaîner le musée, une promenade sur le port et une autre sortie sans reprendre la voiture, le centre-ville constitue une base pratique. Le [Grand Hôtel Dauphiné à Toulon](https://www.booking.com/hotel/fr/grandhoteldauphine.fr.html), rue Berthelot, propose notamment une suite pour quatre personnes avec un grand lit et un canapé-lit. Si vous voyagez avec un bébé, demandez un lit bébé lors de la réservation et confirmez ses conditions. Un dépôt de garantie de 100 € par carte bancaire peut aussi être demandé à l'arrivée. Vérifiez le tarif, la capacité et ces conditions pour votre famille aux dates choisies.

Retrouvez d'autres idées de sorties dans notre guide [Toulon en famille](https://www.fam-space.fr/destinations/provence-alpes-cote-d-azur/var/toulon/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/index.md

---
title: "Musée de la Marine à Toulon en famille: navires, plongée et jeux"
subtitle: Que découvrir avec les enfants, de l'histoire de l'arsenal à l'exposition sur les fonds marins
summary: "Maquettes, scaphandres, exposition sur l'exploration sous-marine et activités pour enfants: préparez une visite familiale du musée de la Marine à Toulon."
slug: musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux
status: published
publishedAt: 2026-12-12T20:06:44+01:00
updatedAt: null
category: sorties
readingTime: 6
location:
  city: Toulon
  department: Var
  region: Provence-Alpes-Côte d’Azur
topic:
  key: sorties|toulon|musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux|2026
  keywords:
    - musée marine Toulon en famille
    - musée national de la Marine Toulon enfants
    - Plongée(s) dans l'inconnu Toulon
    - sortie famille Var
image:
  src: "/images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux.webp"
  alt: "Porte historique de l’arsenal abritant l’entrée du musée national de la Marine à Toulon."
sources:
  - title: Musée national de la Marine - Présentation du site de Toulon
    url: https://www.musee-marine.fr/nos-musees/toulon
  - title: Musée national de la Marine - Exposition Plongée(s) dans l'inconnu
    url: https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html
  - title: Musée national de la Marine - Offre culturelle et visites familiales
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html
  - title: Musée national de la Marine - Vacances de Noël 2026 et animations
    url: https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html
  - title: Musée national de la Marine - Accès, horaires, tarifs et accessibilité
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html
  - title: Musée national de la Marine - Services
    url: https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html
affiliate:
  enabled: true
  type: travel
  destination: Toulon
---
<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Porte_principale_Arsenal_Toulon_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Toulon, le musée national de la Marine occupe l'entrée historique de l'arsenal, tout près du port. Il raconte quatre siècles de vie maritime à travers des maquettes de navires, des tableaux et des objets liés aux marins et à la construction navale. En famille, on peut passer des grands vaisseaux de l'époque de Louis XIV aux sous-marins modernes, puis découvrir comment les humains ont appris à explorer les profondeurs de la Méditerranée.

**À noter avant de prévoir votre sortie: le musée sera fermé du 4 janvier au 5 février 2027 inclus.**

## Des maquettes aux sous-marins: que regarder avec les enfants ?

<!-- article-image-body:01 -->

![Grande maquette d’un navire à voiles exposée dans une salle du musée national de la Marine à Toulon.](/images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux-body-01.webp)

<!-- /article-image-body:01 -->

Le fil conducteur des collections permanentes est l'histoire de Toulon comme grand port militaire. Les modèles réduits permettent de comparer la silhouette d'un navire à voiles à celle d'un bâtiment moderne, tandis que les objets et les peintures racontent la vie à bord et les métiers de l'arsenal.

Pour éviter de transformer la visite en inventaire, on peut suivre deux questions simples: comment faisait-on avancer et manœuvrer ces navires, et qu'est-ce qui a changé dans la vie des équipages ? Les plus jeunes s'attarderont volontiers sur les maquettes et les détails visuels; les plus grands pourront faire le lien entre inventions techniques et exploration maritime. Les [collections et œuvres présentées par le musée](https://www.musee-marine.fr/nos-musees/toulon) offrent matière à ces deux approches.

## Jusqu'au 27 juin 2027: une aventure dans les profondeurs de la Méditerranée

<!-- article-image-body:02 -->

![Maquette en coupe du bathyscaphe FNRS III présentée au musée de la Marine de Toulon.](/images/articles/2026/12/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux-body-02.webp)

*Photo: [Gnrc](https://commons.wikimedia.org/wiki/File:FNRS_III_maquette_bathyscaphe_coupe.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

L'exposition temporaire **« Plongée(s) dans l'inconnu. L'aventure sous-marine en Méditerranée »**, présentée du **18 novembre 2026 au 27 juin 2027**, prolonge naturellement la découverte des navires. Elle explique comment les scaphandres, la plongée autonome puis les bathyscaphes et les robots ont progressivement permis de descendre plus loin sous la surface.

Le parcours mêle photographies, équipements, archives, objets et films. Les enfants peuvent notamment comparer un scaphandrier lourd, dépendant de son équipement, aux engins télécommandés utilisés pour observer les fonds marins. L'histoire est liée à la région, de Saint-Raphaël aux travaux de Cousteau, et ouvre sur des questions actuelles de recherche et de protection du patrimoine sous-marin.

Le **FNRS III**, bathyscaphe qui a atteint **4 050 mètres de profondeur en 1954**, est un repère particulièrement parlant. L'exposition évoque son histoire à travers des documents et une maquette. L'engin historique, installé dans les jardins de la Tour Royale à Toulon, fait l'objet d'un projet de restauration: **ne pas compter sur la visite de l'engin lui-même**.

L'exposition est **comprise dans le billet d'entrée ordinaire**. Un dépliant de visite gratuit aide à la parcourir sans médiateur. Le [dossier officiel de l'exposition](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-expositions/plongees-dans-linconnu-laventure-sous-marine-en-mediterranee.html) présente les thèmes et les objets à découvrir.

## Quel parcours choisir selon l'âge des enfants ?

**Avec un tout-petit**, mieux vaut privilégier une découverte courte et visuelle. Le musée propose aussi, à certaines dates, une visite contée intitulée « Le voyage du petit mousse », conçue pour les **6 mois à 3 ans** et leurs accompagnateurs, d'une durée de **45 minutes**. Deux adultes au maximum peuvent accompagner chaque enfant. Cette visite est proposée pendant les vacances scolaires, selon le calendrier.

**De 3 à 12 ans**, l'atelier « Toutes voiles dehors ! » associe découverte des navires anciens et fabrication d'un bateau en papier. Il dure 1 h 30 et dépend de la programmation du musée.

**Dès 7 ans**, une visite guidée de l'exposition permet d'entrer davantage dans les inventions et les aventures sous-marines. Les séances annoncées pendant les vacances de Noël 2026 durent **une heure**. Ce format convient mieux aux enfants disposés à écouter un médiateur et à poser des questions.

Pour donner un exemple concret sans confondre programme saisonnier et offre permanente, le musée annonce **« Plongée dans les couleurs » le mercredi 30 décembre 2026 à 10 h 30**, un atelier d'**1 h 30 dès 4 ans**, avec dessin et découpage autour du monde sous-marin. Il coûte **15 € au plein tarif, 13 € au tarif réduit et 6 € pour les moins de 18 ans**, sur **réservation en ligne uniquement**. Le billet de l'atelier inclut aussi l'accès aux collections. Les visites guidées de l'exposition des vacances sont annoncées de **6 à 15 €** selon le tarif applicable. Ces créneaux peuvent être complets et ne préjugent pas de la programmation de 2027.

Les dimanches 20 et 27 décembre 2026 et 3 janvier 2027, des visites flash de 20 minutes dès 7 ans sont également annoncées à 10 h 30, 11 h 30 et 16 h 30, sans supplément au billet d'entrée.

Consulter l'[offre culturelle familiale](https://www.musee-marine.fr/nos-musees/toulon/visiter/offre-culturelle.html) et l'[agenda officiel des vacances de Noël 2026](https://www.musee-marine.fr/nos-musees/toulon/expositions-et-evenements/les-evenements/vacances-de-noel-2026-au-musee-national-de-la-marine-a-toulon-nouvelle-exposition-temporaire-et-animations-pour-toute-la-famille.html) avant de choisir une séance.

## Combien coûte la sortie ?

Pour une **visite libre des collections et de l'exposition**, les tarifs actuellement annoncés sont:

- **9 €** pour un adulte au tarif plein;
- **7 €** au tarif réduit, si les conditions sont remplies;
- **gratuit pour les moins de 26 ans**.

Une famille de deux adultes au plein tarif et de deux enfants de moins de 18 ans paie donc **18 € pour la visite libre**, hors activités payantes. Ce prix n'est pas celui d'une visite guidée ou d'un atelier, qui disposent de leur propre billetterie. Le musée ne propose pas de gratuité générale le premier dimanche du mois. Les billets peuvent être achetés sur place ou réservés en ligne.

La [billetterie et les tarifs officiels](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) permettent de contrôler les conditions des réductions et des activités avant tout achat.

## Attention à la fermeture de janvier et février 2027

Le musée annonce une **fermeture annuelle du 4 janvier au 5 février 2027 inclus**. L'exposition reste programmée jusqu'au 27 juin, mais **il ne sera pas possible de la visiter pendant cette interruption**. Le musée est également fermé les **25 décembre, 1er janvier et 1er mai**, ainsi que le mardi en dehors de la période estivale.

En dehors de ces fermetures, les horaires de **septembre à juin** sont de **10 h à 18 h**, tous les jours **sauf le mardi**. Le dernier accès se fait **45 minutes avant la fermeture**. Vérifier tout changement exceptionnel avant de partir, notamment si l'on prépare un séjour pendant les vacances d'hiver.

## Accès et services avec des enfants

Le musée se trouve **place Monsenergue, quai de Norfolk, 83000 Toulon**, près du port. Depuis la gare SNCF, compter environ **10 minutes à pied**. Plusieurs lignes de bus desservent l'arrêt **Préfecture maritime**; en voiture, le parking souterrain payant de la **place d'Armes** se situe à environ **150 mètres**.

Le bâtiment dispose d'un **ascenseur utilisable avec l'aide du personnel**, de toilettes avec **table à langer sur demande** et d'une **consigne gratuite pour les sacs à dos**. Il est donc possible d'organiser la visite avec de jeunes enfants, tout en vérifiant les besoins d'accessibilité particuliers.

Ces informations figurent dans les pages officielles consacrées aux [horaires et à l'accès](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/acces-horaires-tarifs.html) et aux [services du musée](https://www.musee-marine.fr/nos-musees/toulon/visiter/informations-pratiques/services.html). Pour une activité encadrée ou un besoin particulier, contacter l'accueil au **04 22 42 02 01**.

## Prolonger la découverte du port sur un week-end

Pour enchaîner le musée, une promenade sur le port et une autre sortie sans reprendre la voiture, le centre-ville constitue une base pratique. Le [Grand Hôtel Dauphiné à Toulon](https://www.booking.com/hotel/fr/grandhoteldauphine.fr.html), rue Berthelot, propose notamment une suite pour quatre personnes avec un grand lit et un canapé-lit. Un lit bébé gratuit est annoncé sur demande pour les moins de 3 ans, selon disponibilité. L'établissement annonce également un dépôt de garantie remboursable de 100 € par carte bancaire. Vérifiez le tarif et la capacité correspondant à votre famille aux dates choisies.

Retrouvez d'autres idées de sorties dans notre guide [Toulon en famille](https://www.fam-space.fr/destinations/provence-alpes-cote-d-azur/var/toulon/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/chambre-d-enfant-a-petit-budget-dans-le-var-ou-acheter-des-meubles-d-occasion/ | Chambre d'enfant à petit budget dans le Var: où acheter des meubles d'occasion? | maison | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/mont-faron-en-famille-telepherique-parc-animalier-et-conseils-2026/ | Mont Faron en famille: téléphérique, parc animalier et conseils 2026 | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/ | Gare de Toulon avec des enfants: bagages, parking et correspondances | vie-pratique | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/braderie-ete-toulon-2026-famille/ | Braderie d’été de Toulon 2026 en famille: animations gratuites et accès au centre-ville | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/musee-des-beaux-arts-de-draguignan-en-famille-gratuites-et-ateliers/ | Musée des Beaux-Arts de Draguignan en famille: gratuités et ateliers | bons-plans | Draguignan, Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-var-ou-aller-avec-son-enfant/ | Lieux d'accueil enfants-parents dans le Var: où aller avec son enfant ? | parentalite | Var, Provence-Alpes-Côte d’Azur
- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/voyages/domaine-du-rayol-en-famille-le-jardin-des-mediterranees-vaut-il-le-detour-toute-l-annee/ | Domaine du Rayol en famille: le Jardin des Méditerranées vaut-il le détour toute l'année ? | voyages | Rayol-Canadel-sur-Mer, Var, Provence-Alpes-Côte d’Azur
- /articles/cuisine/huile-d-olive-dans-le-var-en-famille-trois-adresses-et-des-idees-pour-cuisiner/ | Huile d’olive dans le Var en famille: trois adresses et des idées pour cuisiner | cuisine | Var, Provence-Alpes-Côte d’Azur
- /articles/activites/ecopark-la-castille-avec-des-enfants-quel-parcours-choisir-selon-leur-taille/ | Ecopark La Castille avec des enfants: quel parcours choisir selon leur taille? | activites | Solliès-Ville, Var, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-de-la-chataigne-a-collobrieres-quel-dimanche-choisir-avec-des-enfants/ | Fête de la Châtaigne à Collobrières: quel dimanche choisir avec des enfants? | evenements | Collobrières, Var, Provence-Alpes-Côte d’Azur
- /articles/voyages/gorges-du-verdon-avec-des-enfants-dormir-a-aiguines-ou-pres-du-lac-de-sainte-croix/ | Gorges du Verdon avec des enfants: dormir à Aiguines ou près du lac de Sainte-Croix? | voyages | Aiguines, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/porquerolles-en-famille-sans-exploser-le-budget-les-bons-choix-pour-une-journee-ou-un-week-end/ | Porquerolles en famille sans exploser le budget: les bons choix pour une journée ou un week-end | bons-plans | Hyères, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/zoo-de-mulhouse-en-famille-organiser-la-visite-selon-l-age-et-la-saison/ | Zoo de Mulhouse en famille: organiser la visite selon l'âge et la saison | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/sorties/palais-des-beaux-arts-de-lille-en-famille-le-musee-des-enfants-gratuit-puis-les-collections-pendant-les-travaux/ | Palais des Beaux-Arts de Lille en famille: le Musée des enfants gratuit, puis les collections pendant les travaux | sorties | Lille, Nord, Hauts-de-France
- /articles/sorties/bastia-en-famille-a-pied-du-vieux-port-a-la-citadelle-avec-ou-sans-guide/ | Bastia en famille à pied: du Vieux-Port à la citadelle, avec ou sans guide | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/chateau-de-beynac-en-famille-gratuit-avant-10-ans-mais-pas-sans-monter/ | Château de Beynac en famille: gratuit avant 10 ans, mais pas sans monter | sorties | Beynac-et-Cazenac, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/sorties/musee-des-confluences-en-famille-papillons-animaux-et-entree-gratuite-pour-les-enfants/ | Musée des Confluences en famille: papillons, animaux et entrée gratuite pour les enfants | sorties | Lyon, Rhône, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-11-30T17:33:30.388Z
- refresh | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-11-16T04:35:04.037Z
- opportunity | /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | 2026-10-31T10:28:17.432Z
- refresh | /articles/evenements/fete-de-la-chataigne-a-collobrieres-quel-dimanche-choisir-avec-des-enfants/ | 2026-10-08T10:21:36.677Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
