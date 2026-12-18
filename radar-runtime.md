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
title: "La Cité de la Mer à Cherbourg en famille: préparer sa journée"
subtitle: Aquariums, Titanic et sous-marin, des parcours à choisir selon l’âge et les envies des enfants
summary: Que voir à La Cité de la Mer avec des enfants? Parcours, restrictions d’âge, budget et pauses pour organiser une journée à Cherbourg.
slug: la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee
status: published
publishedAt: 2026-11-19T23:53:34+01:00
updatedAt: null
category: sorties
readingTime: 6
publicationOrigin: region
location:
  city: Cherbourg-en-Cotentin
  department: Manche
  region: Normandie
topic:
  key: sorties|cherbourg-en-cotentin|la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee|2026
  keywords:
    - Cité de la Mer en famille
    - Cherbourg avec des enfants
    - visite du Redoutable
image:
  src: /images/articles/2026/11/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee.webp
  alt: Vue de La Cité de la Mer à Cherbourg, photographiée en 2008
sources:
  - title: "Office de tourisme du Cotentin: La Cité de la Mer"
    url: https://www.encotentin.fr/cherbourg/musees/la-cite-de-la-mer/
  - title: "La Cité de la Mer: L’Océan du Futur"
    url: https://www.citedelamer.com/espaces/locean-du-futur/
  - title: "La Cité de la Mer: Océan sur écoute"
    url: https://www.citedelamer.com/espaces/ocean-sur-ecoute/
  - title: "La Cité de la Mer: Le Redoutable"
    url: https://www.citedelamer.com/espaces/redoutable/
  - title: "La Cité de la Mer: Titanic, retour à Cherbourg"
    url: https://www.citedelamer.com/espaces/titanic-retour-a-cherbourg/
  - title: "La Cité de la Mer: Cherbourg Transatlantique"
    url: https://www.citedelamer.com/espaces/cherbourg-transatlantique/
  - title: "La Cité de la Mer: Poisson-pilote, le guide numérique"
    url: https://www.citedelamer.com/experience/poisson-pilote-audioguide/
  - title: "La Cité de la Mer: foire aux questions"
    url: https://www.citedelamer.com/foire-questions/
  - title: "La Cité de la Mer: préparer sa visite et accessibilité"
    url: https://www.citedelamer.com/informations-pratiques/preparer-ma-visite-brochure/
  - title: "La Cité de la Mer: horaires et tarifs"
    url: https://www.citedelamer.com/informations-pratiques/tarifs-horaires/
  - title: "La Cité de la Mer: brochure grand public 2026"
    url: https://www.citedelamer.com/wp-content/uploads/2026/01/BROCHURE-GRAND-PUBLIC-2026.pdf
  - title: "La Cité de la Mer: accès et tarif bas carbone"
    url: https://www.citedelamer.com/informations-pratiques/plan-acces/
  - title: "Appart’City: hébergements et équipements de Cherbourg Centre Port"
    url: https://www.appartcity.com/fr/destinations/france/normandie/cherbourg/cherbourg-centre-port
affiliate:
  enabled: true
  type: travel
  destination: Cherbourg-en-Cotentin
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/index.md
  targetSha: e1227619d272dcd66c985681824b5f6380fb0d2d
  targetUrl: /articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/
  decision: Choisir les billets et les éventuelles expériences complémentaires réellement avantageux pour une visite familiale de La Cité de la Mer pendant les vacances de Noël 2026, en tenant compte des âges, des tarifs réduits et des jours d'ouverture, sans payer une option incompatible ou inutile.
  affiliationPotential: "Conserver le billet exact La Cité de la Mer sur Tiqets (https://www.tiqets.com/fr/activites-attractions-cherbourg-en-cotentin-c67038/billets-pour-la-cite-de-la-mer-billet-d-entree-p985564/) ; vérifier la catégorie et les options VR à la date voulue. Préserver l'Appart'City Confort Cherbourg sur Booking.com (https://www.booking.com/hotel/fr/appart-city-cherbourg.fr.html), même établissement identifié au 65 avenue Carnot : appartement T2 jusqu'à quatre personnes avec kitchenette, 1 lit double et 1 canapé-lit, gare à proximité, parking privé payant. Tarifs par dates, disponibilités et annulation non établis; ne pas prétendre avoir vérifié le tracking."
  gsc:
    retrievedAt: 2026-12-18T09:05:00.000Z
    dataThrough: 2026-12-16
    signal: uncertain
    basis: "Visibilité récente : 45 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-14
    recentEnd: 2026-12-16
    peakImpressions: 45
    recentImpressions: 10
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.042
    focusQueries:
      - citedelamer
      - temps de visite cité de la mer
      - cite de la mer horaire
      - cité de la mer cherbourg horaires
      - cité de la mer cherbourg tarif
---

## Mission retenue
Actualiser utilement le guide de sortie « La Cité de la Mer à Cherbourg en famille » pour une visite de fin décembre 2026 ou tout début janvier 2027, sans réécrire les descriptions déjà complètes des aquariums, du Titanic et du Redoutable.

## Pourquoi cette mission
L'article actuellement sur master (sans actualisation depuis sa publication) couvre déjà les parcours, durées, limitations d'âge et tarifs standard, mais omet une **nouvelle offre datée publiée par l'exploitant** et les tarifs individuels réduits qui peuvent changer la décision de réservation. Son diagnostic GSC est `uncertain`: 45 puis 10 impressions sur deux périodes de trois jours, **aucune requête comparable**, donc aucune cause de la baisse de visibilité n'est établie. La lacune éditoriale indépendante est vérifiée : la promotion Cherbourg Transatlantique annoncée du 19 décembre 2026 au 3 janvier 2027 n'est pas traitée, alors que le guide affiche seulement les 11 € habituels; il manque aussi les tarifs PSH. Les quatre articles à plus haut score ont déjà fait l'objet de refreshs le 18 décembre sur master, à ne pas répéter.

## Décision du lecteur
Déterminer s'il faut un billet classique, un supplément Cherbourg Transatlantique seul ou un combiné, et calculer le budget familial avec les réductions éventuellement applicables avant de choisir la date.

## Faits à traiter
- Offre officielle nouvelle : du **19 décembre 2026 au 3 janvier 2027 inclus**, **Cherbourg Transatlantique acheté seul à 9 € au lieu de 11 €**, **hors billet combiné**, **non cumulable avec d'autres promotions**. Le billet de base reste distinct; 9 € n'est ni le tarif d'entrée à La Cité de la Mer, ni une réduction automatique sur le combiné. Bien distinguer 21 € adulte / 15 € enfant (5-17 ans) pour la visite classique et 30 € / 24 € pour le combiné habituel; les créneaux de réalité mixte possèdent leur propre calendrier, expérience recommandée à partir de 8 ans. Ne pas induire une économie fictive en additionnant des formules équivalentes.
- Tarifs individuels actuellement indiqués sur le site de La Cité de la Mer : **16 € pour les étudiants et adultes en situation de handicap**, **12,50 € pour les enfants en situation de handicap** sur présentation d'un justificatif en cours de validité. Ne pas les confondre avec les tarifs de groupe handicap et vérifier comment obtenir le bon billet avant de prépayer sur Tiqets.
- Les **balades contées d'Alphonsine Gaillard** sont proposées notamment **les 21 et 22 décembre 2026** selon le calendrier officiel : durée 1 h 15, conseillée dès 8 ans, arrivée 15 min à l'avance, formule avec visite classique à 28 € adulte / 19 € enfant ou balade seule à 8,50 € adulte / 6,50 € enfant. Ne les mentionner brièvement que si cela sert réellement un choix familial et si les places sont confirmées; ne pas présenter cette activité comme incluse dans l'entrée standard.
- Conserver les horaires standard 10-18 h et fermetures particulières du calendrier, fermeture avancée les 24 et 31 décembre à 17 h, caisses fermant 1 h 30 avant, fermeture annuelle annoncée du **4 janvier au 5 février 2027 inclus**. Vérifier les jours précis avant d'affirmer un calendrier complet à partir de cases non lisibles.
- Préserver toutes les informations familiales encore utiles : 4 à 5 h de parcours, moins de 5 ans exclus du Redoutable, espaces Titanic/Océan sur écoute, aquariums, 35 minutes de sous-marin, Poisson-pilote à 5 €, forfait bas carbone 18,90/13,50 €, ressortie possible le même jour, restauration/pique-nique, accessibilité et film de remplacement du sous-marin, transport, parking gratuit, images/crédits et liens existants.
- Pour cette information temporaire dans un guide evergreen, poser `reviewAt: 2027-01-04` afin de retirer la promotion périmée sans supprimer le reste.

## Sources de départ
- Offre de Noël officielle Cherbourg Transatlantique : https://www.citedelamer.com/offre-vr-2026/
- Horaires, tarifs individuels réduits et visites contées : https://www.citedelamer.com/informations-pratiques/tarifs-horaires/
- Programme de visites guidées : https://www.citedelamer.com/experience/nos-visites-guidees/
- Programme Cherbourg Transatlantique : https://www.citedelamer.com/espaces/cherbourg-transatlantique/
- Site de l'hébergement pour recoupement des logements : https://www.appartcity.com/fr/destinations/france/normandie/cherbourg/cherbourg-centre-port

## Affiliation
Le billet partenaire Tiqets pour la visite classique est pertinent et conservé; sa fiche inclut aussi l'option « Transatlantique Cherbourg VR », à vérifier avant toute recommandation de prix. Pour l'offre officielle temporaire à 9 €, informer loyalement sans insérer de lien de paiement officiel concurrent du lien partenaire. Hébergement Booking.com existant pertinent pour une nuit près de la gare, fiche exacte retrouvée : 65 avenue Carnot, appartement deux pièces pour quatre avec cuisine, lit double et canapé-lit, parking privé payant. Ne pas affirmer disponibilité ni annulation sans consultation à dates fixées.

## Continuations internes
- L'article plus ancien « La Cité de la Mer à Cherbourg en famille: tarifs, visite et billets 2026 » (/articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/) couvre déjà les formules comparées, le bas carbone et les tarifs handicap : éviter de doubler son contenu ; le garder comme lecture complémentaire seulement si utile, en sachant que son passage sur les anciennes visites guidées peut nécessiter un contrôle.
- Réserver à cette page l'angle pratique par âge et déroulement d'une journée, sans créer un autre article sur l'offre de Noël de quelques jours.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/index.md

---
title: "La Cité de la Mer à Cherbourg en famille: préparer sa journée"
subtitle: Aquariums, Titanic et sous-marin, des parcours à choisir selon l’âge et les envies des enfants
summary: Que voir à La Cité de la Mer avec des enfants? Parcours, restrictions d’âge, budget et pauses pour organiser une journée à Cherbourg.
slug: la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee
status: published
publishedAt: 2026-11-19T23:53:34+01:00
updatedAt: null
category: sorties
readingTime: 6
publicationOrigin: region
location:
  city: Cherbourg-en-Cotentin
  department: Manche
  region: Normandie
topic:
  key: sorties|cherbourg-en-cotentin|la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee|2026
  keywords:
    - Cité de la Mer en famille
    - Cherbourg avec des enfants
    - visite du Redoutable
image:
  src: "/images/articles/2026/11/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee.webp"
  alt: "Vue de La Cité de la Mer à Cherbourg, photographiée en 2008"
sources:
  - title: "Office de tourisme du Cotentin: La Cité de la Mer"
    url: https://www.encotentin.fr/cherbourg/musees/la-cite-de-la-mer/
  - title: "La Cité de la Mer: L’Océan du Futur"
    url: https://www.citedelamer.com/espaces/locean-du-futur/
  - title: "La Cité de la Mer: Océan sur écoute"
    url: https://www.citedelamer.com/espaces/ocean-sur-ecoute/
  - title: "La Cité de la Mer: Le Redoutable"
    url: https://www.citedelamer.com/espaces/redoutable/
  - title: "La Cité de la Mer: Titanic, retour à Cherbourg"
    url: https://www.citedelamer.com/espaces/titanic-retour-a-cherbourg/
  - title: "La Cité de la Mer: Cherbourg Transatlantique"
    url: https://www.citedelamer.com/espaces/cherbourg-transatlantique/
  - title: "La Cité de la Mer: Poisson-pilote, le guide numérique"
    url: https://www.citedelamer.com/experience/poisson-pilote-audioguide/
  - title: "La Cité de la Mer: foire aux questions"
    url: https://www.citedelamer.com/foire-questions/
  - title: "La Cité de la Mer: préparer sa visite et accessibilité"
    url: https://www.citedelamer.com/informations-pratiques/preparer-ma-visite-brochure/
  - title: "La Cité de la Mer: horaires et tarifs"
    url: https://www.citedelamer.com/informations-pratiques/tarifs-horaires/
  - title: "La Cité de la Mer: brochure grand public 2026"
    url: https://www.citedelamer.com/wp-content/uploads/2026/01/BROCHURE-GRAND-PUBLIC-2026.pdf
  - title: "La Cité de la Mer: accès et tarif bas carbone"
    url: https://www.citedelamer.com/informations-pratiques/plan-acces/
  - title: "Appart’City: hébergements et équipements de Cherbourg Centre Port"
    url: https://www.appartcity.com/fr/destinations/france/normandie/cherbourg/cherbourg-centre-port
affiliate:
  enabled: true
  type: travel
  destination: Cherbourg-en-Cotentin
---

À Cherbourg-en-Cotentin, dans la Manche, La Cité de la Mer réunit des aquariums, un parcours d’écoute sous-marine, une exposition consacrée au Titanic et un véritable sous-marin à explorer. Installée dans l’ancienne gare maritime transatlantique, elle permet de passer de l’observation des animaux à l’histoire des voyageurs et au quotidien d’un équipage.

Cette variété fait son intérêt en famille. Les enfants peuvent regarder, écouter, manipuler ou suivre un récit. Prévoyez **4 à 5 heures de visite**, avec une pause déjeuner en plus, et choisissez vos priorités selon leurs envies. Une restriction compte dès la préparation: **le Redoutable est interdit aux enfants de moins de 5 ans**.

## Quatre parcours, quatre façons de découvrir la mer

<!-- article-image-body:03 -->

![Photographie historique du Titanic à son arrivée à Cherbourg le 10 avril 1912](/images/articles/2026/11/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee-body-03.webp)

<!-- /article-image-body:03 -->

<!-- article-image-body:02 -->

![Vue de l'intérieur du sous-marin Le Redoutable, près du compartiment des torpilles](/images/articles/2026/11/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee-body-02.webp)

*Photo: [Absinthologue](https://commons.wikimedia.org/wiki/File:Cit%C3%A9_de_la_Mer_-_Le_Redoutable_-_Int%C3%A9rieur_-_Lance-Torpille.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Méduses photographiées dans un aquarium de la Cité de la Mer à Cherbourg](/images/articles/2026/11/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee-body-01.webp)

*Photo: [Jean Pascal Hamida](https://commons.wikimedia.org/wiki/File:Jellyfish_Cit%C3%A9_De_La_Mer_Cherbourg_(108948513).jpeg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Les aquariums, pour observer le vivant.** L’Océan du Futur associe 17 aquariums à des espaces multimédias sur trois étages. Son Aquarium Abyssal forme une colonne d’eau de 10,70 mètres de profondeur. Méduses, hippocampes et poissons-clowns se découvrent dans les bassins, tandis que baleines et cachalots apparaissent sur de grandes projections. L’exploitant indique environ 1 h 30 pour cet ensemble.

**Océan sur écoute, pour expérimenter.** On y découvre les sons sous-marins, on exerce son oreille et on joue à des quiz sonores, seul ou à deux. Le « club des bidous », du surnom donné au plus jeune membre d’un équipage, propose des manipulations aux petits. Cet espace peut offrir un changement de rythme aux enfants qui préfèrent participer plutôt que lire des panneaux.

**Le Redoutable, pour découvrir la vie à bord.** La visite traverse les machines, le poste de commandement et les espaces de vie de cet ancien sous-marin nucléaire. Comptez environ 35 minutes, hors attente. Demandez l’audioguide famille: son commentaire prend la forme d’un dialogue entre un ancien sous-marinier et son petit-fils. L’exiguïté des lieux mérite d’être expliquée aux enfants peu à l’aise dans les espaces confinés.

**Le Titanic, pour suivre des destins de voyageurs.** Le paquebot a fait escale à Cherbourg le 10 avril 1912. Le parcours Titanic, retour à Cherbourg raconte son histoire jusqu’au naufrage, à travers des décors, des témoignages, des films et des sons. Le drame fait partie du propos: prévenez un enfant sensible avant d’entrer. Lors des escales de paquebots, la salle des Bagages, qui participe au parcours, n’est pas accessible.

## Organiser la journée selon l’âge des enfants

Le billet permet de sortir déjeuner puis de revenir **le même jour**. Deux aires de pique-nique sont disponibles, dont une abritée dans la nef d’accueil. Un restaurant fonctionne sur place, tandis que le snack ouvre pendant les périodes de forte affluence.

### Avec un enfant de moins de 5 ans

Commencez par les aquariums, puis gardez Océan sur écoute pour reprendre après une pause. Le Titanic peut compléter la visite selon l’intérêt et l’énergie du moment.

Si deux adultes souhaitent découvrir le Redoutable, l’exploitant conseille d’alterner pendant que l’un reste avec le plus jeune. Prévoyez le temps nécessaire à ces deux passages. Avec un seul adulte accompagnant un enfant trop jeune, la sortie se construit autour des autres espaces.

### Avec des enfants de 5 ans et plus

Si le sous-marin motive leur venue, placez-le en début de journée, puis poursuivez avec Océan sur écoute. Après le déjeuner, consacrez davantage de temps aux aquariums ou au Titanic selon leurs préférences.

Cet ordre est une proposition, à adapter à l’attente sur place. Évitez surtout de réserver le parcours qui leur tient le plus à cœur aux dernières minutes avant la fermeture.

## Billets et suppléments: prévoir le budget

Les tarifs individuels officiels affichés pour 2026 sont de **21 € par adulte et 15 € par enfant de 5 à 17 ans inclus**. L’entrée est gratuite avant 5 ans avec un adulte payant. Le billet principal comprend les aquariums, le Redoutable, Titanic et Océan sur écoute.

Pour une visite classique, vous pouvez [réserver votre billet d’entrée à La Cité de la Mer sur Tiqets](https://www.tiqets.com/fr/activites-attractions-cherbourg-en-cotentin-c67038/billets-pour-la-cite-de-la-mer-billet-d-entree-p985564/). Vérifiez le montant final et les options sélectionnées. La fiche consultée indique que le billet est **non remboursable et ne peut pas être reporté**: choisissez votre date avant l’achat.

Deux suppléments peuvent compléter la visite:

- **Poisson-pilote, 5 € en supplément.** Ce guide numérique facultatif, sur tablette avec casque, propose des contenus, des jeux et des quiz, avec un niveau famille. Une pièce d’identité est demandée en caution. Il se distingue de l’audioguide inclus pour le Redoutable.
- **Cherbourg Transatlantique, une expérience avec casque de réalité mixte.** Pendant environ 35 minutes, trains, voyageurs et porteurs réapparaissent dans le hall historique, à l’époque des grandes traversées vers l’Amérique. Recommandée à partir de 8 ans, cette expérience possède son propre calendrier d’ouverture.

Pour Cherbourg Transatlantique, les tarifs officiels 2026 sont de 11 € pour l’expérience seule, ou de 30 € par adulte et 24 € par enfant de 5 à 17 ans pour le billet combiné avec La Cité de la Mer. Sur Tiqets, l’expérience figure parmi les options: vérifiez qu’elle est bien sélectionnée si vous souhaitez la faire.

**Vous arrivez en train, en bus ou à vélo?** Le tarif bas carbone peut être plus intéressant: 18,90 € par adulte et 13,50 € pour les 5-17 ans. L’exploitant demande un titre de bus du jour d’arrivée à Cherbourg, un billet de train datant de moins de sept jours avec arrivée à Cherbourg ou Valognes, ou une photo du cycliste avec son vélo devant La Cité de la Mer. Vérifiez votre éligibilité avant d’acheter un billet standard.

## Horaires de fin d’automne et fermeture hivernale

En fin d’automne et pendant les vacances de Noël, l’horaire habituel est de **10 h à 18 h**, avec des jours de fermeture, notamment certains lundis de novembre et décembre. Vérifiez le calendrier correspondant à votre date avant de réserver, particulièrement pendant les fêtes.

Les 24 et 31 décembre 2026, la fermeture est avancée à 17 h. Les caisses ferment 1 h 30 avant le site: cette dernière admission laisse peu de temps pour une visite familiale complète.

La brochure officielle 2026 annonce une **fermeture annuelle du 4 janvier au 5 février 2027 inclus**.

## Accès et déplacements sur place

En voiture, recherchez l’allée du Président Menut à Cherbourg-en-Cotentin. Le parking du site est gratuit.

En train, la brochure situe la gare SNCF à 1,6 km de La Cité de la Mer. Avec de jeunes marcheurs, ajoutez ce trajet au temps passé dans les expositions, à l’aller comme au retour.

Pour les visiteurs en fauteuil roulant, des rampes et des ascenseurs desservent les parcours, mais **l’intérieur du Redoutable reste inaccessible**. Un film de la visite est proposé dans un espace accessible.

## Dormir à Cherbourg pour éviter un retour précipité

Une nuit sur place peut permettre d’arriver la veille pour entrer dès le matin, ou de se reposer après les expositions avant de reprendre la route. Le billet de visite reste valable pour une seule journée.

Pour préparer un repas simple le soir, les [hébergements avec cuisine de l’Appart’City Confort Cherbourg sur Booking.com](https://www.booking.com/hotel/fr/appart-city-cherbourg.fr.html), près de la gare, constituent une piste pratique. L’établissement propose notamment des appartements deux pièces pour quatre personnes. Renseignez le nombre d’adultes et l’âge des enfants pour vérifier le logement proposé, puis comparez le prix total et les conditions d’annulation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | La Cité de la Mer à Cherbourg en famille: tarifs, visite et billets 2026 | activites | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/voyages/visiter-guedelon-avec-des-enfants-preparer-la-journee-en-2026/ | Visiter Guédelon avec des enfants: préparer la journée en 2026 | voyages | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite | sorties | Paris, Paris, Île-de-France
- /articles/sorties/cite-des-climats-a-beaune-en-famille-tarifs-parcours-enfants-et-billets/ | Cité des Climats à Beaune en famille: tarifs, parcours enfants et billets | sorties | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | Grottes de Thouzon avec des enfants: préparer la visite sous terre | activites | Le Thor, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/mer-en-vue-a-epinal-en-famille-preparer-la-visite/ | Mer en vue ! à Épinal en famille: préparer la visite | evenements | Épinal, Vosges, Grand Est
- /articles/voyages/perouges-avec-des-enfants-dormir-dans-la-cite-ou-pres-de-la-gare/ | Pérouges avec des enfants: dormir dans la cité ou près de la gare? | voyages | Pérouges, Ain, Auvergne-Rhône-Alpes
- /articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/ | La Cité de la Mer à Cherbourg en famille: préparer sa journée | sorties | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/bons-plans/coutances-en-famille-a-petit-prix-jardin-des-plantes-cathedrale-et-balade-gratuite/ | Coutances en famille à petit prix: jardin des plantes, cathédrale et balade gratuite | bons-plans | Coutances, Manche, Normandie
- /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | Alligator Bay en famille: découvrir les reptiles et préparer sa visite | voyages | Beauvoir, Manche, Normandie
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/ | Le Mont-Saint-Michel en famille à petit prix en automne et en hiver | bons-plans | Le Mont-Saint-Michel, Manche, Normandie
- /articles/parentalite/rejouets-a-cerences-donner-completer-et-acheter-des-jouets-d-occasion/ | Rejouets à Cérences: donner, compléter et acheter des jouets d’occasion | parentalite | Cérences, Manche, Normandie
- /articles/maison/a-villedieu-les-poeles-choisir-ou-faire-restaurer-ses-casseroles-en-cuivre/ | À Villedieu-les-Poêles, choisir ou faire restaurer ses casseroles en cuivre | maison | Villedieu-les-Poêles-Rouffigny, Manche, Normandie
- /articles/cuisine/a-granville-cuisiner-saint-jacques-bulots-et-moules-en-famille/ | À Granville, cuisiner Saint-Jacques, bulots et moules en famille | cuisine | Granville, Manche, Normandie
- /articles/maison/renover-une-maison-dans-la-manche-dans-quel-ordre-demander-les-aides-en-2026/ | Rénover une maison dans la Manche: dans quel ordre demander les aides en 2026 ? | maison | Saint-Lô, Manche, Normandie
- /articles/vie-pratique/spot50-2026-2027-dans-la-manche-75-d-activites-pour-5/ | SPOT50 2026/2027 dans la Manche: 75 € d'activités pour 5 € | vie-pratique | Saint-Lô, Manche, Normandie
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/sorties/observer-les-dauphins-en-famille-en-martinique/ | Observer les dauphins en famille en Martinique | sorties | Martinique
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/sorties/montclar-en-famille-en-hiver-ski-luge-et-activites-pour-decouvrir-la-neige/ | Montclar en famille en hiver: ski, luge et activités pour découvrir la neige | sorties | Montclar, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- refresh | /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | 2026-12-18T17:55:31.946Z
- refresh | /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/ | 2026-11-29T17:03:40.115Z
- refresh | /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | 2026-11-10T09:32:01.095Z
- refresh | /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | 2026-10-17T06:36:14.977Z
- refresh | /articles/activites/la-cite-de-la-mer-a-cherbourg-en-famille-tarifs-duree-et-conseils-de-visite/ | 2026-11-19T09:34:35.084Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
