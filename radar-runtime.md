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
title: "Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt"
subtitle: Une escapade au départ du dégrad de la Comté, à préparer selon l’âge et l’aisance dans l’eau des enfants
summary: À Roura, rejoignez Le Sourou en pirogue pour une journée entre kayak et sentiers forestiers. Accès, accueil des enfants, déjeuner et réservation.
slug: le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret
status: published
publishedAt: 2026-11-24T20:10:02+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Roura
  department: Guyane
  region: Guyane
topic:
  key: sorties|roura|le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret|2026
  keywords:
    - Le Sourou en famille
    - sortie nature à Roura
    - kayak en Guyane
image:
  src: /images/articles/2026/11/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret.webp
  alt: La rivière Comté à Roura, en Guyane, par temps de pluie
sources:
  - title: "Parc naturel régional de la Guyane: Le Sourou"
    url: https://parcnaturel-guyane.fr/producteur/le-sourou/
  - title: "Destination Parcs: Le Sourou"
    url: https://www.destination-parcs.fr/fr/fiche/hebergement-locatif/le-sourou-roura_TFO97310-HLO-20250422172340367/
  - title: "Bon Ti Koté: Journée Carbet, organisée par Le Sourou"
    url: https://bontikote.com/sorties/journee-carbet-ux2z
  - title: "Bon Ti Koté: Lodge Kunawalu à Roura, présentation par l’hébergeuse"
    url: https://bontikote.com/dormir/lodge-kunawalu-roura
affiliate:
  enabled: true
  type: travel
  destination: Roura
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/index.md
  targetSha: c60c6eecfc1cd1a18040b25c00d9d7deec5e20c6
  targetUrl: /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/
  decision: Choisir entre une journée avec ou sans kayak au Sourou, prévoir le budget familial et organiser les horaires de navette avant de réserver.
  affiliationPotential: Conserver les offres GetYourGuide et Booking.com existantes sous réserve de vérification de leur pertinence et de leur disponibilité.
  gsc:
    retrievedAt: 2026-12-07T09:36:37.317Z
    dataThrough: 2026-12-05
    signal: uncertain
    basis: "Visibilité récente : 50 impressions sur trois jours, puis 13 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-03
    recentEnd: 2026-12-05
    peakImpressions: 50
    recentImpressions: 13
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.121
    focusQueries:
      - le sourou guyane
      - le sourou
      - sourou guyane
      - camp sourou guyane
      - carbet le sourou guyane
---

## Mission retenue
Préciser les formules et la logistique de la journée au Sourou à Roura.

## Pourquoi cette mission
Baisse rapide de visibilité sans cause SEO démontrée. La fiche de l'exploitant distingue désormais deux formules et indique les horaires de navette, absents du guide actuel.

## Décision du lecteur
Choisir la formule adaptée aux enfants et anticiper le coût et la durée de la sortie.

## Faits à traiter
- Fiche hébergement publiée par Le Sourou : journée sans kayak 30 € adulte, 15 € enfant ; avec kayak 35 € adulte, 15 € enfant. Pour deux adultes et deux enfants, 90 € ou 100 € hors frais éventuels, sous réserve de confirmation des âges et conditions propres à chaque formule.
- Navettes annoncées à 10 h et 17 h 30 ; vérifier si le retour désigne le départ du camp ou l'arrivée à l'embarcadère. Ne pas garantir ces horaires pour toutes les offres.
- La fiche journée annonce des créneaux les 11 et 13 décembre 2026 ; ne pas promettre de places ni extrapoler l'ouverture pendant les fêtes. Destination Parcs annonce une fermeture de fin d'année sans dates précises.
- Préserver les restrictions de baignade et de kayak, la vérification des gilets et de l'âge, le parking PK35, les sentiers, le déjeuner non inclus, le matériel, les contacts, les crédits et l'hébergement existant.

## Sources de départ
- Exploitant : https://bontikote.com/dormir/le-sourou-roura
- Journée organisée par Le Sourou : https://bontikote.com/sorties/journee-carbet-ux2z
- Parc naturel régional : https://parcnaturel-guyane.fr/producteur/le-sourou/
- Destination Parcs : https://www.destination-parcs.fr/fr/fiche/hebergement-locatif/le-sourou-roura_TFO97310-HLO-20250422172340367/

## Affiliation
Conserver la réservation GetYourGuide et le Lodge Kunawalu sur Booking.com après contrôle. L'offre équivalente Expedia confirme les prestations et restrictions : https://www.expedia.com/things-to-do/carbet-le-sourou-kayaking-hiking.a51714858.activity-details . Ne pas ajouter de lien de réservation concurrent pour une offre équivalente.

## Continuations internes
Conserver le guide de la réserve Trésor après vérification de sa route.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/index.md

---
title: "Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt"
subtitle: Une escapade au départ du dégrad de la Comté, à préparer selon l’âge et l’aisance dans l’eau des enfants
summary: À Roura, rejoignez Le Sourou en pirogue pour une journée entre kayak et sentiers forestiers. Accès, accueil des enfants, déjeuner et réservation.
slug: le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret
status: published
publishedAt: 2026-11-24T20:10:02+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Roura
  department: Guyane
  region: Guyane
topic:
  key: sorties|roura|le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret|2026
  keywords:
    - Le Sourou en famille
    - sortie nature à Roura
    - kayak en Guyane
image:
  src: "/images/articles/2026/11/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret.webp"
  alt: "La rivière Comté à Roura, en Guyane, par temps de pluie"
sources:
  - title: "Parc naturel régional de la Guyane: Le Sourou"
    url: https://parcnaturel-guyane.fr/producteur/le-sourou/
  - title: "Destination Parcs: Le Sourou"
    url: https://www.destination-parcs.fr/fr/fiche/hebergement-locatif/le-sourou-roura_TFO97310-HLO-20250422172340367/
  - title: "Bon Ti Koté: Journée Carbet, organisée par Le Sourou"
    url: https://bontikote.com/sorties/journee-carbet-ux2z
  - title: "Bon Ti Koté: Lodge Kunawalu à Roura, présentation par l’hébergeuse"
    url: https://bontikote.com/dormir/lodge-kunawalu-roura
affiliate:
  enabled: true
  type: travel
  destination: Roura
---
<!-- article-image-credit -->
*Photo: [No machine-readable author provided. Arria Belli assumed (based on copyright claims).](https://commons.wikimedia.org/wiki/File:Comte_riviere_river.jpg) - [CC BY 2.5](https://creativecommons.org/licenses/by/2.5/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Roura, en Guyane, la sortie au Sourou commence par une demi-heure de pirogue. Ce camp forestier permet ensuite d’alterner kayak sur une crique, petit cours d’eau, et marche sur des sentiers botaniques. Entre deux activités, les carbets, des abris couverts ouverts sur l’extérieur, offrent un point de pause. Une façon de découvrir la forêt en famille sans consacrer toute la journée à la randonnée.

## Avant de réserver avec des enfants

**L’offre GetYourGuide est indiquée comme ne convenant pas aux personnes ne sachant pas nager ni aux personnes en fauteuil roulant.** Elle prévoit des gilets de sauvetage et des kayaks à une ou deux places, sans préciser l’âge minimal ni les tailles de gilets disponibles.

Indiquez au camp l’âge et le poids de chaque enfant, ainsi que son aisance dans l’eau. Faites confirmer son admission, le matériel adapté et la possibilité de partager un kayak avec un adulte.

Une fois ces points vérifiés, vous pouvez [consulter les disponibilités de la journée au Sourou sur GetYourGuide](https://www.getyourguide.com/cayenne-l142961/carbet-le-sourou-kayaking-hiking-tour-t1005479/). La formule comprend l’aller-retour en pirogue, les kayaks et l’accès aux installations du camp.

## Rejoindre le bon embarcadère

Le départ se fait au **dégrad de la Comté**, c’est-à-dire à l’embarcadère, au point kilométrique 35 de la RN2. La fiche de réservation y signale un grand parking. Préparez votre trajet vers ce rendez-vous plutôt que vers le bourg de Roura.

Comptez ensuite environ **30 minutes de pirogue jusqu’au camp**. Faites préciser les horaires d’embarquement et de retour avant de partir: votre temps sur place dépend de cette navette.

## Kayak ou sentier, composer sa journée

Le Parc naturel régional décrit des parcours forestiers d’environ **une heure ou deux heures**, ponctués de panneaux sur la biodiversité. Avec des enfants qui aiment s’arrêter pour observer, le parcours court permet de garder du temps pour le reste. Les durées annoncées restent des repères auxquels ajouter vos pauses.

Destination Parcs précise que la randonnée peut se faire de manière autonome ou accompagnée. Pour bénéficier d’explications avec un accompagnateur, renseignez-vous sur sa disponibilité et le prix éventuel lors de la réservation.

Le kayak permet d’explorer à votre rythme la crique qui borde le camp. Demandez à l’équipe le parcours autorisé et les consignes du jour avant de vous engager.

Inutile de tout enchaîner: choisissez une première activité, puis décidez de la suite selon l’énergie des enfants. La journée présentée par Le Sourou sur Bon Ti Koté prévoit aussi des jeux de société et un coin lecture dans le carbet principal.

## Apporter le déjeuner et protéger les affaires sèches

**Le déjeuner et les boissons sont à prévoir.** L’offre GetYourGuide annonce des tables, de la vaisselle, un barbecue et une plaque à gaz à disposition pour le repas. Un pique-nique prêt à manger permet de profiter de la pause sans passer du temps à cuisiner.

Dans le sac de la journée, prévoyez:

- de l’eau pour chacun, le déjeuner et une collation;
- des chaussures fermées pour les sentiers;
- un maillot, une serviette et des vêtements de rechange;
- un chapeau et une protection contre la pluie;
- une pochette ou un sac étanche pour les papiers, le téléphone et le change.

Gardez les vêtements secs séparés des affaires mouillées pour le retour en pirogue.

## Budget et ouverture à confirmer

À titre indicatif, la journée publiée par Le Sourou sur Bon Ti Koté affiche **35 € à partir de 13 ans et 15 € pour les enfants de 4 à 12 ans**, hors frais de service. Ces tranches tarifaires ne précisent pas les conditions d’accueil des moins de 4 ans et ne garantissent pas le prix proposé sur une autre plateforme. Vérifiez le total pour votre famille dans l’offre choisie.

Pour les vacances de Noël, anticipez un autre point: **Destination Parcs annonce une fermeture pendant les vacances de fin d’année**, sans dates précises. Faites confirmer l’ouverture avant d’organiser votre déplacement.

Pour vérifier ces éléments et l’accueil des enfants, les coordonnées du camp publiées par le Parc sont le **06 94 38 40 20** et **carbet.sourou@gmail.com**.

## Prolonger la sortie par une nuit à Roura

Si vous prévoyez un week-end, le Lodge Kunawalu, dans le bourg de Roura, dispose d’une cuisine et accueille jusqu’à quatre personnes selon la présentation de l’hébergeuse. Vous pouvez [consulter le Lodge Kunawalu sur Booking.com](https://www.booking.com/hotel/gf/lodge-kunawalu.fr.html). Vérifiez les couchages proposés pour votre famille et le trajet jusqu’au dégrad de la Comté.

Pour consacrer une autre journée à la forêt, notre guide de la [réserve Trésor à Roura en famille](/articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/) présente ses sentiers pédagogiques en accès libre.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/voyages/saul-en-famille-preparer-un-sejour-au-coeur-de-la-foret-guyanaise/ | Saül en famille: préparer un séjour au cœur de la forêt guyanaise | voyages | Saül, Guyane, Guyane
- /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage | sorties | Rémire-Montjoly, Guyane, Guyane
- /articles/voyages/azay-le-rideau-en-famille-une-journee-entre-chateau-et-troglodytes/ | Azay-le-Rideau en famille: une journée entre château et troglodytes | voyages | Azay-le-Rideau, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/maroni-parc-2026-saint-laurent-du-maroni-famille/ | Maroni Parc 2026 en Guyane: une sortie familiale gratuite jusqu’au 5 août | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/cuisine/couac-ou-cassave-lequel-choisir-pour-un-repas-familial-en-guyane/ | Couac ou cassave: lequel choisir pour un repas familial en Guyane? | cuisine | Cayenne, Guyane, Guyane
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | Centre spatial guyanais à Kourou: 3 expériences gratuites et un musée en famille | bons-plans | Kourou, Guyane, Guyane
- /articles/parentalite/aide-a-domicile-caf-en-guyane-qui-peut-la-demander-et-combien-reste-t-il-a-payer/ | Aide à domicile Caf en Guyane: qui peut la demander et combien reste-t-il à payer? | parentalite | Cayenne, Guyane, Guyane
- /articles/activites/vakans-o-peyi-remire-montjoly-2026/ | Vakans o péyi à Rémire-Montjoly: un accueil de loisirs pour les 3 à 12 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/activites/bouge-tes-vacances-remire-montjoly-2026/ | Bouge tes vacances 2026 à Rémire-Montjoly: le programme multisports pour les 6 à 13 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/pressoria-en-famille-a-ay-champagne-de-la-vigne-aux-bulles/ | Pressoria en famille à Aÿ-Champagne: de la vigne aux bulles | sorties | Aÿ-Champagne, Marne, Grand Est
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion

### Historique Radar lié

- refresh | /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | 2026-11-09T09:37:08.464Z
- refresh | /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | 2026-11-30T14:33:51.725Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
