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
title: À Lyon, découvrir l’impression sur soie en famille chez Brochier
subtitle: Rue Romarin, les artisans montrent comment les couleurs deviennent des motifs
summary: À Lyon, découvrez les gestes des soyeux chez Brochier et choisissez entre accès libre, visite guidée, peinture sur soie et impression au cadre selon l'âge et le budget.
slug: a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier
status: published
publishedAt: 2026-11-27T21:33:58+01:00
updatedAt: null
category: activites
readingTime: 5
publicationOrigin: region
location:
  city: Lyon
  department: Rhône
  region: Auvergne-Rhône-Alpes
topic:
  key: activites|lyon|a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier|2026
  keywords:
    - atelier Brochier Lyon en famille
    - impression sur soie
    - visite artisanat Lyon
image:
  src: /images/articles/2026/11/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier.webp
  alt: Rue Romarin à Lyon, au croisement de la rue Désirée
sources:
  - title: "Brochier Soieries: présentation de l’atelier et des formules"
    url: https://www.brochiersoieries.com/atelier/
  - title: "Brochier Soieries: histoire et technique de l’impression au cadre"
    url: https://www.brochiersoieries.com/atelier/histoire-et-technique-impression-au-cadre/
  - title: "Brochier Soieries: mise en couleur de la panne de velours"
    url: https://www.brochiersoieries.com/atelier/histoire-et-technique-la-panne-de-velours/
  - title: "Office du tourisme de Lyon: atelier d’impression Brochier Soieries"
    url: https://www.visiterlyon.com/sortir/culture-et-loisirs/activites-loisirs-et-bien-etre/visites-et-decouvertes/atelier-d-impression-brochier-soieries
  - title: "Brochier Soieries: visite guidée de l’atelier d’impression"
    url: https://visites.brochiersoieries.com/produit/visite-guidee-de-latelier-dimpression-brochier-soieries/
  - title: "Brochier Soieries: initiation à l’impression au cadre"
    url: https://visites.brochiersoieries.com/produit/initiation-a-limpression-au-cadre-a-la-lyonnaise/
  - title: "Brochier Soieries: horaires et accès à l’atelier"
    url: https://visites.brochiersoieries.com/atelier-d-impression-brochier-soieries/
  - title: "Office du tourisme de Lyon: musée Soieries Brochier au Grand Hôtel-Dieu"
    url: https://www.visiterlyon.com/sortir/culture-et-loisirs/culture-et-musees/visites-et-ateliers/brochier-soieries-130-ans-de-soie-d-or-et-d-argent
  - title: "Brochier Soieries: présentation de la peinture sur soie"
    url: https://www.brochiersoieries.com/atelier-peinture-soie-lyon-brochier/
  - title: "Brochier Soieries: initiation au peint-main"
    url: https://visites.brochiersoieries.com/produit/atelier-de-soierie-initiation-au-peint-main-sur-soie-lyon/
  - title: "Brochier Soieries: horaires des boutiques"
    url: https://www.brochiersoieries.com/nos-boutiques/
affiliate:
  enabled: true
  type: travel
  destination: Lyon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(11)/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/index.md
  targetSha: 031a996ef708233c0cf314cad50e8f893b6ba637
  targetUrl: /articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/
  decision: Aider une famille à choisir à Lyon entre découverte libre, visite guidée avec enfants dès 10 ans, peinture sur soie dès 8 ans selon Brochier mais à partir de 10 ans via l'offre partenaire consultée, ou impression au cadre dès 15 ans, en comprenant les différences de prix, de réalisation et d'accès.
  affiliationPotential: "Deux offres précises GetYourGuide existent chez Brochier Soieries: visite guidée du 33 rue Romarin (https://www.getyourguide.com/fr-fr/lyon-l295/lyon-visite-guidee-du-dernier-atelier-lyonnais-d-impression-sur-soie-t1083852/ ; 50 min, interdite aux moins de 10 ans) et atelier pour créer un carré de soie peint à la main (https://www.getyourguide.com/fr-fr/lyon-l295/lyon-creez-votre-propre-foulard-en-soie-t671348/ ; 2 h, à partir de 160 EUR, produit identique au peint-main officiel). Attention: cette seconde fiche annonce dès 8 ans dans la description MAIS exclut formellement les moins de 10 ans dans les conditions; avertir et vérifier avant achat, ne jamais promettre l'accès aux 8-9 ans via ce partenaire. L'initiation à l'impression au cadre dès 15 ans est distincte (250 EUR, maximum 3 participants), sans offre partenaire équivalente identifiée. Conserver l'hébergement Booking.com déjà cité: Central & Atypique T3 Parking privé Opera/Terreaux, 24 rue Pizay, https://www.booking.com/hotel/fr/central-atypique-t3-parking-prive-opera-terreaux.fr.html : même appartement retrouvé par repli web, 2 chambres dont mezzanine basse d'environ 1,60 m, cuisine, stationnement annoncé. Vérifier la répartition des couchages, l'accessibilité de la mezzanine, le parking, la capacité autorisée et toutes conditions de séjour aux dates choisies; disponibilité, tarif total, caution potentielle et annulation non vérifiés en temps réel. Ne pas ajouter de lien de réservation officiel concurrent si une offre partenaire pertinente existe."
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: needs_query_check
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-03
    peakEnd: 2026-12-05
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 22
    recentImpressions: 3
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - atelier Brochier Lyon en famille
      - impression sur soie
      - visite artisanat Lyon
reviewAt: 2027-01-03
---

<!-- article-image-credit -->
*Photo: [Corentin Eustacchi](https://commons.wikimedia.org/wiki/File:Rue_Romarin_(Lyon,_2026).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au 33 rue Romarin, dans le centre de Lyon, l’atelier Brochier imprime et peint des étoffes sous les yeux des visiteurs. Sur les longues tables, un dessin se construit couleur après couleur. Pour les enfants curieux de comprendre comment un motif apparaît sur un foulard, ce lieu de production en activité donne à voir des gestes précis et des outils étonnants. La découverte libre est gratuite; une visite guidée permet d’en suivre les explications.

## Un dessin, plusieurs passages de couleur

<!-- article-image-body:01 -->

![Cadre de sérigraphie, raclette et charnières de maintien](/images/articles/2026/11/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier-body-01.webp)

*Photo: [Squeegee](https://commons.wikimedia.org/wiki/File:Screen_Stretch_screen_and_squeegee_and_hinge_clamps.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le cadre d’impression fonctionne comme un pochoir très fin. Une toile tendue dans un châssis laisse passer la couleur à certains endroits et la bloque ailleurs. L’artisan fait glisser une racle sur cette surface pour déposer la pâte colorée sur la soie.

Chaque couleur possède son cadre. Leur placement précis permet de réunir les différentes parties du dessin. Une seule couleur ne révèle qu’une partie du motif; les passages suivants le complètent.

Après l’impression, le tissu sèche, puis la vapeur fixe les colorants sur les fibres. Viennent ensuite le lavage et le contrôle de qualité.

L’impression à la planche utilise un autre outil: un bloc de bois gravé, appliqué comme un tampon. Brochier conserve des planches anciennes et les emploie encore pour certaines créations.

À l’étage, le geste change avec la peinture sur panne de velours. Les motifs existent déjà en relief dans le tissu et sont colorés au pinceau. Les colorants, très liquides, se diffusent facilement: leur dosage demande une grande précision.

Avec les enfants, quelques pistes suffisent pour accompagner l’observation:

- Repérer où un motif recommence sur la longueur du tissu.
- Suivre ce qu’une nouvelle couleur ajoute au dessin.
- Comparer les empreintes obtenues par impression et les nuances créées au pinceau.

## Découverte libre ou visite guidée?

**L’accès libre permet un passage spontané, sans réservation.** L’office du tourisme de Lyon confirme sa gratuité et la possibilité d’observer les imprimeurs sur leur site de production. Les gestes visibles dépendent du travail en cours.

**La visite guidée aide à comprendre l’ensemble des opérations.** Les imprimeurs expliquent la préparation des étoffes et des couleurs, les techniques d’impression, le séchage et la fixation. Une démonstration de peinture sur velours est également annoncée à l’étage.

Brochier indique une durée d’une heure et affiche, sur sa billetterie, 12 € par adulte et 8 € pour les moins de 15 ans. Ces tarifs constituent un repère et ne garantissent pas le prix proposé par un autre vendeur.

Pour choisir une séance, vous pouvez [consulter les disponibilités de la visite guidée Brochier sur GetYourGuide](https://www.getyourguide.com/fr-fr/lyon-l295/lyon-guided-visit-of-the-last-silk-printing-workshop-in-lyon-t1083852/). **Cette offre s’adresse aux participants à partir de 10 ans** et annonce 50 minutes, avec des séances en français ou en anglais. Prévoyez environ une heure sur place et sélectionnez la langue souhaitée avant de vérifier le prix total et les conditions de réservation.

La limite d’âge indiquée concerne cette offre guidée. Pour une visite avec un enfant plus jeune, demandez directement à l’atelier quelle formule convient.

## Peindre son carré de soie dès 8 ans

Pour créer un foulard sans manipuler les cadres, Brochier propose une initiation à la peinture sur soie avec Philippine. Pendant **2 heures**, les participants choisissent leurs motifs et appliquent les couleurs au pinceau. Le matériel est fourni; la maison fixe les couleurs, confectionne le carré et l'expédie ensuite à domicile.

La maison annonce cette activité **dès 8 ans, à partir de 160 € par personne**, avec un minimum de deux participants selon sa présentation. Comptez donc au moins 320 € pour deux personnes au tarif de départ.

Vous pouvez [consulter l'atelier de peinture sur soie sur GetYourGuide](https://www.getyourguide.com/fr-fr/lyon-l295/lyon-creez-votre-propre-foulard-en-soie-t671348/). Attention: la description évoque les enfants dès 8 ans, mais les conditions excluent les moins de 10 ans. Pour un enfant de 8 ou 9 ans, contactez Brochier avant tout achat afin de confirmer une formule adaptée. Vérifiez le prix et les places pour votre groupe.

## Imprimer son propre carré de soie dès 15 ans

La visite guidée est une découverte des savoir-faire, sans réalisation personnelle d’un foulard.

Pour manipuler les cadres et imprimer ses couleurs, Brochier propose une **initiation distincte de deux heures, à partir de 15 ans**, au tarif annoncé de 250 € par personne. Le carré de soie est ensuite fixé, confectionné et envoyé par courrier.

Les pages officielles divergent sur l’effectif: la présentation générale mentionne une initiation à partir de trois personnes, tandis que la fiche de réservation indique trois participants maximum. Faites confirmer les conditions de participation avant d’organiser cette séance en famille.

## Préparer sa venue rue Romarin

L’entrée de l’atelier se trouve **au 33 rue Romarin, dans le 1er arrondissement, par la cour**. Brochier indique environ deux minutes de marche depuis Croix-Paquet, sur la ligne C du métro, ou cinq minutes depuis Hôtel de Ville - Louis Pradel, sur la ligne A.

Selon les horaires publiés par l’atelier, l’accès libre et la boutique ouvrent:

- Le lundi et le vendredi, de 9 h 30 à 13 h et de 14 h à 18 h.
- Du mardi au jeudi, de 9 h 30 à 13 h et de 14 h à 18 h 30.
- Le samedi, de 9 h à 13 h et de 14 h à 18 h.

L’atelier est fermé le dimanche. Ces horaires ne correspondent pas aux départs des visites guidées. Pour les fêtes de fin d'année 2026, la [page des horaires de l'atelier](https://visites.brochiersoieries.com/atelier-d-impression-brochier-soieries/) annonce une fermeture le 24 décembre à 13 h et le 25 décembre. La [page des boutiques](https://www.brochiersoieries.com/nos-boutiques/) indique aussi le 26 décembre et les 1er et 2 janvier 2027 pour la boutique de l'atelier. Confirmez l'ouverture et les démonstrations avant de partir au **04 72 07 97 83**.

La démonstration de peinture se déroule à l’étage. Si un membre de la famille a besoin d’un accès sans escalier, faites préciser les espaces accessibles avant de réserver.

Attention enfin à l’adresse: le [musée Soieries Brochier au Grand Hôtel-Dieu](https://www.visiterlyon.com/sortir/culture-et-loisirs/culture-et-musees/visites-et-ateliers/brochier-soieries-130-ans-de-soie-d-or-et-d-argent), au 18 quai Jules Courmont, est un autre lieu. Pour découvrir les imprimeurs au travail, rendez-vous rue Romarin.

## Prolonger la sortie par un week-end à Lyon

Pour séjourner près de l’atelier, l’[appartement Central & Atypique T3 Parking privé Opéra/Terreaux sur Booking.com](https://www.booking.com/hotel/fr/central-atypique-t3-parking-prive-opera-terreaux.fr.html), au 24 rue Pizay, présente deux chambres et une cuisine. Un point à examiner avec des enfants: l’annonce décrit une mezzanine de 1,60 m de hauteur. La fiche retrouvée annonce un logement pour cinq personnes, avec deux lits doubles et un lit simple, une baignoire, un lave-linge et un parking gratuit à proximité. Un lit bébé gratuit sur demande est annoncé pour les 0-3 ans, sans lit d'appoint; des frais pouvant atteindre 300 € en cas de dommages sont mentionnés. Vérifiez la sécurité de la mezzanine, la disposition des couchages, la disponibilité du lit bébé, les conditions de stationnement, le tarif total et les conditions d'annulation aux dates choisies.

Pour compléter le séjour, retrouvez nos [repères pour découvrir Lyon en famille](/destinations/auvergne-rhone-alpes/rhone/lyon/), entre Vieux-Lyon, Fourvière et parc de la Tête d’Or.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/index.md

---
title: À Lyon, découvrir l’impression sur soie en famille chez Brochier
subtitle: Rue Romarin, les artisans montrent comment les couleurs deviennent des motifs
summary: Dans l’atelier Brochier à Lyon, observez en famille les gestes de l’impression sur soie et choisissez entre découverte libre, visite guidée et initiation.
slug: a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier
status: published
publishedAt: 2026-11-27T21:33:58+01:00
updatedAt: null
category: activites
readingTime: 5
publicationOrigin: region
location:
  city: Lyon
  department: Rhône
  region: Auvergne-Rhône-Alpes
topic:
  key: activites|lyon|a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier|2026
  keywords:
    - atelier Brochier Lyon en famille
    - impression sur soie
    - visite artisanat Lyon
image:
  src: "/images/articles/2026/11/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier.webp"
  alt: "Rue Romarin à Lyon, au croisement de la rue Désirée"
sources:
  - title: "Brochier Soieries: présentation de l’atelier et des formules"
    url: https://www.brochiersoieries.com/atelier/
  - title: "Brochier Soieries: histoire et technique de l’impression au cadre"
    url: https://www.brochiersoieries.com/atelier/histoire-et-technique-impression-au-cadre/
  - title: "Brochier Soieries: mise en couleur de la panne de velours"
    url: https://www.brochiersoieries.com/atelier/histoire-et-technique-la-panne-de-velours/
  - title: "Office du tourisme de Lyon: atelier d’impression Brochier Soieries"
    url: https://www.visiterlyon.com/sortir/culture-et-loisirs/activites-loisirs-et-bien-etre/visites-et-decouvertes/atelier-d-impression-brochier-soieries
  - title: "Brochier Soieries: visite guidée de l’atelier d’impression"
    url: https://visites.brochiersoieries.com/produit/visite-guidee-de-latelier-dimpression-brochier-soieries/
  - title: "Brochier Soieries: initiation à l’impression au cadre"
    url: https://visites.brochiersoieries.com/produit/initiation-a-limpression-au-cadre-a-la-lyonnaise/
  - title: "Brochier Soieries: horaires et accès à l’atelier"
    url: https://visites.brochiersoieries.com/atelier-d-impression-brochier-soieries/
  - title: "Office du tourisme de Lyon: musée Soieries Brochier au Grand Hôtel-Dieu"
    url: https://www.visiterlyon.com/sortir/culture-et-loisirs/culture-et-musees/visites-et-ateliers/brochier-soieries-130-ans-de-soie-d-or-et-d-argent
affiliate:
  enabled: true
  type: travel
  destination: Lyon
---
<!-- article-image-credit -->
*Photo: [Corentin Eustacchi](https://commons.wikimedia.org/wiki/File:Rue_Romarin_(Lyon,_2026).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au 33 rue Romarin, dans le centre de Lyon, l’atelier Brochier imprime et peint des étoffes sous les yeux des visiteurs. Sur les longues tables, un dessin se construit couleur après couleur. Pour les enfants curieux de comprendre comment un motif apparaît sur un foulard, ce lieu de production en activité donne à voir des gestes précis et des outils étonnants. La découverte libre est gratuite; une visite guidée permet d’en suivre les explications.

## Un dessin, plusieurs passages de couleur

<!-- article-image-body:01 -->

![Cadre de sérigraphie, raclette et charnières de maintien](/images/articles/2026/11/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier-body-01.webp)

*Photo: [Squeegee](https://commons.wikimedia.org/wiki/File:Screen_Stretch_screen_and_squeegee_and_hinge_clamps.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le cadre d’impression fonctionne comme un pochoir très fin. Une toile tendue dans un châssis laisse passer la couleur à certains endroits et la bloque ailleurs. L’artisan fait glisser une racle sur cette surface pour déposer la pâte colorée sur la soie.

Chaque couleur possède son cadre. Leur placement précis permet de réunir les différentes parties du dessin. Une seule couleur ne révèle qu’une partie du motif; les passages suivants le complètent.

Après l’impression, le tissu sèche, puis la vapeur fixe les colorants sur les fibres. Viennent ensuite le lavage et le contrôle de qualité.

L’impression à la planche utilise un autre outil: un bloc de bois gravé, appliqué comme un tampon. Brochier conserve des planches anciennes et les emploie encore pour certaines créations.

À l’étage, le geste change avec la peinture sur panne de velours. Les motifs existent déjà en relief dans le tissu et sont colorés au pinceau. Les colorants, très liquides, se diffusent facilement: leur dosage demande une grande précision.

Avec les enfants, quelques pistes suffisent pour accompagner l’observation:

- Repérer où un motif recommence sur la longueur du tissu.
- Suivre ce qu’une nouvelle couleur ajoute au dessin.
- Comparer les empreintes obtenues par impression et les nuances créées au pinceau.

## Découverte libre ou visite guidée?

**L’accès libre permet un passage spontané, sans réservation.** L’office du tourisme de Lyon confirme sa gratuité et la possibilité d’observer les imprimeurs sur leur site de production. Les gestes visibles dépendent du travail en cours.

**La visite guidée aide à comprendre l’ensemble des opérations.** Les imprimeurs expliquent la préparation des étoffes et des couleurs, les techniques d’impression, le séchage et la fixation. Une démonstration de peinture sur velours est également annoncée à l’étage.

Brochier indique une durée d’une heure et affiche, sur sa billetterie, 12 € par adulte et 8 € pour les moins de 15 ans. Ces tarifs constituent un repère et ne garantissent pas le prix proposé par un autre vendeur.

Pour choisir une séance, vous pouvez [consulter les disponibilités de la visite guidée Brochier sur GetYourGuide](https://www.getyourguide.com/fr-fr/lyon-l295/lyon-guided-visit-of-the-last-silk-printing-workshop-in-lyon-t1083852/). **Cette offre s’adresse aux participants à partir de 10 ans** et annonce 50 minutes, avec des séances en français ou en anglais. Prévoyez environ une heure sur place et sélectionnez la langue souhaitée avant de vérifier le prix total et les conditions de réservation.

La limite d’âge indiquée concerne cette offre guidée. Pour une visite avec un enfant plus jeune, demandez directement à l’atelier quelle formule convient.

## Imprimer son propre carré de soie

La visite guidée est une découverte des savoir-faire, sans réalisation personnelle d’un foulard.

Pour manipuler les cadres et imprimer ses couleurs, Brochier propose une **initiation distincte de deux heures, à partir de 15 ans**, au tarif annoncé de 250 € par personne. Le carré de soie est ensuite fixé, confectionné et envoyé par courrier.

Les pages officielles divergent sur l’effectif: la présentation générale mentionne une initiation à partir de trois personnes, tandis que la fiche de réservation indique trois participants maximum. Faites confirmer les conditions de participation avant d’organiser cette séance en famille.

## Préparer sa venue rue Romarin

L’entrée de l’atelier se trouve **au 33 rue Romarin, dans le 1er arrondissement, par la cour**. Brochier indique environ deux minutes de marche depuis Croix-Paquet, sur la ligne C du métro, ou cinq minutes depuis Hôtel de Ville - Louis Pradel, sur la ligne A.

Selon les horaires publiés par l’atelier, l’accès libre et la boutique ouvrent:

- Le lundi et le vendredi, de 9 h 30 à 13 h et de 14 h à 18 h.
- Du mardi au jeudi, de 9 h 30 à 13 h et de 14 h à 18 h 30.
- Le samedi, de 9 h à 13 h et de 14 h à 18 h.

L’atelier est fermé le dimanche. Ces horaires ne correspondent pas aux départs des visites guidées. Des fermetures exceptionnelles sont annoncées, notamment autour des fêtes: vérifiez l’ouverture avant de vous déplacer au **04 72 07 97 83**.

La démonstration de peinture se déroule à l’étage. Si un membre de la famille a besoin d’un accès sans escalier, faites préciser les espaces accessibles avant de réserver.

Attention enfin à l’adresse: le [musée Soieries Brochier au Grand Hôtel-Dieu](https://www.visiterlyon.com/sortir/culture-et-loisirs/culture-et-musees/visites-et-ateliers/brochier-soieries-130-ans-de-soie-d-or-et-d-argent), au 18 quai Jules Courmont, est un autre lieu. Pour découvrir les imprimeurs au travail, rendez-vous rue Romarin.

## Prolonger la sortie par un week-end à Lyon

Pour séjourner près de l’atelier, l’[appartement Central & Atypique T3 Parking privé Opéra/Terreaux sur Booking.com](https://www.booking.com/hotel/fr/central-atypique-t3-parking-prive-opera-terreaux.fr.html), au 24 rue Pizay, présente deux chambres et une cuisine. Un point à examiner avec des enfants: l’annonce décrit une mezzanine de 1,60 m de hauteur. Vérifiez la disposition des couchages, les disponibilités et le tarif total pour votre famille.

Pour compléter le séjour, retrouvez nos [repères pour découvrir Lyon en famille](/destinations/auvergne-rhone-alpes/rhone/lyon/), entre Vieux-Lyon, Fourvière et parc de la Tête d’Or.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/exposition-papillons-a-lyon-visiter-le-musee-des-confluences-en-famille/ | Exposition Papillons à Lyon: visiter le musée des Confluences en famille | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/cuisine/a-chiconi-decouvrir-la-cuisine-mahoraise-en-famille/ | À Chiconi, découvrir la cuisine mahoraise en famille | cuisine | Chiconi, Mayotte, Mayotte
- /articles/cuisine/a-claveisolles-decouvrir-comment-le-lait-de-chevre-devient-fromage-avec-les-enfants/ | À Claveisolles, découvrir comment le lait de chèvre devient fromage avec les enfants | cuisine | Claveisolles, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/cuisine/maison-du-pain-a-selestat-decouvrir-la-boulangerie-en-famille/ | Maison du Pain à Sélestat: découvrir la boulangerie en famille | cuisine | Sélestat, Bas-Rhin, Grand Est
- /articles/evenements/halloween-a-avignon-une-visite-familiale-pour-decouvrir-l-archeologie-funeraire/ | Halloween à Avignon: un atelier familial pour découvrir l'archéologie funéraire | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/maison-du-cacao-a-pointe-noire-decouvrir-le-chocolat-en-famille/ | Maison du Cacao à Pointe-Noire: découvrir le chocolat en famille | cuisine | Pointe-Noire, Guadeloupe, Guadeloupe
- /articles/voyages/refuge-de-l-arche-en-famille-decouvrir-les-animaux-recueillis-et-preparer-sa-visite/ | Refuge de l’Arche en famille: découvrir les animaux recueillis et préparer sa visite | voyages | Château-Gontier-sur-Mayenne, Mayenne, Pays de la Loire
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/a-lyon-decouvrir-l-impression-sur-soie-en-famille-chez-brochier/ | À Lyon, découvrir l’impression sur soie en famille chez Brochier | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/musee-de-l-illusion-a-lyon-en-famille-que-voir-et-combien-coute-la-visite/ | Musée de l'Illusion à Lyon en famille: que voir et combien coûte la visite ? | activites | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/slava-s-snowshow-a-lyon-en-2026-quelle-seance-choisir-en-famille/ | Slava’s Snowshow à Lyon 2026: dates, tarifs et conseils en famille | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/automne-des-gones-2026-a-lyon-quels-ateliers-gratuits-choisir-avec-les-enfants/ | Automne des gones 2026 à Lyon: ateliers et sorties gratuites en famille | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/lyon-saint-exupery-avec-des-enfants-preparer-le-trajet-les-controles-et-l-attente/ | Lyon-Saint-Exupéry avec des enfants: préparer le trajet, les contrôles et l’attente | vie-pratique | Colombier-Saugnieu, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/week-end-dans-les-pierres-dorees-en-famille-oingt-jarnioux-et-balades/ | Week-end dans les Pierres Dorées en famille: Oingt, Jarnioux et balades | voyages | Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-a-mini-world-lyon-la-chasse-aux-31-mechants-en-famille/ | Halloween 2026 à Mini World Lyon: la Chasse aux 31 Méchants en famille | evenements | Vaulx-en-Velin, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/equita-lyon-2026-en-famille-village-enfants-billets-et-spectacles/ | Equita Lyon 2026 avec des enfants: billets, Village Enfants et spectacles | evenements | Chassieu, Rhône, Auvergne-Rhône-Alpes
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique
- /articles/activites/musee-des-ursulines-a-macon-en-famille-enquetes-jeux-et-ateliers/ | Musée des Ursulines à Mâcon en famille: enquêtes, jeux et ateliers | activites | Mâcon, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/activites/chiens-de-traineau-en-savoie-en-famille-trois-balades-pour-l-hiver-2026-2027/ | Chiens de traîneau en Savoie en famille: trois balades pour l’hiver 2026-2027 | activites | Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- opportunity | /articles/evenements/automne-des-gones-2026-a-lyon-quels-ateliers-gratuits-choisir-avec-les-enfants/ | 2026-10-23T09:31:27.871Z
- opportunity | /articles/evenements/equita-lyon-2026-en-famille-village-enfants-billets-et-spectacles/ | 2026-10-21T10:43:46.144Z
- opportunity | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-10-19T19:48:02.164Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- opportunity | /articles/evenements/halloween-2026-a-mini-world-lyon-la-chasse-aux-31-mechants-en-famille/ | 2026-10-22T12:58:21.691Z
- refresh | /articles/cuisine/maison-du-cacao-a-pointe-noire-decouvrir-le-chocolat-en-famille/ | 2026-11-25T13:30:34.459Z
- opportunity | /articles/evenements/slava-s-snowshow-a-lyon-en-2026-quelle-seance-choisir-en-famille/ | 2026-11-03T22:37:45.305Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
