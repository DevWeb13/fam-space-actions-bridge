# Radar Fam Space - Phase 2/3

## Mission

Radar surveille en priorité les articles Fam Space qui gagnent rapidement des impressions Google puis les perdent quelques jours plus tard. Il cherche ensuite les autres articles existants à améliorer réellement. Seulement s'il ne trouve aucune amélioration utile, il recherche un événement exceptionnel avec un fort potentiel d'audience et, lorsque c'est naturel, d'affiliation. Publication reste indépendante. Radar ne modifie jamais ses rotations, ses fichiers de pilotage ni les planifications. Ne génère aucune image.

Le principe central est simple: **un refresh doit améliorer l'article sans supprimer une information encore vraie et utile au lecteur**. La longueur n'est jamais un objectif.

La phase et toute la plomberie Git sont préparées mécaniquement. Exécute uniquement la mission contenue dans ce fichier runtime.

# Radar - Phase 2/3

Tu es journaliste web et responsable du parcours lecteur. Le candidat validé de phase 1 est fourni intégralement plus bas. Pour un refresh, l'article source exact est fourni intégralement plus bas.

Un refresh utilise l'ancien article comme référence interne, mais le résultat doit se lire comme un article actuel et autonome. Toute information encore vraie et utile doit rester, notamment prix décisionnels, durées, réservation, âge/taille, accessibilité, accès, contraintes, services bébé/enfants, repas et autres détails pratiques; une information fausse, périmée ou réellement redondante peut être retirée.

Suis le diagnostic éditorial du brief:
- `rank_loss`: réponds mieux aux intentions réellement en recul;
- `coverage_loss`: améliore la couverture utile sans présenter cela comme une perte de ranking;
- `uncertain`: applique uniquement la raison éditoriale indépendante vérifiée;
- `needs_query_check`: les recherches Google n'ont pas été diagnostiquées; applique uniquement la lacune éditoriale indépendante vérifiée, sans présenter la baisse d'impressions comme une perte de classement;
- opportunity: construis l'article autour de la décision choisie en phase 1. Le titre, le sous-titre et le résumé de phase 1 sont des formulations de travail: réévalue-les à partir de l'article final au lieu de reprendre mécaniquement la formulation de la décision.

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Dans le frontmatter de l'article, `sources` est **une liste d'objets** avec `title` et `url` (et éventuellement `accessedAt` au format YYYY-MM-DD), jamais une liste d'URL seules. Ne pas confondre avec `radarReview.sources` de la phase 3, qui contient uniquement des URL. Aucun H1, tableau Markdown ou section Sources.

Sélectionne l'information au lieu de l'épuiser. Une information importante doit normalement apparaître une seule fois: l'introduction, les sections et la fin ne doivent pas redire la même chose. Une conclusion n'est pas obligatoire si elle ne fait que résumer. La structure doit découler du sujet et il n'existe aucun objectif de longueur; arrête-toi lorsque le sujet est traité complètement, sans remplissage.

Applique directement les règles partenaires ci-dessous.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses"
subtitle: Un séjour simple autour du marché du week-end, des produits du Tarn-et-Garonne et d'un hébergement adapté aux familles
summary: Un week-end gourmand à Moissac avec marché, Chasselas AOP, spécialités locales et hébergement avec cuisine pour une escapade en famille.
slug: week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses
status: published
publishedAt: 2026-08-21T15:09:08+02:00
updatedAt: 2026-09-14T12:20:09+02:00
category: cuisine
readingTime: 5
location:
  city: Moissac
  department: Tarn-et-Garonne
  region: Occitanie
topic:
  key: cuisine|moissac|week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses|2026
  keywords:
    - week-end gourmand Moissac famille
    - Chasselas de Moissac marché
image:
  src: /images/articles/2026/08/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses.webp
  alt: Des rangs de Chasselas cultivés à Cazes-Mondenard dans le Tarn-et-Garonne
affiliate:
  enabled: true
  type: travel
  destination: Moissac
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(08)/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/index.md
  targetSha: 75e1bc34a9569280f46c9249642866219825bc45
  targetUrl: /articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/
  decision: Construire un week-end à Moissac qui enchaîne marché, bonnes adresses et visite du cloître selon la saison et l'âge des enfants, sans arriver devant une porte fermée
  affiliationPotential: "Hébergement Booking.com existant à conserver et revérifier: Le T2 moderne des Palmiers au coeur de Moissac, 4 personnes avec cuisine"
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-16
    peakEnd: 2026-12-18
    recentStart: 2026-12-19
    recentEnd: 2026-12-21
    peakImpressions: 23
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - moissac
      - chocolatier moissac
      - moissac aujourd'hui
      - moissac centre ville
      - moissac magasin
---

## Mission retenue
Refresh du week-end gourmand à Moissac (marché samedi et dimanche, Chasselas AOP, Bistrot Gourmand, Grain Doré, appartement avec cuisine). Signal Search Console en chute rapide mais cause non établie; la lacune ci-dessous est indépendante et vérifiée sur les sources officielles.

## Pourquoi cette mission
L'article, publié en août et mis à jour en septembre, construit un programme de deux jours sans jamais mentionner la visite centrale de Moissac: le cloître et l'abbatiale Saint-Pierre, pourtant face au restaurant cité et à quelques minutes du marché. Une famille qui suit le programme actuel passe à côté, ou arrive sans connaître les horaires de saison, la gratuité pour les moins de 12 ans et la fermeture les 25 décembre et 1er janvier. C'est l'amélioration concrète du refresh, sans changer l'angle gourmand.

## Décision du lecteur
Savoir comment placer le cloître dans le week-end selon la saison (horaires d'hiver différents en semaine et le week-end), ce que paient réellement les enfants et les adolescents, et à quelle heure arriver pour la visite guidée, tout en gardant le marché comme fil conducteur.

## Faits à traiter
- Ajouter le cloître de Moissac au programme, vérifié le 24 décembre 2026 sur la fiche officielle des visites guidées (Montauban Tourisme, données 2026): plein tarif 7 €, tarif réduit 5 € dont les 12-17 ans, gratuit pour les moins de 12 ans; visite guidée quotidienne à 14 h 30, environ 1 h 15, supplément 2 €, gratuit pour les moins de 12 ans. Horaires: juin à septembre 9 h-19 h; avril, mai et octobre 9 h-12 h et 14 h-18 h; novembre à mars 13 h 30-17 h en semaine, 10 h-12 h et 13 h 30-17 h le week-end et pendant les vacances scolaires zone C; fermé les 1er janvier et 25 décembre. Adresse: 6 place Durand de Bredon. Revérifier ces horaires et tarifs sur la source officielle avant publication et ne pas les présenter comme valables pour 2027 sans confirmation.
- Préciser que l'abbatiale se visite librement, hors offices, et distinguer ce qui est gratuit de l'entrée payante du cloître, sans affirmer d'horaire d'église non confirmé par la source officielle consultée.
- Revérifier les deux adresses gourmandes sur leurs fiches officielles actuelles: adresse exacte du Bistrot Gourmand (l'article indique 8 place Roger Delthil, d'autres fiches indiquent 7), jours et services réellement ouverts le week-end, menu enfant; horaires du Grain Doré le samedi matin et le dimanche. Ne reprendre que ce que la source établit, sinon inviter à appeler aux numéros déjà présents.
- Préserver tout l'existant encore vrai: marché place des Récollets samedi et dimanche 7 h-13 h toute l'année, saison du Chasselas frais de septembre à décembre, spécialité au chocolat et Chasselas du Grain Doré en signalant la pointe d'Armagnac pour les enfants, pique-nique sur les bords du Tarn, conseils budget.
- Adapter le programme des deux jours en conséquence: marché le matin, cloître l'après-midi ou en fin de matinée le week-end d'hiver, sans allonger l'article par des sections génériques.

## Sources de départ
- Visites guidées du cloître de Moissac, fiche officielle horaires et tarifs: https://www.montauban-tourisme.com/en/stay/agenda/guided-tours-of-the-cloister-of-moissac-moissac-en-5023236/
- Abbaye de Moissac, site officiel: https://www.abbayemoissac.com/fr/accueil
- Tarn-et-Garonne Tourisme, manuel de vente 2026-2027 (tarifs cloître, durée 1 h-1 h 30): https://www.tourisme-tarnetgaronne.fr/app/uploads/2026/05/2026-2027-manuel-de-vente-tarngaronne.pdf
- Marché de Moissac, ville de Moissac: source déjà présente dans l'article, à revérifier.

## Affiliation
Conserver l'hébergement Booking.com existant, Le T2 moderne des Palmiers au coeur de Moissac: identité confirmée par la recherche web le 24 décembre 2026 (35 place des Palmiers, 4 personnes, 1 chambre, cuisine équipée, parking gratuit à proximité, arrivée à partir de 15 h, départ avant 11 h, pas d'ascenseur ni de climatisation annoncés). Ces horaires d'arrivée et de départ peuvent utilement cadrer le programme du dimanche. Tarifs, disponibilités et annulation à vérifier à la réservation, sans prix daté affirmé. Ne pas ajouter de lien de réservation officiel concurrent pour le cloître.

## Continuations internes
- Ne pas redévelopper les week-ends gourmands des autres villes déjà couverts; ce refresh reste centré sur Moissac.
- Si une page Fam Space traite déjà l'abbaye de Moissac en détail, la lier et raccourcir le passage au nécessaire; sinon, le passage cloître reste dans cet article.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(08)/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/index.md

---
title: "Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses"
subtitle: Un séjour simple autour du marché du week-end, des produits du Tarn-et-Garonne et d'un hébergement adapté aux familles
summary: Un week-end gourmand à Moissac avec marché, Chasselas AOP, spécialités locales et hébergement avec cuisine pour une escapade en famille.
slug: week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses
status: published
publishedAt: 2026-08-21T15:09:08+02:00
updatedAt: 2026-09-14T12:20:09+02:00
category: cuisine
readingTime: 5
location:
  city: Moissac
  department: Tarn-et-Garonne
  region: Occitanie
topic:
  key: cuisine|moissac|week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses|2026
  keywords:
    - week-end gourmand Moissac famille
    - Chasselas de Moissac marché
image:
  src: "/images/articles/2026/08/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses.webp"
  alt: "Des rangs de Chasselas cultivés à Cazes-Mondenard dans le Tarn-et-Garonne"
affiliate:
  enabled: true
  type: travel
  destination: Moissac
---
<!-- article-image-credit -->
*Photo: [JeniC82](https://commons.wikimedia.org/wiki/File:Tbord_7.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Moissac se prête bien à un week-end gourmand en famille: le marché revient chaque samedi et dimanche matin, plusieurs spécialités sont directement liées au territoire et le centre permet d'enchaîner achats, pause gourmande et promenade sans remplir la journée. L'idée la plus simple consiste à construire le séjour autour du marché, d'une ou deux bonnes adresses et d'un hébergement avec cuisine pour pouvoir aussi manger les produits achetés sur place.

## Commencer par le marché du samedi ou du dimanche

Le [marché de Moissac](https://www.moissac.fr/marche/) se tient place des Récollets le samedi et le dimanche matin, de 7h à 13h, toute l'année. L'accès au marché est gratuit.

Avec des enfants, arriver en début de matinée évite de transformer la sortie en longue déambulation. On peut y acheter de quoi composer un pique-nique, prévoir un repas pour le soir ou choisir quelques fruits de saison.

Moissac et le Tarn-et-Garonne sont particulièrement associés aux productions fruitières. Le contenu des étals varie cependant selon la période: il vaut mieux construire le repas autour de ce qui est réellement disponible le week-end de votre visite plutôt que partir avec une liste trop rigide.

## Goûter le Chasselas de Moissac AOP au bon moment

Le [Chasselas de Moissac AOP](https://www.inao.gouv.fr/produit/chasselas-de-moissac-24381) est un raisin de table blanc produit dans le Tarn-et-Garonne et le Lot. L'INAO décrit des grains dorés, croquants et très sucrés, récoltés à maturité puis triés manuellement. Son aire de production couvre 76 communes et l'appellation d'origine remonte à 1971.

Pour organiser un week-end spécifiquement autour du raisin frais, visez plutôt la période allant de septembre à décembre. L'Office de tourisme de Moissac indique que le Chasselas frais se déguste sur cette période, tandis que Tarn-et-Garonne Tourisme situe les premières grappes autour de la mi-septembre. Une petite partie de la récolte est conservée jusqu'aux fêtes de fin d'année.

Si vous venez avant la pleine saison, ne faites donc pas du Chasselas frais la condition du séjour. Vous pouvez vous rabattre sur d'autres fruits du marché ou sur des spécialités qui utilisent le Chasselas toute l'année.

## Deux bonnes adresses faciles à intégrer avec des enfants

Le [Bistrot Gourmand](https://www.tourisme-tarnetgaronne.fr/restaurant/le-bistrot-gourmand/) se trouve au 8 place Roger Delthil, face au parvis de l'abbatiale Saint-Pierre. La fiche touristique 2026 mentionne une cuisine du Sud-Ouest à base de produits de saison, avec notamment foie gras de canard, Chasselas de Moissac et desserts aux fruits, ainsi qu'un menu enfant. Pour réserver ou vérifier le service du jour, vous pouvez appeler le [05 63 04 98 23](tel:+33563049823).

Pour une pause plus courte, [Cédric Moretto, Le Grain Doré](https://www.tourisme-moissac-terresdesconfluences.fr/fr/fiche/commerce-et-service/cedric-moretto-le-grain-dore-moissac_TFO5820343/) est installé au 6 rue du Marché. La spécialité maison associe chocolat noir, Chasselas et une pointe d'Armagnac. La boutique est annoncée ouverte du mardi au samedi de 8h à 12h30 et de 15h à 19h, puis le dimanche de 8h à 13h. Le contact est le [05 63 04 03 05](tel:+33563040305).

Pour limiter le budget, l'alternative la plus simple reste d'acheter au marché puis de pique-niquer. Tarn-et-Garonne Tourisme recommande notamment les bords du Tarn, entre le port et le kiosque de l'Uvarium, comme lieu de pause lors d'une journée à Moissac.

## Choisir un hébergement qui simplifie vraiment les repas

Pour ce type de séjour, une cuisine et un réfrigérateur ont plus de valeur qu'une longue liste d'équipements. Ils permettent de garder les achats du marché au frais, de préparer le petit-déjeuner à son rythme et de cuisiner un repas simple sans ressortir au restaurant avec les enfants.

Une option précise est [Le T2 moderne des Palmiers au coeur de Moissac](https://www.booking.com/hotel/fr/le-t2-moderne-des-palmiers-au-coeur-de-moissac.fr.html). L'appartement peut accueillir jusqu'à 4 personnes et dispose d'une cuisine équipée, d'un réfrigérateur, d'une chambre et d'un canapé-lit. L'Office de tourisme le situe au 35 place des Palmiers, à environ 100 m de l'abbatiale, des commerces et du marché, avec parking gratuit à proximité. Cette localisation permet de laisser la voiture et de faire l'essentiel du week-end à pied.

Avant de payer, comparez le coût total pour vos dates et vérifiez au minimum:

- la capacité réelle et la configuration des couchages;
- le réfrigérateur et les équipements de cuisine dont vous avez besoin;
- les conditions d'annulation et de prépaiement;
- les horaires d'arrivée et de départ;
- le stationnement si vous venez en voiture.

## Un programme simple sur deux jours

Le samedi matin, commencez par le marché de la place des Récollets. Achetez quelques produits pour le déjeuner ou le soir, puis gardez la fin de matinée pour une promenade dans le centre. Si vous avez réservé un appartement avec cuisine, déposez les produits frais avant de poursuivre.

À midi, choisissez entre un pique-nique sur les bords du Tarn et un déjeuner au Bistrot Gourmand. L'après-midi peut rester volontairement léger: promenade près du Tarn, pause dans le centre ou retour à l'hébergement si les enfants ont besoin de souffler. Une halte au Grain Doré peut remplacer un long goûter au restaurant.

Le dimanche matin, le marché revient de 7h à 13h. C'est pratique pour compléter les achats ou repartir avec quelques produits du Tarn-et-Garonne. Terminez par un déjeuner simple avant le trajet retour.

## Quel budget prévoir hors hébergement?

Le marché et la promenade sont gratuits. Le budget dépend donc surtout de ce que vous achetez et du choix entre pique-nique et restaurant. Pour garder les dépenses sous contrôle, fixez avant le départ un budget séparé pour les produits du marché et un autre pour un seul repas au restaurant. Cette organisation évite de cumuler achats gourmands, déjeuner, goûter et dîner payant le même jour.

Si votre objectif principal est le Chasselas frais, décalez plutôt le séjour à partir de septembre. Si votre priorité est simplement un week-end gourmand à Moissac, le marché, les pâtisseries et les autres produits locaux permettent de profiter de la ville toute l'année.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/week-end-gourmand-a-felletin-en-famille-marche-specialites-creusoises-et-bonnes-adresses/ | Week-end gourmand à Felletin en famille: marché, spécialités creusoises et bonnes adresses | cuisine | Felletin, Creuse, Nouvelle-Aquitaine
- /articles/cuisine/week-end-gourmand-a-nyons-en-famille-marche-olives-et-bonnes-adresses/ | Week-end gourmand à Nyons en famille: marché, olives et bonnes adresses | cuisine | Nyons, Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/week-end-gourmand-a-lille-en-famille-marche-gaufres-et-estaminet/ | Week-end gourmand à Lille en famille: marché, gaufres et estaminet | cuisine | Lille, Nord, Hauts-de-France
- /articles/evenements/noel-a-limoges-2026-en-famille-marche-animations-et-idees-pour-un-week-end/ | Noël à Limoges 2026 en famille: marché, animations et idées pour un week-end | evenements | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/cuisine/week-end-gourmand-a-poligny-en-famille-decouvrir-le-comte-sans-courir/ | Week-end gourmand à Poligny en famille: découvrir le Comté sans courir | cuisine | Poligny, Jura, Bourgogne-Franche-Comté
- /articles/voyages/week-end-a-saint-antonin-noble-val-en-famille-village-gorges-et-canoe/ | Week-end à Saint-Antonin-Noble-Val en famille: village, gorges et canoë | voyages | Saint-Antonin-Noble-Val, Tarn-et-Garonne, Occitanie
- /articles/cuisine/3-week-ends-gourmands-en-famille-a-decouvrir-en-france/ | 3 week-ends gourmands en famille à découvrir en France | cuisine
- /articles/cuisine/week-end-gourmand-a-charleville-mezieres-5-specialites-ardennaises-a-decouvrir-en-famille/ | Week-end gourmand à Charleville-Mézières: 5 spécialités ardennaises à découvrir en famille | cuisine | Charleville-Mézières, Ardennes, Grand Est
- /articles/cuisine/week-end-gourmand-a-moissac-en-famille-marche-chasselas-et-bonnes-adresses/ | Week-end gourmand à Moissac en famille: marché, Chasselas et bonnes adresses | cuisine | Moissac, Tarn-et-Garonne, Occitanie
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/sorties/musee-des-jouets-de-montauban-en-famille-que-voir-que-faire-et-a-quel-prix/ | Musée des Jouets de Montauban en famille: que voir, que faire et à quel prix ? | sorties | Montauban, Tarn-et-Garonne, Occitanie
- /articles/bons-plans/musee-fermat-en-famille-jeux-tarifs-et-visite-avec-des-enfants/ | Musée Fermat en famille: jeux, tarifs et visite avec des enfants | bons-plans | Beaumont-de-Lomagne, Tarn-et-Garonne, Occitanie
- /articles/parentalite/aide-a-domicile-caf-en-tarn-et-garonne-quand-un-parent-peut-demander-du-renfort/ | Aide à domicile Caf en Tarn-et-Garonne: quand un parent peut demander du renfort? | parentalite | Montauban, Tarn-et-Garonne, Occitanie
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/cuisine/croustade-gasconne-aux-pommes-une-recette-familiale-sans-alcool/ | Croustade gasconne aux pommes: une recette familiale sans alcool | cuisine | Gers, Occitanie
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
