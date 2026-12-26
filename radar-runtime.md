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
title: "Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois"
subtitle: Des jeux pour les 3-6 ans aux parcours en hauteur, les repères pour organiser une sortie avec des enfants d’âges différents.
summary: À Saint-Paul, Enlèr Pied’Bois propose jeux et accrobranche en forêt. Durée de 3 h sur les parcours, tarifs, âges, accompagnement et horaires des vacances pour préparer la sortie en famille.
slug: accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois
status: published
publishedAt: 2026-11-26T00:52:26+01:00
updatedAt: 2026-12-09T17:32:05.855Z
category: activites
readingTime: 5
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
  - title: "Office de tourisme de l’Ouest de La Réunion: test du parc Enlèr Pied’Bois"
    url: https://www.ouest-lareunion.com/on-a-teste-le-nouveau-parc-accrobranche-de-la-reunion
  - title: "Service-public.gouv.fr: calendrier des vacances scolaires 2026-2027"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F31952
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
  targetSha: e51ee0f42b7eb36b2db97b80bfd977ce0081a1fc
  targetUrl: /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/
  decision: Savoir, pendant les vacances d'été austral en cours à La Réunion, quel jour venir à Enlèr Pied'Bois, combien de temps prévoir sur place selon l'âge des enfants, et quelle formule choisir pour une fratrie
  affiliationPotential: Conserver l'offre KKday Gran Moun' (12 ans et plus) et l'hébergement Booking.com L'Escale des Bambous à Saint-Paul déjà présents, en revérifiant la fiche de l'hébergement (identité, deux chambres, couchages) par la recherche web si l'accès direct est bloqué, sans affirmer prix ni disponibilités
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: uncertain
    basis: "Visibilité récente : 47 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-11
    peakEnd: 2026-12-13
    recentStart: 2026-12-22
    recentEnd: 2026-12-24
    peakImpressions: 47
    recentImpressions: 16
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.063
    focusQueries:
      - accrobranche saint paul
      - accrobranche maido
      - accrobranche maido 974
      - acrobranche maido
      - maido accrobranche
reviewAt: 2027-02-01
---

<!-- article-image-credit -->
*Photo: [© Geolina](https://commons.wikimedia.org/wiki/File:Tamarindenwald_Route_Forestaire_Maido_2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Sur la route du Maïdo, dans les hauteurs de Saint-Paul, à l’ouest de La Réunion, Enlèr Pied’Bois propose une sortie en forêt entre jeux et accrobranche. Ponts suspendus, tyroliennes et parcours de difficulté progressive attendent les plus grands, tandis que les enfants de 3 à 6 ans disposent d’une aire de jeux distincte.

Cette diversité permet d’envisager la sortie avec une fratrie. Deux points à régler avant de réserver: qui accompagne chaque enfant, au sol ou dans les arbres, et quel créneau choisir pour bloquer environ trois heures sur les parcours.

## Trois formules selon l’âge et les parcours

**De 3 à 6 ans, Marmay donne accès à une aire de jeux pour 13 € par enfant.** Les accompagnateurs entrent gratuitement dans cette zone. C’est l’espace des plus jeunes, distinct des parcours d’accrobranche des aînés.

**De 7 à 11 ans, Jeun’ Jen coûte 17 € et comprend sept parcours de niveaux progressifs**, selon la formule publiée par le parc. Un adulte disposant de la formule Gran Moun’ doit obligatoirement accompagner les enfants. Il faut donc prévoir un adulte qui participe à l’activité.

**Pour les plus grands et les adultes, Gran Moun’ coûte 23 €.** Le parc indique un accès à huit parcours, incluant ceux de Jeun’ Jen, ainsi qu’un parcours sportif supplémentaire accessible dès 12 ans.

Pour les participants de 12 ans et plus, vous pouvez [consulter l’offre Gran Moun’ d’Enlèr Pied’Bois sur KKday](https://tp.media/r?campaign_id=633&marker=728434&p=9074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.kkday.com%2Ffr%2Fproduct%2F784198). Cette offre est indiquée comme ne convenant pas aux moins de 12 ans. Avec des enfants plus jeunes, faites confirmer par le parc la compatibilité des créneaux et les modalités d’accompagnement avant de payer.

Le parc affiche aussi des **tarifs de groupe à partir de dix places achetées**: 11 € par enfant pour Marmay, 15 € par enfant pour Jeun’ Jen et 20 € par participant pour Gran Moun’. Avant de réserver, faites confirmer si les différentes formules peuvent être cumulées pour atteindre ce seuil, ainsi que les conditions applicables aux accompagnateurs. Pour Gran Moun’, KKday annonce également une réduction de groupe, dont le montant est à vérifier lors de la réservation.

Les tarifs indiqués sont ceux du parc; le prix KKday est à vérifier séparément. **La carte bancaire n’est pas acceptée sur place**: prévoyez un autre moyen de paiement pour les achats à régler au parc.

## Avec une fratrie, prévoir les accompagnateurs

Si un enfant relève de Marmay et un autre de Jeun’ Jen, prévoyez de préférence deux adultes: l’un auprès du petit, l’autre sur les parcours avec le plus grand. Avec un seul adulte, demandez au parc quelle organisation est possible avant d’acheter les entrées. Pour plusieurs enfants de 7 à 11 ans, faites également préciser le nombre d’adultes nécessaire.

L’envie de prendre de la hauteur varie d’un enfant à l’autre. Présentez les parcours comme une occasion d’essayer et de progresser à son rythme. Le parc fournit casque et harnais, ajustés par son équipe, et inclut une initiation à l’utilisation du matériel. Cette préparation fait partie du temps à prévoir sur place.

Pour les personnes en situation de handicap, le parc indique un accueil **avec une structure agréée**, selon les capacités de la personne et le type de handicap. Le Comité réunionnais du tourisme classe toutefois le site comme **non accessible aux personnes à mobilité réduite**. Avant de réserver, contactez le parc pour savoir précisément quels espaces et parcours conviennent à votre situation. Ne présumez pas de l'accessibilité de l'ensemble des installations.

## Quel jour venir, et combien de temps prévoir

À La Réunion, les vacances d’été austral ont commencé le samedi 19 décembre 2026 et les cours reprennent le lundi 1er février 2027, selon le [calendrier officiel des vacances scolaires](https://www.service-public.gouv.fr/particuliers/vosdroits/F31952). Pendant cette période, le parc ouvre tous les jours. Les prochaines vacances après la 3e période courront du mardi 16 au mardi 30 mars 2027.

Les horaires publiés par le parc distinguent l’ouverture du site et les départs sur les parcours:

- **Pendant les vacances scolaires de La Réunion:** ouverture quotidienne de 9 h à 16 h, avec des départs entre 9 h et 13 h.
- **Hors vacances scolaires, le mercredi:** ouverture de 9 h à 13 h, avec des départs entre 9 h et 10 h.
- **Hors vacances scolaires, le samedi et le dimanche:** ouverture de 9 h à 16 h, avec des départs entre 9 h et 13 h.

Sur place, comptez environ **trois heures sur les parcours**: l’[office de tourisme de l’Ouest de La Réunion](https://www.ouest-lareunion.com/on-a-teste-le-nouveau-parc-accrobranche-de-la-reunion) indique que l’on peut arpenter les différents parcours pendant 3 h et refaire le même parcours avant de passer au niveau supérieur. Un départ à 13 h, dernier créneau des vacances et des week-ends, occupe donc l’après-midi jusqu’à la fermeture de 16 h. Un départ le matin laisse au contraire la place au repas sur place après l’activité. Une ouverture jusqu’à 16 h ne permet pas de commencer l’activité en milieu d’après-midi.

Pour préparer votre venue, contactez le parc au **06 92 32 53 86** ou à **resa.ELPB@gmail.com**. Indiquez l’âge des enfants et le nombre d’adultes prêts à grimper, puis faites confirmer le créneau et l’heure d’arrivée demandée pour l’équipement.

Le parc annonce le snack **La Kabane des Cryptomérias** et une aire de pique-nique ombragée. Le Comité réunionnais du tourisme signale également des **sanitaires communs**. Vérifiez l’ouverture du snack si vous comptez y déjeuner.

## Rejoindre le parc et préparer les affaires

Le parc se trouve sur la **route forestière n° 68 des Cryptomérias**, à Saint-Paul. L’itinéraire indiqué par le Comité réunionnais du tourisme suit la route du Maïdo depuis Saint-Paul, traverse Le Guillaume puis Petite France, et bifurque à gauche après le restaurant Chez Doudou, vers la forêt de Sans Soucis. Cette route forestière mène à l’entrée du parc, sans monter jusqu’au belvédère du Maïdo.

Pour organiser le trajet pendant un séjour, notre guide [bus ou voiture à La Réunion en famille](/articles/vie-pratique/bus-ou-voiture-a-la-reunion-organiser-ses-deplacements-en-famille/) aide à comparer les déplacements jusqu’à l’adresse de l’activité.

Prévoyez des chaussures fermées qui tiennent bien au pied, des vêtements permettant de bouger, de l’eau et une couche chaude pour les pauses. Une protection contre la pluie peut aussi être utile.

Avant de quitter le littoral, consultez les [prévisions de Météo-France pour Petite France](https://meteofrance.re/fr/meteo/petite-france/15jours), sur l’itinéraire de montée. Le temps dans les Hauts peut différer de celui de la côte. En cas de météo incertaine, appelez le parc pour confirmer le maintien de l’activité avant de prendre la route.

## Prolonger la sortie dans l’Ouest

Pendant le même séjour, le [kayak transparent à Trou d’Eau](/articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/) offre une autre sortie nature dans l’Ouest de La Réunion, cette fois sur le lagon.

Si cette sortie s’intègre à un week-end dans l’Ouest, [L’Escale des Bambous à Saint-Paul](https://www.booking.com/hotel/re/escale-des-bambous.fr.html) peut servir de base pour la nuit. Renseignez vos dates et l’âge des enfants pour vérifier sur la fiche la capacité, les couchages, les disponibilités et le prix total. Regardez aussi le trajet entre l’hébergement et le parc pour organiser votre arrivée au créneau choisi.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(11)/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/index.md

---
title: "Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois"
subtitle: Des jeux pour les 3-6 ans aux parcours en hauteur, les repères pour organiser une sortie avec des enfants d’âges différents.
summary: À Saint-Paul, Enlèr Pied’Bois propose jeux et accrobranche en forêt. Tarifs, âges, accompagnement et horaires pour préparer la sortie en famille.
slug: accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois
status: published
publishedAt: 2026-11-26T00:52:26+01:00
updatedAt: 2026-12-09T17:32:05.855Z
category: activites
readingTime: 5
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

Pour les participants de 12 ans et plus, vous pouvez [consulter l’offre Gran Moun’ d’Enlèr Pied’Bois sur KKday](https://tp.media/r?campaign_id=633&marker=728434&p=9074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.kkday.com%2Ffr%2Fproduct%2F784198). Cette offre est indiquée comme ne convenant pas aux moins de 12 ans. Avec des enfants plus jeunes, faites confirmer par le parc la compatibilité des créneaux et les modalités d’accompagnement avant de payer.

Le parc affiche aussi des **tarifs de groupe à partir de dix places achetées**: 11 € par enfant pour Marmay, 15 € par enfant pour Jeun’ Jen et 20 € par participant pour Gran Moun’. Avant de réserver, faites confirmer si les différentes formules peuvent être cumulées pour atteindre ce seuil, ainsi que les conditions applicables aux accompagnateurs. Pour Gran Moun’, KKday annonce également une réduction de groupe, dont le montant est à vérifier lors de la réservation.

Les tarifs indiqués sont ceux du parc; le prix KKday est à vérifier séparément. **La carte bancaire n’est pas acceptée sur place**: prévoyez un autre moyen de paiement pour les achats à régler au parc.

## Avec une fratrie, prévoir les accompagnateurs

Si un enfant relève de Marmay et un autre de Jeun’ Jen, prévoyez de préférence deux adultes: l’un auprès du petit, l’autre sur les parcours avec le plus grand. Avec un seul adulte, demandez au parc quelle organisation est possible avant d’acheter les entrées. Pour plusieurs enfants de 7 à 11 ans, faites également préciser le nombre d’adultes nécessaire.

L’envie de prendre de la hauteur varie d’un enfant à l’autre. Présentez les parcours comme une occasion d’essayer et de progresser à son rythme. Le parc fournit casque et harnais, ajustés par son équipe, et inclut une initiation à l’utilisation du matériel. Cette préparation fait partie du temps à prévoir sur place.

Pour les personnes en situation de handicap, le parc indique un accueil **avec une structure agréée**, selon les capacités de la personne et le type de handicap. Le Comité réunionnais du tourisme classe toutefois le site comme **non accessible aux personnes à mobilité réduite**. Avant de réserver, contactez le parc pour savoir précisément quels espaces et parcours conviennent à votre situation. Ne présumez pas de l'accessibilité de l'ensemble des installations.

## Arriver à temps pour le départ

Les horaires publiés par le parc distinguent l’ouverture du site et les départs sur les parcours:

- **Hors vacances scolaires, le mercredi:** ouverture de 9 h à 13 h, avec des départs entre 9 h et 10 h.
- **Hors vacances scolaires, le samedi et le dimanche:** ouverture de 9 h à 16 h, avec des départs entre 9 h et 13 h.
- **Pendant les vacances scolaires de La Réunion:** ouverture quotidienne de 9 h à 16 h, avec des départs entre 9 h et 13 h.

Une ouverture jusqu’à 16 h ne permet donc pas de commencer l’activité en milieu d’après-midi.

Pour préparer votre venue, contactez le parc au **06 92 32 53 86** ou à **resa.ELPB@gmail.com**. Indiquez l’âge des enfants et le nombre d’adultes prêts à grimper, puis faites confirmer le créneau et l’heure d’arrivée demandée pour l’équipement.

Un départ le matin permet d’envisager un repas sur place après l’activité. Le parc annonce le snack **La Kabane des Cryptomérias** et une aire de pique-nique ombragée. Le Comité réunionnais du tourisme signale également des **sanitaires communs**. Vérifiez l’ouverture du snack si vous comptez y déjeuner.

## Rejoindre le parc et préparer les affaires

Le parc se trouve sur la **route forestière n° 68 des Cryptomérias**, à Saint-Paul. L’itinéraire indiqué par le Comité réunionnais du tourisme suit la route du Maïdo depuis Saint-Paul, traverse Le Guillaume puis Petite France, et bifurque à gauche après le restaurant Chez Doudou, vers la forêt de Sans Soucis. Cette route forestière mène à l’entrée du parc, sans monter jusqu’au belvédère du Maïdo.

Pour organiser le trajet pendant un séjour, notre guide [bus ou voiture à La Réunion en famille](/articles/vie-pratique/bus-ou-voiture-a-la-reunion-organiser-ses-deplacements-en-famille/) aide à comparer les déplacements jusqu’à l’adresse de l’activité.

Prévoyez des chaussures fermées qui tiennent bien au pied, des vêtements permettant de bouger, de l’eau et une couche chaude pour les pauses. Une protection contre la pluie peut aussi être utile.

Avant de quitter le littoral, consultez les [prévisions de Météo-France pour Petite France](https://meteofrance.re/fr/meteo/petite-france/15jours), sur l’itinéraire de montée. Le temps dans les Hauts peut différer de celui de la côte. En cas de météo incertaine, appelez le parc pour confirmer le maintien de l’activité avant de prendre la route.

## Prolonger la sortie par une nuit à Saint-Paul

Si cette sortie s’intègre à un week-end dans l’Ouest, [L’Escale des Bambous à Saint-Paul](https://www.booking.com/hotel/re/escale-des-bambous.fr.html) est une maison de vacances présentée sur Booking.com avec **deux chambres et jusqu’à quatre couchages**. Renseignez vos dates et l’âge des enfants pour vérifier les disponibilités et le prix total. Regardez aussi le trajet entre l’hébergement et le parc pour organiser votre arrivée au créneau choisi.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/kayak-transparent-a-trou-d-eau-decouvrir-le-lagon-en-famille/ | Kayak transparent à Trou d’Eau: découvrir le lagon en famille | activites | Saint-Paul, La Réunion, La Réunion
- /articles/bons-plans/musees-a-la-reunion-en-famille-quel-pass-choisir-pour-economiser/ | Musées à La Réunion en famille: quel pass choisir pour économiser ? | bons-plans | La Réunion, La Réunion
- /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | Visiter la Cité du Volcan en famille à La Réunion | voyages | Le Tampon, La Réunion, La Réunion
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/activites/catamaran-en-famille-a-la-reunion-preparer-sa-premiere-sortie/ | Catamaran en famille à La Réunion: préparer sa première sortie | activites | La Réunion
- /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | Maison du Coco à Saint-Leu: faut-il réserver l'atelier ou visiter seulement le domaine? | cuisine | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/maison/ameliorer-son-logement-a-la-reunion-qui-peut-demander-l-aide-departementale/ | Améliorer son logement à La Réunion: qui peut demander l'aide départementale? | maison | Saint-Denis, La Réunion, La Réunion
- /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | Accrobranche au Maïdo en famille: préparer sa sortie à Enlèr Pied’Bois | activites | Saint-Paul, La Réunion, La Réunion
- /articles/voyages/canyoning-a-langevin-en-famille-le-petit-galet-une-premiere-descente-sans-saut-obligatoire/ | Canyoning à Langevin en famille: le Petit Galet, une première descente sans saut obligatoire | voyages | Saint-Joseph, La Réunion, La Réunion
- /articles/sorties/canoe-raft-sur-la-riviere-des-marsouins-une-premiere-descente-en-famille-a-saint-benoit/ | Canoë raft sur la rivière des Marsouins: une première descente en famille à Saint-Benoît | sorties | Saint-Benoît, La Réunion, La Réunion
- /articles/voyages/cilaos-en-famille-que-voir-en-une-journee-ou-avec-une-nuit-sur-place/ | Cilaos en famille: que voir en une journée ou avec une nuit sur place | voyages | Cilaos, La Réunion, La Réunion
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/parentalite/kaz-1000-jours-au-port-ateliers-gratuits-pour-les-futurs-et-jeunes-parents/ | Kaz’1000 jours au Port: ateliers gratuits pour les futurs et jeunes parents | parentalite | Le Port, La Réunion, La Réunion
- /articles/sorties/aquarium-reunion-fermeture-2026-visite-famille/ | Aquarium de La Réunion fermé depuis le 17 août 2026: quand pourra-t-on revenir en famille ? | sorties | Saint-Gilles-les-Bains, La Réunion, La Réunion
- /articles/activites/chateau-de-langeais-en-famille-pont-levis-mariage-royal-et-parc-au-bord-de-la-loire/ | Château de Langeais en famille: pont-levis, mariage royal et parc au bord de la Loire | activites | Langeais, Indre-et-Loire, Centre-Val de Loire
- /articles/activites/terre-de-dragons-a-civaux-en-famille-crocodiles-sous-dome-tropical-duree-et-budget/ | Terre de Dragons à Civaux en famille: crocodiles sous dôme tropical, durée et budget | activites | Civaux, Vienne, Nouvelle-Aquitaine
- /articles/activites/visite-du-velodrome-en-famille-quelle-formule-choisir-avec-des-enfants/ | Visite du Vélodrome en famille: quelle formule choisir avec des enfants ? | activites | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/muma-au-havre-en-famille-monet-boudin-et-un-musee-entierement-reaccroche-face-a-la-mer/ | MuMa au Havre en famille: Monet, Boudin et un musée entièrement réaccroché face à la mer | activites | Le Havre, Seine-Maritime, Normandie
- /articles/activites/phoques-en-baie-de-somme-en-famille-les-voir-au-hourdel-sans-les-deranger/ | Phoques en baie de Somme en famille: les voir au Hourdel sans les déranger | activites | Cayeux-sur-Mer, Somme, Hauts-de-France
- /articles/activites/bonifacio-par-la-mer-en-hiver-la-balade-en-bateau-de-75-minutes-en-famille/ | Bonifacio par la mer en hiver: la balade en bateau de 75 minutes en famille | activites | Bonifacio, Corse-du-Sud, Corse

### Historique Radar lié

- refresh | /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | 2026-12-25T22:21:47.256Z
- refresh | /articles/cuisine/maison-du-coco-a-saint-leu-faut-il-reserver-l-atelier-ou-visiter-seulement-le-domaine/ | 2026-12-10T23:26:22.968Z
- refresh | /articles/activites/accrobranche-au-maido-en-famille-preparer-sa-sortie-a-enler-pied-bois/ | 2026-12-09T17:32:05.922Z
- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/voyages/visiter-la-cite-du-volcan-en-famille-a-la-reunion/ | 2026-11-12T22:37:09.211Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
