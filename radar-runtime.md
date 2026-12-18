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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Alligator Bay en famille: découvrir les reptiles et préparer sa visite"
subtitle: Trois espaces à explorer, avec une visite largement couverte et des animations qui changent selon la saison
summary: "À Beauvoir, dans la Manche, Alligator Bay réunit crocodiliens, serpents et tortues. Parcours, animations, tarifs et pauses: les repères pour une visite en famille."
slug: alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite
status: published
publishedAt: 2026-11-27T10:51:21+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: Beauvoir
  department: Manche
  region: Normandie
topic:
  key: voyages|beauvoir|alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite|2026
  keywords:
    - Alligator Bay en famille
    - visite reptiles Normandie
    - Alligator Bay Beauvoir
image:
  src: /images/articles/2026/11/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite.webp
  alt: Alligators au bord d'un bassin dans le parc Alligator Bay à Beauvoir
sources:
  - title: "Alligator Bay: la serre aux alligators"
    url: https://www.alligator-bay.com/serre-aux-alligators/
  - title: "Alligator Bay: le labyrinthe des dragons"
    url: https://www.alligator-bay.com/labyrinthe-des-dragons/
  - title: "Alligator Bay: la ferme des tortues"
    url: https://www.alligator-bay.com/ferme-des-tortues/
  - title: "Alligator Bay: questions fréquentes"
    url: https://www.alligator-bay.com/le-parc/questions-frequentes/
  - title: "Alligator Bay: découvrez nos animations"
    url: https://www.alligator-bay.com/decouvrez-nos-animations/
  - title: "Alligator Bay: préparez votre visite"
    url: https://www.alligator-bay.com/preparer-votre-visite/
  - title: "Alligator Bay: infos pratiques et tarifs 2026"
    url: https://www.alligator-bay.com/le-parc/infos-pratiques/
  - title: "Alligator Bay: venir au parc"
    url: https://www.alligator-bay.com/le-parc/venir-au-parc/
affiliate:
  enabled: true
  type: travel
  destination: Beauvoir
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/index.md
  targetSha: f4bef9a8b6dc852ebbf7c13dd17fce026cc4c823
  targetUrl: /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/
  decision: Choisir un jour où Alligator Bay est réellement ouvert pendant les vacances de Noël, organiser la visite autour des bons nourrissages, acheter le billet adapté à l'âge et à la situation des enfants et prévoir les contraintes familiales d'un séjour près du Mont-Saint-Michel.
  affiliationPotential: "Billet Klook exact Alligator Bay déjà présent, à conserver : catégorie adulte annoncée dès 13 ans sur Klook contre 12 ans au parc, et tarif handicap à demander sur place, non sur Klook. Hébergement existant à conserver : Résidence Beauvoir le Mont-Saint-Michel sur Booking.com, fiche identifiée par repli web au 7 Les Brèches, avec gîtes à cuisine équipée, piscine intérieure et caution de 150 € en espèces ; vérifier couchages et prix/annulation selon dates, sans prétendre au contrôle du tracking."
  gsc:
    retrievedAt: 2026-12-18T09:05:00.000Z
    dataThrough: 2026-12-16
    signal: uncertain
    basis: "Visibilité récente : 89 impressions sur trois jours, puis 29 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-28
    peakEnd: 2026-11-30
    recentStart: 2026-12-14
    recentEnd: 2026-12-16
    peakImpressions: 89
    recentImpressions: 29
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.143
    focusQueries:
      - alligator bay
      - photos de alligator bay
      - alligator baie
      - alligator bay photos
      - reptile mont saint michel
---

## Mission retenue
Actualiser le guide d'Alligator Bay à Beauvoir, parc de reptiles à trois espaces près du Mont-Saint-Michel, afin qu'une famille prépare concrètement sa visite en hiver, sans sacrifier les informations permanentes et les bonnes observations de l'article.

## Pourquoi cette mission
L'article est marqué rapidDrop (89 puis 29 impressions sur deux périodes de trois jours), avec signal GSC `uncertain` et aucune requête comparable : la cause de la baisse de visibilité n'est pas établie. La lacune éditoriale indépendante est vérifiée : l'article dit de consulter les horaires d'hiver sans donner le calendrier utile des prochaines vacances, omet les créneaux des nourrissages d'hiver et les tarifs individuels réduits pour handicap. Ce sont des informations directement décisionnelles.

## Décision du lecteur
Savoir quelle date de visite est possible, quoi regarder et à quelle heure avec des enfants, quel billet acheter selon l'âge ou le handicap, puis comment organiser une éventuelle nuit à Beauvoir.

## Faits à traiter
- Selon le calendrier graphique **2026 du parc**, ouverture les 19-24 puis 26-31 décembre de **10 h à 18 h**, fermeture **le 25 décembre**. Pour janvier 2027, plusieurs sources spécialisées concordent sur les **2 et 3 janvier, 10 h-18 h**, fermeture le 1er ; confirmer au calendrier officiel actualisé avant d'affirmer les dates de janvier. La billetterie ferme **une heure avant** le parc ; ne pas assimiler horaires d'entrée et durée de visite.
- Les horaires de nourrissage annoncés par Alligator Bay de novembre à mars : **iguanes 11 h 30, tortues 14 h 30, lézards et serpents 15 h 30**. **Pas de nourrissage de crocodiliens l'hiver**. Les programmes peuvent changer ; avertir sans promettre de spectacle à chaque date. Conserver les horaires des autres saisons encore utiles.
- Tarifs individuels **2026** : adulte dès **12 ans : 16 €** ; enfant **3-11 ans : 11 €** ; moins de 3 ans gratuit. Sur justificatif, tarifs individuels en situation de handicap : **14 € dès 12 ans**, **10 € entre 3 et 11 ans**, gratuit moins de 3 ans. Klook indique 13 ans pour sa catégorie adulte et demande d'acheter **sur place** pour bénéficier du tarif handicap ; ne pas laisser penser que ces prix réduits s'appliquent via Klook.
- Maintenir les trois espaces, les 2 heures de visite indicatives, la serre tropicale à 25-30 °C, le parcours aux deux tiers couvert, la visibilité variable des tortues en basse saison, les adaptations poussette/PMR (tunnels et jeux exclus), tables à langer, micro-ondes, pique-nique extérieur, snack, tampon de sortie, accès au 62 route du Mont-Saint-Michel et parking gratuit. Conserver les images, légendes, crédits/licences existants.
- Ne pas créer de nouvel article sur Noël : ajout saisonnier raisonnable dans l'evergreen, avec un `reviewAt` au début de janvier 2027 pour retirer ce qui sera périmé.

## Sources de départ
- Parc, calendrier graphique 2026 : https://www.alligator-bay.com/wp-content/uploads/2026/02/Ouverture-alligator-bay-fond-blanc.jpg
- Parc, tarifs et horaires : https://www.alligator-bay.com/le-parc/infos-pratiques/
- Parc, nourrissages selon la saison : https://www.alligator-bay.com/decouvrez-nos-animations/
- Parc, FAQ, accessibilité et services : https://www.alligator-bay.com/le-parc/questions-frequentes/
- Dates hivernales recoupées hors image officielle (à vérifier pour janvier) : https://www.parcs-animaliers.com/zoos-parcs-animaliers/alligator-bay-presente-plus-de-700-reptiles-dans-trois-espaces-pres-du-mont-saint-michel-90

## Affiliation
- Garder le lien existant vers la **fiche exacte du billet Alligator Bay sur Klook** : https://www.klook.com/fr/activity/139148-alligator-bay-ticket-in-mont-saint-michel/ . Vérification obtenue : billet valable à la date sélectionnée, admission au parc, avertissement âge adulte dès 13 ans et billet handicap à acheter sur place. Ne pas ajouter de lien de réservation officiel concurrent.
- Garder les gîtes **Résidence Beauvoir le Mont-Saint-Michel** : https://www.booking.com/hotel/fr/residence-beauvoir-le-mont-saint-michel.fr.html . Consultation Booking directe soumise à contrôle automatisé, mais **repli web concluant** : même nom et adresse **7 Les Brèches, 50170 Beauvoir** ; gîtes autonomes avec cuisine, dont configurations 2 adultes + 2 enfants, piscine intérieure, espace extérieur, pas de petit-déjeuner, ménage demandé avant départ, caution **150 € en espèces**. La capacité exacte, le logement, les disponibilités, les conditions d'annulation et le prix sont variables : vérifier à la réservation. Tracking non testé.

## Continuations internes
- Préserver le lien existant vers le guide Fam Space « Mont-Saint-Michel en famille à petit prix en automne et en hiver » ; ne pas en recopier les conseils de stationnement et d'accès.
- Séparer dans le futur article informations permanentes et horaires de Noël ; prévoir le retrait après le 3 janvier 2027 sans réécriture du guide entier.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/index.md

---
title: "Alligator Bay en famille: découvrir les reptiles et préparer sa visite"
subtitle: Trois espaces à explorer, avec une visite largement couverte et des animations qui changent selon la saison
summary: "À Beauvoir, dans la Manche, Alligator Bay réunit crocodiliens, serpents et tortues. Parcours, animations, tarifs et pauses: les repères pour une visite en famille."
slug: alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite
status: published
publishedAt: 2026-11-27T10:51:21+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: Beauvoir
  department: Manche
  region: Normandie
topic:
  key: voyages|beauvoir|alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite|2026
  keywords:
    - Alligator Bay en famille
    - visite reptiles Normandie
    - Alligator Bay Beauvoir
image:
  src: "/images/articles/2026/11/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite.webp"
  alt: "Alligators au bord d'un bassin dans le parc Alligator Bay à Beauvoir"
sources:
  - title: "Alligator Bay: la serre aux alligators"
    url: https://www.alligator-bay.com/serre-aux-alligators/
  - title: "Alligator Bay: le labyrinthe des dragons"
    url: https://www.alligator-bay.com/labyrinthe-des-dragons/
  - title: "Alligator Bay: la ferme des tortues"
    url: https://www.alligator-bay.com/ferme-des-tortues/
  - title: "Alligator Bay: questions fréquentes"
    url: https://www.alligator-bay.com/le-parc/questions-frequentes/
  - title: "Alligator Bay: découvrez nos animations"
    url: https://www.alligator-bay.com/decouvrez-nos-animations/
  - title: "Alligator Bay: préparez votre visite"
    url: https://www.alligator-bay.com/preparer-votre-visite/
  - title: "Alligator Bay: infos pratiques et tarifs 2026"
    url: https://www.alligator-bay.com/le-parc/infos-pratiques/
  - title: "Alligator Bay: venir au parc"
    url: https://www.alligator-bay.com/le-parc/venir-au-parc/
affiliate:
  enabled: true
  type: travel
  destination: Beauvoir
---
<!-- article-image-credit -->
*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Alligator_Bay_de_Beauvoir_12.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Beauvoir, dans la Manche, Alligator Bay propose une rencontre avec les reptiles à proximité du Mont-Saint-Michel. Crocodiles, serpents, lézards et tortues se découvrent dans trois espaces aux ambiances différentes, entre serre tropicale, terrariums et parc arboré. Une sortie centrée sur l’observation, dont une grande partie se déroule à l’abri.

## Trois espaces pour découvrir les reptiles

<!-- article-image-body:01 -->

![Tortue terrestre photographiée au parc Alligator Bay de Beauvoir](/images/articles/2026/11/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite-body-01.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Alligator_Bay_de_Beauvoir_tortue_3.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La **serre aux alligators** accueille aussi des crocodiles et des caïmans, dans un décor de cascades, de végétation et de pontons. On y trouve notamment des crocodiles du Nil et des alligators du Mississippi, dont des individus albinos.

Dans le **labyrinthe des dragons**, les terrariums abritent boas, pythons, iguanes, varans et caméléons dans des milieux reconstitués. Des tunnels et des pyramides d’observation permettent de varier les points de vue. Si votre enfant appréhende les serpents, présentez-lui cet espace avant la sortie pour qu’il sache à quoi s’attendre.

La **ferme des tortues** rassemble des espèces terrestres et aquatiques, dont des tortues géantes d’Afrique et des Seychelles. Elle se découvre dans un parc arboré, mais sa présentation est partielle en basse saison et dépend des conditions météorologiques. Si les tortues motivent surtout votre venue, renseignez-vous auprès du parc avant de choisir votre date.

## Durée, météo et animations: choisir son moment

<!-- article-image-body:02 -->

![Iguane rhinocéros photographié au parc Alligator Bay de Beauvoir](/images/articles/2026/11/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite-body-02.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Alligator_Bay_de_Beauvoir_iguane_rhinoceros_4.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le parc annonce **environ deux heures de visite**, avec un parcours à durée libre. La serre et le labyrinthe sont entièrement couverts: environ deux tiers de la visite se passent à l’intérieur. La ferme des tortues et les aires de jeux restent à l’extérieur.

Les crocodiliens peuvent demeurer longtemps immobiles, notamment pendant la digestion ou la régulation de leur température. Une visite ne garantit donc pas de les voir en mouvement.

Les repas commentés permettent d’observer d’autres comportements, mais leur programme varie selon la saison. Pour 2026, le parc annonce:

- en juillet et août, des repas d’alligators et de crocodiles tous les jours;
- en avril, mai, juin, septembre et octobre, un repas de crocodiles uniquement le week-end;
- de novembre à mars, des repas d’iguanes, de tortues, de lézards et de serpents, sans nourrissage de crocodiliens au programme.

Vérifiez les animations prévues le jour de votre venue et leurs horaires à l’accueil avant d’organiser votre parcours autour d’un rendez-vous.

**Contrôlez aussi le calendrier d’ouverture**, surtout en hiver, lorsque des périodes de fermeture sont prévues. La billetterie ferme une heure avant le parc: une arrivée à cette dernière limite laisse moins de temps que la durée moyenne de visite annoncée.

## Poussette, vêtements et pauses sur place

La serre est maintenue entre **25 et 30 °C**. En saison froide, prévoyez des vêtements faciles à retirer pour passer de l’extérieur à cette ambiance tropicale, ainsi que de l’eau.

Le parcours est accessible en poussette ou en fauteuil roulant, à l’exception des structures d’observation et des aires de jeux. Les tunnels ne sont donc pas accessibles avec la poussette.

Pour les familles, le parc indique plusieurs équipements utiles:

- des sanitaires adaptés aux plus petits et des tables à langer;
- des micro-ondes dans les espaces de détente;
- des tables de pique-nique;
- le snack Le Caïman, ouvert chaque jour d’ouverture du parc.

Les aires de pique-nique sont **en extérieur**, avec des espaces couverts et protégés du vent. Elles ne constituent donc pas une salle chauffée pour déjeuner en hiver. Vous pouvez laisser le repas dans la voiture et le récupérer ensuite, en demandant un tampon à l’accueil avant de sortir.

## Tarifs et billets: attention à l’âge des enfants

Les tarifs officiels 2026 sont de **16 € à partir de 12 ans** et de **11 € pour les enfants de 3 à 11 ans inclus**. L’entrée est gratuite avant 3 ans. Comptez ainsi 54 € d’entrées pour deux adultes et deux enfants de 3 à 11 ans.

La réservation n’est pas obligatoire. Pour acheter vos entrées avant le départ, vous pouvez [réserver des billets pour Alligator Bay sur Klook](https://www.klook.com/fr/activity/139148-alligator-bay-ticket-in-mont-saint-michel/), valables à la date sélectionnée.

Une différence mérite toutefois votre attention: **la fiche Klook indique un tarif adulte à partir de 13 ans, tandis que le parc l’applique dès 12 ans**. Pour un enfant de 12 ans, faites confirmer par Klook la catégorie à sélectionner avant de payer.

Alligator Bay se situe au **62 route du Mont-Saint-Michel, à Beauvoir**. Le parking est gratuit pour les visiteurs, avec des places adaptées près de l’entrée.

## Une nuit à Beauvoir pour prolonger le séjour

Si vous venez de loin, dormir à Beauvoir permet de répartir Alligator Bay et le Mont-Saint-Michel sur deux journées.

Vous pouvez [consulter les gîtes de la Résidence Beauvoir le Mont-Saint-Michel sur Booking.com](https://www.booking.com/hotel/fr/residence-beauvoir-le-mont-saint-michel.fr.html). L’offre présente des logements avec cuisine équipée, pratiques pour préparer les repas en famille. La fiche précise qu’aucun petit-déjeuner n’est servi et que le ménage doit être fait avant le départ. Renseignez vos dates et l’âge des enfants pour vérifier la capacité du logement, le prix total et les conditions d’annulation.

Pour organiser l’autre journée, notre guide du [Mont-Saint-Michel en famille à petit prix en automne et en hiver](/articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/) détaille les gratuités, le stationnement et les contraintes avec de jeunes enfants.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/renover-une-maison-dans-la-manche-dans-quel-ordre-demander-les-aides-en-2026/ | Rénover une maison dans la Manche: dans quel ordre demander les aides en 2026 ? | maison | Saint-Lô, Manche, Normandie
- /articles/voyages/refuge-de-l-arche-en-famille-decouvrir-les-animaux-recueillis-et-preparer-sa-visite/ | Refuge de l’Arche en famille: découvrir les animaux recueillis et préparer sa visite | voyages | Château-Gontier-sur-Mayenne, Mayenne, Pays de la Loire
- /articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/ | La Cité de la Mer à Cherbourg en famille: préparer sa journée | sorties | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/pommes-de-normandie-du-panier-aux-repas-de-la-semaine/ | Pommes de Normandie: du panier aux repas de la semaine | cuisine | Normandie
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/sorties/clos-luce-en-famille-decouvrir-les-idees-de-leonard-de-vinci-a-amboise/ | Clos Lucé en famille: découvrir les idées de Léonard de Vinci à Amboise | sorties | Amboise, Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | Alligator Bay en famille: découvrir les reptiles et préparer sa visite | voyages | Beauvoir, Manche, Normandie
- /articles/bons-plans/coutances-en-famille-a-petit-prix-jardin-des-plantes-cathedrale-et-balade-gratuite/ | Coutances en famille à petit prix: jardin des plantes, cathédrale et balade gratuite | bons-plans | Coutances, Manche, Normandie
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/ | Le Mont-Saint-Michel en famille à petit prix en automne et en hiver | bons-plans | Le Mont-Saint-Michel, Manche, Normandie
- /articles/parentalite/rejouets-a-cerences-donner-completer-et-acheter-des-jouets-d-occasion/ | Rejouets à Cérences: donner, compléter et acheter des jouets d’occasion | parentalite | Cérences, Manche, Normandie
- /articles/maison/a-villedieu-les-poeles-choisir-ou-faire-restaurer-ses-casseroles-en-cuivre/ | À Villedieu-les-Poêles, choisir ou faire restaurer ses casseroles en cuivre | maison | Villedieu-les-Poêles-Rouffigny, Manche, Normandie
- /articles/cuisine/a-granville-cuisiner-saint-jacques-bulots-et-moules-en-famille/ | À Granville, cuisiner Saint-Jacques, bulots et moules en famille | cuisine | Granville, Manche, Normandie
- /articles/vie-pratique/spot50-2026-2027-dans-la-manche-75-d-activites-pour-5/ | SPOT50 2026/2027 dans la Manche: 75 € d'activités pour 5 € | vie-pratique | Saint-Lô, Manche, Normandie
- /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | La Cité de la Mer à Cherbourg en famille: tarifs, visite et billets 2026 | activites | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/voyages/mont-saint-michel-en-famille-en-2026-une-journee-ou-un-week-end-ou-dormir-et-quel-budget-prevoir/ | Mont-Saint-Michel en famille en 2026: une journée ou un week-end, où dormir et quel budget prévoir | voyages | Le Mont-Saint-Michel, Manche, Normandie
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/voyages/un-week-end-a-montargis-en-famille-canaux-musee-et-balades-sans-voiture/ | Un week-end à Montargis en famille: canaux, musée et balades sans voiture | voyages | Montargis, Loiret, Centre-Val de Loire
- /articles/voyages/etang-de-biguglia-en-famille-observer-les-oiseaux-en-hiver/ | Étang de Biguglia en famille: observer les oiseaux en hiver | voyages | Haute-Corse, Corse
- /articles/voyages/bar-sur-aube-en-famille-un-week-end-entre-patrimoine-riviere-et-piscine/ | Bar-sur-Aube en famille: un week-end entre patrimoine, rivière et piscine | voyages | Bar-sur-Aube, Aube, Grand Est

### Historique Radar lié

- refresh | /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | 2026-10-17T06:36:14.977Z
- refresh | /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | 2026-11-19T09:34:35.084Z
- refresh | /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | 2026-12-10T11:52:23.472Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
