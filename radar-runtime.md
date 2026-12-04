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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Actualiser le guide « Féeries de Noël 2026 à Paris » au parc André-Citroën, parcours lumineux du 4 décembre 2026 au 2 janvier 2027, et sa comparaison avec la patinoire distincte « Patins en Folie ».

## Pourquoi cette mission
Les deux articles à chute rapide (ULM Saint-Florent et ateliers parfum Grasse) ont déjà été actualisés sur master le 3 décembre. Mini World Lyon a déjà eu deux refreshs et la Fête de la Truffe de Sarlat vient aussi d'être revue. Pour les Féeries, le snapshot GSC signale une baisse d'impressions (149 puis 101) sans démontrer de recul de classement : le signal reste « uncertain ». La lacune éditoriale indépendante est vérifiée : **le guide donne encore les horaires généraux de la patinoire antérieurs au 4 décembre**, alors que l'exploitant publie des plages spécifiques du 4 au 18 décembre et pendant les vacances. **Le parcours lumineux ferme les 24, 25 et 31 décembre, mais la patinoire reste ouverte**, un choix crucial pour éviter un déplacement inutile. Les Féeries commencent aujourd'hui, 4 décembre.

## Décision du lecteur
Savoir quelle activité est accessible le jour choisi, comparer billet daté, liberté, pack famille/groupe ou combiné sans payer inutilement, et prévoir les horaires, l'équipement et l'accès correspondant à chaque expérience.

## Faits à traiter
- Distinguer strictement les calendriers : **Féeries du 4 décembre au 2 janvier**, 18 h–22 h selon l'organisateur, fermées les lundis et mardis hors vacances et les **24, 25, 31 décembre**. **Patinoire du 4 au 18 décembre** : mardi-vendredi 12 h–22 h, samedi-dimanche 10 h–22 h, lundi fermé. **Du 19 décembre au 3 janvier** : tous les jours 10 h–22 h, sauf **24 et 25 décembre 10 h–19 h** et **31 décembre 10 h–20 h**. Les deux activités ont leurs propres billets, horaires et points d'entrée.
- La fiche Fever des Féeries confirme les billets plein, réduit, liberté et pack d'au moins quatre personnes ; comparer le vrai total pour la famille, mentionner la gratuité des moins de 3 ans avec justificatif. L'organisateur explique qu'un retard sur un billet daté peut être accepté **à une autre heure le même jour** et qu'un billet liberté garantit l'accès à une date/heure choisies ; vérifier la cohérence avec les conditions affichées lors de l'achat de l'édition Noël (certaines FAQ portent encore les anciens noms « Parc Enchanté / Parc de l'Étrange »). Ne pas annoncer une gratuité ni des remises non garanties. Le combiné avec patinoire existe sur Fever mais l'accès à la glace n'est pas compris dans le seul billet des Féeries.
- Préserver les repères utiles déjà présents : durée environ une heure, parcours extérieur, bruit et effets pyrotechniques, créneaux feux d'artifice de 19 h 30/21 h susceptibles de changer, poussettes/PMR avec limites, pas de consigne, météo, réservation distincte pour patiner, gants obligatoires et location de patins comprise, tarifs par âge et selon l'heure, transport et **entrées différentes**.
- Décrire explicitement le cas d'une famille qui vient le **24, 25 ou 31 décembre** : patinoire possible suivant le créneau, mais **pas de Féeries**, même si l'on souhaite acheter un billet combiné. Ne pas confondre 2 janvier, dernière date des Féeries, et 3 janvier, période de patinoire.
- Conserver l'hôtel familial Adagio Paris Centre Tour Eiffel, sans promettre de disponibilité, et le lien interne vers l'Odyssée Lumineuse au Parc floral.

## Sources de départ
- Exploitant des Féeries, horaires, accès et conditions : https://leparcenchante.fr/
- Exploitant de Patins en Folie, nouveaux horaires datés et conditions : https://patinsenfolie.com/
- Billetterie Féeries (Fever) : https://feverup.com/m/814646
- Billetterie Patins en Folie (Fever) : https://feverup.com/m/825958
- Hébergement familial existant : https://www.booking.com/hotel/fr/pierre-vacacnces-city-paris-tour-eiffel.fr.html

## Affiliation
Aucune offre du même spectacle identifiée sur les plateformes partenaires de visites consultées : ne pas substituer une autre activité à la réservation principale. Garder l'offre Booking.com existante à proximité raisonnable pour un séjour en famille. Les billetteries Fever servent à vérifier la disponibilité et les tarifs de l'expérience, sans les décrire comme des partenaires affiliés.

## Continuations internes
- Préserver le lien vers le guide Fam Space des transports à Paris pour les titres de transport, sans redévelopper les forfaits.
- Préserver le lien vers l'Odyssée Lumineuse au Parc floral comme autre parcours lumineux, sans confondre ses dates et sa billetterie.
- Garder un seul article pour les Féeries et la patinoire au parc André-Citroën : corriger l'information actuelle plutôt que créer un doublon.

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
