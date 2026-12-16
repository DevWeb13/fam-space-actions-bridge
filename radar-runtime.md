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
title: "Bus et tram à Besançon en famille: tarifs et gratuités Ginko en 2026"
subtitle: PASS enfants, samedi gratuit, billets pour un ou plusieurs jours et parkings relais
summary: "Bus et tram à Besançon: quels voyages sont gratuits, quel PASS choisir en famille et comment utiliser les parkings relais Ginko en 2026?"
slug: bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026
status: published
publishedAt: 2026-10-14T06:25:27+02:00
updatedAt: null
category: vie-pratique
readingTime: 6
location:
  city: Besançon
  department: Doubs
  region: Bourgogne-Franche-Comté
topic:
  key: vie-pratique|besancon|bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026|2026
  keywords:
    - Ginko Besançon famille
    - bus tram Besançon enfants gratuit
    - PASS 24h Tribu Ginko
    - transport Besançon samedi gratuit
image:
  src: /images/articles/2026/10/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026.webp
  alt: Rame de tramway Ginko CAF Urbos 3 numéro 812 circulant près de la station République à Besançon
sources:
  - title: Ginko - Tous les titres et tarifs
    url: https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/
  - title: Ginko - Valider avec sa carte bancaire
    url: https://www.ginko.voyage/tarifs/cartes/valider-avec-sa-carte-bancaire
  - title: Ginko - Besançon PASS Tourisme
    url: https://www.ginko.voyage/tarifs/titres-et-tarifs/besancon-pass-tourisme/
  - title: Ginko - Parkings Relais (P+R)
    url: https://www.ginko.voyage/les-mobilites-ginko/parkings-relais-p-r
  - title: Ginko - Règlement d'usage des services
    url: https://www.ginko.voyage/reglement-dusage-des-services-ginko
  - title: Ginko - Accessibilité des trams, bus et arrêts
    url: https://www.ginko.voyage/decouvrir-visiter/bien-voyager-avec-ginko/accessibilite/accessibilite-du-reseau-ginko-trams-bus-et-arrets
affiliate:
  enabled: true
  type: travel
  destination: Besançon
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(10)/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026/index.md
  targetSha: 690282dfaf76573bc2106220586a1b149cad9cde
  targetUrl: /articles/vie-pratique/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026/
  decision: Choisir le titre Ginko réellement le moins coûteux pour une famille à Besançon pendant les fêtes 2026-2027, selon le jour, l'âge et le nombre de voyageurs, puis préparer ses trajets sur le réseau de tram modifié.
  affiliationPotential: Préserver les deux hébergements Booking.com déjà pertinents pour un séjour en famille (Comfort Aparthotel Besancon La City et Appartement Climatisé / Centre-ville / 4 personnes), dont les fiches exactes ont été retrouvées par recherche web. Aucun partenaire pertinent pour les titres Ginko ; ne pas remplacer les renseignements tarifaires officiels par une offre commerciale.
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-30
    peakEnd: 2026-12-06
    recentStart: 2026-12-08
    recentEnd: 2026-12-14
    peakImpressions: 211
    recentImpressions: 142
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Ginko Besançon famille
      - bus tram Besançon enfants gratuit
      - PASS 24h Tribu Ginko
      - transport Besançon samedi gratuit
---

## Mission retenue

Actualiser le guide « Bus et tram à Besançon en famille » pour inclure le PASS 24h Tribu Noël réellement proposé en décembre 2026 et les deux nouveaux tracés du tram depuis le 28 novembre. Il s'agit d'une économie et d'une organisation concrètes pour les familles, pas d'un simple changement de date.

## Pourquoi cette mission

Les deux articles `rapidDrop` du snapshot (Fontfroide et Contes et Rencontres) ont déjà été actualisés le 16 décembre ; leurs signaux `uncertain` et leurs très faibles volumes ne prouvent pas de perte de classement. ÉduConnect traite déjà l'activation par SMS ou e-mail, les enfants manquants et les délais de rectification : ne pas répéter son précédent refresh. Le guide Ginko, encore inchangé sur `master`, affiche le seul PASS Tribu ordinaire à 7,50 € et ne renseigne pas les changements de tram intervenus après sa publication. Le signal GSC `needs_query_check` (211 puis 142 impressions) ne démontre pas une perte de position ; l'amélioration est justifiée indépendamment par les annonces officielles de Ginko.

## Décision du lecteur

Permettre à des parents de comparer la gratuité du samedi, les PASS gratuits des enfants et les tickets individuels avec la formule de Noël à 4 €, puis de choisir leur itinéraire actuel sans utiliser une ancienne ligne de tram.

## Faits à traiter

- **PASS 24h Tribu Noël à 4 €** au lieu de 7,50 €, pour **2 à 5 personnes** voyageant ensemble, utilisable jusqu'au **3 janvier 2027 inclus** sur bus et tram. Contrairement au PASS Tribu ordinaire (3 à 5 personnes), le titre Noël fonctionne aussi à deux. Il est à valider à chaque montée, une fois pour le groupe, même en correspondance. Carte rechargeable à 0,20 € ou Ginko Mobilités ; si cette dernière porte déjà un abonnement valide, le PASS Noël ne peut pas être utilisé dessus. La page Ginko donne deux dates de début contradictoires (27 et 29 novembre) : ne pas en affirmer une ; le titre est actuellement disponible.
- Le samedi, la gratuité pour tous reste valable de 4h30 à 2h30 le dimanche : ne pas suggérer l'achat du PASS Noël ce jour-là. Le PASS annuel 4-14 ans à 0 € nécessite une carte nominative à 4 €, et les moins de 4 ans restent gratuits ; comparer la dépense réellement utile selon le nombre de trajets.
- Depuis le **28 novembre 2026**, tram **T1 Hauts du Chazal–Gare Viotte** (environ 5 minutes en pointe) et **T2 Brulard–Chalezeule** (environ 9 minutes en pointe). Vérifier l'itinéraire réellement nécessaire aux visites ou aux hôtels ; les adaptations des lignes de bus ne doivent être mentionnées que si pertinentes.
- Préserver les tarifs des autres PASS utiles, conditions de validation et paiement bancaire multi-voyageurs, gratuité enfant, Besançon PASS Tourisme, P+R, accessibilité et poussettes, et liens existants. Éviter de supposer que le PASS Noël comprend les parkings relais : l'offre publiée concerne bus et tram.
- Comme l'offre est temporaire dans un guide durable, prévoir `reviewAt: 2027-01-04` pour retirer ou réviser le passage après le 3 janvier ; `updatedAt` ne doit changer que pour la mise à jour éditoriale significative.

## Sources de départ

- Ginko, tarif, validité, support et règles du PASS Tribu Noël ainsi que titres habituels : https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/
- Ginko, réseau T1/T2 et ajustements du 28 novembre : https://www.ginko.voyage/decouvrir-visiter/decouvrir-le-reseau-ginko/evolutions-du-reseau-ginko
- Ginko, accès et services du réseau : https://www.ginko.voyage/
- Ginko, parkings relais : https://www.ginko.voyage/les-mobilites-ginko/parkings-relais-p-r

## Affiliation

Conserver le [Comfort Aparthotel Besancon La City](https://www.booking.com/hotel/fr/citea-besancon.fr.html), même établissement trouvé à l'adresse 11 avenue Louise Michel, avec kitchenette, studios/appartements et stationnement intérieur annoncé. Conserver l'[Appartement Climatisé / Centre-ville / 4 personnes](https://www.booking.com/hotel/fr/appartement-climatise-centre-ville-4-personnes.fr.html), identifié comme un appartement près de la gare Viotte, avec cuisine, chambre séparée, lit double et canapé convertible, capacité annoncée de quatre personnes. Les pages Booking exactes opposent un contrôle robot mais les fiches indexées ont été retrouvées, la seconde recoupée avec l'annonce de l'hôte. Ne confirmer ni tarif daté, ni disponibilité, ni annulation ou capacité des options particulières sans consultation de réservation ; garder les liens Booking existants, sans lien officiel concurrent.

## Continuations internes

- Préserver le lien déjà présent vers le guide des sorties dans le Doubs pour les visites, sans élargir le sujet du guide transports.
- Vérifier les correspondances concrètes T1/T2 avec les logements cités plutôt que développer un guide complet des nouvelles lignes.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(10)/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026/index.md

---
title: "Bus et tram à Besançon en famille: tarifs et gratuités Ginko en 2026"
subtitle: PASS enfants, samedi gratuit, billets pour un ou plusieurs jours et parkings relais
summary: "Bus et tram à Besançon: quels voyages sont gratuits, quel PASS choisir en famille et comment utiliser les parkings relais Ginko en 2026?"
slug: bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026
status: published
publishedAt: 2026-10-14T06:25:27+02:00
updatedAt: null
category: vie-pratique
readingTime: 6
location:
  city: Besançon
  department: Doubs
  region: Bourgogne-Franche-Comté
topic:
  key: vie-pratique|besancon|bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026|2026
  keywords:
    - Ginko Besançon famille
    - bus tram Besançon enfants gratuit
    - PASS 24h Tribu Ginko
    - transport Besançon samedi gratuit
image:
  src: "/images/articles/2026/10/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026.webp"
  alt: "Rame de tramway Ginko CAF Urbos 3 numéro 812 circulant près de la station République à Besançon"
sources:
  - title: Ginko - Tous les titres et tarifs
    url: https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/
  - title: Ginko - Valider avec sa carte bancaire
    url: https://www.ginko.voyage/tarifs/cartes/valider-avec-sa-carte-bancaire
  - title: Ginko - Besançon PASS Tourisme
    url: https://www.ginko.voyage/tarifs/titres-et-tarifs/besancon-pass-tourisme/
  - title: Ginko - Parkings Relais (P+R)
    url: https://www.ginko.voyage/les-mobilites-ginko/parkings-relais-p-r
  - title: Ginko - Règlement d'usage des services
    url: https://www.ginko.voyage/reglement-dusage-des-services-ginko
  - title: Ginko - Accessibilité des trams, bus et arrêts
    url: https://www.ginko.voyage/decouvrir-visiter/bien-voyager-avec-ginko/accessibilite/accessibilite-du-reseau-ginko-trams-bus-et-arrets
affiliate:
  enabled: true
  type: travel
  destination: Besançon
---
<!-- article-image-credit -->
*Photo: [Florian Fèvre](https://commons.wikimedia.org/wiki/File:CAF_Urbos_3_n%C2%B0812_GINKO_R%C3%A9publique.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Besançon, dans le Doubs, le réseau Ginko réunit bus, trams et cars pour circuler dans la ville et les communes de Grand Besançon Métropole. En famille, certains trajets sont gratuits, d'autres se paient à l'unité ou avec un PASS collectif. Le meilleur choix dépend de l'âge des enfants, du jour de visite et du programme prévu.

## Les enfants voyagent-ils gratuitement?

**Avant 4 ans**, un enfant voyage gratuitement sur le réseau Ginko, sans titre de transport.

**De 4 à 14 ans**, le PASS annuel 4/14 ans coûte **0 €**, mais il faut d'abord obtenir une **carte Ginko Mobilités à 4 €**, puis y charger le PASS et le renouveler chaque année. Pour la souscription, Ginko demande une pièce d'identité ou un livret de famille et une photo d'identité, qui peut être prise sur place. Les collégiens plus âgés peuvent aussi bénéficier du PASS avec un certificat de scolarité.

Une fois le PASS chargé, l'enfant doit **valider sa carte à chaque montée**, y compris lors d'une correspondance. Le PASS couvre notamment les lignes Ginko du territoire de Grand Besançon Métropole, ainsi que certains trajets TER à l'intérieur de ce territoire. Les modalités complètes figurent dans les [titres et tarifs officiels de Ginko](https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/).

Cette formule sert particulièrement aux trajets du quotidien. Pour une famille venue quelques heures à Besançon, il faut tenir compte des démarches et du coût initial de la carte avant de choisir entre PASS annuel et billets occasionnels.

## Le samedi, tout le monde peut voyager sans billet

Chaque samedi, **le réseau Ginko est gratuit pour tous**, adultes compris. La mesure couvre les bus, les trams, les cars et les parkings relais. Aucun titre ni validation n'est nécessaire pour bénéficier de cette gratuité.

Ginko précise que cette journée tarifaire s'étend **du samedi à 4h30 au dimanche à 2h30**, et non à toute la journée du dimanche. Pour une visite le samedi, la famille peut donc organiser ses déplacements sans acheter de billets. Retrouvez les [conditions officielles de cette gratuité](https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/).

## Les autres jours, quel titre choisir?

<!-- article-image-body:01 -->

![Bus articulé Iveco Urbanway du réseau Ginko au pôle République à Besançon en 2022](/images/articles/2026/10/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026-body-01.webp)

*Photo: [Gbus25](https://commons.wikimedia.org/wiki/File:Bus_Ginko_R%C3%A9publique.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour un déplacement ponctuel, le **PASS 1h à 1,40 €** permet de prendre les bus et trams et de faire des correspondances pendant une heure à compter de la première validation. Avec le paiement sans contact, une carte bancaire ou un smartphone compatible peut servir directement de titre, sans achat préalable d'une carte rechargeable. Il faut néanmoins valider à chaque montée avec le **même moyen de paiement** afin que la correspondance soit bien reconnue. Une carte bancaire permet aussi de payer pour **jusqu'à neuf accompagnants**, à condition de multivalider à chaque montée, correspondances comprises. Le [mode d'emploi Ginko](https://www.ginko.voyage/tarifs/cartes/valider-avec-sa-carte-bancaire) explique la procédure.

Pour multiplier les trajets au cours d'une journée, deux formules sont plus adaptées:

- **PASS 24h à 4,50 €**: un titre individuel pour voyager autant que nécessaire pendant 24 heures à partir de sa première validation.
- **PASS 24h Tribu à 7,50 €**: un titre collectif pour **3 à 5 personnes** voyageant ensemble, valable lui aussi 24 heures.

Ces titres doivent être validés à chaque montée, même en correspondance. Ils peuvent être chargés sur une carte Voyages rechargeable à **0,20 €** ou sur une carte Ginko Mobilités. Le PASS 24h Tribu peut notamment s'acheter aux distributeurs automatiques et aux points de vente Ginko.

Le forfait Tribu est adapté à trois à cinq personnes voyageant ensemble. Mais si les enfants possèdent déjà leur PASS gratuit, des titres individuels pour les adultes peuvent être plus intéressants. Les [conditions officielles des PASS](https://www.ginko.voyage/tarifs/titres-et-tarifs/tous-les-titres/) aident à faire ce choix.

## Et pour visiter plusieurs monuments?

Le **Besançon PASS Tourisme** n'est pas le même titre que le PASS 24h Tribu. Il combine des déplacements illimités sur le réseau pendant **24, 48 ou 72 heures** avec une entrée dans quatre lieux: **la Citadelle, le musée des Beaux-Arts et d'Archéologie, le musée du Temps et la maison natale de Victor Hugo**. Il comprend également certains tarifs réduits dans d'autres sites.

Pour **24h**, il coûte **14,90 € au plein tarif**, **10,90 € au tarif réduit** (notamment pour les 4 à moins de 18 ans) ou **29,90 € en formule Tribu**, pour trois à cinq personnes, hors éventuel support à 0,20 €. Il devient intéressant si les visites incluses font réellement partie du programme. Pour de simples déplacements, le PASS Ginko ordinaire suffit. Consultez les [visites incluses et les tarifs du PASS Tourisme](https://www.ginko.voyage/tarifs/titres-et-tarifs/besancon-pass-tourisme/).

Pour prolonger un séjour, notre guide [Week-end dans le Doubs en famille: budget pour trois sorties](https://www.fam-space.fr/articles/voyages/week-end-dans-le-doubs-en-famille-quel-budget-pour-3-grandes-sorties-en-2026/) compare la Citadelle, Dino-Zoo et le Gouffre de Poudrey. Les deux dernières visites demandent de prévoir un déplacement distinct du réseau urbain Ginko.

## Venir en voiture sans stationner dans le centre

Ginko met à disposition **six parkings relais**, ou P+R, reliés aux transports en commun. Une famille arrivant en voiture peut y stationner puis rejoindre Besançon en bus ou en tram, plutôt que de chercher une place au centre-ville.

**Le samedi**, ces parkings sont gratuits et les barrières s'ouvrent librement à l'entrée comme à la sortie. **Les autres jours**, la sortie nécessite normalement un titre Ginko utilisé et validé au cours de la journée de transport. Le **P+R Vesoul** constitue une exception: son entrée et sa sortie sont libres. Le stationnement est limité à 24 heures. Retrouvez les emplacements et les [règles exactes des parkings relais](https://www.ginko.voyage/les-mobilites-ginko/parkings-relais-p-r) avant d'arriver.

## Prendre le tram avec une poussette

<!-- article-image-body:02 -->

![Intérieur d'une rame de tramway CAF Urbos 3 à Besançon avec les portes et l'espace voyageurs](/images/articles/2026/10/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026-body-02.webp)

*Photo: [Smiley.toerist](https://commons.wikimedia.org/wiki/File:Besan%C3%A7on_tram_interieur.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Les poussettes sont autorisées sur le réseau. Selon le [règlement d'usage de Ginko](https://www.ginko.voyage/reglement-dusage-des-services-ginko), elles doivent être tenues, avec le frein bloqué durant le trajet. **En cas de forte affluence dans un bus ou un car, elles doivent être pliées et l'enfant tenu dans les bras.**

Dans le tram, des espaces centraux sont prévus pour les fauteuils roulants, les poussettes et les vélos. Les bus sont à plancher bas; Ginko publie aussi des renseignements sur l'accessibilité des arrêts. La [page d'accessibilité du réseau](https://www.ginko.voyage/decouvrir-visiter/bien-voyager-avec-ginko/accessibilite/accessibilite-du-reseau-ginko-trams-bus-et-arrets) est particulièrement utile pour préparer un trajet en poussette ou avec une personne à mobilité réduite.

Le calculateur d'itinéraires et l'application Ginko Mobilités permettent de vérifier les horaires, les correspondances, l'accessibilité des arrêts et les perturbations avant le départ.

## Où dormir pour visiter Besançon en transports en commun?

Si la découverte de Besançon se prolonge sur un week-end, un logement avec cuisine à proximité des transports peut faciliter le séjour. Deux adresses sont proposées:

- Le [Comfort Aparthotel Besancon La City](https://www.booking.com/hotel/fr/citea-besancon.fr.html) propose des studios et des appartements avec kitchenette, à environ dix minutes à pied du centre-ville, près d'un arrêt de tram. Vérifiez la capacité de la catégorie choisie.
- L'[Appartement Climatisé / Centre-ville / 4 personnes](https://www.booking.com/hotel/fr/appartement-climatise-centre-ville-4-personnes.fr.html) est un logement entier avec une chambre, un canapé-lit et une cuisine équipée, à proximité de la gare Besançon-Viotte. Il convient à un groupe de quatre personnes au maximum, selon les conditions de réservation.

Les prix, disponibilités, conditions d'annulation et capacités dépendent des dates et de l'option choisie. Vérifiez-les avant de réserver.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/vital-ete-besancon-2026-famille/ | Vital’Été Besançon 2026: inscription et activités gratuites | sorties | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/voyages/week-end-dans-le-doubs-en-famille-quel-budget-pour-3-grandes-sorties-en-2026/ | Week-end dans le Doubs en famille: quel budget pour 3 grandes sorties en 2026 | voyages | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/evenements/noel-2026-a-besancon-en-famille-contes-gratuits-marche-solidaire-ou-artisans/ | Noël 2026 à Besançon en famille: contes, marché solidaire et artisans | evenements | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/se-deplacer-a-nancy-en-famille-gratuites-bus-et-parkings-relais/ | Se déplacer à Nancy en famille: gratuités, bus et parkings relais | vie-pratique | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/bons-plans/saint-remy-de-provence-en-famille-glanum-musees-et-entrees-gratuites/ | Saint-Rémy-de-Provence en famille: Glanum, musées et entrées gratuites | bons-plans | Saint-Rémy-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026/ | Bus et tram à Besançon en famille: tarifs et gratuités Ginko en 2026 | vie-pratique | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/evenements/a-montbeliard-une-exposition-sur-le-corps-pour-les-3-6-ans/ | À Montbéliard, une exposition sur le corps pour les 3-6 ans | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
- /articles/maison/renover-ou-amenager-sa-maison-dans-le-doubs-qui-peut-vous-conseiller-gratuitement/ | Rénover ou aménager sa maison dans le Doubs: qui peut vous conseiller gratuitement ? | maison | Doubs, Bourgogne-Franche-Comté
- /articles/voyages/la-saline-royale-d-arc-et-senans-avec-des-enfants-sel-images-et-jardins/ | La Saline royale d’Arc-et-Senans avec des enfants: sel, images et jardins | voyages | Arc-et-Senans, Doubs, Bourgogne-Franche-Comté
- /articles/activites/gouffre-de-poudrey-avec-des-enfants-250-marches-et-7-c-est-ce-une-bonne-idee/ | Gouffre de Poudrey avec des enfants: 250 marches et 7 °C, est-ce une bonne idée? | activites | Étalans, Doubs, Bourgogne-Franche-Comté
- /articles/evenements/lumieres-de-noel-a-montbeliard-2026-quel-jour-venir-avec-des-enfants/ | Lumières de Noël à Montbéliard 2026: quel jour venir avec des enfants? | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/sorties/visite-famille-beurnier-rossel-montbeliard-2026/ | Musée Beurnier-Rossel à Montbéliard: retour sur la visite gratuite du 2 août 2026 | sorties | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/evenements/noel-2026-a-besancon-en-famille-contes-gratuits-marche-solidaire-ou-artisans/ | 2026-11-01T06:27:50.817Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
