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
title: Près de Saint-Florent, découvrir la Corse en ULM avec un ado
subtitle: Appareil, paysages, budget et météo pour préparer un premier vol avec un adolescent
summary: Près de Saint-Florent, un vol en ULM révèle le golfe et le maquis. Les repères pour choisir l’appareil et préparer cette expérience avec un ado.
slug: pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado
status: published
publishedAt: 2026-11-23T05:03:01+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: Haute-Corse
  region: Corse
topic:
  key: voyages|haute-corse|pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado|2026
  keywords:
    - ULM Saint-Florent
    - Corse avec un adolescent
    - vol découverte Haute-Corse
image:
  src: /images/articles/2026/11/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado.webp
  alt: Vue panoramique du port et de la vieille ville de Saint-Florent en Haute-Corse
sources:
  - title: Altore, appareils, parcours et conditions des vols en ULM
    url: https://www.altore.com/ulm
  - title: Office de tourisme de Saint-Florent, l’Agriate
    url: https://www.corsica-saintflorent.com/lagriate/
  - title: Résidence Catalina, hébergements et services
    url: https://www.residence-catalina.com/
affiliate:
  enabled: true
  type: travel
  destination: Haute-Corse
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/index.md
  targetSha: ba9f738673cbd407b16400eae3ecb38699e239b3
  targetUrl: /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/
  decision: Choisir un premier vol en ULM adapté à son adolescent, puis rejoindre la bonne plateforme au bon moment sans confondre les points de départ ni les conditions de réservation.
  affiliationPotential: Conserver l'offre de vol GetYourGuide et l'hébergement Résidence Catalina sur Booking.com déjà présents. Vérifier leurs disponibilités et conditions avant de conseiller une réservation; ne pas remplacer le lien partenaire par la billetterie directe de l'opérateur.
  gsc:
    retrievedAt: 2026-12-03T10:45:23.799Z
    dataThrough: 2026-12-01
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-25
    peakEnd: 2026-11-27
    recentStart: 2026-11-29
    recentEnd: 2026-12-01
    peakImpressions: 23
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.059
    focusQueries:
      - corsica ulm saint florent
      - vol touristique / ulm corse-du-sud
      - vol touristique / ulm haute-corse
      - vol touristique ulm haute-corse
      - ulm corse
---

## Mission retenue
Refresh ciblé du guide de vol en ULM autour de Saint-Florent avec un adolescent. Clarifier les lieux de départ, la saison des appareils et l'organisation du rendez-vous, sans refaire tout l'article.

## Pourquoi cette mission
Le snapshot GSC signale une baisse rapide de 23 à 7 impressions sur les fenêtres comparées, avec diagnostic `uncertain`: aucune cause SEO démontrée. L'article déjà publié explique l'âge et le tarif, mais se contente de demander de confirmer le point de départ. L'opérateur Altore précise pourtant plusieurs plateformes différentes: cette lacune concrète peut faire perdre du temps à une famille.

## Décision du lecteur
Savoir si l'adolescent remplit les conditions de l'offre, quel appareil et quelle période choisir, où se rendre effectivement après confirmation du rendez-vous et comment gérer un éventuel report météo.

## Faits à traiter
- Distinguer les plateformes Altore: plage de la Roya à Saint-Florent pour l'ULM hydro **de juin à septembre**, Domaine Aliso Rossi à environ 10 minutes de Saint-Florent et Lac de Padule à environ 15 minutes. L'opérateur choisit le site selon les conditions; aucune plateforme ne doit être annoncée comme garantie pour tous les vols.
- L'offre GetYourGuide présente comme point de rendez-vous l'accès à la plateforme proche du Domaine Aliso Rossi depuis le rond-point du Leclerc, tandis que l'opérateur exploite plusieurs sites. Après achat, le client doit téléphoner pour confirmer date, heure et emplacement exact avant de prendre la route. Le transport vers la plateforme n'est pas compris dans l'offre. Éviter de reproduire un itinéraire long et fragile.
- Distinguer le canal partenaire (14 ans minimum, 100 kg maximum selon l'offre) de l'opérateur (âge minimal de 12 ans, limite 100 kg): ne pas prétendre qu'un jeune de 12 ou 13 ans est éligible via GetYourGuide.
- Pour les réservations directes seulement, Altore conseille de téléphoner environ cinq à six jours avant le vol souhaité, avec ajustement météo; ne pas appliquer automatiquement ce délai au parcours GetYourGuide.
- Préserver les deux types d'ULM disponibles toute l'année sous réserve de météo, le fait qu'un ULM ne transporte qu'un passager avec pilote, les itinéraires et durées, les montants avec leur date et les différences selon le canal, la vidéo optionnelle, la marge météo et les conseils d'attente, les images et licences, l'hébergement Catalina et le lien vers Murato. Alléger les répétitions plutôt que rallonger l'article.

## Sources de départ
- Exploitant Altore, plateformes, saisons, conditions et tarifs: https://www.altore.com/ulm
- Offre partenaire réellement identifiée, lieu de rendez-vous et restrictions: https://www.getyourguide.com/fr-fr/saint-florent-l164597/vol-en-ulm-en-haute-corse-t1076496/

## Affiliation
Conserver le vol GetYourGuide pour l'activité principale et la Résidence Catalina sur Booking.com pour une famille qui reste plusieurs nuits. Comparer les prestations sans suggérer que les offres à 135 € directement et à partir de 195 € via GetYourGuide sont interchangeables.

## Continuations internes
- Ne pas créer de nouvel article sur les pistes ULM: cette précision relève du guide existant.
- Laisser le guide de la balade gourmande à Murato traiter la sortie alternative au sol, sans la redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/index.md

---
title: Près de Saint-Florent, découvrir la Corse en ULM avec un ado
subtitle: Appareil, paysages, budget et météo pour préparer un premier vol avec un adolescent
summary: Près de Saint-Florent, un vol en ULM révèle le golfe et le maquis. Les repères pour choisir l’appareil et préparer cette expérience avec un ado.
slug: pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado
status: published
publishedAt: 2026-11-23T05:03:01+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: Haute-Corse
  region: Corse
topic:
  key: voyages|haute-corse|pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado|2026
  keywords:
    - ULM Saint-Florent
    - Corse avec un adolescent
    - vol découverte Haute-Corse
image:
  src: "/images/articles/2026/11/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado.webp"
  alt: "Vue panoramique du port et de la vieille ville de Saint-Florent en Haute-Corse"
sources:
  - title: Altore, appareils, parcours et conditions des vols en ULM
    url: https://www.altore.com/ulm
  - title: Office de tourisme de Saint-Florent, l’Agriate
    url: https://www.corsica-saintflorent.com/lagriate/
  - title: Résidence Catalina, hébergements et services
    url: https://www.residence-catalina.com/
affiliate:
  enabled: true
  type: travel
  destination: Haute-Corse
---
<!-- article-image-credit -->
*Photo: [Pierre Bona](https://commons.wikimedia.org/wiki/File:Saint-Florent_panorama_du_port.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À proximité de Saint-Florent, en Haute-Corse, un vol découverte en ULM permet d’observer le golfe, les plages et les reliefs avec un pilote aux commandes. Pour un adolescent curieux d’aviation ou de paysages, c’est une autre façon de découvrir cette partie de la Corse. Avant de réserver, deux particularités comptent: chaque passager vole seul avec son pilote, et le rendez-vous dépend de la météo.

## Choisir l’appareil pour un premier vol

<!-- article-image-body:01 -->

![Autogire DTA J-RO avec rotor, illustrant ce type d'ULM sans représenter Altore](/images/articles/2026/11/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado-body-01.webp)

*Photo: [Pmau](https://commons.wikimedia.org/wiki/File:Autogire_J-RO_DTA_-_img_40649.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Chez Altore, l’opérateur local, le multiaxe ressemble à un petit avion et possède une cabine chauffée. L’autogire, reconnaissable à son rotor, demande de bien se couvrir hors été. Les deux volent toute l’année lorsque les conditions le permettent.

Avant l’achat, faites préciser l’appareil prévu et laissez votre ado poser ses questions. La découverte du cockpit et l’observation du littoral peuvent l’attirer différemment. S’il hésite, une discussion avec le pilote sera plus utile qu’un cadeau surprise.

**Chaque appareil accueille un pilote et un seul passager.** Pour voler tous les deux, un parent et son adolescent doivent donc réserver deux places dans des ULM distincts. Des départs en parallèle sont possibles, à confirmer avec l’opérateur. Sinon, demandez comment s’organisent les vols successifs et l’attente au sol.

## Du golfe au maquis de l’Agriate

<!-- article-image-body:02 -->

![Plage de Saleccia dans le désert des Agriates en Haute-Corse](/images/articles/2026/11/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado-body-02.webp)

*Photo: [Scata2b](https://commons.wikimedia.org/wiki/File:Plage_de_Saleccia_.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

En trente minutes, les parcours proposés par Altore permettent notamment de découvrir le Nebbiu et le golfe de Saint-Florent, ou de rejoindre l’Agriate. Une heure ouvre des possibilités plus étendues vers le Cap Corse ou L’Île-Rousse. L’itinéraire dépend toutefois de l’appareil et des conditions du jour.

Pour choisir, indiquez au pilote ce que vous aimeriez surtout observer: plages, villages ou reliefs. Une première expérience n’exige pas forcément le circuit le plus long.

À l’ouest du golfe, l’Agriate offre davantage qu’un paysage de plages sauvages. Cette étendue de maquis et de crêtes possède aussi un passé agricole et pastoral. L’[office de tourisme de Saint-Florent](https://www.corsica-saintflorent.com/lagriate/) rappelle qu’elle fut surnommée le «grenier à blé» par les habitants du Cap Corse et accueillait les transhumances. De quoi regarder autrement ce territoire souvent appelé «désert des Agriates».

## Quel budget et quelles conditions de réservation?

Au 23 novembre 2026, le [vol de trente minutes avec Altore sur GetYourGuide](https://www.getyourguide.com/fr-fr/saint-florent-l164597/vol-en-ulm-en-haute-corse-t1076496/) est affiché **à partir de 195 € par personne**, soit 390 € pour un parent et un ado à ce tarif. Le briefing et le vol avec pilote sont compris. Les photos et vidéos sont proposées en option.

Cette offre est accessible **dès 14 ans** et exclut les personnes pesant plus de 100 kg. Le site d’Altore annonce, lui, un âge minimum de 12 ans. Pour la réservation présentée ici, retenez les conditions de GetYourGuide, sans supposer que le seuil de l’opérateur s’y applique.

Les prix diffèrent également selon le canal: Altore affiche directement 135 € pour trente minutes et 220 € pour une heure en multiaxe ou autogire. Ces montants ne suffisent pas à établir que les formules sont identiques. Comparez l’appareil, la durée de vol, les prestations et les conditions d’annulation avant de payer.

## Prévoir le rendez-vous et une marge météo

Après une réservation sur GetYourGuide, la fiche demande de téléphoner à l’opérateur pour fixer le jour et l’heure selon les conditions météorologiques. Faites confirmer le point de départ et le temps total à prévoir sur place, briefing et installation compris.

Placez de préférence l’activité au début du séjour pour conserver une possibilité de report. Demandez aussi ce qui est prévu si aucun nouveau créneau ne convient avant votre départ, notamment pour le remboursement. Cette souplesse facilite l’organisation sans garantir le décollage.

Pour passer plusieurs nuits sur place, la [Résidence Catalina à Saint-Florent sur Booking.com](https://www.booking.com/hotel/fr/residence-catalina.fr.html) propose une piste pratique avec ses appartements équipés d’une cuisine et ses parkings privés. L’établissement annonce une ouverture toute l’année. Renseignez vos dates et l’âge de votre ado, puis vérifiez les couchages et les conditions d’annulation du logement choisi.

Pour une autre journée dans le Nebbiu, notre guide de la [balade gourmande autour de la châtaigne à Murato](/articles/cuisine/a-nebbiulinca-a-murato-faut-il-reserver-la-balade-gourmande-autour-de-la-chataigne/) présente une découverte au sol, elle aussi à organiser sur réservation.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/evenements/citatella-in-festa-bastia-2026-famille/ | Citatella in Festa 2026 à Bastia: préparer la fête du 15 août en famille | evenements | Bastia, Haute-Corse, Corse
- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/activites/palais-fesch-a-ajaccio-decouvrir-la-peinture-en-famille/ | Palais Fesch à Ajaccio: découvrir la peinture en famille | activites | Ajaccio, Corse-du-Sud, Corse
- /articles/bons-plans/propriano-en-famille-une-chasse-au-tresor-gratuite-pour-decouvrir-la-ville/ | Propriano en famille: une chasse au trésor gratuite pour découvrir la ville | bons-plans | Propriano, Corse-du-Sud, Corse
- /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | Près de Saint-Florent, découvrir la Corse en ULM avec un ado | voyages | Haute-Corse, Corse
- /articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/ | Mariana en famille: du musée aux vestiges de la cité antique | sorties | Lucciana, Haute-Corse, Corse
- /articles/bons-plans/train-de-balagne-en-famille-arrets-plages-et-tarifs-entre-calvi-et-l-ile-rousse/ | Train de Balagne en famille: arrêts, plages et tarifs entre Calvi et L'Île-Rousse | bons-plans | Haute-Corse, Corse
- /articles/maison/a-venaco-composter-en-famille-avec-ou-sans-jardin/ | À Venaco, composter en famille avec ou sans jardin | maison | Venaco, Haute-Corse, Corse
- /articles/cuisine/a-nebbiulinca-a-murato-faut-il-reserver-la-balade-gourmande-autour-de-la-chataigne/ | A Nebbiulinca à Murato: faut-il réserver la balade gourmande autour de la châtaigne? | cuisine | Murato, Haute-Corse, Corse
- /articles/maison/encombrants-a-bastia-ou-deposer-meubles-electromenager-et-dechets-verts/ | Encombrants à Bastia: où déposer meubles, électroménager et déchets verts | maison | Bastia, Haute-Corse, Corse
- /articles/voyages/calvi-en-famille-quel-budget-prevoir-selon-vos-activites/ | Calvi en famille: quel budget prévoir selon vos activités | voyages | Calvi, Haute-Corse, Corse
- /articles/voyages/ilet-chancel-en-famille-kayak-iguanes-et-vestiges/ | Îlet Chancel en famille: kayak, iguanes et vestiges | voyages | Le Robert, Martinique, Martinique
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/voyages/domaine-de-dienne-en-famille-quel-hebergement-insolite-choisir/ | Domaine de Dienné en famille: quel hébergement insolite choisir? | voyages | Dienné, Vienne, Nouvelle-Aquitaine
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | Alligator Bay en famille: découvrir les reptiles et préparer sa visite | voyages | Beauvoir, Manche, Normandie
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
