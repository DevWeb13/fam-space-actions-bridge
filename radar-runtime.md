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
title: "Parc animalier de La Barben en famille: préparer sa visite en hiver"
subtitle: Animations, marche, repas et budget pour profiter du parc au rythme des enfants
summary: À La Barben, préparez une sortie hivernale entre observation des animaux, animations et pauses, avec les horaires et le budget à connaître.
slug: parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver
status: published
publishedAt: 2026-12-08T23:44:53+01:00
updatedAt: null
category: activites
readingTime: 5
publicationOrigin: region
location:
  city: La Barben
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: activites|la-barben|parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver|2026
  keywords:
    - parc animalier de La Barben en famille
    - sortie avec enfants en hiver en Provence
image:
  src: /images/articles/2026/12/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver.webp
  alt: Éléphant d'Asie photographié au parc animalier de La Barben en avril 2013
sources:
  - title: "Parc animalier de La Barben: les animaux"
    url: https://www.parcanimalierlabarben.com/animaux/
  - title: "Parc animalier de La Barben: tarifs et horaires"
    url: https://www.parcanimalierlabarben.com/votre-visite/tarifs-et-horaires/
  - title: "Parc animalier de La Barben: agenda et animations"
    url: https://www.parcanimalierlabarben.com/votre-visite/agenda/
  - title: "Parc animalier de La Barben: services sur place"
    url: https://www.parcanimalierlabarben.com/votre-visite/services-sur-place/
  - title: "Parc animalier de La Barben: questions fréquentes"
    url: https://www.parcanimalierlabarben.com/faq/
  - title: "Parc animalier de La Barben: accès et itinéraire"
    url: https://www.parcanimalierlabarben.com/votre-visite/plan-et-acces/
  - title: "Salon Étang Côte Bleue: transport à la demande du Zoo de La Barben"
    url: https://www.salonetangcotebleue.fr/fr/lebus-a-la-demande/37/lebus-a-la-demande-du-zoo-de-la-barben/148
  - title: "ACE Hôtel: établissement de Salon-de-Provence"
    url: https://www.ace-hotel.com/fr/hotels/salon-de-provence/
  - title: "ACE Hôtel Salon-de-Provence: chambres et services"
    url: https://www.ace-hotel-salon-de-provence.com/fr/chambres-et-services/simplement-bien/
affiliate:
  enabled: true
  type: travel
  destination: La Barben
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(12)/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/index.md
  targetSha: a0b64c8884b8d7219d25290d173ee792dbcdbb9f
  targetUrl: /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/
  decision: Choisir en famille entre la visite des animaux de jour, le Festival des Lumières de nuit et le billet combiné, en connaissant les différences de contenu, de prix et d'organisation.
  affiliationPotential: Conserver l'entrée de jour sur Tiqets et l'ACE Hôtel Salon-de-Provence sur Booking.com, vérifiés. Ne pas présenter le billet Tiqets comme un accès au festival ou au combiné ; aucune offre partenaire correspondante confirmée.
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: uncertain
    basis: "Visibilité récente : 34 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-10
    peakEnd: 2026-12-12
    recentStart: 2026-12-16
    recentEnd: 2026-12-18
    peakImpressions: 34
    recentImpressions: 9
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - barben
      - la barben zoo
      - poussette
      - zoo de la barben temps de visite
      - zoo la barben horaires
---

## Mission retenue
Enrichir l'article existant sur La Barben en hiver pour distinguer la visite animalière en journée du Festival des Lumières 2026-2027. Ne pas créer un second article.

## Pourquoi cette mission
L'article explique bien les animaux, la marche, les animations, les billets de jour, les transports et l'hébergement, mais omet une alternative majeure actuellement proposée dans le même parc. La baisse récente d'impressions GSC est de cause incertaine et ne justifie pas à elle seule une modification ; la lacune pratique est confirmée indépendamment.

## Décision du lecteur
Permettre aux parents de décider s'ils veulent voir les animaux, seulement profiter d'un parcours lumineux ou vivre les deux expériences dans la même journée, sans acheter le mauvais billet ni sous-estimer la fatigue des enfants.

## Faits à traiter
- Source officielle : Festival du 17 octobre 2026 au 3 janvier 2027 ; parcours nocturne, sculptures et jeux lumineux, **sans animaux visibles**. Parc animalier de jour et festival sont deux expériences distinctes.
- Distinguer les prix officiels : festival seul 16 € par adulte, 14 € par enfant ; combiné jour + nuit 34 € et 25 € ; gratuité annoncée avant 3 ans. Le parc annonce 5 € d'économie par billet combiné face à deux entrées séparées. Vérifier les tranches d'âge, les prix et les disponibilités à la rédaction.
- Horaires annoncés pour le festival : du mercredi au dimanche hors vacances, tous les jours pendant les vacances scolaires ; plage nocturne généralement 17 h 30-21 h 30 en hiver. Signaler l'exception du 24 décembre 2026 et contrôler le créneau exact : l'en-tête du site affiche aussi 17 h 45 pour certains jours. Sortir du parc puis rentrer de nouveau est obligatoire avec le combiné.
- Expliquer le choix concret avec enfants : parc de jour pour observer les animaux, festival seulement pour les lumières, combiné pour les familles prêtes à une très longue journée. Prévoir vêtements chauds et pauses ; ne pas présenter le festival comme une visite animalière nocturne.
- Préserver les données utiles déjà présentes : horaires du zoo, nourrissages, rendez-vous animaliers, visite de quatre heures, train non garanti en hiver, poussettes, repas, tarifs de jour, transports sur réservation et hébergement. Ne changer `updatedAt` que si le refresh publié est significatif.
- Hébergement vérifié par recherche web de la fiche Booking exacte : ACE Hôtel Salon-de-Provence, 161 chemin des Entrages ; chambre familiale affichée avec un lit double et deux lits simples pour quatre, parking gratuit corroboré par l'hôtel. Garder les tarifs, disponibilités et conditions d'annulation comme variables à vérifier à la réservation.

## Sources de départ
- Parc animalier de La Barben, Festival des Lumières : https://www.parcanimalierlabarben.com/festival-des-lumieres/
- Parc animalier de La Barben, FAQ des billets combinés et des animaux : https://www.parcanimalierlabarben.com/faq/
- Parc animalier de La Barben, tarifs et horaires de jour : https://www.parcanimalierlabarben.com/votre-visite/tarifs-et-horaires/
- ACE Hôtel Salon-de-Provence, chambres et services : https://www.ace-hotel-salon-de-provence.com/fr/chambres-et-services/simplement-bien/

## Affiliation
Le lien Tiqets existant concerne seulement le billet d'entrée du zoo de jour, pas le Festival des Lumières. Le lien Booking existant pointe vers le bon ACE Hôtel. Garder ces offres utiles ; n'ajouter un lien de réservation au festival ou au combiné que si son produit exact est vérifié chez un partenaire. Sinon, fournir l'information pratique officielle sans présenter une autre offre comme équivalente.

## Continuations internes
- Garder le sujet sur l'article La Barben existant : aucun nouveau doublon sur le festival détecté sur `master`.
- Préserver l'envoi vers le guide Noël à Aix-en-Provence uniquement s'il reste pertinent pour organiser un séjour ; ne pas dévier vers un nouveau programme régional.
- Dater clairement les informations du festival 2026-2027 pour ne pas les présenter comme permanentes après le 3 janvier 2027.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(12)/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/index.md

---
title: "Parc animalier de La Barben en famille: préparer sa visite en hiver"
subtitle: Animations, marche, repas et budget pour profiter du parc au rythme des enfants
summary: À La Barben, préparez une sortie hivernale entre observation des animaux, animations et pauses, avec les horaires et le budget à connaître.
slug: parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver
status: published
publishedAt: 2026-12-08T23:44:53+01:00
updatedAt: null
category: activites
readingTime: 5
publicationOrigin: region
location:
  city: La Barben
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: activites|la-barben|parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver|2026
  keywords:
    - parc animalier de La Barben en famille
    - sortie avec enfants en hiver en Provence
image:
  src: "/images/articles/2026/12/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver.webp"
  alt: "Éléphant d'Asie photographié au parc animalier de La Barben en avril 2013"
sources:
  - title: "Parc animalier de La Barben: les animaux"
    url: https://www.parcanimalierlabarben.com/animaux/
  - title: "Parc animalier de La Barben: tarifs et horaires"
    url: https://www.parcanimalierlabarben.com/votre-visite/tarifs-et-horaires/
  - title: "Parc animalier de La Barben: agenda et animations"
    url: https://www.parcanimalierlabarben.com/votre-visite/agenda/
  - title: "Parc animalier de La Barben: services sur place"
    url: https://www.parcanimalierlabarben.com/votre-visite/services-sur-place/
  - title: "Parc animalier de La Barben: questions fréquentes"
    url: https://www.parcanimalierlabarben.com/faq/
  - title: "Parc animalier de La Barben: accès et itinéraire"
    url: https://www.parcanimalierlabarben.com/votre-visite/plan-et-acces/
  - title: "Salon Étang Côte Bleue: transport à la demande du Zoo de La Barben"
    url: https://www.salonetangcotebleue.fr/fr/lebus-a-la-demande/37/lebus-a-la-demande-du-zoo-de-la-barben/148
  - title: "ACE Hôtel: établissement de Salon-de-Provence"
    url: https://www.ace-hotel.com/fr/hotels/salon-de-provence/
  - title: "ACE Hôtel Salon-de-Provence: chambres et services"
    url: https://www.ace-hotel-salon-de-provence.com/fr/chambres-et-services/simplement-bien/
affiliate:
  enabled: true
  type: travel
  destination: La Barben
---
<!-- article-image-credit -->
*Photo: [Georges Seguin ( Okki )](https://commons.wikimedia.org/wiki/File:Zoo_de_la_Barben_20130424_02.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Entre Salon-de-Provence et Aix-en-Provence, dans les Bouches-du-Rhône, le Parc animalier de La Barben propose une promenade entre les enclos, ponctuée d’animations et de pauses à l’aire de jeux. Tigre de Sibérie, loutre naine d’Asie, python royal: les enfants peuvent y découvrir des espèces très différentes, des grands mammifères aux reptiles.

En hiver, mieux vaut prévoir une arrivée le matin et choisir son jour selon les rencontres proposées avec les équipes du parc. La visite reste largement une sortie à pied, à adapter à l’endurance des plus jeunes.

## Choisir son jour selon les animations

Deux formats complètent l’observation libre des animaux:

- Les nourrissages, non commentés, durent environ cinq minutes et sont proposés toute l’année.
- Les rendez-vous animaliers durent une vingtaine de minutes et permettent de découvrir l’alimentation, les comportements et les menaces qui pèsent sur les espèces. De décembre à février, ils sont annoncés les week-ends et pendant les vacances scolaires.

Pour des enfants qui aiment poser des questions, privilégiez donc un week-end ou un jour de vacances. Un ou deux rendez-vous suffisent à donner des repères à la journée, sans transformer la promenade en course entre les enclos.

Les espèces et les horaires varient. Consultez le programme du jour ou celui affiché à l’entrée; la météo peut entraîner des modifications.

Pour prolonger la découverte, le parc propose aussi des livrets gratuits à télécharger, de la maternelle au CM2. Sur place, les jeux de piste coûtent 1 € pour les 7 à 14 ans; un questionnaire gratuit consacré au criquet de Crau est disponible dès 8 ans.

## Arriver le matin pour profiter des animaux

<!-- article-image-body:01 -->

![Tigre photographié dans son enclos au parc animalier de La Barben](/images/articles/2026/12/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver-body-01.webp)

*Photo: [Lubman04](https://commons.wikimedia.org/wiki/File:Tigre_%C3%A0_la_Barben.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parc ouvre tous les jours, jours fériés compris. De novembre à février, les horaires annoncés sont de **10 h à 17 h 30**. Comptez au moins quatre heures pour la visite, voire la journée.

Les animaux commencent à rentrer progressivement une heure avant la fermeture, soit dès **16 h 30** en hiver. Les caisses ferment au même moment.

Avec de jeunes enfants, commencer à l’ouverture laisse du temps pour déjeuner et faire des pauses. Gardez les espèces les plus attendues pour le début du parcours: elles ne seront pas nécessairement encore visibles en fin d’après-midi.

## Prévoir la marche et les pauses

<!-- article-image-body:02 -->

![Petit train circulant dans les allées du parc animalier de La Barben en juin 2010](/images/articles/2026/12/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver-body-02.webp)

*Photo: [Georges Seguin ( Okki )](https://commons.wikimedia.org/wiki/File:Zoo_de_la_Barben_20100605_082.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le petit train relie l’entrée au cœur du parc, mais **il ne circule pas tous les jours en période creuse**. Ne comptez pas sur lui pour rendre la visite possible. Le trajet coûte 1 € par personne, à régler au chauffeur, sans réservation.

Des poussettes sont louées à 5 €. Le parc propose également des scooters de mobilité, sur justificatif et avec caution. Leur nombre étant limité, la réservation est vivement conseillée au 04 90 55 19 12. Si un membre de la famille a besoin d’une aide pour se déplacer, précisez ses besoins avant de venir.

L’aire de jeux reste accessible toute l’année et offre une pause entre deux observations. Prévoyez des chaussures confortables et des vêtements chauds pour les moments passés immobiles devant les enclos.

## Pique-nique ou repas sur place?

Le pique-nique est autorisé, avec des espaces aménagés et des fontaines à eau. Emporter le déjeuner permet de choisir sa pause selon la faim des enfants et les animations retenues.

Pour acheter un repas sur place, la Paillote est annoncée ouverte tous les jours. Elle propose notamment sandwiches, salades et plats simples; des micro-ondes permettent de réchauffer les repas des plus jeunes. Les autres points de restauration ont des ouvertures variables selon la saison, le jour ou la météo.

## Quel budget pour les entrées?

Les tarifs officiels vérifiés le 8 décembre 2026 sont de:

- **23 € de 13 à 65 ans**;
- **16 € de 3 à 12 ans inclus**;
- entrée gratuite avant 3 ans.

Deux adultes au plein tarif et deux enfants de 3 à 12 ans paient donc **78 € d’entrées**, hors repas, transport et suppléments.

Sur justificatif, le tarif est de 20 € pour les plus de 65 ans, les étudiants et les demandeurs d’emploi. Les adultes en situation de handicap bénéficient d’une entrée à 12 €, et les enfants concernés de la gratuité.

La visite individuelle ne nécessite pas de réservation préalable auprès du parc. Pour acheter vos entrées à l’avance, vous pouvez consulter le [billet pour le Parc animalier de La Barben sur Tiqets](https://www.tiqets.com/fr/activites-attractions-la-barben-c266153/billets-pour-la-barben-animal-park-p1014911/). Comparez le total pour votre famille avec ces tarifs, surtout si vous bénéficiez d’une réduction, et vérifiez les conditions du billet choisi.

## Rejoindre le parc avec ou sans voiture

L’entrée se situe route du Château, à La Barben. Le parking est gratuit.

Depuis Salon-de-Provence ou Pélissanne, une desserte sur réservation rejoint l’arrêt «Zoo». Attention au calendrier: selon la [fiche du transport à la demande de Salon Étang Côte Bleue](https://www.salonetangcotebleue.fr/fr/lebus-a-la-demande/37/lebus-a-la-demande-du-zoo-de-la-barben/148), elle fonctionne **le mercredi et le samedi en période scolaire, du lundi au samedi pendant les vacances scolaires**.

Ce service ne constitue donc pas une solution pour une visite dominicale. Vérifiez les possibilités pour votre date et réservez l’aller comme le retour avant de vous déplacer.

## Passer une nuit à Salon-de-Provence

Pour les familles qui viennent de loin en voiture, dormir à Salon-de-Provence permet de rejoindre le parc le lendemain matin. L’[ACE Hôtel Salon de Provence sur Booking.com](https://www.booking.com/hotel/fr/ace-salon-de-provence.fr.html) propose notamment une chambre familiale avec un grand lit double et deux lits simples. Saisissez les âges des enfants pour vérifier la chambre disponible, le prix total et les conditions d’annulation à vos dates.

Pour compléter un séjour en décembre 2026, notre guide de [Noël à Aix-en-Provence en famille](https://www.fam-space.fr/articles/evenements/noel-a-aix-en-provence-2026-en-famille-marches-santons-ou-maneges/) permet de préparer une autre journée entre marchés, santons et manèges.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/parc-du-marquenterre-en-famille-en-automne-et-hiver-2026-bien-preparer-la-visite/ | Parc du Marquenterre en famille en automne et hiver 2026: bien préparer la visite | sorties | Saint-Quentin-en-Tourmont, Somme, Hauts-de-France
- /articles/bons-plans/loups-de-chabrieres-en-famille-quel-pass-choisir-en-2026/ | Loups de Chabrières en famille: préparer la visite en 2026 | bons-plans | Sainte-Feyre, Creuse, Nouvelle-Aquitaine
- /articles/sorties/carrieres-des-lumieres-avec-des-enfants-choisir-son-spectacle-et-preparer-la-visite/ | Carrières des Lumières avec des enfants: choisir son spectacle et préparer la visite | sorties | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/activites/parc-animalier-d-ecouves-en-famille-tarifs-horaires-et-conseils-pour-la-visite/ | Parc animalier d'Ecouves en famille: tarifs, horaires et conseils pour la visite | activites | Le Bouillon, Orne, Normandie
- /articles/sorties/chateau-et-remparts-de-carcassonne-en-famille-preparer-la-visite-en-hiver/ | Château et remparts de Carcassonne en famille: préparer la visite en hiver | sorties | Carcassonne, Aude, Occitanie
- /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | Parc animalier de Gramat en famille: billets, Noël et conseils de visite | activites | Gramat, Lot, Occitanie
- /articles/activites/parc-animalier-des-angles-en-famille-quel-circuit-choisir-et-comment-preparer-la-visite/ | Parc animalier des Angles en famille: quel circuit choisir et comment préparer la visite ? | activites | Les Angles, Pyrénées-Orientales, Occitanie
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/activites/parc-animalier-de-la-barben-en-famille-preparer-sa-visite-en-hiver/ | Parc animalier de La Barben en famille: préparer sa visite en hiver | activites | La Barben, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/les-baux-de-provence-en-famille-un-week-end-entre-chateau-medieval-et-carrieres-des-lumieres/ | Les Baux-de-Provence en famille: un week-end entre château médiéval et Carrières des Lumières | voyages | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/cassis-en-famille-hors-saison-calanques-en-bateau-et-balades/ | Cassis en famille hors saison: calanques en bateau et balades | voyages | Cassis, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/chateau-d-if-a-marseille-en-famille-bateau-visite-et-tarifs/ | Château d'If à Marseille en famille: bateau, visite et tarifs | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/pont-de-gau-en-famille-en-automne-et-en-hiver-flamants-roses-et-marais/ | Pont de Gau en famille en automne et en hiver: flamants roses et marais | voyages | Saintes-Maries-de-la-Mer, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | Tous en Sons ! 2026 à Marseille: spectacles enfants, âges et tarifs | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/saint-remy-de-provence-en-famille-glanum-musees-et-entrees-gratuites/ | Saint-Rémy-de-Provence en famille: Glanum, musées et entrées gratuites | bons-plans | Saint-Rémy-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-a-aix-en-provence-2026-en-famille-marches-santons-ou-maneges/ | Noël à Aix-en-Provence 2026 en famille: marchés, santons et manèges | evenements | Aix-en-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/activites/grotte-de-niaux-en-famille-decouvrir-les-animaux-du-salon-noir/ | Grotte de Niaux en famille: découvrir les animaux du Salon Noir | activites | Niaux, Ariège, Occitanie
- /articles/activites/parc-des-loups-du-gevaudan-en-famille-observer-les-meutes-sans-confondre-legende-et-vrai-loup/ | Parc des Loups du Gévaudan en famille: observer les meutes sans confondre légende et vrai loup | activites | Saint-Léger-de-Peyre, Lozère, Occitanie
- /articles/activites/planetarium-de-nantes-en-famille-decouvrir-les-etoiles-des-3-ans/ | Planétarium de Nantes en famille: découvrir les étoiles dès 3 ans | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/catamaran-en-famille-a-la-reunion-preparer-sa-premiere-sortie/ | Catamaran en famille à La Réunion: préparer sa première sortie | activites | La Réunion

### Historique Radar lié

- refresh | /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | 2026-12-19T23:45:33.293Z
- opportunity | /articles/evenements/noel-a-aix-en-provence-2026-en-famille-marches-santons-ou-maneges/ | 2026-10-25T15:16:03.590Z
- refresh | /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | 2026-11-08T19:34:02.934Z
- refresh | /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | 2026-11-23T22:33:54.938Z
- opportunity | /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | 2026-10-31T13:29:50.851Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
