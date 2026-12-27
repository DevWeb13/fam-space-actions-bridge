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
title: Visiter le Théâtre antique d’Orange en famille
subtitle: Du mur de scène aux jeux romains, un parcours choisi avec une étape au musée
summary: Que découvrir au Théâtre antique d’Orange avec des enfants? Un parcours jusqu’au musée, les billets à comparer et les repères pour une visite en hiver.
slug: visiter-le-theatre-antique-d-orange-en-famille
status: published
publishedAt: 2026-11-27T20:15:01+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Orange
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
topic:
  key: voyages|orange|visiter-le-theatre-antique-d-orange-en-famille|2026
  keywords:
    - Théâtre antique d’Orange en famille
    - visite romaine avec enfants
    - Orange en hiver
image:
  src: /images/articles/2026/11/visiter-le-theatre-antique-d-orange-en-famille.webp
  alt: Vue extérieure latérale du Théâtre antique d’Orange
sources:
  - title: "Théâtre antique d’Orange: présentation du monument"
    url: https://theatre-antique.com/theatre-antique/
  - title: "Théâtre antique d’Orange: parcours de visite thématiques"
    url: https://theatre-antique.com/parcours-de-visite/
  - title: Musée d’art et d’histoire d’Orange
    url: https://theatre-antique.com/musee-dart-et-dhistoire/
  - title: "Ville d’Orange: collections du musée"
    url: https://www.ville-orange.fr/musee/
  - title: "Théâtre antique d’Orange: informations pratiques"
    url: https://theatre-antique.com/infos-pratiques/
  - title: "Théâtre antique d’Orange: visite en famille"
    url: https://theatre-antique.com/famille/
  - title: "Les Secrets du Théâtre: expérience en réalité virtuelle"
    url: https://theatre-antique.com/les-secrets-du-theatre-un-voyage-inattendu/
  - title: "L’Odyssée Sonore: programmation et conditions d’accès"
    url: https://www.odyssee-sonore.com/
  - title: "Vaucluse Tourisme: Théâtre antique d’Orange"
    url: https://www.provenceguide.com/patrimoines-culturels/orange/theatre-antique-d-orange/provence-680593-1.html
  - title: "Hôtel Saint Jean: situation et chambres"
    url: https://www.lesaintjeanhotel.com/
  - title: "Hôtel Saint Jean: chambre familiale"
    url: https://www.lesaintjeanhotel.com/sejour-orange/chambres-d-hotel-a-orange-1/chambre-familiale-8/
affiliate:
  enabled: true
  type: travel
  destination: Orange
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/visiter-le-theatre-antique-d-orange-en-famille/index.md
  targetSha: 8ceac7c8f4a1b3bfd8bc14cb0c91f0bc23109ce1
  targetUrl: /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/
  decision: Choisir entre la visite de jour seule, l'ajout de l'Odyssée Sonore ou le billet combiné, avec le vrai budget famille et les horaires de saison, y compris avec un enfant de moins de 7 ans.
  affiliationPotential: Conserver l'offre Tiqets existante (théâtre et musée avec audioguide) et l'hébergement Booking.com existant, Hôtel Saint Jean à Orange, en revérifiant les deux en phase 2 avant rédaction.
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: needs_query_check
    basis: "Visibilité récente : 20 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-05
    peakEnd: 2026-12-07
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 20
    recentImpressions: 2
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Théâtre antique d’Orange en famille
      - visite romaine avec enfants
      - Orange en hiver
---

## Mission retenue
Refresh de l'article sur la visite du Théâtre antique d'Orange en famille, centré sur le choix du billet et l'organisation de la journée selon la saison.

## Pourquoi cette mission
Article en chute rapide d'impressions dans le snapshot du jour, avec une lacune indépendante vérifiée sur la source officielle : l'article ne donne aucun prix pour l'Odyssée Sonore ni pour le billet combiné, alors que les dernières dates annoncées de la saison sont du 26 au 29 décembre 2026, donc en cours. Les articles médiathèques de l'Oise et de Strasbourg examinés avant lui sont déjà complets sur l'inscription et l'accès, et le Pass'Alsace Hiver a été mis à jour le 26 décembre 2026 : aucun refresh utile sur ces trois sujets ce passage.

## Décision du lecteur
Savoir, pour sa composition familiale et sa date, s'il faut prendre la visite de jour seule, ajouter l'Odyssée Sonore le soir ou choisir le combiné, et à quelle heure arriver pour enchaîner théâtre et musée sans rater l'audioguide.

## Faits à traiter
- Ajouter les prix officiels de l'Odyssée Sonore relevés le 27 décembre 2026 sur la page informations pratiques du théâtre : 22 € plein tarif, 18 € pour les 7 à 17 ans, et un forfait famille affiché à 72 € et 80 € selon les cas. Vérifier en phase 2, sur la page française, à quoi correspondent exactement les deux montants du forfait avant d'écrire le calcul famille.
- Ajouter de même le combiné visite des monuments et Odyssée Sonore : 32 € plein tarif, 26,50 € pour les 7 à 17 ans, forfait famille affiché à 109 € et 117 €, avec la même vérification des deux montants.
- Préciser les dates restantes annoncées : Odyssée Sonore du 26 au 29 décembre 2026 selon l'agenda officiel du théâtre. Ne pas annoncer de dates 2027 sans source officielle datée.
- Confirmer la règle des moins de 7 ans sur la source officielle : l'enfant peut assister au spectacle avec sa famille, mais sans casque ni smartphone, l'expérience équipée étant réservée aux 7 ans et plus. L'article le dit déjà, le garder et le formuler sans ambiguïté.
- Ajouter l'heure limite de distribution des audioguides, 30 minutes avant la fermeture du site, décisive en hiver avec une fermeture à 17 h.
- Compléter les horaires de saison du théâtre au-delà de l'hiver déjà traité : mars et octobre 9 h 30 à 17 h 30, avril, mai et septembre 9 h à 18 h, juin à août 9 h à 19 h, selon la page officielle. Garder la pause méridienne du musée d'octobre à mars.
- Préserver ce qui fonctionne : le parcours scène et gradins, les alcôves école et jeux, le cadastre romain au musée, les tarifs de jour et le forfait famille de 38 €, l'accès, les escaliers et l'accessibilité, le lien vers le guide où dormir à Orange.

## Sources de départ
- Théâtre antique d'Orange, informations pratiques, horaires et tarifs : https://theatre-antique.com/infos-pratiques/
- Théâtre antique d'Orange, agenda et dates de l'Odyssée Sonore : https://theatre-antique.com/agenda/
- Théâtre antique d'Orange, musée d'art et d'histoire : https://theatre-antique.com/musee-dart-et-dhistoire/

## Affiliation
Conserver l'offre Tiqets existante pour l'entrée au théâtre et au musée avec audioguide, en revérifiant en phase 2 qu'elle couvre toujours les deux lieux et ses conditions d'annulation, et en la comparant honnêtement au forfait famille officiel. Conserver l'hébergement Booking.com existant, l'Hôtel Saint Jean, 1 cours Pourtoules à Orange, dont l'identité et l'adresse ont été recoupées le 27 décembre 2026 ; revérifier la chambre familiale pour quatre personnes en phase 2, tarifs et disponibilités en formulation conditionnelle. Ne pas ajouter de lien de réservation officiel concurrent dans le corps.

## Continuations internes
- Le guide Orange avec des enfants, où dormir pour tout faire à pied, prend le relais sur le choix du quartier et les autres hébergements : ne pas le redévelopper ici.
- Ne pas créer d'article séparé sur l'Odyssée Sonore : le choix du billet se traite dans cet article.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/visiter-le-theatre-antique-d-orange-en-famille/index.md

---
title: Visiter le Théâtre antique d’Orange en famille
subtitle: Du mur de scène aux jeux romains, un parcours choisi avec une étape au musée
summary: Que découvrir au Théâtre antique d’Orange avec des enfants? Un parcours jusqu’au musée, les billets à comparer et les repères pour une visite en hiver.
slug: visiter-le-theatre-antique-d-orange-en-famille
status: published
publishedAt: 2026-11-27T20:15:01+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Orange
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
topic:
  key: voyages|orange|visiter-le-theatre-antique-d-orange-en-famille|2026
  keywords:
    - Théâtre antique d’Orange en famille
    - visite romaine avec enfants
    - Orange en hiver
image:
  src: "/images/articles/2026/11/visiter-le-theatre-antique-d-orange-en-famille.webp"
  alt: "Vue extérieure latérale du Théâtre antique d’Orange"
sources:
  - title: "Théâtre antique d’Orange: présentation du monument"
    url: https://theatre-antique.com/theatre-antique/
  - title: "Théâtre antique d’Orange: parcours de visite thématiques"
    url: https://theatre-antique.com/parcours-de-visite/
  - title: Musée d’art et d’histoire d’Orange
    url: https://theatre-antique.com/musee-dart-et-dhistoire/
  - title: "Ville d’Orange: collections du musée"
    url: https://www.ville-orange.fr/musee/
  - title: "Théâtre antique d’Orange: informations pratiques"
    url: https://theatre-antique.com/infos-pratiques/
  - title: "Théâtre antique d’Orange: visite en famille"
    url: https://theatre-antique.com/famille/
  - title: "Les Secrets du Théâtre: expérience en réalité virtuelle"
    url: https://theatre-antique.com/les-secrets-du-theatre-un-voyage-inattendu/
  - title: "L’Odyssée Sonore: programmation et conditions d’accès"
    url: https://www.odyssee-sonore.com/
  - title: "Vaucluse Tourisme: Théâtre antique d’Orange"
    url: https://www.provenceguide.com/patrimoines-culturels/orange/theatre-antique-d-orange/provence-680593-1.html
  - title: "Hôtel Saint Jean: situation et chambres"
    url: https://www.lesaintjeanhotel.com/
  - title: "Hôtel Saint Jean: chambre familiale"
    url: https://www.lesaintjeanhotel.com/sejour-orange/chambres-d-hotel-a-orange-1/chambre-familiale-8/
affiliate:
  enabled: true
  type: travel
  destination: Orange
---

À Orange, dans le Vaucluse, le Théâtre antique impressionne d’abord par son immense mur de scène. Devant les gradins, les enfants peuvent imaginer les artistes et le public d’un spectacle romain. Le lieu accueille encore des concerts et des représentations: restauré au XIXe siècle, il a retrouvé sa vocation de scène après plusieurs siècles d’autres usages.

Avec des enfants d’âge scolaire, la visite peut relier les spectacles, la vie quotidienne des Romains et les traces qu’ils ont laissées dans la ville. Pour ce parcours, comptez à titre indicatif une heure à une heure et quart au théâtre, puis vingt à trente minutes au musée situé en face, avec une pause entre les deux.

## Commencer par regarder la scène et les gradins

<!-- article-image-body:01 -->

![Mur de scène du Théâtre antique d’Orange et toiture de protection](/images/articles/2026/11/visiter-le-theatre-antique-d-orange-en-famille-body-01.webp)

*Photo: [Vivaverdi](https://commons.wikimedia.org/wiki/File:Orange-Roman_Theatre_with_new_stage_roof.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Avant de lancer l’audioguide, observez ensemble la scène, son mur et les gradins. Une question suffit à orienter le regard: où se plaçaient les artistes, et où s’installait le public?

Le théâtre accueillait des tragédies et des comédies, mais aussi de la danse, de l’acrobatie et de la jonglerie, selon Vaucluse Tourisme. Les enfants ont ainsi plusieurs façons de l’imaginer en activité, même s’ils n’ont jamais assisté à une pièce.

Choisissez ensuite quelques commentaires audio pour répondre à leurs questions. Depuis les gradins, si chacun peut emprunter les escaliers, la vue aide à comprendre la disposition de l’ensemble sans monter jusqu’en haut.

## Passer des spectacles à l’école et aux jeux

Dans les alcôves aménagées du monument, le parcours « Du génie romain au génie moderne » aborde notamment le théâtre, l’école, les lois, l’alimentation et les jeux.

Après la découverte de la scène, proposez aux enfants de chercher une ressemblance avec leur quotidien et une différence qui les surprend. L’école et les jeux offrent un bon point de départ, mais laissez leurs questions guider la suite.

Un autre parcours, « Les Légendes du Théâtre », raconte l’histoire des spectacles à travers des archives et des dispositifs immersifs. Il peut prolonger la visite pour les enfants attirés par la musique ou les coulisses.

Les ateliers familiaux, comme la mosaïque ou la calligraphie, dépendent des périodes d’animation. Ne les promettez pas aux enfants sans confirmation pour votre date.

## Au musée, s’arrêter devant le cadastre romain

<!-- article-image-body:02 -->

![Cadastre romain présenté sur un mur du musée d’art et d’histoire d’Orange](/images/articles/2026/11/visiter-le-theatre-antique-d-orange-en-famille-body-02.webp)

*Photo: [Wombatjpw](https://commons.wikimedia.org/wiki/File:Musee_de_l%27Orange.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le Musée d’art et d’histoire occupe un hôtel particulier face au théâtre. Parmi ses collections, le cadastre romain du Ier siècle permet d’aborder un aspect moins spectaculaire, mais très concret, de la vie antique: l’organisation des terres.

Commandé par l’empereur Vespasien en 77 après J.-C., ce document décrit les propriétés foncières d’un vaste territoire. Comment répartir les terres? Comment retrouver les limites d’une parcelle? Ces questions donnent aux enfants une autre image des Romains que celle des empereurs et des grands monuments.

Poursuivez vers les vestiges provenant du théâtre pour relier les deux visites. Le musée présente aussi l’histoire d’Orange à d’autres époques et des collections de beaux-arts: pour une étape courte, gardez ces salles en réserve.

## En hiver, tenir compte de la pause du musée

En novembre, décembre, janvier et février, le théâtre ouvre de **9h30 à 17h**. D’octobre à mars, le musée ouvre de **10h à 12h, puis de 14h à 17h**. Les horaires du théâtre peuvent être modifiés lors des répétitions et des spectacles.

Pour enchaîner les deux lieux, vous pouvez commencer le théâtre vers 14h, faire une courte pause, puis rejoindre le musée vers 15h30. Ce rythme laisse une dernière étape en intérieur après le monument à ciel ouvert.

Par temps froid ou venteux, habillez-vous pour une visite ponctuée d’arrêts. Avec un tout-petit, raccourcissez surtout l’écoute et le passage dans les alcôves: l’observation du théâtre peut déjà constituer la sortie.

## Quel billet choisir?

Les tarifs officiels vérifiés le 27 novembre 2026 sont de **11,50 € par adulte et 9,50 € pour les 7 à 17 ans**, avec gratuité pour les moins de 7 ans. Le billet comprend le théâtre, l’audioguide et le musée. Les jours avec animations, les tarifs adulte et réduit augmentent chacun de 1,50 €.

Le **forfait famille à 38 €** concerne deux adultes et deux enfants de 7 à 17 ans, ou un adulte et trois enfants de cette tranche d’âge. Il passe à **42 € les jours avec animations**. Pour deux adultes et deux enfants concernés, il économise 4 € sur les billets individuels au tarif habituel.

Vous pouvez [réserver l’entrée au Théâtre antique et au musée avec audioguide sur Tiqets](https://tp.media/r?campaign_id=89&marker=728434&p=2074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.tiqets.com%2Ffr%2Factivites-attractions-orange-c66759%2Fbillets-pour-orange-visite-audio-du-musee-d-art-et-d-histoire-de-l-arc-de-triomphe-et-du-theatre-antique-p1062674%2F). Cette offre comprend les deux lieux du parcours, sans réalité virtuelle. Comparez le total pour votre famille avec le forfait avant de payer: le billet Tiqets est annoncé non remboursable et non modifiable.

Deux expériences peuvent prolonger la découverte:

- **« Les Secrets du Théâtre »**, en réalité virtuelle, coûte 5 € supplémentaires par personne. Cette fiction suit une jeune comédienne transportée au Ier siècle. Faites confirmer par l’accueil l’âge conseillé et les conditions d’utilisation du casque pour vos enfants.
- **L’Odyssée Sonore** est un spectacle nocturne avec projections et casque audio, vendu séparément ou en combiné avec la visite de jour. La programmation annoncée couvre mai à décembre 2026, selon les séances proposées. Les moins de 7 ans peuvent accompagner leur famille, mais ne reçoivent ni casque ni smartphone.

Le billet de visite suffit pour suivre le parcours proposé ici. Si vous envisagez le spectacle nocturne, vérifiez sa tenue à votre date avant d’organiser la soirée.

## Venir et anticiper les escaliers

L’entrée se trouve rue Madeleine Roch. Le gestionnaire indique moins de quinze minutes à pied depuis la gare d’Orange et deux heures gratuites au parking souterrain du Théâtre antique, cours Pourtoules. Prévoyez une pièce d’identité, demandée en caution pour les audioguides.

Les gradins comportent des escaliers. Vaucluse Tourisme précise que l’orchestra, l’espace bas devant la scène, et les ruines du temple sont accessibles en fauteuil roulant, mais pas les gradins.

Avec une poussette ou des besoins d’accessibilité particuliers, contactez l’accueil au **04 90 51 17 60** pour préciser le parcours possible au théâtre et les conditions de visite du musée.

## Rester une nuit dans le centre d’Orange

Pour transformer la sortie en week-end, l’[Hôtel Saint Jean à Orange](https://www.booking.com/hotel/fr/saint-jean-orange.fr.html), au 1 cours Pourtoules, se trouve à quelques pas du théâtre. Il propose une chambre familiale pour quatre personnes, avec un lit double et deux lits simples, située au premier étage. Vérifiez sa disponibilité en renseignant le nombre et l’âge des enfants.

Notre guide [Orange avec des enfants: où dormir pour tout faire à pied](/articles/voyages/orange-avec-des-enfants-ou-dormir-pour-tout-faire-a-pied/) permet de prolonger le séjour avec la colline Saint-Eutrope et l’Arc de Triomphe.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/orange-avec-des-enfants-ou-dormir-pour-tout-faire-a-pied/ | Orange avec des enfants: où dormir pour tout faire à pied | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/ | Mariana en famille: du musée aux vestiges de la cité antique | sorties | Lucciana, Haute-Corse, Corse
- /articles/maison/dechets-de-cuisine-a-rodez-sacs-orange-ou-composteur-que-choisir/ | Déchets de cuisine à Rodez: sacs orange ou composteur, que choisir ? | maison | Rodez, Aveyron, Occitanie
- /articles/evenements/guinguette-familles-rians-2026/ | Guinguette des familles 2026 à Rians: les rendez-vous à ne pas manquer jusqu’au 12 août | evenements | Rians, Cher, Centre-Val de Loire
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/maison/logement-mal-isole-dans-le-vaucluse-comment-gagner-en-confort-ete-comme-hiver/ | Logement mal isolé dans le Vaucluse: comment gagner en confort été comme hiver ? | maison | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/veloroute-du-calavon-avec-des-enfants-quelle-balade-choisir/ | Véloroute du Calavon avec des enfants: quelle balade choisir ? | vie-pratique | Apt, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-2026-au-parc-spirou-nocturnes-naruto-reservation-et-maison-hantee/ | Halloween 2026 au Parc Spirou: billets, nocturnes Naruto et maison hantée | evenements | Monteux, Vaucluse, Provence-Alpes-Côte d'Azur
- /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | Grottes de Thouzon avec des enfants: préparer la visite sous terre | activites | Le Thor, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-a-avignon-une-visite-familiale-pour-decouvrir-l-archeologie-funeraire/ | Halloween à Avignon: un atelier familial pour découvrir l'archéologie funéraire | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/parc-spirou-avec-de-jeunes-enfants-regardez-la-taille-avant-d-acheter-les-billets/ | Parc Spirou en famille: attractions selon la taille et billets 2027 | sorties | Monteux, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/ | Avignonnais: Palais des Papes et Pont gratuits le week-end | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Avignon avec un bébé: poussette, Palais des Papes et où dormir | parentalite | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/week-end-a-lyon-en-famille-avec-la-lyon-city-card-le-programme-de-48-heures-et-le-vrai-budget/ | Week-end à Lyon en famille avec la Lyon City Card: le programme de 48 heures et le vrai budget | voyages | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/voyages/aven-d-orgnac-en-famille-grotte-cite-de-la-prehistoire-et-les-700-marches-a-prevoir/ | Aven d'Orgnac en famille: grotte, Cité de la Préhistoire et les 700 marches à prévoir | voyages | Orgnac-l'Aven, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/oniria-a-canet-en-roussillon-en-famille-la-nouvelle-immersive-aventure-change-t-elle-la-visite/ | Oniria à Canet-en-Roussillon en famille: la nouvelle Immersive Aventure change-t-elle la visite ? | voyages | Canet-en-Roussillon, Pyrénées-Orientales, Occitanie
- /articles/voyages/obernai-en-famille-vieille-ville-mont-sainte-odile-et-parc-de-la-leonardsau-le-temps-d-un-week-end/ | Obernai en famille: vieille ville, Mont Sainte-Odile et parc de la Léonardsau le temps d'un week-end | voyages | Obernai, Bas-Rhin, Grand Est

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-12-24T08:23:34.448Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- refresh | /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | 2026-12-10T03:29:43.787Z
- refresh | /articles/sorties/parc-spirou-avec-de-jeunes-enfants-regardez-la-taille-avant-d-acheter-les-billets/ | 2026-11-18T23:36:24.271Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- refresh | /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | 2026-11-10T09:32:01.095Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- opportunity | /articles/evenements/halloween-2026-au-parc-spirou-nocturnes-naruto-reservation-et-maison-hantee/ | 2026-10-12T17:34:53.933Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
