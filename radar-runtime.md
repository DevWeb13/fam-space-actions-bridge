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
title: "Féeries de Noël 2026 à Paris: billets, patinoire et parcours en famille"
subtitle: "Féeries et Patins en Folie: jours d'ouverture distincts, vrais tarifs, billets et accès avec des enfants"
summary: "Au parc André-Citroën à Paris, les Féeries de Noël 2026-2027 et Patins en Folie ont deux calendriers et deux billets. Dates fermées, horaires de vacances, packs famille, patins et accès: choisir sa sortie sans surprise."
category: evenements
location:
  city: Paris
  department: Paris
  region: Île-de-France
image:
  src: /images/articles/2026/10/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille.webp
  alt: Vue du parc André-Citroën à Paris en journée, hors parcours lumineux de Noël
sources:
  - title: "Féeries de Noël: site officiel actualisé, calendrier, FAQ et accès"
    url: https://feeriedenoelparis.fr/
  - title: "Féeries de Noël: site historique de l'organisateur et détails du spectacle"
    url: https://leparcenchante.fr/
  - title: "Féeries de Noël: dates et billets sur Fever"
    url: https://feverup.com/m/814646
  - title: "Patins en Folie: horaires datés, règles et tarifs indicatifs"
    url: https://patinsenfolie.com/
  - title: "Patins en Folie: billets, conditions et tarifs du créneau sur Fever"
    url: https://feverup.com/m/825958
  - title: Billet combiné Féeries de Noël et Patins en Folie sur Fever
    url: https://feverup.com/m/830075?c=bundle1
eventEndsAt: 2027-01-02
topic:
  key: evenements|paris|les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille|2026
  keywords:
    - Féeries de Noël Paris 2026
    - parc André Citroën Noël enfants
    - Parc Enchanté Paris billets 2026
    - Patins en Folie Paris 2026
    - Féeries de Noël poussette
slug: les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille
status: published
publishedAt: 2026-10-27T13:28:21.002Z
updatedAt: 2026-11-19T06:28:51.160Z
readingTime: 6
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille/index.md
  targetSha: 8d37873e090800ff440e20f53fe4e527fd74148f
  targetUrl: /articles/evenements/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille/
  decision: Choisir les Féeries de Noël, la patinoire ou les deux pour une date et un horaire réellement ouverts, réserver la bonne formule pour sa famille et rejoindre la bonne entrée sans mauvaise surprise.
  affiliationPotential: Aucune billetterie identique confirmée chez Tiqets, GetYourGuide ou Klook. Conserver l'hébergement familial Adagio Paris Centre Tour Eiffel sur Booking.com, en vérifiant capacité, prix et trajet aux dates choisies. Ne pas inventer d'offre partenaire pour les billets.
  gsc:
    retrievedAt: 2026-12-04T07:47:24.250Z
    dataThrough: 2026-12-01
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-18
    peakEnd: 2026-11-24
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 149
    recentImpressions: 101
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.667
    focusQueries:
      - feerie de noel parc andre citroen
      - feeries de noel
      - du 31 décembre au 2 janvier
      - jardin des plantes en voie d'illumination
      - jardin des plantes illuminations 2027
---

<!-- article-image-credit -->
*Photo: [Guilhem Vellut from Paris, France](https://commons.wikimedia.org/wiki/File:Parc_Andr%C3%A9_Citro%C3%ABn_@_Paris_(28133119066).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au parc André-Citroën, dans le 15e arrondissement de Paris, deux activités d'hiver cohabitent: **les Féeries de Noël**, promenade-spectacle lumineuse annoncée du **4 décembre 2026 au 2 janvier 2027**, et **Patins en Folie**, patinoire extérieure ouverte depuis le **21 novembre 2026** et programmée jusqu'au **3 janvier 2027**. Vous pouvez choisir l'une, l'autre ou les deux, mais **le billet des Féeries ne comprend pas la patinoire**: prévoyez un billet distinct ou une formule combinée.

**Attention aux fêtes**: les Féeries ferment les **24, 25 et 31 décembre**, tandis que Patins en Folie annonce une ouverture à horaires réduits ces trois jours. Vérifiez donc la disponibilité de chaque expérience avant d'organiser votre soirée. La [billetterie Fever des Féeries](https://feverup.com/m/814646) affiche un premier créneau le 4 décembre, bien que l'une des pages de l'organisateur mentionne le 3 décembre: fiez-vous à la date effectivement vendue et confirmée sur votre billet.

## Féeries de Noël: que découvre-t-on avec les enfants ?

Le spectacle raconte un voyage fantastique vers le Pôle Nord, avec illuminations, acteurs costumés, créatures lumineuses, projections et effets sonores. La [présentation récente de l'organisateur](https://feeriedenoelparis.fr/) et la billetterie évoquent **1,5 km et 14 univers**, tandis que l'ancien site indique 1,3 km et que le site de la patinoire parle de 16 tableaux. Pour les familles, retenez surtout **environ une heure de marche**, à prolonger si vous vous arrêtez devant les scènes et au Village des Souhaits.

Tous les âges sont admis. Le parcours est annoncé **accessible aux poussettes et fauteuils roulants**, mais le relief comporte des pentes et passages qui peuvent poser problème. Avec un tout-petit, prévoyez des chaussures adaptées, une poussette maniable et du temps. C'est une activité en plein air: le sol peut être boueux, les températures basses et les effets pyrotechniques ou sonores surprenants pour un enfant sensible au bruit.

L'ancienne FAQ annonce des feux d'artifice vers **19 h 30 et 21 h**, sans garantie que ces horaires ou effets soient maintenus chaque soir: la météo peut les modifier. Ne construisez donc pas toute la sortie autour d'un horaire de final non confirmé.
## Féeries de Noël: quels jours et quels billets choisir ?

L'[organisateur](https://feeriedenoelparis.fr/) annonce une ouverture **de 18 h à 22 h** jusqu'au **2 janvier 2027**, sauf les lundis et mardis hors vacances scolaires et les **24, 25 et 31 décembre**. Une autre page mentionne un début au 3 décembre, mais Fever propose les séances à partir du **4 décembre**. La dernière admission intervient au plus tard trente minutes après le dernier créneau commercialisé; pour ne pas manquer les scènes, arrivez à l'heure indiquée sur votre réservation.

Sur la [billetterie Fever des Féeries](https://feverup.com/m/814646), pour une séance consultée le 4 décembre, les montants affichés sont:
- **22,90 €** le billet plein tarif et **17,90 €** le billet réduit, notamment pour les étudiants, moins de 26 ans, personnes en situation de handicap et accompagnateurs;
- **26,90 €** le plein tarif « liberté » et **21,90 €** le réduit liberté;
- **17,90 € par personne** en pack groupe à partir de **quatre billets**, ou **21,90 € par personne** pour le pack groupe liberté.

Ces prix sont des exemples de séance, **pas des tarifs garantis pour toutes les dates**. Pour quatre personnes au tarif groupe cité, prévoyez **71,60 €** pour le seul parcours lumineux, hors éventuels frais; comparez à la réservation individuelle si plusieurs membres de la famille bénéficient d'une réduction. **Les enfants de moins de 3 ans entrent gratuitement**, avec justificatif demandé à l'entrée.

**Billet daté ou liberté?** Le billet daté fixe le jour et un créneau, non modifiables selon les conditions habituelles. La FAQ de l'organisateur prévoit toutefois qu'un retard d'horaire **le même jour** reste possible: le créneau donne un accès prioritaire dans la demi-heure suivante, sans transformer le billet en entrée valable n'importe quel jour. Le billet **liberté** permet de choisir son jour et son heure d'entrée sans réservation préalable et l'organisateur indique en garantir l'accès même si les créneaux ordinaires sont complets. Il est donc surtout utile si vous voulez garder cette flexibilité; ne le payez pas plus cher uniquement par crainte d'arriver quelques minutes après votre créneau daté. Contrôlez les conditions exactes au paiement.
## Patins en Folie: horaires, âge et prix

Sur **600 m² de vraie glace**, les séances durent environ **45 à 60 minutes**. La patinoire a ouvert le 21 novembre et son [calendrier officiel](https://patinsenfolie.com/) distingue trois périodes:

- **Du 4 au 18 décembre**: mardi à vendredi **12 h-22 h**, samedi et dimanche **10 h-22 h**, **fermée le lundi**.
- **Du 19 décembre au 3 janvier**: **10 h-22 h tous les jours**, sauf les **24 et 25 décembre (10 h-19 h)** et le **31 décembre (10 h-20 h)**.
- Pour chaque jour, seuls les **créneaux réellement proposés** sur Fever permettent de réserver; la plage générale n'assure pas une place.

La FAQ de l'organisateur indique une grille de référence **avant 16 h 30** à **10 €** pour les enfants de moins de 8 ans, **12 €** pour les juniors et **13 €** pour les adultes, puis **12 €, 13 € et 17 €** à partir de 16 h 30. Toutefois, la [billetterie Fever de Patins en Folie](https://feverup.com/m/825958) propose aussi, pour une séance consultée, **9 € enfant jusqu'à 8 ans**, **11 € junior de 9 à 17 ans**, **12 € adulte**, **37 € le pack famille de quatre personnes (deux adultes maximum)** et **7 € par enfant ou junior ajouté au pack**. Les deux grilles ne concordent pas entièrement, notamment sur l'âge de 8 ans et la dénomination « pack famille »: **le prix et la catégorie à retenir sont ceux du créneau réellement sélectionné dans la billetterie**, avant de payer. Ne supposez ni cumul automatique des réductions ni gratuité d'un enfant sans catégorie de billet correspondante.

La **location des patins est comprise**. Jusqu'à la pointure 28, des **patinettes fixées aux chaussures** sont prévues; de la pointure 28 à 47, des patins classiques sont disponibles. Vous pouvez apporter les vôtres. **Les gants sont obligatoires**, vendus à l'accueil si besoin. Une zone aide les jeunes débutants à découvrir la glisse, mais **la patinoire n'est pas surveillée** et les enfants restent sous la responsabilité de l'accompagnant. L'organisateur impose la présence des parents pour les **moins de 14 ans en journée** et les **moins de 16 ans lors des nocturnes à partir de 17 h**.

**Accessibilité**: la FAQ de l'exploitant indique que la **patinoire elle-même n'est pas accessible aux personnes à mobilité réduite**, tandis que la fiche Fever décrit le **lieu** comme accessible. Cette distinction compte: demandez confirmation à l'organisateur avant d'acheter si l'accès à la glace est nécessaire. Aucun vestiaire ni consigne pour valises n'est annoncé, hormis le dépôt des chaussures et patins.

## Faire les deux activités sans réserver deux fois

L'[offre combinée Patins en Folie + Féeries de Noël sur Fever](https://feverup.com/m/830075?c=bundle1) existe et annonce une réduction par rapport à certains billets séparés. **Vérifiez les deux dates, les deux horaires et le prix final du panier** avant de choisir: le billet d'une seule activité ne donne jamais automatiquement accès à l'autre.

Avec des enfants, une séance de patinoire en journée suivie d'une pause, puis du premier parcours lumineux en soirée peut être plus reposante. Les **24, 25 et 31 décembre**, seule la patinoire est annoncée ouverte: **n'achetez pas un combiné en imaginant voir les Féeries ces jours-là**. Le **3 janvier**, après la fin des Féeries du 2, la patinoire figure encore au programme.
## Entrées, transports et services sur place

<!-- article-image-body:01 -->

![Panneau indiquant le parc André-Citroën à la station Balard du métro parisien](/images/articles/2026/10/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Panneau_Parc_Andr%C3%A9_Citro%C3%ABn_Station_Balard_M%C3%A9tro_Paris_-_Paris_XV_(FR75)_-_2026-02-06_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour **les Féeries de Noël**, l'entrée est à la grille **rue Balard / rue de la Montagne de l'Espérou**, près du **56 rue Balard**; la sortie est rue de la Montagne de la Fage. Pour **Patins en Folie**, l'entrée de journée se fait au **2 rue Cauchy**. **Après 17 h 30, les informations publiques divergent**: la billetterie Fever et une section du site de la patinoire indiquent une entrée **en face du 56 rue Balard**, mais sa FAQ mentionne **en face du 13 rue de la Montagne de la Fage**. Vérifiez l'indication de votre billet et, en cas de doute, contactez l'organisateur avant le trajet. Ne supposez pas que les deux activités utilisent la même entrée.

En transports en commun, l'organisateur indique le **métro 8 (Balard)**, le **métro 10 (Javel-André Citroën)**, le **RER C (Javel)** et le **tram T3a (Pont du Garigliano)**. Il n'y a pas de parking réservé aux Féeries; le stationnement alentour est limité. Notre [guide des transports parisiens avec des enfants](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/) permet de comparer les titres selon le reste de votre séjour.

Des **chalets gourmands** proposent boissons chaudes et restauration, sans garantie de carte ni de prix à chaque séance. Ni les Féeries ni la patinoire n'annoncent de consigne pour les bagages: évitez les valises. Les animaux ne sont pas admis aux expériences. La pluie n'entraîne pas automatiquement une annulation des Féeries, mais des vents violents ou un orage peuvent provoquer une fermeture de sécurité: consultez les annonces officielles le jour même. Les conditions de remboursement et de report sont restrictives; vérifiez-les avant de valider des billets non remboursables.
## Prolonger la sortie à Paris

Pour les familles en séjour, l'[Aparthotel Adagio Paris Centre Tour Eiffel sur Booking.com](https://www.booking.com/hotel/fr/pierre-vacacnces-city-paris-tour-eiffel.fr.html) propose notamment des appartements d'une chambre avec canapé-lit, dont certaines catégories peuvent accueillir quatre personnes. Vérifiez les couchages, la capacité selon l'âge des enfants, le trajet jusqu'au parc et le prix total: aucune disponibilité n'est garantie pour votre date.

Pour une autre promenade lumineuse, l'[Odyssée Lumineuse au Parc Floral](/articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/) possède son propre programme et sa propre billetterie à Vincennes.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille/index.md

---
title: "Féeries de Noël 2026 à Paris: billets, patinoire et parcours en famille"
subtitle: "Au parc André-Citroën: deux activités à réserver séparément, tarifs 2026 et conseils avec enfants"
summary: "Du 4 décembre 2026 au 2 janvier 2027, les Féeries de Noël proposent un parcours lumineux au parc André-Citroën. Billets désormais en vente, prix, horaires et patinoire Patins en Folie dès le 21 novembre: comment choisir et organiser sa sortie."
category: evenements
location:
  city: Paris
  department: Paris
  region: Île-de-France
image:
  src: /images/articles/2026/10/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille.webp
  alt: Vue du parc André-Citroën à Paris en journée, hors parcours lumineux de Noël
sources:
  - title: "Féeries de Noël: informations officielles, accès et FAQ"
    url: https://leparcenchante.fr/
  - title: "Féeries de Noël: billets et tarifs 2026-2027 sur Fever"
    url: https://feverup.com/m/814646
  - title: "Patins en Folie: horaires, tarifs et conditions 2026"
    url: https://patinsenfolie.com/
  - title: "Patins en Folie saison 3: billetterie Fever"
    url: https://feverup.com/m/825958
eventEndsAt: 2027-01-02
topic:
  key: evenements|paris|les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille|2026
  keywords:
    - Féeries de Noël Paris 2026
    - parc André Citroën Noël enfants
    - Parc Enchanté Paris billets 2026
    - Patins en Folie Paris 2026
    - Féeries de Noël poussette
slug: les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille
status: published
publishedAt: 2026-10-27T13:28:21.002Z
updatedAt: 2026-11-19T06:28:51.160Z
readingTime: 6
affiliate:
  enabled: true
  type: travel
  destination: Paris
---

<!-- article-image-credit -->
*Photo: [Guilhem Vellut from Paris, France](https://commons.wikimedia.org/wiki/File:Parc_Andr%C3%A9_Citro%C3%ABn_@_Paris_(28133119066).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au parc André-Citroën, dans le 15e arrondissement de Paris, deux sorties de fin d'année cohabitent: **les Féeries de Noël**, promenade-spectacle nocturne annoncée **du 4 décembre 2026 au 2 janvier 2027**, et **Patins en Folie**, patinoire extérieure dont l'ouverture est annoncée le **21 novembre 2026**. On peut choisir l'une, l'autre ou les deux. **Chaque activité possède sa billetterie**, même si des billets combinés sont proposés.

## Féeries de Noël: que découvre-t-on avec les enfants ?

L'ancien Parc Enchanté prend le nom de Féeries de Noël. Le spectacle raconte un voyage fantastique vers le Pôle Nord, avec installations lumineuses, personnages, comédiens et effets sonores. L'organisateur décrit un parcours de **1,3 km**, à effectuer en **environ une heure**. La billetterie Fever des Féeries de Noël évoque pour sa part 1,5 km et 14 univers, tandis que le site de Patins en Folie parle de 16 tableaux: ces présentations divergent. Prévoyez une bonne heure de marche plutôt que de compter les scènes.

Tous les âges sont admis. Le parcours est annoncé accessible aux poussettes et fauteuils roulants, mais des **pentes et passages difficiles** restent possibles. Avec de jeunes enfants, prévoyez des chaussures adaptées, davantage de temps et une poussette maniable. Le spectacle se déroule dehors, parfois sur un terrain boueux, avec une sonorisation immersive et des effets pyrotechniques. Les enfants sensibles au bruit peuvent être surpris. La FAQ mentionne des feux d'artifice à 19 h 30 et 21 h, sans garantie que ces horaires soient maintenus pour chaque soirée de Noël: les effets peuvent changer selon la météo.

## Dates, horaires et prix des Féeries de Noël

L'[organisateur](https://leparcenchante.fr/) annonce **18 h à 22 h**, avec fermeture les lundis et mardis hors vacances scolaires ainsi que les **24, 25 et 31 décembre**. Le site de la patinoire indique plutôt 17 h 45 à 21 h 30. **Fiez-vous à l'horaire exact du créneau sélectionné sur le billet**, et non à une plage générale. L'organisateur précise que la dernière entrée intervient 30 minutes après le dernier créneau commercialisé.

La billetterie dédiée à Noël est désormais accessible sur Fever, distincte de l'ancienne fiche Halloween « Parc de l'Étrange ». Les tarifs affichés pour une séance consultée sont **21,90 € plein tarif**, **16,90 € tarif réduit** (étudiants, moins de 26 ans, personnes en situation de handicap et accompagnateur), **26,90 € billet liberté plein tarif** et **21,90 € liberté réduit**. Un **pack groupe à partir de quatre billets** est affiché à **16,90 € par personne**, ou **21,90 € en liberté**. Les prix peuvent varier selon la date et le créneau. Les **moins de 3 ans entrent gratuitement**, selon les conditions de la billetterie.

À titre d'exemple, quatre billets au tarif groupe à 16,90 € représentent **67,60 €** pour la promenade, sous réserve que l'offre soit proposée pour le créneau choisi. Le billet daté impose une date et un horaire précis; l'option liberté permet de choisir le jour et l'heure selon ses conditions. Vérifiez les modalités de modification et les frais avant paiement.

## Patins en Folie: combien coûte une séance ?

La patinoire Patins en Folie annonce **600 m² de vraie glace** et des séances d'environ **45 à 60 minutes**. Ses horaires habituels sont **12 h-19 h du mardi au jeudi**, **12 h-22 h le vendredi**, **10 h-22 h le samedi** et **10 h-20 h le dimanche**; ouverture quotidienne annoncée pendant les vacances, selon les séances disponibles à la vente.

Les tarifs indicatifs publiés dans sa FAQ sont, **avant 16 h 30**, **10 € pour les enfants de moins de 8 ans**, **12 € pour les juniors** et **13 € pour les adultes**. **À partir de 16 h 30**, ils passent respectivement à **12 €, 13 € et 17 €**. Les âges limites sont formulés de façon variable entre FAQ et billetterie: contrôlez la catégorie affichée au moment de payer. Le « pack famille » est mentionné à 11 € ou 14 € dans la FAQ, mais cette présentation ne précise pas clairement l'unité du prix.

La billetterie Fever de Patins en Folie affiche des offres par séance, dont un **pack de quatre billets avec deux adultes maximum**. Pour une séance consultée, ce pack était à **42 €**; ce montant ne doit pas être considéré comme valable pour toutes les dates. La FAQ mentionne la gratuité des moins de 3 ans; vérifiez les conditions du créneau avant de réserver.

**La location des patins est comprise**. Jusqu'à la pointure 28, des patinettes se fixent aux chaussures; des patins classiques sont proposés de la pointure 28 à 47. On peut aussi apporter ses propres patins. **Les gants sont obligatoires**, avec vente possible à l'accueil. La patinoire n'est pas surveillée: les enfants restent sous la responsabilité de leurs accompagnateurs. Une zone de premières glissades est annoncée.

Pour combiner glace et lumières, vérifiez l'offre combinée annoncée sur Fever et comparez son prix à deux réservations séparées. Le parcours lumineux débute le soir: une séance de patinage en journée suivie du premier créneau des Féeries peut être plus confortable avec de jeunes enfants. Prévoyez une pause et des vêtements chauds entre les deux.

## Entrées, transports et services sur place

<!-- article-image-body:01 -->

![Panneau indiquant le parc André-Citroën à la station Balard du métro parisien](/images/articles/2026/10/les-feeries-de-noel-2026-au-parc-andre-citroen-a-paris-parcours-lumineux-ou-patinoire-en-famille-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Panneau_Parc_Andr%C3%A9_Citro%C3%ABn_Station_Balard_M%C3%A9tro_Paris_-_Paris_XV_(FR75)_-_2026-02-06_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'entrée des **Féeries de Noël** se situe à la grille à l'angle de la **rue Balard et de la rue de la Montagne de l'Espérou**, près du **56 rue Balard**. La sortie est prévue rue de la Montagne de la Fage. Pour **Patins en Folie**, l'accès habituel est indiqué au **2 rue Cauchy**; après **17 h 30**, les indications d'accès changent. Suivez les consignes figurant sur chaque billet, car les deux activités n'ont pas nécessairement la même entrée.

Pour venir, l'organisateur indique le **métro 8 (Balard)**, le **métro 10 (Javel-André Citroën)**, le **RER C (Javel)** et le **tram T3a (Pont du Garigliano)**. Il n'y a pas de parking réservé aux Féeries et le stationnement alentour est limité. Notre [guide des transports parisiens avec des enfants](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/) aide à choisir les titres selon les trajets.

Des **chalets gourmands** proposent boissons chaudes et restauration, sans garantie de carte ni de prix pour chaque soirée. Les Féeries ne disposent **ni de vestiaire ni de consigne**; évitez les bagages. Les animaux ne sont pas admis au parcours. La pluie n'entraîne pas automatiquement une annulation, mais des vents violents ou un orage peuvent provoquer une fermeture de sécurité: consultez les annonces des organisateurs avant de partir.

## Prolonger la sortie à Paris

Pour les familles en séjour, l'[Aparthotel Adagio Paris Centre Tour Eiffel sur Booking.com](https://www.booking.com/hotel/fr/pierre-vacacnces-city-paris-tour-eiffel.fr.html) propose notamment des appartements d'une chambre avec canapé-lit, dont certaines catégories peuvent accueillir quatre personnes. Vérifiez les couchages, la capacité selon l'âge des enfants, le trajet jusqu'au parc et le prix total: aucune disponibilité n'est garantie pour votre date.

Pour une autre promenade lumineuse, l'[Odyssée Lumineuse au Parc Floral](/articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/) possède son propre programme et sa propre billetterie à Vincennes.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/atelier-laine-cardee-de-noel-a-paris-le-2-decembre-2026-creer-ses-decorations-des-7-ans/ | Atelier laine cardée de Noël à Paris le 2 décembre 2026: décorations dès 7 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | Jeux nature gratuits au Parc floral de Paris le 18 novembre 2026 | activites | Paris, Paris, Île-de-France
- /articles/evenements/odyssee-lumineuse-2026-2027-au-parc-floral-de-paris-billet-date-ou-open-en-famille/ | Odyssée Lumineuse 2026-2027 à Paris: billets, dates et visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/voyages/paris-avec-une-poussette-metro-rer-ou-bus-quel-trajet-choisir/ | Paris avec une poussette: métro, RER, bus ou tram, que choisir ? | voyages | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/atelier-des-lumieres-avec-un-enfant-quel-programme-choisir-et-peut-on-venir-avec-une-poussette/ | Atelier des Lumières avec un enfant: quel programme choisir et peut-on venir avec une poussette ? | activites | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | Soirée jeux gratuite à Paris le 21 novembre 2026: jeux vidéo et jeux de société en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | Atelier Calder à Paris le 14 novembre 2026: fabriquer un mobile dès 5 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/contes-gratuits-a-paris-le-14-novembre-2026-quel-spectacle-choisir-selon-l-age/ | Contes gratuits à Paris le 14 novembre 2026: trois rendez-vous en famille | evenements | Paris, Paris, Île-de-France
- /articles/activites/pokemon-et-biodiversite-a-paris-le-28-novembre-2026-atelier-dessin-des-10-ans/ | Atelier Pokémon et biodiversité à Paris le 28 novembre 2026: dessin dès 10 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté

### Historique Radar lié

- opportunity | /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | 2026-11-05T16:36:05.180Z
- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-laine-cardee-de-noel-a-paris-le-2-decembre-2026-creer-ses-decorations-des-7-ans/ | 2026-11-04T18:34:22.540Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- opportunity | /articles/evenements/contes-gratuits-a-paris-le-14-novembre-2026-quel-spectacle-choisir-selon-l-age/ | 2026-11-05T13:27:24.356Z
- opportunity | /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | 2026-11-04T12:35:19.125Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-12-02T09:29:48.072Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
