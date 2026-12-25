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
title: "Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski"
subtitle: Choisir ses forfaits, son logement et ses activités pour profiter du Haut-Giffre
summary: "Préparez vos vacances à Samoëns avec les enfants: forfaits débutants, luge, patinoire, accès aux pistes et conseils pour maîtriser votre budget."
slug: samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski
status: published
publishedAt: 2026-11-26T14:00:03+01:00
updatedAt: 2026-12-12T18:34:00.826Z
category: voyages
readingTime: 6
location:
  city: Samoëns
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|samoens|samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski|2026
  keywords:
    - Samoëns en famille
    - ski débutant Samoëns
    - vacances neige Haute-Savoie
image:
  src: /images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski.webp
  alt: Pistes enneigées et panorama vers Samoëns depuis les pentes de la Tête des Saix
sources:
  - title: "Grand Massif: calendrier et forfait Premières Neiges 2026-2027"
    url: https://www.grand-massif.com/ouverture-domaine/
  - title: "Office de tourisme: secteur débutants"
    url: https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/
  - title: "Office de tourisme: forfaits de ski"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/
  - title: "Office de tourisme: patinoire"
    url: https://www.samoens.com/equipement/patinoire-de-samoens/
  - title: "Office de tourisme: pistes de luge"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/
  - title: "Communauté de communes des Montagnes du Giffre: navettes du 12 au 18 décembre"
    url: https://www.montagnesdugiffre.fr/flash_infos/navettes-du-giffre-hiver-2026-2027/
  - title: "Office de tourisme: horaires des navettes 2026-2027"
    url: https://www.samoens.com/telechargements/horaires-de-bus-et-navettes/
  - title: "Office de tourisme: préparer son séjour hivernal"
    url: https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/
affiliate:
  enabled: true
  type: travel
  destination: Samoëns
reviewAt: 2026-12-19
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/index.md
  targetSha: 5dc25f00cd46752eaa6060ebc6eca5da58f52b58
  targetUrl: /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/
  decision: Savoir ce qui est réellement ouvert à Samoëns maintenant que la saison a commencé, quel forfait débutant ou Grand Massif choisir pour les enfants, et comment organiser un séjour avec ou sans ski sans se fier aux informations de préouverture.
  affiliationPotential: Hébergement Booking.com existant à revérifier fiche exacte à l'appui (appartement de la résidence Saskya, route du Grand Massif) ; si l'identité ou les couchages restent invérifiables, le remplacer par une autre offre partenaire vérifiable à Samoëns, sans inventer d'URL.
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-21
    recentEnd: 2026-12-23
    peakImpressions: 23
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.667
    focusQueries:
      - dates d'ouverture hivernale
      - samoens hiver
      - samoëns hiver
      - bon plan voyage samoens
      - premiere minute samoens
---

## Mission retenue
Refresh de l'article Samoëns en famille cet hiver, premier séjour à la neige avec ou sans ski. L'article a été relu le 12 décembre 2026 avec une date de relecture au 19 décembre, jour du début de saison complète : cette relecture est échue.

## Pourquoi cette mission
Premier candidat en baisse rapide du snapshot (23 impressions au pic des 30 novembre-2 décembre, 8 sur les 21-23 décembre, cause non établie), et surtout lacune éditoriale indépendante et vérifiée : l'article met encore en avant la préouverture du 12 au 18 décembre, désormais terminée. Il présente le forfait « Premières Neiges » de cette période, annonce que la télécabine de Vercland ne fonctionne pas alors, et limite les navettes aux lignes jaune et bleue. Un lecteur qui prépare les vacances de Noël ou de février lit donc d'abord des informations périmées, alors que ses recherches portent sur l'hiver à Samoëns et les dates d'ouverture.

## Décision du lecteur
Comprendre ce qui est ouvert maintenant, si le secteur débutants de Samoëns 1600 suffit pour ses enfants ou s'il faut le forfait Grand Massif, ce que la famille peut faire sans skier, et où dormir pour limiter les trajets.

## Faits à traiter
- Retirer ou reléguer en historique bref tout ce qui concerne la préouverture du 12 au 18 décembre : programme partiel, forfait « Premières Neiges » et ses tarifs, Vercland fermée, navettes limitées aux lignes jaune et bleue.
- État réel depuis le 19 décembre 2026 selon l'exploitant Grand Massif, page consultée ce 25 décembre : quasi-totalité du domaine ouverte et liaisons entre stations, sauf Sixt-Fer-à-Cheval fermée pour le moment avec navettes renforcées vers Samoëns ; manque de neige sur le bas des Carroz et de Morillon, espace débutants de Morillon fermé, retour aux Carroz par la télécabine Kédeuze. Dire clairement que Samoëns 1600 reste le secteur débutants de référence et renvoyer à l'info en temps réel pour le jour du départ, sans promettre un enneigement.
- Tarifs de saison confirmés par l'exploitant : Grand Massif 4 h à 56,70 € (15-74 ans) et 45,40 € (8-14 ans), journée à 63 € et 50,40 €. Revérifier les tarifs débutants Samoëns 1600, Vill4ges, gratuité des moins de 8 ans et support à 2 € sur le barème officiel avant de les reconduire, et garder les exemples de budget familial recalculés.
- Fin de saison annoncée le 11 avril 2027 à Samoëns : à reconfirmer sur la source de l'exploitant.
- Navettes hivernales : réseau complet depuis le 19 décembre, lignes et périodes à revérifier sur les fiches de l'office de tourisme et de la communauté de communes, y compris le renfort lié à la fermeture de Sixt.
- Points famille utiles à ajouter ou confirmer : poussettes acceptées dans les télécabines du domaine selon l'exploitant, caisses du Grand Massif Express (8 h 30-16 h 30) et de Vercland (8 h 30-16 h), parking du Grand Massif Express payant du 12 décembre au 18 avril, consignes à skis au départ des télécabines.
- Préserver ce qui reste vrai et utile : configuration village et télécabine vers 1 600 m, tapis de l'Oratoire, luge à Samoëns 1600 et au col de Joux Plane, patinoire couverte extérieure derrière la place du Marché avec ses tarifs et sa dernière admission 45 minutes avant fermeture (à revérifier pour les vacances), conseils de logement village contre Samoëns 1600.
- Ne pas affirmer de disponibilité, de tarif d'hébergement ni de condition d'annulation non vérifiés à la réservation.

## Sources de départ
- Grand Massif, ouverture du domaine, tarifs depuis le 19 décembre, secteurs fermés et mesures manque de neige : https://www.grand-massif.com/ouverture-domaine/
- Office de tourisme de Samoëns, forfaits de ski : https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/
- Office de tourisme de Samoëns, secteur débutants Samoëns 1600 : https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/
- Office de tourisme de Samoëns, patinoire : https://www.samoens.com/equipement/patinoire-de-samoens/
- Office de tourisme de Samoëns, pistes de luge : https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/
- Office de tourisme de Samoëns, horaires des navettes 2026-2027 : https://www.samoens.com/telechargements/horaires-de-bus-et-navettes/
- Communauté de communes des Montagnes du Giffre, navettes hiver 2026-2027 : https://www.montagnesdugiffre.fr/flash_infos/navettes-du-giffre-hiver-2026-2027/

## Affiliation
L'article porte déjà un hébergement Booking.com, l'appartement de la résidence Saskya route du Grand Massif, décrit pour quatre personnes avec deux chambres, cuisine, parking et local à skis. La recherche web de ce passage n'a pas retrouvé la fiche Booking.com exacte de cet établissement à Samoëns (elle confirme seulement l'existence d'un appartement Saskya au pied du Grand Massif Express, décrit ailleurs avec trois chambres) : la phase suivante doit retrouver la fiche partenaire exacte et vérifier identité, capacité et couchages, ou à défaut retenir une autre offre partenaire vérifiable à Samoëns. Ne pas supprimer l'hébergement au seul motif d'un accès direct refusé, et ne pas inventer d'URL.

## Continuations internes
- La page Haute-Savoie déjà liée en fin d'article reste le relais pour les sorties alentour, sans redévelopper les stations voisines.
- Si la fermeture de Sixt se prolonge, ne pas créer d'article séparé : un encadré daté dans cet article suffit.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/index.md

---
title: "Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski"
subtitle: Choisir ses forfaits, son logement et ses activités pour profiter du Haut-Giffre
summary: "Préparez vos vacances à Samoëns avec les enfants: forfaits débutants, luge, patinoire, accès aux pistes et conseils pour maîtriser votre budget."
slug: samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski
status: published
publishedAt: 2026-11-26T14:00:03+01:00
updatedAt: 2026-12-12T18:34:00.826Z
category: voyages
readingTime: 6
location:
  city: Samoëns
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|samoens|samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski|2026
  keywords:
    - Samoëns en famille
    - ski débutant Samoëns
    - vacances neige Haute-Savoie
image:
  src: /images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski.webp
  alt: Pistes enneigées et panorama vers Samoëns depuis les pentes de la Tête des Saix
sources:
  - title: "Grand Massif: calendrier et forfait Premières Neiges 2026-2027"
    url: https://www.grand-massif.com/ouverture-domaine/
  - title: "Office de tourisme: secteur débutants"
    url: https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/
  - title: "Office de tourisme: forfaits de ski"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/
  - title: "Office de tourisme: patinoire"
    url: https://www.samoens.com/equipement/patinoire-de-samoens/
  - title: "Office de tourisme: pistes de luge"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/
  - title: "Communauté de communes des Montagnes du Giffre: navettes du 12 au 18 décembre"
    url: https://www.montagnesdugiffre.fr/flash_infos/navettes-du-giffre-hiver-2026-2027/
  - title: "Office de tourisme: horaires des navettes 2026-2027"
    url: https://www.samoens.com/telechargements/horaires-de-bus-et-navettes/
  - title: "Office de tourisme: préparer son séjour hivernal"
    url: https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/
affiliate:
  enabled: true
  type: travel
  destination: Samoëns
reviewAt: 2026-12-19
---

Dans la vallée du Haut-Giffre, en Haute-Savoie, Samoëns permet de séjourner dans un village de montagne tout en rejoignant les pistes à 1 600 mètres d'altitude par télécabine. C'est une configuration intéressante lorsqu'un enfant découvre le ski, qu'un parent souhaite explorer le Grand Massif et que le reste de la famille préfère la luge ou les promenades.

## Quand partir pour profiter de la neige ?

Pour l'hiver 2026-2027, Samoëns ouvre **dès le 12 décembre 2026**, mais pas avec toutes les remontées du Grand Massif. Du **12 au 18 décembre**, le [programme de préouverture de l'exploitant](https://www.grand-massif.com/ouverture-domaine/) prévoit notamment la télécabine du Grand Massif Express, les télésièges de Chariande Express et des Demoiselles, les téléskis des Pendants et de Château, ainsi que le tapis de l'Oratoire. La télécabine de Vercland ne fonctionne pas pendant cette période. Ce programme prévisionnel peut changer avec l'enneigement et la météo: consultez l'état d'ouverture des pistes et remontées le jour du départ.

À partir du **19 décembre 2026**, l'offre de saison habituelle et les forfaits du secteur débutants de Samoëns 1600 sont annoncés. Les [dates de l'exploitant](https://www.grand-massif.com/ouverture-domaine/) prévoient une fin de saison le **11 avril 2027** à Samoëns. Pour un enfant qui apprend le ski, choisissez vos dates selon les pistes et les cours réellement disponibles, sans confondre préouverture et fonctionnement complet.

## Quel forfait choisir pour les enfants et les parents ?

Le [secteur débutants de Samoëns 1600](https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/) se trouve près de l'arrivée du Grand Massif Express. Le tapis de l'Oratoire permet même de s'initier gratuitement au ski, hors transport éventuel jusqu'au secteur.

**Du 12 au 18 décembre 2026**, le forfait « Premières Neiges » est annoncé par le [Grand Massif](https://www.grand-massif.com/ouverture-domaine/) à **52,60 € pour quatre heures ou 58,50 € la journée** pour les 15-74 ans, et **42,10 € ou 46,80 €** pour les 8-14 ans. Une journée revient ainsi à **210,60 €** pour deux adultes et deux enfants de 8 à 14 ans, hors matériel, cours et support. Ce forfait de préouverture ne garantit pas l'accès à toutes les pistes ni à toutes les stations.

**Du 19 décembre 2026 au 11 avril 2027**, voici les tarifs indicatifs ordinaires pour les adultes et les enfants de 8 à 14 ans, selon le [barème de l'office de tourisme](https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/):

- Débutants, quatre heures: 29,60 € et 23,70 €.
- Débutants, journée: 32,90 € et 26,30 €.
- Grand Massif, journée: 63 € et 50,40 €.

Pour deux adultes et deux enfants de cette tranche d'âge, la journée revient à **118,40 € sur le secteur débutants contre 226,80 € sur le Grand Massif**. L'écart de 108,40 € peut financer une partie des cours ou de la location du matériel.

Une formule intermédiaire, le forfait Vill4ges, est annoncée à 58,50 € par adulte et 46,80 € par enfant pour la journée. Elle exclut Flaine. Elle intéressera davantage les skieurs déjà autonomes que les familles qui restent sur les pistes d'apprentissage.

Le tarif adulte s'applique de 15 à 74 ans. Les **moins de 8 ans bénéficient d'un forfait journée gratuit sur justificatif d'âge**, à retirer en caisse; pour plusieurs jours, un pass Mini spécifique est proposé. Le support rechargeable coûte 2 € lorsqu'il faut en acheter un. Prévoyez séparément les cours, le matériel et l'assurance éventuelle. Demandez à l'école de ski quel forfait est nécessaire avant de l'acheter: tous les élèves n'utilisent pas les mêmes remontées.

## Deux journées sans imposer le ski à toute la famille

<!-- article-image-body:01 -->

![Patinoire de Samoëns photographiée en 2011](/images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski-body-01.webp)

*Photo: [Raph74290](https://commons.wikimedia.org/wiki/File:Samo%C3%ABns_-_Patinoire.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le premier matin, consacrez quelques heures à la découverte des pistes. Un parent qui ne skie pas peut rejoindre le secteur d'altitude avec un titre de transport piéton adapté. Vérifiez son tarif et les horaires de descente auprès de l'exploitant. Il n'est pas nécessaire d'acheter un forfait de ski complet pour accompagner un enfant jusqu'à un rendez-vous accessible aux piétons.

Après le déjeuner, la [piste de luge de Samoëns 1600](https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/) offre une alternative aux pistes de ski lorsqu'elle est ouverte. Le col de Joux Plane possède également un espace dédié, accessible notamment par navette selon les conditions. L'accès à un espace de luge ne signifie pas que le transport en télécabine ou la location du matériel sont gratuits. Utilisez uniquement les espaces autorisés et respectez les consignes locales.

Le lendemain, les skieurs qui souhaitent progresser peuvent reprendre un cours pendant que les autres découvrent les ruelles du vieux bourg. Pour une activité commune l'après-midi, la [patinoire de Samoëns](https://www.samoens.com/equipement/patinoire-de-samoens/) est située derrière la place du Marché. Elle est couverte, mais reste extérieure: prévoyez des vêtements chauds. Une partie de la glace est réservée à l'apprentissage pendant les séances publiques.

L'entrée avec location de patins coûte 9,80 € par adulte et 9 € pour les enfants de 5 à 17 ans, soit 37,60 € pour quatre personnes dans ces catégories. L'entrée seule est gratuite avant 5 ans; renseignez-vous sur le matériel disponible pour les plus petits. Consultez les séances publiques avant de partir, car la dernière admission intervient 45 minutes avant la fermeture.

## Où loger pour éviter les trajets inutiles ?

Le village convient particulièrement aux familles qui alternent ski et autres activités. Un appartement près du centre ou d'un arrêt desservant le Grand Massif Express permet de faire les courses et de rentrer facilement après les activités. À Samoëns 1600, privilégiez plutôt la proximité des pistes si toute la famille souhaite skier quotidiennement. Vérifiez alors les possibilités de restauration et les déplacements en soirée.

Pour quatre personnes, l’[appartement de la résidence Saskya](https://www.booking.com/hotel/fr/residence-saskya.fr.html), route du Grand Massif, dispose de deux chambres, d’une cuisine équipée, d’un parking et d’un local à skis. Vérifiez le tarif, la disponibilité et le montant de la caution à vos dates.

Les **navettes hivernales gratuites** sont accessibles aux skieurs et aux piétons. Pour la préouverture **du 12 au 18 décembre 2026**, seules les lignes **jaune et bleue** sont annoncées en service, selon la [Communauté de communes des Montagnes du Giffre](https://www.montagnesdugiffre.fr/flash_infos/navettes-du-giffre-hiver-2026-2027/). Le réseau hivernal complet commence **le 19 décembre**. La [page des horaires de l'office de tourisme](https://www.samoens.com/telechargements/horaires-de-bus-et-navettes/) donne les fiches par période et la localisation des arrêts. Avant de réserver, vérifiez que la ligne choisie dessert réellement votre logement, notamment en début de saison.

Avant de réserver un logement, comparez le coût total avec les frais de ménage, le stationnement et la distance réelle jusqu'aux remontées. Le [Grand Massif annonce un parking payant au départ du Grand Massif Express](https://www.grand-massif.com/ouverture-domaine/) dès le 12 décembre 2026. Pour les accès routiers, les activités selon la météo et les équipements hivernaux, consultez les [informations pratiques de la station](https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/) avant le départ.

Pour prolonger votre séjour dans les environs, retrouvez nos [idées de sorties et de voyages en Haute-Savoie](/destinations/auvergne-rhone-alpes/haute-savoie/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/montclar-en-famille-en-hiver-ski-luge-et-activites-pour-decouvrir-la-neige/ | Montclar en famille en hiver: ski, luge et activités pour découvrir la neige | sorties | Montclar, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/ferme-du-petit-mont-a-bellevaux-en-famille-quelle-formule-choisir/ | Ferme du Petit Mont à Bellevaux en famille: quelle formule choisir ? | cuisine | Bellevaux, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/evian-les-bains-en-famille-pendant-3-jours-lac-balades-et-activites-faciles/ | Évian-les-Bains en famille pendant 3 jours: lac, balades et activités faciles | voyages | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-au-bonheur-des-momes-2026-en-famille/ | Au Bonheur des Mômes 2026: pass, spectacles et journée au Grand-Bornand | evenements | Le Grand-Bornand, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/avoriaz-en-famille-sans-skier-aquariaz-luge-patinoire-et-activites-hors-ski/ | Avoriaz en famille sans skier: Aquariaz, luge, patinoire et activités hors-ski | activites | Avoriaz, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/l-aiguille-du-midi-en-famille-a-partir-de-quel-age-monter-a-3-842-metres/ | L'Aiguille du Midi en famille: à partir de quel âge monter à 3 842 mètres ? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/carnaval-venitien-d-annecy-2027-en-famille-quel-jour-choisir/ | Carnaval vénitien d’Annecy 2027 en famille: quel jour choisir ? | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/chamonix-en-famille-sans-voiture-train-gratuit-et-bus-a-prix-reduit-avec-la-carte-d-hote/ | Chamonix en famille sans voiture: train gratuit et bus à prix réduit avec la carte d’hôte | bons-plans | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | ALFest 2026 à Annecy en famille: horaires, jeux et braderie | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | Les Petits Asticots 2026: spectacles, âges et réservations en famille | evenements | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/canyoning-a-langevin-en-famille-le-petit-galet-une-premiere-descente-sans-saut-obligatoire/ | Canyoning à Langevin en famille: le Petit Galet, une première descente sans saut obligatoire | voyages | Saint-Joseph, La Réunion, La Réunion
- /articles/voyages/observer-les-baleines-et-les-dauphins-au-depart-de-deshaies-en-guadeloupe/ | Observer les baleines et les dauphins au départ de Deshaies, en Guadeloupe | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/voyages/domaine-du-rayol-en-famille-le-jardin-des-mediterranees-vaut-il-le-detour-toute-l-annee/ | Domaine du Rayol en famille: le Jardin des Méditerranées vaut-il le détour toute l'année ? | voyages | Rayol-Canadel-sur-Mer, Var, Provence-Alpes-Côte d’Azur
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne

### Historique Radar lié

- refresh | /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | 2026-12-12T18:34:00.909Z
- refresh | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-12-04T13:35:57.705Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-27T15:29:43.804Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-12T09:30:09.378Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- opportunity | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-10-29T05:28:53.475Z
- opportunity | /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | 2026-10-20T15:29:27.541Z
- opportunity | /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | 2026-10-13T18:36:59.570Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
