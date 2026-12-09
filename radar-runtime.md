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
title: "Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois"
subtitle: Des jeux pour les 3-6 ans aux parcours en hauteur, les repères pour organiser une sortie avec des enfants d’âges différents.
summary: À Saint-Paul, Enlèr Pied’Bois propose jeux et accrobranche en forêt. Tarifs, âges, accompagnement et horaires pour préparer la sortie en famille.
slug: accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois
status: published
publishedAt: 2026-11-26T00:52:26+01:00
updatedAt: null
category: activites
readingTime: 4
publicationOrigin: region
location:
  city: Saint-Paul
  department: La Réunion
  region: La Réunion
topic:
  key: activites|saint-paul|accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois|2026
  keywords:
    - accrobranche Maïdo en famille
    - Enlèr Pied’Bois
    - activité enfants La Réunion
image:
  src: /images/articles/2026/11/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois.webp
  alt: Forêt des Hauts-sous-le-Vent le long de la route forestière du Maïdo à La Réunion
sources:
  - title: "Enlèr Pied’Bois: présentation du parc"
    url: https://www.enler-pied-bois.re/
  - title: "Enlèr Pied’Bois: formule Marmay"
    url: https://www.enler-pied-bois.re/formules/formule-marmay
  - title: "Enlèr Pied’Bois: formule Jeun’ Jen"
    url: https://www.enler-pied-bois.re/formules/formule-jeun-jen
  - title: "Enlèr Pied’Bois: formule Gran Moun’"
    url: https://www.enler-pied-bois.re/formules/formule-gran-moun
  - title: "Enlèr Pied’Bois: horaires et contact"
    url: https://www.enler-pied-bois.re/contact
  - title: "Enlèr Pied’Bois: équipements et services sur place"
    url: https://www.enler-pied-bois.re/a-propos
  - title: "Comité réunionnais du tourisme: accrobranche du Maïdo"
    url: https://www.reunion.fr/offres/enler-pied-bois-accrobranche-du-maido-saint-paul-fr-4854395/
  - title: "Météo-France: prévisions pour Petite France"
    url: https://meteofrance.re/fr/meteo/petite-france/15jours
affiliate:
  enabled: true
  type: travel
  destination: Saint-Paul
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(11)/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/index.md
  targetSha: 1c915bcc947f6aa4621d826a42ab5d10011b77ce
  targetUrl: /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/
  decision: Choisir les formules et le bon nombre d'accompagnateurs pour des enfants d'âges différents, connaître le budget réellement applicable à un groupe d'au moins dix places et anticiper un besoin particulier d'accessibilité avant de réserver.
  affiliationPotential: Conserver l'offre KKday Gran Moun' déjà présente pour les participants de 12 ans et plus (l'adéquation des dates et du prix reste à contrôler) ainsi que la piste Booking L'Escale des Bambous à Saint-Paul (disponibilités et couchages non vérifiés); ne pas suggérer les billets KKday pour les enfants de moins de 12 ans.
  gsc:
    retrievedAt: 2026-12-09T08:49:49.706Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Visibilité récente : 39 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-28
    peakEnd: 2026-11-30
    recentStart: 2026-12-05
    recentEnd: 2026-12-07
    peakImpressions: 39
    recentImpressions: 12
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.385
    focusQueries:
      - accrobranche reunion maido
      - accrobranche 974 maïdo
      - accrobranche maido
      - accro branche maido
      - accrobranche maïdo
---

<!-- article-image-credit -->
*Photo: [© Geolina](https://commons.wikimedia.org/wiki/File:Tamarindenwald_Route_Forestaire_Maido_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Sur la route du Maïdo, dans les hauteurs de Saint-Paul, à l’ouest de La Réunion, Enlèr Pied’Bois propose une sortie en forêt entre jeux et accrobranche. Ponts suspendus, tyroliennes et parcours de difficulté progressive attendent les plus grands, tandis que les enfants de 3 à 6 ans disposent d’une aire de jeux distincte.

Cette diversité permet d’envisager la sortie avec une fratrie. Le point à régler avant de réserver: qui accompagne chaque enfant, au sol ou dans les arbres?

## Trois formules selon l’âge et les parcours

**De 3 à 6 ans, Marmay donne accès à une aire de jeux pour 13 € par enfant.** Les accompagnateurs entrent gratuitement dans cette zone. C’est l’espace des plus jeunes, distinct des parcours d’accrobranche des aînés.

**De 7 à 11 ans, Jeun’ Jen coûte 17 € et comprend sept parcours de niveaux progressifs.** Un adulte disposant de la formule Gran Moun’ doit obligatoirement accompagner les enfants. Il faut donc prévoir un adulte qui participe à l’activité.

**Pour les plus grands et les adultes, Gran Moun’ coûte 23 €.** Elle inclut les parcours de Jeun’ Jen ainsi qu’un parcours sportif supplémentaire accessible dès 12 ans.

Pour les participants de 12 ans et plus, vous pouvez [consulter l’offre Gran Moun’ d’Enlèr Pied’Bois sur KKday](https://www.kkday.com/fr/product/784198). Cette offre est indiquée comme ne convenant pas aux moins de 12 ans. Avec des enfants plus jeunes, faites confirmer par le parc la compatibilité des créneaux et les modalités d’accompagnement avant de payer.

Le parc affiche aussi des **tarifs de groupe à partir de dix personnes**: 11 € par enfant pour Marmay, 15 € par enfant pour Jeun’ Jen et 20 € par participant pour Gran Moun’. Avant de réserver, faites confirmer si les différentes formules peuvent être cumulées pour atteindre ce seuil, ainsi que les conditions applicables aux accompagnateurs. Pour Gran Moun’, KKday annonce également une réduction de groupe, dont le montant est à vérifier lors de la réservation.

Les tarifs indiqués sont ceux du parc; le prix KKday est à vérifier séparément. **La carte bancaire n’est pas acceptée sur place**: prévoyez un autre moyen de paiement pour les achats à régler au parc.

## Avec une fratrie, prévoir les accompagnateurs

Si un enfant relève de Marmay et un autre de Jeun’ Jen, prévoyez de préférence deux adultes: l’un auprès du petit, l’autre sur les parcours avec le plus grand. Avec un seul adulte, demandez au parc quelle organisation est possible avant d’acheter les entrées. Pour plusieurs enfants de 7 à 11 ans, faites également préciser le nombre d’adultes nécessaire.

L’envie de prendre de la hauteur varie d’un enfant à l’autre. Présentez les parcours comme une occasion d’essayer et de progresser à son rythme. Le parc fournit casque et harnais, ajustés par son équipe, et inclut une initiation à l’utilisation du matériel. Cette préparation fait partie du temps à prévoir sur place.

Pour une personne en situation de handicap, le parc indique sur sa [page de présentation](https://www.enler-pied-bois.re/a-propos) un accueil avec l’accompagnement d’une structure agréée, selon les capacités de la personne et la nature du handicap. Contactez l’équipe avant de réserver pour déterminer les activités et les modalités d’accompagnement adaptées à votre situation.

## Arriver à temps pour le départ

Les horaires publiés par le parc distinguent l’ouverture du site et les départs sur les parcours:

- **Hors vacances scolaires, le mercredi:** ouverture de 9 h à 13 h, avec des départs entre 9 h et 10 h.
- **Hors vacances scolaires, le samedi et le dimanche:** ouverture de 9 h à 16 h, avec des départs entre 9 h et 13 h.
- **Pendant les vacances scolaires de La Réunion:** ouverture quotidienne de 9 h à 16 h, avec des départs entre 9 h et 13 h.

Une ouverture jusqu’à 16 h ne permet donc pas de commencer l’activité en milieu d’après-midi.

Pour préparer votre venue, contactez le parc au **06 92 32 53 86** ou à **resa.ELPB@gmail.com**. Indiquez l’âge des enfants et le nombre d’adultes prêts à grimper, puis faites confirmer le créneau et l’heure d’arrivée demandée pour l’équipement.

Un départ le matin permet d’envisager un repas sur place après l’activité. Le parc annonce le snack **La Kabane des Cryptomérias** et une aire de pique-nique ombragée. Vérifiez l’ouverture du snack si vous comptez y déjeuner.

## Rejoindre le parc et préparer les affaires

Le parc se trouve sur la **route forestière n° 68 des Cryptomérias**, à Saint-Paul. L’itinéraire indiqué par le Comité réunionnais du tourisme suit la route du Maïdo depuis Saint-Paul, traverse Le Guillaume puis Petite France, et bifurque à gauche après le restaurant Chez Doudou, vers la forêt de Sans Soucis. Cette route forestière mène à l’entrée du parc, sans monter jusqu’au belvédère du Maïdo.

Pour organiser le trajet pendant un séjour, notre guide [bus ou voiture à La Réunion en famille](/articles/vie-pratique/bus-ou-voiture-a-la-reunion-organiser-ses-deplacements-en-famille/) aide à comparer les déplacements jusqu’à l’adresse de l’activité.

Prévoyez des chaussures fermées qui tiennent bien au pied, des vêtements permettant de bouger, de l’eau et une couche chaude pour les pauses. Une protection contre la pluie peut aussi être utile.

Avant de quitter le littoral, consultez les [prévisions de Météo-France pour Petite France](https://meteofrance.re/fr/meteo/petite-france/15jours), sur l’itinéraire de montée. Le temps dans les Hauts peut différer de celui de la côte. En cas de météo incertaine, appelez le parc pour confirmer le maintien de l’activité avant de prendre la route.

## Prolonger la sortie par une nuit à Saint-Paul

Si cette sortie s’intègre à un week-end dans l’Ouest, [L’Escale des Bambous à Saint-Paul est une piste à examiner sur Booking.com](https://www.booking.com/hotel/re/escale-des-bambous.fr.html). Renseignez vos dates et l’âge des enfants pour vérifier les disponibilités, les couchages et le prix total. Regardez aussi le trajet entre l’hébergement et le parc pour organiser votre arrivée au créneau choisi.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/index.md

---
title: "Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois"
subtitle: Des jeux pour les 3-6 ans aux parcours en hauteur, les repères pour organiser une sortie avec des enfants d’âges différents.
summary: À Saint-Paul, Enlèr Pied’Bois propose jeux et accrobranche en forêt. Tarifs, âges, accompagnement et horaires pour préparer la sortie en famille.
slug: accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois
status: published
publishedAt: 2026-11-26T00:52:26+01:00
updatedAt: null
category: activites
readingTime: 4
publicationOrigin: region
location:
  city: Saint-Paul
  department: La Réunion
  region: La Réunion
topic:
  key: activites|saint-paul|accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois|2026
  keywords:
    - accrobranche Maïdo en famille
    - Enlèr Pied’Bois
    - activité enfants La Réunion
image:
  src: "/images/articles/2026/11/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois.webp"
  alt: "Forêt des Hauts-sous-le-Vent le long de la route forestière du Maïdo à La Réunion"
sources:
  - title: "Enlèr Pied’Bois: présentation du parc"
    url: https://www.enler-pied-bois.re/
  - title: "Enlèr Pied’Bois: formule Marmay"
    url: https://www.enler-pied-bois.re/formules/formule-marmay
  - title: "Enlèr Pied’Bois: formule Jeun’ Jen"
    url: https://www.enler-pied-bois.re/formules/formule-jeun-jen
  - title: "Enlèr Pied’Bois: formule Gran Moun’"
    url: https://www.enler-pied-bois.re/formules/formule-gran-moun
  - title: "Enlèr Pied’Bois: horaires et contact"
    url: https://www.enler-pied-bois.re/contact
  - title: "Enlèr Pied’Bois: équipements et services sur place"
    url: https://www.enler-pied-bois.re/a-propos
  - title: "Comité réunionnais du tourisme: accrobranche du Maïdo"
    url: https://www.reunion.fr/offres/enler-pied-bois-accrobranche-du-maido-saint-paul-fr-4854395/
  - title: "Météo-France: prévisions pour Petite France"
    url: https://meteofrance.re/fr/meteo/petite-france/15jours
affiliate:
  enabled: true
  type: travel
  destination: Saint-Paul
---
<!-- article-image-credit -->
*Photo: [© Geolina](https://commons.wikimedia.org/wiki/File:Tamarindenwald_Route_Forestaire_Maido_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Sur la route du Maïdo, dans les hauteurs de Saint-Paul, à l’ouest de La Réunion, Enlèr Pied’Bois propose une sortie en forêt entre jeux et accrobranche. Ponts suspendus, tyroliennes et parcours de difficulté progressive attendent les plus grands, tandis que les enfants de 3 à 6 ans disposent d’une aire de jeux distincte.

Cette diversité permet d’envisager la sortie avec une fratrie. Le point à régler avant de réserver: qui accompagne chaque enfant, au sol ou dans les arbres?

## Trois formules selon l’âge et les parcours

**De 3 à 6 ans, Marmay donne accès à une aire de jeux pour 13 € par enfant.** Les accompagnateurs entrent gratuitement dans cette zone. C’est l’espace des plus jeunes, distinct des parcours d’accrobranche des aînés.

**De 7 à 11 ans, Jeun’ Jen coûte 17 € et comprend sept parcours de niveaux progressifs.** Un adulte disposant de la formule Gran Moun’ doit obligatoirement accompagner les enfants. Il faut donc prévoir un adulte qui participe à l’activité.

**Pour les plus grands et les adultes, Gran Moun’ coûte 23 €.** Elle inclut les parcours de Jeun’ Jen ainsi qu’un parcours sportif supplémentaire accessible dès 12 ans.

Pour les participants de 12 ans et plus, vous pouvez [consulter l’offre Gran Moun’ d’Enlèr Pied’Bois sur KKday](https://www.kkday.com/fr/product/784198). Cette offre est indiquée comme ne convenant pas aux moins de 12 ans. Avec des enfants plus jeunes, faites confirmer par le parc la compatibilité des créneaux et les modalités d’accompagnement avant de payer.

Ces montants sont les tarifs unitaires affichés par le parc. **La carte bancaire n’est pas acceptée sur place**: prévoyez un autre moyen de paiement pour les achats à régler au parc.

## Avec une fratrie, prévoir les accompagnateurs

Si un enfant relève de Marmay et un autre de Jeun’ Jen, prévoyez de préférence deux adultes: l’un auprès du petit, l’autre sur les parcours avec le plus grand. Avec un seul adulte, demandez au parc quelle organisation est possible avant d’acheter les entrées. Pour plusieurs enfants de 7 à 11 ans, faites également préciser le nombre d’adultes nécessaire.

L’envie de prendre de la hauteur varie d’un enfant à l’autre. Présentez les parcours comme une occasion d’essayer et de progresser à son rythme. Le parc fournit casque et harnais, ajustés par son équipe, et inclut une initiation à l’utilisation du matériel. Cette préparation fait partie du temps à prévoir sur place.

## Arriver à temps pour le départ

Les horaires publiés par le parc distinguent l’ouverture du site et les départs sur les parcours:

- **Hors vacances scolaires, le mercredi:** ouverture de 9 h à 13 h, avec des départs entre 9 h et 10 h.
- **Hors vacances scolaires, le samedi et le dimanche:** ouverture de 9 h à 16 h, avec des départs entre 9 h et 13 h.
- **Pendant les vacances scolaires de La Réunion:** ouverture quotidienne de 9 h à 16 h, avec des départs entre 9 h et 13 h.

Une ouverture jusqu’à 16 h ne permet donc pas de commencer l’activité en milieu d’après-midi.

Pour préparer votre venue, contactez le parc au **06 92 32 53 86** ou à **resa.ELPB@gmail.com**. Indiquez l’âge des enfants et le nombre d’adultes prêts à grimper, puis faites confirmer le créneau et l’heure d’arrivée demandée pour l’équipement.

Un départ le matin permet d’envisager un repas sur place après l’activité. Le parc annonce le snack **La Kabane des Cryptomérias** et une aire de pique-nique ombragée. Vérifiez l’ouverture du snack si vous comptez y déjeuner.

## Rejoindre le parc et préparer les affaires

Le parc se trouve sur la **route forestière n° 68 des Cryptomérias**, à Saint-Paul. L’itinéraire indiqué par le Comité réunionnais du tourisme suit la route du Maïdo depuis Saint-Paul, traverse Le Guillaume puis Petite France, et bifurque à gauche après le restaurant Chez Doudou, vers la forêt de Sans Soucis. Cette route forestière mène à l’entrée du parc, sans monter jusqu’au belvédère du Maïdo.

Pour organiser le trajet pendant un séjour, notre guide [bus ou voiture à La Réunion en famille](/articles/vie-pratique/bus-ou-voiture-a-la-reunion-organiser-ses-deplacements-en-famille/) aide à comparer les déplacements jusqu’à l’adresse de l’activité.

Prévoyez des chaussures fermées qui tiennent bien au pied, des vêtements permettant de bouger, de l’eau et une couche chaude pour les pauses. Une protection contre la pluie peut aussi être utile.

Avant de quitter le littoral, consultez les [prévisions de Météo-France pour Petite France](https://meteofrance.re/fr/meteo/petite-france/15jours), sur l’itinéraire de montée. Le temps dans les Hauts peut différer de celui de la côte. En cas de météo incertaine, appelez le parc pour confirmer le maintien de l’activité avant de prendre la route.

## Prolonger la sortie par une nuit à Saint-Paul

Si cette sortie s’intègre à un week-end dans l’Ouest, [L’Escale des Bambous à Saint-Paul est une piste à examiner sur Booking.com](https://www.booking.com/hotel/re/escale-des-bambous.fr.html). Renseignez vos dates et l’âge des enfants pour vérifier les disponibilités, les couchages et le prix total. Regardez aussi le trajet entre l’hébergement et le parc pour organiser votre arrivée au créneau choisi.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/ | Kayak transparent à Trou d’Eau: découvrir le lagon en famille | activites | Saint-Paul, La Réunion, La Réunion
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | Visiter la Cité du Volcan en famille à La Réunion | voyages | Le Tampon, La Réunion, La Réunion
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine? | cuisine | Saint-Leu, La Réunion, La Réunion
- /articles/maison/ameliorer-son-logement-a-la-reunion-qui-peut-demander-l-aide-departementale/ | Améliorer son logement à La Réunion: qui peut demander l'aide départementale? | maison | Saint-Denis, La Réunion, La Réunion
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/parentalite/kaz-1000-jours-au-port-ateliers-gratuits-pour-les-futurs-et-jeunes-parents/ | Kaz’1000 jours au Port: ateliers gratuits pour les futurs et jeunes parents | parentalite | Le Port, La Réunion, La Réunion
- /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois | activites | Saint-Paul, La Réunion, La Réunion
- /articles/voyages/cilaos-en-famille-que-voir-en-une-journee-ou-avec-une-nuit-sur-place/ | Cilaos en famille: que voir en une journée ou avec une nuit sur place | voyages | Cilaos, La Réunion, La Réunion
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/sorties/aquarium-reunion-fermeture-2026-visite-famille/ | Aquarium de La Réunion fermé depuis le 17 août 2026: quand pourra-t-on revenir en famille ? | sorties | Saint-Gilles-les-Bains, La Réunion, La Réunion
- /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/ | Parc animalier de La Barben en famille: préparer sa visite en hiver | activites | La Barben, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/musee-du-pruneau-a-lafitte-sur-lot-une-visite-ludique-en-famille/ | Musée du Pruneau à Lafitte-sur-Lot: une visite ludique en famille | activites | Lafitte-sur-Lot, Lot-et-Garonne, Nouvelle-Aquitaine
- /articles/activites/chateau-de-carrouges-en-famille-du-donjon-aux-appartements-meubles/ | Château de Carrouges en famille: du donjon aux appartements meublés | activites | Carrouges, Orne, Normandie
- /articles/activites/planetarium-de-saint-etienne-en-famille-quelles-seances-choisir-selon-l-age-des-enfants/ | Planétarium de Saint-Étienne en famille: quelles séances choisir selon l'âge des enfants? | activites | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/activites/depuis-sagone-decouvrir-le-maquis-corse-en-4x4-avec-des-enfants/ | Depuis Sagone, découvrir le maquis corse en 4x4 avec des enfants | activites | Corse-du-Sud, Corse
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/activites/aquarium-marin-de-tregastel-en-famille-decouvrir-les-animaux-de-la-manche/ | Aquarium marin de Trégastel en famille: découvrir les animaux de la Manche | activites | Trégastel, Côtes-d'Armor, Bretagne
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/futuroscope-en-famille-choisir-les-attractions-selon-la-taille-et-les-envies/ | Futuroscope en famille: choisir les attractions selon la taille et les envies | activites | Chasseneuil-du-Poitou, Vienne, Nouvelle-Aquitaine
- /articles/activites/petits-architectes-a-la-villa-savoye-de-poissy-une-visite-en-famille/ | Petits architectes à la villa Savoye de Poissy: une visite en famille | activites | Poissy, Yvelines, Île-de-France

### Historique Radar lié

- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | 2026-11-12T22:37:09.211Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
