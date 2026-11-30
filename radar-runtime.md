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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

Sélectionne l'information au lieu de l'épuiser. Une information importante doit normalement apparaître une seule fois: l'introduction, les sections et la fin ne doivent pas redire la même chose. Une conclusion n'est pas obligatoire si elle ne fait que résumer. La structure doit découler du sujet et il n'existe aucun objectif de longueur; arrête-toi lorsque le sujet est traité complètement, sans remplissage.

Applique directement les règles partenaires ci-dessous.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue

Actualiser le guide Noël 2026 à Toulon grâce au programme municipal détaillé publié le 23 novembre, postérieur au dernier refresh du 16 novembre. Enrichir les choix familiaux sans créer un autre article.

## Pourquoi cette mission

Le snapshot affiche 47 impressions du 1er au 3 novembre contre 9 du 26 au 28 novembre, signal `uncertain`: aucune perte de classement démontrée. La justification est indépendante: l'article réduit encore les animations à des déambulations non datées et présente les food-trucks de Monsenergue comme hypothétiques. La Ville a maintenant publié des ateliers enfants, des spectacles gratuits, un itinéraire de fête et des offres de parking précis. Ces informations changent réellement le choix du jour et le budget.

## Décision du lecteur

Permettre à une famille de choisir **quand et où aller** selon l'âge des enfants, les activités gratuites ou payantes et le trajet entre les lieux, sans manquer les rendez-vous datés.

## Faits à traiter

- **Place d'Armes:** ateliers créatifs **gratuits** pour les **3-12 ans**, **14 h-18 h** les jours programmés, environ **15 à 25 minutes**, capacité d'environ **dix enfants par séance**. Vérifier la liste de dates dans le dossier municipal et les fiches de l'agenda (notamment 2, 9, 16, 21 à 23 et 26 à 30 décembre), sans promettre des ateliers chaque jour ni une place garantie. Conserver patinoire, gants, tarifs et manèges.
- **Halles, place Vincent-Raspail:** **son et lumière gratuit** du **11 au 24 décembre, de 18 h à 20 h**, environ **8 minutes toutes les 15 minutes**. **24 décembre à 15 h, Carré du Port:** arrivée du Père Noël par la mer suivie d'une parade; événement différent du chalet photo de la place de la Liberté. Privilégier ces repères majeurs plutôt qu'un inventaire de toutes les parades.
- **Place Monsenergue:** le dossier final confirme le **sapin de 13 mètres et huit food-trucks du 27 novembre au 3 janvier**; remplacer la réserve obsolète sur leur présence par une information datée, sans promettre que chaque commerce ouvre à tout moment.
- **Stationnement:** le magazine municipal annonce le stationnement gratuit **les dimanches 13 et 20 décembre de 9 h à 20 h** aux parkings **Liberté, Facultés, place d'Armes et Porte d'Italie**; **deux heures offertes le samedi** sur certains parkings et autres offres limitées selon le jour. Vérifier précisément le périmètre et les plages avant rédaction pour ne pas généraliser à tous les parkings.
- **Conserver** les dates du **27 novembre au 3 janvier**, horaires normaux et exceptions, tarifs crèche (**3 €/adulte, 1 €/6-12 ans, gratuit avant 6 ans**) et patinoire (**2,50 € / 30 min patins compris; gants obligatoires**), Père Noël place de la Liberté, toilettes et réserves bébé/poussette, photo et image body avec crédits, lien gare de Toulon, Mont Faron et hébergement Booking.com existant. Réévaluer le sous-titre et le résumé seulement s'ils gagnent en utilité. `eventEndsAt` doit rester au **3 janvier 2027**.

## Sources de départ

- https://toulon.fr/sites/default/files/2026-11/Dossier-Presse-No%C3%ABl.pdf (dossier officiel, dévoilé le 23 novembre: calendrier, ateliers, Monsenergue, spectacle)
- https://toulon.fr/sites/default/files/2026-11/Magazine%20No%C3%ABl%202026%20Basse%20D%C3%A9finition.pdf (magazine municipal, programme et offres de parking)
- https://toulon.fr/agenda/atelier-creatif-realisation-de-gravure-sur-bois-et-sapin-de-noel (atelier du 9 décembre, gratuit)
- https://toulon.fr/agenda/son-et-lumiere-sur-les-halles (spectacle gratuit)
- https://toulon.fr/agenda/marche-de-noel (marché et horaires)
- https://toulon.fr/agenda/village-des-enfants-la-patinoire (tarifs et sécurité)

## Affiliation

Ne pas forcer de lien pour les attractions municipales: aucune offre de billetterie partenaire précise vérifiée. Conserver l'appartement familial Booking.com déjà présent; ne pas garantir la disposition des lits ni la disponibilité.

## Continuations internes

- Préserver les liens utiles vers la gare de Toulon pour l'arrivée en train et le Mont Faron pour prolonger le séjour; ne pas redévelopper leurs contenus.
- Intégrer le nouveau programme dans la page Noël existante, sans article séparé sur de petites animations gratuites.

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
